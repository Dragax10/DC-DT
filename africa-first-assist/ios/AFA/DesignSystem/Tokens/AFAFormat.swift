import Foundation

/// Formats de date, d'heure, de montant et de téléphone.
/// Chiffres occidentaux en français et en arabe ; calendrier grégorien (rtl-conventions R1, R5, R6).
enum AFAFormat {
    private static func formatter(_ pattern: String, _ locale: Locale) -> DateFormatter {
        let f = DateFormatter()
        f.calendar = DemoClock.calendar
        f.timeZone = DemoClock.timeZone
        f.locale = Locale(identifier: locale.identifier + "@numbers=latn")
        f.setLocalizedDateFormatFromTemplate(pattern)
        return f
    }

    /// 28/02/2027
    static func shortDate(_ date: Date, locale: Locale) -> String {
        let f = DateFormatter()
        f.calendar = DemoClock.calendar
        f.timeZone = DemoClock.timeZone
        f.locale = Locale(identifier: "fr_MA")
        f.dateFormat = "dd/MM/yyyy"
        return f.string(from: date)
    }

    /// 28 février 2027 · 28 فبراير 2027
    static func longDate(_ date: Date, locale: Locale) -> String {
        formatter("dMMMMyyyy", locale).string(from: date)
    }

    /// 9 déc.
    static func dayMonth(_ date: Date, locale: Locale) -> String {
        formatter("dMMM", locale).string(from: date)
    }

    /// 23:15 (24 h)
    static func time(_ date: Date) -> String {
        let f = DateFormatter()
        f.calendar = DemoClock.calendar
        f.timeZone = DemoClock.timeZone
        f.locale = Locale(identifier: "fr_MA")
        f.dateFormat = "HH:mm"
        return f.string(from: date)
    }

    /// 3 450,00 MAD : espace pour les milliers, virgule pour les décimales, code ISO dans les deux langues.
    static func amountMAD(_ amount: Int) -> String {
        let f = NumberFormatter()
        f.locale = Locale(identifier: "fr_MA")
        f.numberStyle = .decimal
        f.minimumFractionDigits = 2
        f.maximumFractionDigits = 2
        f.groupingSeparator = "\u{202F}"
        f.decimalSeparator = ","
        let n = f.string(from: NSNumber(value: amount)) ?? "\(amount)"
        return "\(n) MAD"
    }

    /// Isole une suite de chiffres (n° de contrat, téléphone, référence) en gauche à droite dans un texte arabe.
    static func isolated(_ s: String) -> String { "\u{2066}\(s)\u{2069}" }
}
