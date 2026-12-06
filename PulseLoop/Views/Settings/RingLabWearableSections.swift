import SwiftUI
import SwiftData

struct RingLabGestureSection: View {
    @Environment(RingBLEClient.self) private var ble

    var body: some View {
        SettingsGroup(header: "RingLab gesture lab",
                      footer: "Shake test counts camera-trigger events; it does not take photos yet. "
                        + "Air-control modes are experimental and may require system Bluetooth pairing. "
                        + "Reset after testing. Health recording during these modes is not verified.") {
            FormValueRow(title: "Requested mode") {
                Text(ble.ringLabGestureMode.title).foregroundStyle(PulseColors.textMuted)
            }
            FormValueRow(title: "Detected shakes") {
                Text("\(ble.ringLabShakeCount)").monospacedDigit()
            }
            ForEach(RingLabGestureMode.allCases, id: \.rawValue) { mode in
                Button(mode.title) { ble.setRingLabGestureMode(mode) }
                    .font(.callout)
                    .padding(.horizontal, 16)
                    .frame(minHeight: 44)
            }
            Button("Clear counter") { ble.resetRingLabShakeCount() }
                .font(.callout)
                .padding(.horizontal, 16)
                .frame(minHeight: 44)
        }
    }
}

struct RingLabCoverageSection: View {
    @Environment(\.modelContext) private var context
    @State private var dataChange = PulseDataChange.shared
    let device: Device?
    @State private var gapCount = 0
    @State private var largestGap: TimeInterval = 0
    @State private var sampleCount = 0
    @State private var lastSample: Date?
    @State private var cadence = 5
    @State private var enabled = true

    var body: some View {
        SettingsGroup(header: "RingLab recording coverage",
                      footer: "Stored ring-history heart-rate samples in the last 24 hours. "
                        + "Gaps between samples over twice the current interval are flagged; "
                        + "off-wrist periods and past settings may explain them. No missing values are invented.") {
            FormValueRow(title: "Configured interval") {
                Text(enabled ? "\(cadence) min" : "Off")
            }
            FormValueRow(title: "History samples") { Text("\(sampleCount)") }
            FormValueRow(title: "Last history sample") {
                if let lastSample { Text(lastSample, style: .relative) } else { Text("None") }
            }
            FormValueRow(title: "Potential gaps") { Text(enabled ? "\(gapCount)" : "Not assessed") }
            FormValueRow(title: "Longest sample spacing") {
                Text(sampleCount >= 2 ? "\(Int(largestGap / 60)) min" : "—")
            }
        }
        .onAppear(perform: reload)
        .onChange(of: dataChange.token) { _, _ in reload() }
    }

    private func reload() {
        guard let device else { return }
        let config = MeasurementConfigRepository.configOrDefault(deviceId: device.id, context: context)
        cadence = max(1, config.hrIntervalMinutes)
        enabled = config.hrEnabled
        let end = Date()
        let rows = MetricsRepository.measurements(kind: .heartRate,
            start: end.addingTimeInterval(-86_400), end: end, limit: 5_000, context: context)
        let dates = rows.filter { $0.sourceRaw == MeasurementSource.history.rawValue && $0.value > 0 }
            .map(\.timestamp)
        let summary = RingLabCoverage.summary(dates: dates, cadenceMinutes: cadence)
        sampleCount = summary.count
        lastSample = summary.last
        gapCount = summary.gaps
        largestGap = summary.longest
    }
}
