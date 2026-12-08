import SwiftUI
import SwiftData

/// RingLab essentials. Keep the original settings implementations for backup
/// compatibility, but don't expose unrelated services or speculative metrics.
struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(RingBLEClient.self) private var ble
    @AppStorage("developerUnlocked") private var developerUnlocked = false
    @Binding var path: NavigationPath

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                DeviceHeroCard(path: $path)
                SettingsSection(title: "Ring", rows: ringRows)
                SettingsSection(title: "Health", rows: healthRows)
                SettingsSection(title: "Data", rows: dataRows)
            }
            .padding()
            .pulseGlassContainer(spacing: 20)
        }
        .background(PulseColors.background)
        .pulseScrollEdges(.top)
        .navigationTitle("Settings")
    }

    private var ringRows: [SettingsRowItem] {
        var rows = [SettingsRowItem(icon: "circle.hexagongrid.circle", tint: PulseColors.accent,
                                    title: "Ring & Sync") { path.append(AppRoute.settingsWearable) }]
        if MetricsService.activeCapabilities(context: modelContext, ble: ble).contains(.measurementInterval) {
            rows.append(SettingsRowItem(icon: "timer", tint: PulseColors.spo2, title: "Measurement interval") {
                path.append(AppRoute.settingsMeasurement)
            })
        }
        return rows
    }

    private var healthRows: [SettingsRowItem] {
        [
            SettingsRowItem(icon: "person.crop.circle", tint: PulseColors.accent, title: "Profile") {
                path.append(AppRoute.settingsProfile)
            },
            SettingsRowItem(icon: "target", tint: PulseColors.success, title: "Goals") {
                path.append(AppRoute.settingsGoals)
            },
            SettingsRowItem(icon: "heart.fill", tint: PulseColors.heartRate, title: "Apple Health") {
                path.append(AppRoute.settingsHealth)
            }
        ]
    }

    private var dataRows: [SettingsRowItem] {
        var rows = [
            SettingsRowItem(icon: "lock.shield", tint: PulseColors.success, title: "Backup & Diagnostics") {
                path.append(AppRoute.settingsPrivacyData)
            },
            SettingsRowItem(icon: "info.circle", tint: PulseColors.textMuted, title: "About RingLab") {
                path.append(AppRoute.settingsAbout)
            }
        ]
        if developerUnlocked {
            rows.append(SettingsRowItem(icon: "ladybug", tint: PulseColors.textMuted, title: "Developer") {
                path.append(AppRoute.debug)
            })
        }
        return rows
    }
}
