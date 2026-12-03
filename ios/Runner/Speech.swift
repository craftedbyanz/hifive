import AVFoundation
import Flutter
import Speech

/// Records the learner and recognises what they say, on the phone, over the
/// `hifive/speech` channel (docs/learning-methods-plan.md, "Shared
/// foundation"):
///
/// - `access` (`locale`): "granted" when both the microphone and speech
///   recognition are allowed, "denied" when either was refused (Settings can
///   allow it), "unasked" when either was never asked, "unsupported" when
///   the phone can't recognise that language.
/// - `ask` (`locale`): asks for what was never asked, then answers as `access`.
/// - `start` (`locale`, `echoCancel`): starts recording to a temporary AAC
///   file and recognising; while it runs, `partial` (the words so far) and
///   `level` (0–1, about 12 a second) come back on the channel.
/// - `stop`: ends the recording and answers `{transcript, words, file,
///   seconds}`, each word `{text, start, duration, confidence}` in seconds.
///   The file is the caller's to delete; it never leaves the phone.
/// - `cancel`: ends the recording and deletes it.
///
/// Results are merged: an empty one (iOS sometimes ends with it) never
/// replaces words heard, and a new transcription that starts after the
/// last word heard (after a pause) is added to it instead of replacing it.
///
/// Recognition runs on the phone when it can (`requiresOnDeviceRecognition`);
/// a phone that can't for the language uses Apple's recognition. When a
/// call or another app interrupts, the take is cancelled and `interrupted`
/// is sent.
final class SpeechChannel: NSObject {
  static let shared = SpeechChannel()
  private var channel: FlutterMethodChannel?
  private let engine = AVAudioEngine()
  private var request: SFSpeechAudioBufferRecognitionRequest?
  private var task: SFSpeechRecognitionTask?
  private var file: AVAudioFile?
  private var fileURL: URL?
  /// The words of the utterance being recognised.
  private var current: [SFTranscriptionSegment] = []
  /// Words of earlier utterances: after a pause iOS may start a new
  /// transcription that holds only what follows it.
  private var earlier: [SFTranscriptionSegment] = []
  private var finalSeen = false
  private var startedAt = Date()
  private var running = false
  /// Answers `stop` once the final result is in (or after a short wait).
  private var finish: (() -> Void)?
  private var lastLevel = Date.distantPast

