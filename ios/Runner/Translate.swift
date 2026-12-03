import Flutter
import SwiftUI
import Translation
import UIKit

/// Translates a sentence on the phone with Apple's Translation framework,
/// over the `hifive/translate` channel (docs/dictionary-plan.md, "Scan"):
///
/// - `translate` (`text`, `from`, `to`, language codes such as `en`, `vi`):
///   the translation, or nil when the phone can't: before iOS 18, a pair
///   Apple doesn't translate, a download the learner declined, or any
///   other failure. The app then asks the Worker's AI.
///
/// A `TranslationSession` comes only from SwiftUI's `translationTask`, so
/// each request hosts a tiny invisible SwiftUI view on the top view
/// controller for as long as it runs. When the languages aren't on the
/// phone yet, iOS asks the learner to download them first. The framework
/// is weak-linked (`-weak_framework Translation`), as the app runs on iOS
/// versions without it.
final class TranslateChannel: NSObject {
  static let shared = TranslateChannel()

  func attach(_ registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "hifive/translate", binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { call, result in
      guard call.method == "translate",
            let args = call.arguments as? [String: Any],
            let text = args["text"] as? String,
            let from = args["from"] as? String,
            let to = args["to"] as? String
      else { return result(FlutterMethodNotImplemented) }
      guard #available(iOS 18.0, *) else { return result(nil) }
      Task { @MainActor in
        result(await Self.translate(text, from: from, to: to))
      }
    }
  }

  @available(iOS 18.0, *)
  @MainActor
  private static func translate(_ text: String, from: String, to: String) async -> String? {
    let source = Locale.Language(identifier: from)
    let target = Locale.Language(identifier: to)
    let status = await LanguageAvailability().status(from: source, to: target)
    if status == .unsupported { return nil }
    guard let host = topController() else { return nil }
    return await withCheckedContinuation { continuation in
      let run = TranslateRun()
      let view = TranslateHost(
        configuration: TranslationSession.Configuration(source: source, target: target),
        text: text
      ) { out in
        guard !run.finished else { return }
        run.finished = true
        if let controller = run.controller {
          controller.willMove(toParent: nil)
          controller.view.removeFromSuperview()
          controller.removeFromParent()
        }
        run.controller = nil
        continuation.resume(returning: out)
      }
      let controller = UIHostingController(rootView: view)
      run.controller = controller
      controller.view.frame = CGRect(x: 0, y: 0, width: 1, height: 1)
      controller.view.backgroundColor = .clear
      controller.view.isUserInteractionEnabled = false
      host.addChild(controller)
      host.view.addSubview(controller.view)
      controller.didMove(toParent: host)
    }
  }

  @MainActor
  private static func topController() -> UIViewController? {
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    let window = scenes.flatMap(\.windows).first(where: \.isKeyWindow) ?? scenes.first?.windows.first
    var top = window?.rootViewController
    while let presented = top?.presentedViewController { top = presented }
    return top
  }
}

/// One request's hosting view, kept until it answers.
@MainActor
private final class TranslateRun {
  var finished = false
  var controller: UIViewController?
}

@available(iOS 18.0, *)
private struct TranslateHost: View {
  let configuration: TranslationSession.Configuration
  let text: String
  let done: @MainActor (String?) -> Void

  var body: some View {
    Color.clear
      .frame(width: 1, height: 1)
      .translationTask(configuration) { session in
        do {
          let response = try await session.translate(text)
          let out = response.targetText
          await MainActor.run { done(out) }
        } catch {
          await MainActor.run { done(nil) }
        }
      }
  }
}
