import AVFoundation
import Flutter
import PhotosUI
import UIKit
import Vision
import VisionKit

/// Reads English words in photos for the dictionary's scan, over the
/// `hifive/scan` channel:
///
/// - `liveState`: "ready" when the live camera can run (iOS 16, A12 or
///   later, camera allowed; asks for the camera the first time), "denied"
///   when the camera was refused, otherwise "unsupported".
/// - `pick` (`source`: "camera" or "library"): takes or picks a photo and
///   answers `{path, width, height}` of an upright JPEG, or nil if cancelled.
/// - `recognize` (`path`): Vision's lines of text, each `{text, box, words}`
///   with every word's `{text, start, box}`; boxes are `[x, y, width,
///   height]` in 0–1 of the photo, from its top left.
/// - `capture`: the live camera's current frame, saved like `pick`.
/// - `livePause` / `liveResume`: stop and restart the live camera while
///   another page covers it.
///
/// The live camera is the platform view `hifive/scan-camera`, VisionKit's
/// data scanner; tapping text it highlights calls `liveTapped` with that
/// text.
final class TextScan: NSObject {
  static let shared = TextScan()
  private var channel: FlutterMethodChannel?
  /// The answer owed for the photo picker on screen.
  private var pending: FlutterResult?
  /// The live camera on screen (a `ScanCameraView`), if any.
  weak var camera: AnyObject?

