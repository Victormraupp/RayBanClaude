import Foundation

/// Sentences the app itself reads aloud or sends (everything else comes from Claude).
/// They follow the chosen speech language – an English sentence read by a Portuguese voice is hard to understand.
enum SpokenText {
    private static func isPortuguese(_ languageCode: String) -> Bool { languageCode.hasPrefix("pt") }

    /// Question for the capture button – `VisionIntent` must recognize from it that a photo is needed
    static func photoQuestion(_ languageCode: String) -> String {
        isPortuguese(languageCode) ? "O que você está vendo?" : "What do you see?"
    }

    static func timerFinished(label: String, isAlarm: Bool, _ languageCode: String) -> String {
        if isPortuguese(languageCode) {
            return isAlarm ? "Alarme: \(label)." : "O timer \(label) terminou."
        }
        return isAlarm ? "Alarm: \(label)." : "Your timer \(label) has finished."
    }

    /// Tool name and description come from Claude Code and stay unchanged
    static func permissionQuestion(tool: String, description: String, _ languageCode: String) -> String {
        isPortuguese(languageCode)
            ? "O Claude quer executar \(tool). \(description). Você permite?"
            : "Claude wants to run \(tool). \(description). Allow?"
    }
}
