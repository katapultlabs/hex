import Foundation

/// Labs › Type shortcut dictations, in the shared App Group with Hex's other switches. Off by
/// default. A dictation started by the Dictate with Hex shortcut (a hardware keyboard's key
/// combination on an iPad, the Action Button, Back Tap, Siri) or Control Center only copies its
/// text. While this is on and Hex's keyboard is on screen (`KeyboardPresence`), it runs as that
/// keyboard's own job instead: the keyboard shows it and types the text into the field. The
/// text is still copied, for a keyboard that went away before it was ready.
///
/// iPadOS sends a hardware keyboard's presses to the app in front, never to a keyboard
/// extension, so a shortcut is the only way one can start Hex from another app.
nonisolated struct ShortcutTypingSettings {
    static let enabledKey = "experiments.shortcutTyping"
    static let launchArgument = "--experiment-shortcut-typing"

    private let defaults: UserDefaults?

    init(defaults: UserDefaults? = KeyboardBridge.sharedDefaults) {
        self.defaults = defaults
    }

    var isEnabled: Bool {
        get { defaults?.bool(forKey: Self.enabledKey) ?? false }
        nonmutating set { defaults?.set(newValue, forKey: Self.enabledKey) }
    }

    /// Simulator scenes pass `--experiment-shortcut-typing` to turn the experiment on.
    func applyLaunchArguments(_ arguments: [String] = ProcessInfo.processInfo.arguments) {
        if arguments.contains(Self.launchArgument) {
            isEnabled = true
        }
    }
}
