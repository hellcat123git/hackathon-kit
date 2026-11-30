---
name: pitch
description: Fill the 3-minute pitch script, prepare answers to the 5 standard judge questions, and time it at ~150 words per minute.
disable-model-invocation: true
---
1. Delegate to the `writer` subagent: fill templates/PITCH_SCRIPT.md into docs/submission/PITCH.md from CLAUDE.md (one-sentence idea), docs/DEMO.md (happy path, wow moment) and status files. Keep the template's time blocks; the wow moment lands in the first 30 s of the live demo. Also a 2-minute expo variant.
2. Add answers (≤3 sentences each) to the DEMO.md Q&A questions: Who is the user? What did you build during the event? What's real vs mocked? What breaks first? What's next? Answer "real vs mocked" honestly.
3. Time each block: words ÷ 150 = minutes. Flag blocks over their slot and suggest cuts. Total must be ≤3:00 (≤2:00 for the variant).

Output (≤10 lines): per-block time vs slot, total, and the 3 lines most worth rehearsing.
