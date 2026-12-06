import Foundation

enum RingLabCoverage {
    struct Summary {
        let count: Int
        let last: Date?
        let gaps: Int
        let longest: TimeInterval
    }

    static func summary(dates: [Date], cadenceMinutes: Int) -> Summary {
        let sorted = Set(dates).sorted()
        let intervals = zip(sorted.dropFirst(), sorted).map { $0.0.timeIntervalSince($0.1) }
        let threshold = Double(max(1, cadenceMinutes)) * 120
        return Summary(count: sorted.count, last: sorted.last,
                       gaps: intervals.filter { $0 > threshold }.count,
                       longest: intervals.max() ?? 0)
    }
}