  func attach(_ registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "hifive/scan", binaryMessenger: registrar.messenger())
    self.channel = channel
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else { return result(nil) }
      let args = call.arguments as? [String: Any] ?? [:]
      switch call.method {
      case "liveState": self.liveState(result)
      case "pick": self.pick(camera: args["source"] as? String == "camera", result)
      case "recognize":
        guard let path = args["path"] as? String else {
          return result(FlutterError(code: "failed", message: "no path", details: nil))
        }
        self.recognize(path, language: args["language"] as? String ?? "en-US", result)
      case "capture": self.capture(result)
      case "livePause", "liveResume":
        if #available(iOS 16, *), let camera = self.camera as? ScanCameraView {
          call.method == "livePause" ? camera.pause() : camera.resume()
        }
        result(nil)
      default: result(FlutterMethodNotImplemented)
      }
    }
    if #available(iOS 16, *) {
      registrar.register(ScanCameraFactory(), withId: "hifive/scan-camera")
    }
  }

  func liveTapped(_ text: String) {
    channel?.invokeMethod("liveTapped", arguments: text)
  }

  // MARK: Live camera

  private func liveState(_ result: @escaping FlutterResult) {
    guard #available(iOS 16, *) else { return result("unsupported") }
    Task { @MainActor in
      guard DataScannerViewController.isSupported else { return result("unsupported") }
      switch AVCaptureDevice.authorizationStatus(for: .video) {
      case .authorized: break
      case .notDetermined:
        guard await AVCaptureDevice.requestAccess(for: .video) else { return result("denied") }
      default: return result("denied")
      }
      result(DataScannerViewController.isAvailable ? "ready" : "unsupported")
    }
  }

  private func capture(_ result: @escaping FlutterResult) {
    guard #available(iOS 16, *), let camera = camera as? ScanCameraView else {
      return result(FlutterError(code: "failed", message: "no camera", details: nil))
    }
    Task { @MainActor in
      do {
        let image = try await camera.scanner.capturePhoto()
        Self.saving(image, result)
      } catch {
        result(FlutterError(code: "failed", message: "\(error)", details: nil))
      }
    }
  }

  // MARK: Photos

  private func pick(camera: Bool, _ result: @escaping FlutterResult) {
    guard pending == nil, let top = Self.topController() else {
      return result(FlutterError(code: "failed", message: "busy", details: nil))
    }
    if camera {
      guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
        return result(FlutterError(code: "unavailable", message: nil, details: nil))
      }
      let status = AVCaptureDevice.authorizationStatus(for: .video)
      if status == .denied || status == .restricted {
        return result(FlutterError(code: "denied", message: nil, details: nil))
      }
      pending = result
      let picker = UIImagePickerController()
      picker.sourceType = .camera
      picker.delegate = self
      top.present(picker, animated: true)
    } else {
      pending = result
      var config = PHPickerConfiguration()
      config.filter = .images
      config.selectionLimit = 1
      let picker = PHPickerViewController(configuration: config)
      picker.delegate = self
      top.present(picker, animated: true)
    }
  }

  private func finish(_ image: UIImage?) {
    guard let result = pending else { return }
    pending = nil
    guard let image else { return result(nil) }
    Self.saving(image, result)
  }

  /// Saves [image] off the main thread and answers [result] with it.
  private static func saving(_ image: UIImage, _ result: @escaping FlutterResult) {
    DispatchQueue.global(qos: .userInitiated).async {
      let saved = save(image)
      DispatchQueue.main.async {
        result(saved ?? FlutterError(code: "failed", message: "could not save the photo", details: nil))
      }
    }
  }

  /// Draws [image] upright at no more than 2400 px on its long side, as a
  /// JPEG in the temporary folder; scans older than an hour are removed.
  private static func save(_ image: UIImage) -> [String: Any]? {
    let pixels = CGSize(width: image.size.width * image.scale, height: image.size.height * image.scale)
    guard pixels.width > 0, pixels.height > 0 else { return nil }
    let factor = min(1, 2400 / max(pixels.width, pixels.height))
    let size = CGSize(width: (pixels.width * factor).rounded(), height: (pixels.height * factor).rounded())
    let format = UIGraphicsImageRendererFormat()
    format.scale = 1
    format.opaque = true
    let upright = UIGraphicsImageRenderer(size: size, format: format).image { _ in
      image.draw(in: CGRect(origin: .zero, size: size))
    }
    guard let data = upright.jpegData(compressionQuality: 0.85) else { return nil }
    let files = FileManager.default
    let folder = files.temporaryDirectory
    let old = Date().addingTimeInterval(-3600)
    for url in (try? files.contentsOfDirectory(at: folder, includingPropertiesForKeys: [.creationDateKey])) ?? []
    where url.lastPathComponent.hasPrefix("scan-") {
      let made = (try? url.resourceValues(forKeys: [.creationDateKey]))?.creationDate ?? .distantPast
      if made < old { try? files.removeItem(at: url) }
    }
    let url = folder.appendingPathComponent("scan-\(UUID().uuidString).jpg")
    do { try data.write(to: url) } catch { return nil }
    return ["path": url.path, "width": Double(size.width), "height": Double(size.height)]
  }

  // MARK: Text

  private func recognize(_ path: String, language: String, _ result: @escaping FlutterResult) {
    DispatchQueue.global(qos: .userInitiated).async {
      let out: Any
      do {
        out = try Self.lines(in: path, language: language)
      } catch {
        out = FlutterError(code: "failed", message: "\(error)", details: nil)
      }
      DispatchQueue.main.async { result(out) }
    }
  }

  /// The text lines of the photo at [path], read as [language] (a BCP 47
  /// tag such as `ko-KR`, the study language's).
  private static func lines(in path: String, language: String) throws -> [[String: Any]] {
    guard let image = UIImage(contentsOfFile: path)?.cgImage else {
      throw NSError(domain: "hifive.scan", code: 1, userInfo: [NSLocalizedDescriptionKey: "unreadable photo"])
    }
    let request = VNRecognizeTextRequest()
    request.recognitionLevel = .accurate
    request.recognitionLanguages = [language]
    request.usesLanguageCorrection = true
    try VNImageRequestHandler(cgImage: image, orientation: .up).perform([request])
    return (request.results ?? []).compactMap { line in
      guard let text = line.topCandidates(1).first else { return nil }
      let string = text.string
      var words: [[String: Any]] = []
      string.enumerateSubstrings(in: string.startIndex..., options: .byWords) { word, range, _, _ in
        guard let word, let box = try? text.boundingBox(for: range)?.boundingBox else { return }
        words.append(["text": word, "start": NSRange(range, in: string).location, "box": flip(box)])
      }
      return ["text": string, "box": flip(line.boundingBox), "words": words]
    }
  }

  /// Vision's box (from the bottom left) as `[x, y, width, height]` from the
  /// top left.
  private static func flip(_ r: CGRect) -> [Double] {
    [Double(r.minX), Double(1 - r.maxY), Double(r.width), Double(r.height)]
  }

  // MARK: Controllers

  static func rootController() -> UIViewController? {
    UIApplication.shared.connectedScenes
      .compactMap { ($0 as? UIWindowScene)?.windows.first { $0.isKeyWindow } }
      .first?.rootViewController
  }

  private static func topController() -> UIViewController? {
    var top = rootController()
    while let presented = top?.presentedViewController { top = presented }
    return top
  }
}