  func attach(_ registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "hifive/speech", binaryMessenger: registrar.messenger())
    self.channel = channel
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else { return result(nil) }
      let args = call.arguments as? [String: Any] ?? [:]
      let locale = args["locale"] as? String ?? "en-US"
      switch call.method {
      case "access": result(self.access(locale))
      case "ask": self.ask(locale, result)
      case "start":
        self.start(locale: locale, echoCancel: args["echoCancel"] as? Bool ?? false, result)
      case "stop": self.stop(result)
      case "cancel":
        self.cancel()
        result(nil)
      default: result(FlutterMethodNotImplemented)
      }
    }
    NotificationCenter.default.addObserver(
      self, selector: #selector(interrupted(_:)),
      name: AVAudioSession.interruptionNotification, object: nil)
  }

  // MARK: Permission

  private enum Mic { case granted, denied, unasked }

  private func micPermission() -> Mic {
    if #available(iOS 17, *) {
      switch AVAudioApplication.shared.recordPermission {
      case .granted: return .granted
      case .denied: return .denied
      default: return .unasked
      }
    }
    switch AVAudioSession.sharedInstance().recordPermission {
    case .granted: return .granted
    case .denied: return .denied
    default: return .unasked
    }
  }

  private func access(_ locale: String) -> String {
    guard SFSpeechRecognizer(locale: Locale(identifier: locale)) != nil else { return "unsupported" }
    let speech = SFSpeechRecognizer.authorizationStatus()
    let mic = micPermission()
    if speech == .denied || speech == .restricted || mic == .denied { return "denied" }
    if speech == .notDetermined || mic == .unasked { return "unasked" }
    return "granted"
  }

  private func ask(_ locale: String, _ result: @escaping FlutterResult) {
    let askSpeech = {
      SFSpeechRecognizer.requestAuthorization { _ in
        DispatchQueue.main.async { result(self.access(locale)) }
      }
    }
    let afterMic: (Bool) -> Void = { _ in DispatchQueue.main.async { askSpeech() } }
    if micPermission() != .unasked {
      askSpeech()
    } else if #available(iOS 17, *) {
      AVAudioApplication.requestRecordPermission(completionHandler: afterMic)
    } else {
      AVAudioSession.sharedInstance().requestRecordPermission(afterMic)
    }
  }

  // MARK: Recording

  private func start(locale: String, echoCancel: Bool, _ result: @escaping FlutterResult) {
    cancel()
    guard access(locale) == "granted" else {
      return result(FlutterError(code: "denied", message: nil, details: nil))
    }
    guard let recognizer = SFSpeechRecognizer(locale: Locale(identifier: locale)), recognizer.isAvailable else {
      return result(FlutterError(code: "unavailable", message: nil, details: nil))
    }
    do {
      let session = AVAudioSession.sharedInstance()
      try session.setCategory(
        .playAndRecord, mode: .default,
        options: [.defaultToSpeaker, .allowBluetooth, .allowBluetoothA2DP, .duckOthers])
      try session.setActive(true, options: .notifyOthersOnDeactivation)
      let input = engine.inputNode
      if input.isVoiceProcessingEnabled != echoCancel {
        try input.setVoiceProcessingEnabled(echoCancel)
      }
      let format = input.outputFormat(forBus: 0)
      guard format.sampleRate > 0, format.channelCount > 0 else {
        throw NSError(domain: "hifive.speech", code: 1, userInfo: [NSLocalizedDescriptionKey: "no microphone"])
      }
      let url = FileManager.default.temporaryDirectory
        .appendingPathComponent("speech-\(UUID().uuidString).m4a")
      let file = try AVAudioFile(
        forWriting: url,
        settings: [
          AVFormatIDKey: kAudioFormatMPEG4AAC,
          AVSampleRateKey: format.sampleRate,
          AVNumberOfChannelsKey: format.channelCount,
        ],
        commonFormat: format.commonFormat, interleaved: format.isInterleaved)
      let request = SFSpeechAudioBufferRecognitionRequest()
      request.shouldReportPartialResults = true
      request.taskHint = .dictation
      if recognizer.supportsOnDeviceRecognition { request.requiresOnDeviceRecognition = true }
      input.installTap(onBus: 0, bufferSize: 1024, format: format) { [weak self] buffer, _ in
        request.append(buffer)
        try? file.write(from: buffer)
        self?.measure(buffer)
      }
      engine.prepare()
      try engine.start()
      self.file = file
      self.fileURL = url
      self.request = request
      self.current = []
      self.earlier = []
      self.finalSeen = false
      self.startedAt = Date()
      self.running = true
      self.task = recognizer.recognitionTask(with: request) { [weak self] result, error in
        DispatchQueue.main.async { self?.recognized(result, error) }
      }
      result(nil)
    } catch {
      teardown()
      deleteFile()
      restoreSession()
      result(FlutterError(code: "failed", message: error.localizedDescription, details: nil))
    }
  }

  private func recognized(_ result: SFSpeechRecognitionResult?, _ error: Error?) {
    if let result {
      merge(result.bestTranscription.segments)
      if running { channel?.invokeMethod("partial", arguments: transcript) }
      if result.isFinal {
        finalSeen = true
        finish?()
      }
    }
    if error != nil { finish?() }
  }

  /// Takes in a result's words: nothing from an empty one, and a new
  /// utterance (its first word after the last one heard) is kept after
  /// the words before it.
  private func merge(_ segments: [SFTranscriptionSegment]) {
    let words = segments.filter { !$0.substring.isEmpty }
    guard let first = words.first else { return }
    // Partial results may carry no timings (all zero): then a new
    // utterance can't be told apart, and the words are only replaced.
    if let last = current.last, last.duration > 0, first.timestamp > 0,
      first.timestamp >= last.timestamp + last.duration - 0.05
    {
      earlier += current
    }
    current = words
  }

  private var heard: [SFTranscriptionSegment] { earlier + current }

  private var transcript: String { heard.map(\.substring).joined(separator: " ") }

  /// Sends the input's loudness, about 12 times a second.
  private func measure(_ buffer: AVAudioPCMBuffer) {
    guard let samples = buffer.floatChannelData?[0], buffer.frameLength > 0 else { return }
    let now = Date()
    guard now.timeIntervalSince(lastLevel) > 0.08 else { return }
    lastLevel = now
    var sum: Float = 0
    for i in 0..<Int(buffer.frameLength) { sum += samples[i] * samples[i] }
    let rms = (sum / Float(buffer.frameLength)).squareRoot()
    let db = 20 * log10(max(rms, 0.000_01))
    let level = Double(min(max((db + 50) / 50, 0), 1))
    DispatchQueue.main.async { [weak self] in
      guard let self, self.running else { return }
      self.channel?.invokeMethod("level", arguments: level)
    }
  }

  private func stop(_ result: @escaping FlutterResult) {
    guard running, let url = fileURL else { return result(nil) }
    running = false
    let seconds = Date().timeIntervalSince(startedAt)
    teardown()
    request?.endAudio()
    var answered = false
    let answer = { [weak self] in
      guard let self, !answered else { return }
      answered = true
      result([
        "transcript": self.transcript,
        "words": self.heard.map {
          ["text": $0.substring, "start": $0.timestamp, "duration": $0.duration, "confidence": $0.confidence]
        },
        "file": url.path,
        "seconds": seconds,
      ] as [String: Any])
      self.task = nil
      self.request = nil
      self.current = []
      self.earlier = []
      self.finish = nil
      self.fileURL = nil
      self.restoreSession()
    }
    finish = answer
    if finalSeen { return answer() }
    // The final result usually follows within a second; never wait long.
    DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { answer() }
  }

  private func cancel() {
    let wasRunning = running
    running = false
    finish = nil
    teardown()
    task?.cancel()
    task = nil
    request = nil
    current = []
    earlier = []
    deleteFile()
    if wasRunning { restoreSession() }
  }

  /// Stops the engine and closes the file, so it is complete on disk.
  private func teardown() {
    if engine.isRunning { engine.stop() }
    engine.inputNode.removeTap(onBus: 0)
    file = nil
  }

  private func deleteFile() {
    if let url = fileURL { try? FileManager.default.removeItem(at: url) }
    fileURL = nil
  }

  /// Back to playing only, as the app's other sounds expect: with the
  /// Silent switch on, ducking other audio.
  private func restoreSession() {
    let session = AVAudioSession.sharedInstance()
    try? session.setCategory(.playback, mode: .spokenAudio, options: [.duckOthers])
    try? session.setActive(false, options: .notifyOthersOnDeactivation)
  }

  @objc private func interrupted(_ note: Notification) {
    guard running,
      let raw = note.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt,
      AVAudioSession.InterruptionType(rawValue: raw) == .began
    else { return }
    DispatchQueue.main.async {
      self.cancel()
      self.channel?.invokeMethod("interrupted", arguments: nil)
    }
  }
}
