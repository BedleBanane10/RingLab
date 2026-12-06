# RingLab 0.2 preview

Modified from PulseLoop (CC BY 4.0); upstream attribution and license retained.

- JRing periodic history polling now issues the existing non-destructive history queries.
- Partial history transfers do not advertise a completed full sync. Post-workout history is separate.
- Wearable settings show full-sync freshness, error details, and 24-hour HR history coverage.
- Opt-in diagnostics include up to 2,200 retained packets, 2,000 log entries, time zone and configured cadence. Raw frames may contain personal readings; review before sharing, never commit reports.
- Gesture lab: camera trigger counter and two experimental HID settings, with explicit reset.
- Camera protocol: https://jw-tech.fr/en/blog/smart-ring-reverse-engineering
- HID evidence: https://github.com/saksham2001/Smart-Ring-Protocol/blob/main/Protocol.md (unconfirmed mode meaning).
- No automatic camera capture, global gesture interception, or guaranteed background execution. Device test needed.
- If HID interferes with normal tracking, return to the gesture lab and reset; if necessary use original app to disable air control.
- No change to sleep timestamp parsing, no invented measurements, no firmware modification.
