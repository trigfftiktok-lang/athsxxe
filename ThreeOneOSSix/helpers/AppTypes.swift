import Foundation

/// Supported ATH EXTERNAL launch languages.
enum AppLanguage: String, CaseIterable, Identifiable {
    static let storageKey = "appLanguage"

    case english = "en"
    case vietnamese = "vi"
    case simplifiedChinese = "zh-Hans"
    case korean = "ko"
    case bangla = "bn"
    case hindi = "hi"

    var id: String { rawValue }
}

/// Supported ATH EXTERNAL Free Fire release modes.
enum FFMode: String, CaseIterable {
    case normal = "FF Normal"
    case max = "FF Max"
    case india = "FF India"

    var icon: String {
        switch self {
        case .normal: return "bolt.horizontal.circle"
        case .max: return "bolt.horizontal.circle.fill"
        case .india: return "globe.asia.australia.fill"
        }
    }
}
