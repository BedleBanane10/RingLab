# RingLab 0.3 — focused tracker

Sync uses today's data first, then unresolved dates in the ring's seven-day retention window. Closed days which were durably saved are skipped; incomplete closed days have a 24-hour automatic cooldown. Today's requests have a 30-minute automatic cooldown, even after reconnect or app restart. Sync now explicitly retries unresolved dates without another initialization sequence. Each day passes the existing persistence barrier before being marked complete. Separate step watchdogs and a 120-second step ceiling govern JRing, not a competing UI timer. Partial data is retained. Firmware truncation cannot be repaired in software if the missing bytes are never sent.

Today and Vitals show steps, sleep, HR, SpO2. Remove AI chat, nutrition and Strava from normal navigation and stop their automatic background services. Remove redundant greeting, derived insight card, demo actions and inert JRing sensor switches. Ring settings show one simple sync status; diagnostics and gesture tests remain under disclosure sections. Apple Health, profile, goals, activity/workouts, backup, diagnostics and source attribution remain. Old models and implementation files are retained deliberately for migration and tests. No automatic erase, firmware modification or fabricated measurement.

Real-device validation pending; LiveContainer/iOS background limits remain.
