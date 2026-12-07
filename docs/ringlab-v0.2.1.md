# RingLab 0.2.1 – history reliability

- Count segment headers and completed blocks rather than comparing only the final one-byte wire index against a two-byte segment total.
- Accept sequential wrapped indices if all declared segments arrive. Mark missing segments, missing blocks, refusals and timed-out transfers as incomplete.
- Log expected and completed segment counts on history timeouts and incomplete endings.
- JRing automatic retry interval is at least 30 minutes after a partial pass. Manual sync still works.
- Synthetic tests: 3 segments with a gap, 260 sequential segments with wrap, a truncated 288-segment response. No personal readings or device identifiers are stored.
- Hardware observation: a 288-segment header followed by 32 segments may indicate truncation at the low byte. Cause remains unverified; no attempt to fabricate missing measurements or change firmware.
- Gesture camera trigger received on hardware; HID command replies do not prove actual OS scroll behavior.
