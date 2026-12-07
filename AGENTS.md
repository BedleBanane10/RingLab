# RingLab development instructions

RingLab is a modified fork of [PulseLoop](https://github.com/saksham2001/PulseLoopiOS) by saksham2001 and contributors, licensed CC BY 4.0. Preserve upstream notices and document changes. Keep upstream history and avoid destructive merges.

## Product goals
- Primary target: iPhone and Anko V114, shipped with JRing. The latest diagnostics reported firmware 00010056V114 (earlier report: 00010062V114); do not assume other Anko units use the same protocol.
- Use the existing JRing / 56ff driver and SwiftUI/SwiftData architecture. Do not rewrite working features unnecessarily.
- Free sideloading is a first-class target. The lightweight unsigned IPA is generated and automatically published by .github/workflows/ringlab-preview.yml. Keep the stable release asset name RingLab.ipa; the latest download is https://github.com/BedleBanane10/RingLab/releases/latest/download/RingLab.ipa. Preserve extension source and build targets. No paid account or signing secrets required for CI.
- Preserve a stable lightweight bundle identifier and local data across upgrades. Test SideStore and LiveContainer separately. Apple Health, extensions, background execution and App Groups are entitlement/runtime-dependent, not guaranteed.

## Milestones
1. Baseline: build unsigned IPA, install, pair, confirm service/firmware and battery; sync existing HR, SpO2, steps and sleep. Test reconnect and foreground/background behavior. Record real-device results separately from simulator results.
2. Sleep: capture a night crossing local midnight; compare raw timestamp/date boundaries, clock sync and UI grouping. Add fixture tests for midnight, DST and time-zone changes before any correction. Never invent missing stages or reconstruct unsupported REM.
3. Hardware capabilities: compare safe documented requests with real responses, verify valid ranges, treat absent/zero/invalid data as unavailable. Only enable additional capabilities with evidence. Treat cuffless BP and other unvalidated estimates as non-medical, not reliable clinical measures.
4. Gestures: first discover standard HID or existing documented gesture events, then support in-app mappings; system-wide behavior and Shortcuts require supported iOS APIs. Do not claim global gesture interception.
5. Refine workout modes, scores, export, battery trends, local coaching and accessibility.

## Diagnostics and safety
- Existing Settings > Privacy & Data > Diagnostics offers Bluetooth capture and JSON export. Raw packet capture must remain opt-in, bounded and erasable. Reports may contain health readings and identifiers; review/redact before sharing. Never commit reports, real health data, tokens, API keys, BLE identifiers or pairing material to this public repository. Synthetic fixtures only.
- No blind command fuzzing, firmware flashing, factory reset, erase, or undocumented state-changing writes. Use known read-only commands or explicitly approved, reversible settings. Stop if device behavior is unexpected.
- Preserve local-first operation; external AI providers require informed opt-in. No automatic upload of health data.
- Run CI tests and SwiftLint; report failures rather than claiming success. A successful build is not a successful installation or hardware validation.
- Update test fixtures and documentation with each behavior change. Keep unsupported features clearly marked.
