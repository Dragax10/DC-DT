import Foundation

/// Horloge de démonstration : toutes les données fictives sont datées par rapport à elle,
/// pour que les tests utilisateurs voient toujours la même chose (arrivée vers 23:15, etc.).
enum DemoClock {
    static let timeZone = TimeZone(identifier: "Africa/Casablanca") ?? .current

    static let calendar: Calendar = {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = timeZone
        return c
    }()

    /// Mercredi 9 décembre 2026, 22:47, heure du Maroc.
    static var now: Date = date(2026, 12, 9, 22, 47)

    static func date(_ year: Int, _ month: Int, _ day: Int, _ hour: Int = 0, _ minute: Int = 0) -> Date {
        let parts = DateComponents(year: year, month: month, day: day, hour: hour, minute: minute)
        return calendar.date(from: parts) ?? Date()
    }

    static func days(from start: Date, to end: Date) -> Int {
        let a = calendar.startOfDay(for: start)
        let b = calendar.startOfDay(for: end)
        return calendar.dateComponents([.day], from: a, to: b).day ?? 0
    }
}
