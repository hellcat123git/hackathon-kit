# Demo and Pitch Tactics Used by Hackathon Winners

Source quality note: the most authoritative sources are organizer docs (MLH Organizer Guide, Devpost's own blog, AngelHack, Colosseum, RevenueCat/Shipaton). Several "playbook" sites (e.g., blogs.reskilll.com) look partly promotional, so treat their exact numbers as opinion. Older sources (YC 2016, Deepgram 2022, DEV.to 2021) are flagged inline. The JetBrains 2026 judging-table post returned HTTP 403, so only its search-snippet claim is used.

## 1. Pitch structure and exact timing for 2-5 minute pitches

### Takeaway
Most organizers give 2-3 minutes, and the demo should take 50-65% of that time. Open with one sentence saying what the product is and who it is for, show the product within about 30 seconds, and end with impact and next steps instead of a long tech tour.

### Cited Findings
- MLH organizer guide: judging slot = 4 min per project = **2 min presentation+demo, 1 min judge Q&A/scoring, 1 min judge travel**. Closing-ceremony finalists get ~7 min = **3-5 min presentation + ~2 min setup**. MLH recommends science-fair (expo table) judging, with each project seen by at least 3 judges and stack-ranked top-3 (3/2/1 points). Judges are told to prioritize learning and creative problem-solving over commercial potential — [MLH Guide: Judging Plan](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)
- Devpost (3-min video template): **~15 s problem, ~2 min app, ~30 s how it was built and what's next**. "If you're over, cut setup before cutting the demo" — [Devpost: 6 tips for making a hackathon demo video](https://info.devpost.com/blog/6-tips-for-making-a-hackathon-demo-video) (undated; author is Devpost's Developer Marketing Manager)
- 3-min live pitch template: **0:00-0:20 hook (problem in one sentence plus one statistic); 0:20-0:40 solution (what you built, no "how" yet); 0:40-2:30 live demo (open app, core action, result); 2:30-2:50 tech + impact (stack, who benefits, time/money saved); 2:50-3:00 close (thank, team + product name, stop talking)** — [Reskilll blog, 2026](https://blogs.reskilll.com/hackathon-demo-presentation-tips-pitch-3-minutes-win-2026/) (possibly promotional)
- Alternative 3-min split: 30 s problem/solution, 90 s demo, 30 s tech stack, 30 s next steps — Reskilll, per search summary of [Reskilll 2026 playbook](https://blogs.reskilll.com/how-to-win-hackathon-2026-complete-playbook/)
- A judge's notes from three 2026 events: put what the product is and who it serves in the **first sentence**. Teams that opened with market size or a personal story "lost ground." Aim for a one-line identity a judge can repeat to another judge. The opening **30 seconds is "where the score is largely set,"** so rehearse it out loud. Judges compare you to the ~6 demos they just saw, not to an ideal — [Kurbaitaev, "What Judges Actually Score," DEV.to, 2026](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
- "Pyramid" framework: one-sentence elevator pitch framed as "only, better, or best," then the emotional hook, then core strengths, then extra features only if time allows. Demo only features that support the hook — [Music Hackspace, June 2026](https://musichackspace.org/blog/hackathon-presentation-tips)
- "No product visible in the first demo minute" is a serious problem, and opening with architecture diagrams loses the room. A strong project with a confusing demo loses to a simpler one the judges understand — search summary of [JetBrains AI blog, June 2026](https://blog.jetbrains.com/ai/2026/06/how-to-win-a-hackathon-notes-from-the-judging-table/) (full page 403'd and not verified)
- Story Circle 8 beats (Setup, Need, Go, Search, Find, Take, Return, Change). Hook and proof land in the **first 60-90 s**. Narrate what the user achieves, not what the UI looks like — [RevenueCat Shipaton Part 4, Sep 2025](https://www.revenuecat.com/blog/engineering/how-to-win-shipaton-part-4-pitching-your-app)
- Don't put challenges or problems in the pitch; judges will ask about them — search summary of [How To Win Hackathons, Push to Prod](https://getpushtoprod.substack.com/p/how-to-win-hackathons)
- Older, YC (2016): "demos seldom work in modern demo day presentations"; the hard part is explaining rapidly and clearly what the product does — [YC: Guide to Demo Day Pitches, Geoff Ralston, 2016](https://www.ycombinator.com/blog/guide-to-demo-day-pitches/). This is investor-pitch advice and conflicts with hackathon guidance, where the working demo dominates (MLH, Kurbaitaev).

### Inferences
- Default 3-min script: 0:00-0:20 who and what plus the pain; 0:20-2:15 demo with narration of hidden work; 2:15-2:45 how it works and impact numbers; 2:45-3:00 one-line close. For a 2-min MLH expo slot, keep the same proportions: ~15 s framing, ~85 s demo, ~20 s impact.
- For a 5-min finals slot, add ~60 s of "how it works" (architecture, model choice and evals) and ~30 s of vision or next steps. Don't make the demo longer.
- An "ask" is rarely expected at student or MLH events (judges are told to discount commercial potential). Include it only at startup-style or sponsor hackathons such as Colosseum.

### Gaps
- No primary winner write-up from 2023-2026 with a measured timing breakdown was found. The timings above come from organizer or judge advice.

## 2. Live demo risk management

### Takeaway
Winners treat a recorded backup video and local fixtures as required. Venue Wi-Fi fails "at most events." Script one rehearsed happy path with realistic seeded data, and switch to the recording calmly if the live run breaks.

### Cited Findings
- Record a **clean run the night before and save it locally**. Use **local fixtures instead of live network calls**, since venue Wi-Fi and APIs can fail — [AngelHack, "10 Hackathon Demo Tips," updated Aug 2026](https://angelhack.com/blog/10-tips-to-help-you-rock-your-next-hackathon-demo/)
- Record a **60-second screen capture** of the working flow as a fallback. Wi-Fi failed at most events the author judged. A single screenshot of the running product is the last-resort backup. Slide decks were not persuasive — [Kurbaitaev, DEV.to, 2026](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
- Cut scope until one complete path runs. If 2 of 6 components work, demo those 2 and describe the rest in one sentence. Have one end-to-end path running by the event's halfway mark — [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
- Conference demo runsheet for LLM demos:
  - **Cache LLM responses** (e.g., `promptfoo eval --cache` keys on prompt, model and params, so rehearsals and the live run replay identically).
  - Use a **local model (Ollama) as an offline fallback**, accepting lower quality for determinism.
  - Keep a 60-s recording on a **hidden virtual desktop** and switch silently if the run hangs or the API rate-limits on conference Wi-Fi.
  - Bring a **spare API key** and do a **full rehearsal on a clean machine**.
  - Plan which section to cut if time runs short.
  - Source: [Atlas live-regression demo design, 2026](https://laoujin.github.io/Atlas/research/2026-06-09-evals-vibes-don-t-scale-a-complete-technical-session-blueprint/live-regression-demo-design/)
- Fallback ladder pattern: bigger model, then smaller model, then cached response, then non-AI path, then a "temporarily unavailable" message — [Modern AI Engineer Guide: Fallbacks](https://tonyx1998.github.io/modern-ai-engineer-guide/docs/patterns/pattern-fallbacks)
- A cached answer shown as if it were live is "worse than no answer"; always mark it as stale — summary of an LLM production guide ([Modern AI Engineer Guide: Fallbacks](https://tonyx1998.github.io/modern-ai-engineer-guide/docs/patterns/pattern-fallbacks)). For a demo, this means being honest when replaying.
- Use realistic test data and demo on the real device (phone for mobile). Have one person drive while another narrates. Don't show the editor or terminal or half-built features. If it crashes, stay calm, switch to the backup video, walk through screenshots, and resume live if it recovers — [Reskilll 2026](https://blogs.reskilll.com/hackathon-demo-presentation-tips-pitch-3-minutes-win-2026/)
- Test audio and video on the main stage before presentations begin — [Music Hackspace 2026](https://musichackspace.org/blog/hackathon-presentation-tips)
- Use a demo account with realistic data, close notifications and extra tabs, and enlarge the font. Replace placeholder text and stock photos with realistic content. If login is needed, provide test credentials or a demo mode — [Devpost blog](https://info.devpost.com/blog/6-tips-for-making-a-hackathon-demo-video)
- Show only the scenarios that work and leave out failing ones — search summary of [Salesforce, 2014 (old)](https://developer.salesforce.com/blogs/2014/07/deliver-winning-pitch-hackathons)

### Inferences
Pre-demo checklist synthesized from the sources above:
- Seeded DB snapshot plus a reset script.
- Demo account already logged in.
- LLM and API responses cached or fixture-backed, with a toggle.
- Warm up endpoints and models (fire one request at T-5 min) to avoid cold starts.
- Phone hotspot as backup network.
- Backup MP4 stored locally, not streamed.
- Screenshots in a folder.
- Do-not-disturb on, 150% zoom, browser profile with no extensions or bookmarks.
- Laptop charged, with the right display adapter.
- Being honest about what is mocked matters because judges ask "what is real versus mocked" (AngelHack tip 9).

### Gaps
- No source quantified how often live demos fail, or how judges score a recorded fallback compared with a working live demo.
- "Pre-warmed APIs/LLM calls" was not explicitly covered by a hackathon source. It is inferred from the general caching and cold-start guidance.

## 3. Storytelling: persona, wow moment, numbers

### Takeaway
Open with a recognizable frustration or concrete user, and anchor first ("X for Y"). Build the demo around one memorable "wow" moment that shows the product working, and quantify the impact (time or money saved, before and after).

### Cited Findings
- Open with a frustration the audience recognizes, then build the demo around the moment the product resolves it. Create **one memorable moment**, such as an audio effect, an absurd test input, or a side-by-side with the old process, and it must show the product working — [AngelHack 2026](https://angelhack.com/blog/10-tips-to-help-you-rock-your-next-hackathon-demo/)
- Spend the first **15-20 s** on setup and the user's frustration (one or two recognizable moments). Show metrics such as retention or time saved as a quick before-and-after. Emphasize outcomes over features — [RevenueCat, Sep 2025](https://www.revenuecat.com/blog/engineering/how-to-win-shipaton-part-4-pitching-your-app)
- Conflicting evidence on opening with a personal story: Kurbaitaev saw teams that opened with a personal story or market size lose ground and recommends the anchor first, then context — [DEV.to 2026](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l). AngelHack and RevenueCat recommend opening with a frustration.
- State the problem and audience within the first 30 s. The app should be on screen **within 10 s** (the "scrub test") — [Devpost blog](https://info.devpost.com/blog/6-tips-for-making-a-hackathon-demo-video)
- Hook = problem in one sentence plus one statistic. The impact section says who benefits and how much time or money it saves — [Reskilll 2026](https://blogs.reskilll.com/hackathon-demo-presentation-tips-pitch-3-minutes-win-2026/)
- Be ready to name a concrete user, not a broad group — [Kurbaitaev](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
- Strong openings based on topic, usefulness or playfulness, and storytelling that speaks to the reader's needs, made projects memorable — [Deepgram hackathon recap, 2022 (older)](https://dev.to/deepgram/a-deepgram-hackathon-recap-what-makes-a-good-submission-4504)

### Inferences
- These positions can be reconciled: a one-sentence persona-frustration framed as an anchor works for both camps, for example "Maria, a night-shift nurse, spends 40 minutes per shift on handoff notes. We built X, which does it in 30 seconds. Watch." Avoid a long backstory or market-size opener.

### Gaps
- No controlled data exists on the effect of persona openers on scores, only practitioner opinion.

## 4. Demo video best practices (Devpost and online submissions)

### Takeaway
Keep it within the limit (usually 2-3 min, and MLH asks for 2). Put the app on screen within 10 s, show it working with realistic data, narrate clearly, and upload early as public or unlisted. A clear narrative beats fancy editing.

### Cited Findings
- **Length**:
  - MLH asks for a **2-min video** that is "a demo of the hack, not a presentation" — [MLH Guide](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)
  - Many Devpost hackathons ask for ~3 min — [Devpost blog](https://info.devpost.com/blog/6-tips-for-making-a-hackathon-demo-video)
  - Shipaton: 3 min or less, which judges must watch, showing the app on the target device — [RevenueCat](https://www.revenuecat.com/blog/engineering/how-to-win-shipaton-part-4-pitching-your-app)
  - Colosseum: pitch video at most 3 min plus a separate **2-3 min technical demo** (the "how," not the "why"). "A clear and well-structured narrative is more valuable than professional video editing" — [Colosseum, May 2025](https://blog.colosseum.com/perfecting-your-hackathon-submission/)
- **Tools (Devpost)**:
  - Built-in recorders: Cmd+Shift+5 on Mac, Snipping Tool or Xbox Game Bar on Windows, a phone recorder for mobile.
  - A solo Zoom meeting with screen share.
  - OBS Studio (free).
  - Editing in Premiere Pro or Kdenlive (free).
  - Canva or Google Slides for title cards.
  - Source: [Devpost blog](https://info.devpost.com/blog/6-tips-for-making-a-hackathon-demo-video)
- **Screen Studio** (macOS only) gives auto-zoom, a smooth cursor, captions and export presets. **Loom** suits quick async recordings and offers trimming, captions, AI titles and chapters — [Screen Studio: Loom vs Screen Studio](https://screen.studio/create/loom-vs-screen-studio) (vendor page). Tight Studio claims word-by-word captions — [Product Hunt](https://www.producthunt.com/products/tight-studio-2) (vendor claim).
- **Editing rules**:
  - Guide the eye with arrows, zoom-ins and highlights.
  - Sync narration to the screen.
  - Cut setup, repeated steps and loading screens first.
  - **Don't speed up audio** to fit.
  - Use clean cuts and avoid flashy transitions.
  - Slides can frame the demo but not replace it.
  - Use the teammate with the best mic.
  - TTS or AI voice is usually acceptable (check the rules).
  - A face on camera is not required.
  - Source: [Devpost blog](https://info.devpost.com/blog/6-tips-for-making-a-hackathon-demo-video)
- **Process**:
  - Record a one-take walkthrough as soon as the core feature works and upload immediately, since processing is slow near deadlines.
  - YouTube gives a link before the upload finishes.
  - Check the link logged out in a private window.
  - Swap in an improved cut later.
  - Reserve 2-3 h at the end for polishing and uploading.
  - Source: [Devpost blog](https://info.devpost.com/blog/6-tips-for-making-a-hackathon-demo-video)
- No copyrighted music or trademarks without rights. Use a public platform (YouTube or Vimeo) — [RevenueCat](https://www.revenuecat.com/blog/engineering/how-to-win-shipaton-part-4-pitching-your-app)
- Split video work across roles (script, screen recording, voiceover) and don't leave it to one person — [Jacklyn Biggin, DEV.to, 2021, edited 2023](https://dev.to/jacklynbiggin/how-to-make-your-devpost-submissions-not-suck-37i0)

### Inferences
- Add burned-in captions for judges who watch muted or at 1.5-2x speed. This is implied by the readability and clear-audio checklist items and by tool support, but no hackathon source explicitly mandates captions.

### Gaps
- No source compared Screen Studio, Loom and OBS outcomes in hackathon judging. Caption advice specific to hackathons was not found.

## 5. Slide deck tips

### Takeaway
Use few slides or none for in-person hackathon demos. At most one opening slide (name, one-liner, team) plus an optional closing impact or architecture slide. Slides frame the demo and must not replace it.

### Cited Findings
- "One opening slide is optional." Use talk time to explain what judges can't see (retrieval pipeline, model routing, a hand-cleaned dataset) instead of narrating the screen — [AngelHack 2026](https://angelhack.com/blog/10-tips-to-help-you-rock-your-next-hackathon-demo/)
- A working demo beat a more ambitious project shown only in slides. Slide decks were not persuasive to this judge — [Kurbaitaev 2026](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
- MLH: the video should be a demo, not a presentation. Expo or science-fair judging has no slides at all — [MLH Guide](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)
- Slides can frame the demo but shouldn't replace it — [Devpost blog](https://info.devpost.com/blog/6-tips-for-making-a-hackathon-demo-video)
- Spend ~2 h on Sunday building the presentation (by the presenter). Address commercial viability where judges or industry supporters care about it — [Music Hackspace 2026](https://musichackspace.org/blog/hackathon-presentation-tips)
- Colosseum (startup-style) wants a pitch covering team background, problem, users, validation and vision, more like a brief startup pitch than a product demo — [Colosseum 2025](https://blog.colosseum.com/perfecting-your-hackathon-submission/)

### Inferences
- Skip slides entirely at expo-table judging. On stage with 3-5 min, use about 3 slides: (1) title + one-liner + persona pain, (2) demo (switch to the app), (3) how it works (one architecture diagram) + impact number + next step. Startup or crypto hackathons (Colosseum) warrant a fuller 5-7 slide pitch covering team, validation and market.

### Gaps
- No 2023-2026 source gave a specific optimal slide count beyond "one opening slide optional."

## 6. Who presents, rehearsal, and technical Q&A

### Takeaway
Pick the clearest explainer early, not necessarily the lead engineer. Rehearse out loud and timed with an outsider. Prepare for the standard judge questions: who is the user, what was built at the event, what is real versus mocked, what breaks first, and why this model or stack.

### Cited Findings
- Choose the presenter at kickoff, picking the person who explains most clearly (often a designer or domain expert). Keep a shared note for pitch lines throughout the event. Memorize **4-5 transition phrases, not the full script**. Rehearse aloud at least once with someone who hasn't seen the project, timing each run. Prepare answers for who the user is, who pays, what's real versus mocked, and what's next. Name the LLM, why you chose it over the obvious alternative, and how you checked output quality — [AngelHack 2026](https://angelhack.com/blog/10-tips-to-help-you-rock-your-next-hackathon-demo/)
- Choose the clearest, most confident speaker(s). A quieter, direct and concise person may be better than a merely confident one — [Music Hackspace 2026](https://musichackspace.org/blog/hackathon-presentation-tips)
- Three questions to be ready for: (1) who specifically is this for, (2) what did you build during the event versus which existing pieces you connected, (3) what breaks first at scale. **Admitting limitations raised scores.** Polish beyond readability, framework choice and team size or credentials did not affect scores — [Kurbaitaev 2026](https://dev.to/kurbaitaev/what-judges-actually-score-notes-from-a-year-of-hackathon-judging-3p4l)
- Do dry runs with each demoer so they understand how short 2 minutes really is — search summary of an MLH-linked post ([MLH, 2014, old](https://news.mlh.io/how-to-judge-a-hackathon-finding-the-chosen-one-05-15-2014))
- Rehearse with people whose background resembles the judges', not only your own team — search summary ([Medium, judge/mentor perspective](https://medium.com/thecapital/how-to-win-a-hackathon-from-a-judge-mentor-and-participant-perspective-b7bfe9cd20a1))
- Research the judges and tailor the message (design for designers, cost savings for executives) — search summary ([Microsoft archive blog, older](https://learn.microsoft.com/en-us/archive/blogs/matt-harrington/tips-for-winning-hackathons))
- Judges may interview teams and ask about progress after the hackathon. Stay responsive if shortlisted — [Colosseum 2025](https://blog.colosseum.com/perfecting-your-hackathon-submission/)

### Inferences
- Use a two-person setup: a narrator and a driver (also recommended by Reskilll), with the strongest engineer standing by for technical Q&A. Do at least 3 timed full run-throughs, including one with the network turned off and one where the backup video is triggered.

### Gaps
- No source gave data on solo versus multi-presenter outcomes.

## 7. Devpost and submission page best practices

### Takeaway
Judges may give each written submission only about 5 minutes, so put the key information first. Lead with a one-sentence logline, keep Devpost's template headings, address every judging criterion and sponsor prize explicitly, give working links and test credentials, and add screenshots once the build is final.

### Cited Findings
- Start the write-up by Saturday evening. **Keep Devpost's template headings** (Inspiration, What it does, How we built it, Challenges, Accomplishments, What we learned, What's next), since teams that remove them omit key details. Add screenshots at the end, once the project is final. Judges may have about 5 min per project, so put key info up front. For sponsor prizes, state which products you used, why, and how. Map the write-up to the public judging criteria. Verify every required item (video, repo, links) before the deadline — [Jacklyn Biggin, DEV.to, 2021, edited Jul 2023](https://dev.to/jacklynbiggin/how-to-make-your-devpost-submissions-not-suck-37i0)
- Logline template: "For [who], [App] helps [job to be done] by [distinct approach], so they can [valuable outcome]." Follow with a paragraph on the problem and why existing options fall short, a paragraph on how it works and what's different, and a paragraph of evidence (traction, tests, user feedback). Then add the feature list and the build story — [RevenueCat, Sep 2025](https://www.revenuecat.com/blog/engineering/how-to-win-shipaton-part-4-pitching-your-app)
- Draft the Devpost project story early, because it doubles as the video script. Provide test credentials or a demo mode. Cover process and learnings if the criteria score them — [Devpost blog](https://info.devpost.com/blog/6-tips-for-making-a-hackathon-demo-video)
- Grant judges access to everything (Docs, videos, GitHub). Fill in the optional fields. Explain the sponsor or tech integration clearly (Solana there). Architecture diagrams are suggested visuals for the technical demo — [Colosseum 2025](https://blog.colosseum.com/perfecting-your-hackathon-submission/)
- Judges ran many top-ranked projects themselves. A live preview or video made projects memorable, and a companion blog post supplied context — [Deepgram recap, 2022 (older)](https://dev.to/deepgram/a-deepgram-hackathon-recap-what-makes-a-good-submission-4504)
- MLH: videos aren't required for science-fair judging but are used in final deliberations and for hackers' resumes — [MLH Guide](https://guide.mlh.com/general-information/judging-and-submissions/judging-plan)

### Inferences
- Recommended page order: a logline tagline, then a hero GIF (5-10 s loop of the wow moment) or video embed, then "What it does" with 3 bullets and a screenshot, then "How we built it" with an architecture diagram and stack list, then a "Sponsor tech used" section mapped to each prize, then "Try it" (live URL, test login, repo with a README quickstart), then challenges, learnings and what's next.
- The repo README should mirror this, with a GIF at the top, 3-command setup, seed-data instructions and an architecture image, because judges sometimes run projects (Deepgram).
- Be explicit about what was built during the event versus pre-existing, because judges ask (Kurbaitaev).

### Gaps
- No 2023-2026 source specifically tested GIFs versus static screenshots, or prescribed the README structure for hackathon judging. The GIF, README and architecture-diagram guidance above is mostly inference.
- The Devpost blog post is undated, so its exact year is unconfirmed.