extension TextScan: PHPickerViewControllerDelegate {
  func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
    picker.dismiss(animated: true)
    guard let provider = results.first?.itemProvider, provider.canLoadObject(ofClass: UIImage.self) else {
      return finish(nil)
    }
    provider.loadObject(ofClass: UIImage.self) { [weak self] object, _ in
      DispatchQueue.main.async { self?.finish(object as? UIImage) }
    }
  }
}

extension TextScan: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
  func imagePickerController(
    _ picker: UIImagePickerController,
    didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]
  ) {
    picker.dismiss(animated: true)
    finish(info[.originalImage] as? UIImage)
  }

  func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
    picker.dismiss(animated: true)
    finish(nil)
  }
}

@available(iOS 16, *)
final class ScanCameraFactory: NSObject, FlutterPlatformViewFactory {
  func create(withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?) -> FlutterPlatformView {
    // Flutter makes platform views on the main thread.
    MainActor.assumeIsolated {
      let language = (args as? [String: Any])?["language"] as? String ?? "en"
      let view = ScanCameraView(frame: frame, language: language)
      TextScan.shared.camera = view
      return view
    }
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }
}

/// VisionKit's data scanner, highlighting text in the study language as the
/// camera moves.
@available(iOS 16, *)
final class ScanCameraView: NSObject, FlutterPlatformView, DataScannerViewControllerDelegate {
  let scanner: DataScannerViewController
  private let container: UIView

  /// [language] is the study language's code (`en`, `ko`).
  init(frame: CGRect, language: String) {
    scanner = DataScannerViewController(
      recognizedDataTypes: [.text(languages: [language])],
      qualityLevel: .balanced,
      recognizesMultipleItems: true,
      isHighFrameRateTrackingEnabled: false,
      isPinchToZoomEnabled: true,
      isGuidanceEnabled: false,
      isHighlightingEnabled: true
    )
    container = UIView(frame: frame)
    super.init()
    container.backgroundColor = .black
    scanner.delegate = self
    scanner.view.frame = container.bounds
    scanner.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    container.addSubview(scanner.view)
    // Scanning starts once the view is in the window.
    DispatchQueue.main.async { [weak self] in self?.resume() }
  }

  deinit {
    let scanner = scanner
    DispatchQueue.main.async {
      scanner.stopScanning()
      scanner.removeFromParent()
    }
  }

  func view() -> UIView { container }

  func resume() {
    if scanner.parent == nil, let root = TextScan.rootController() {
      root.addChild(scanner)
      scanner.didMove(toParent: root)
    }
    try? scanner.startScanning()
  }

  func pause() {
    scanner.stopScanning()
  }

  func dataScanner(_ dataScanner: DataScannerViewController, didTapOn item: RecognizedItem) {
    if case .text(let text) = item { TextScan.shared.liveTapped(text.transcript) }
  }
}
