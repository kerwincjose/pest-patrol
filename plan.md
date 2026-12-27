# Shooting with Ker — Build Plan
**Live link:** https://pest-patrol-mocha.vercel.app/

## Project rules
- One single file: `index.html` (HTML, CSS and JavaScript inside)
- No libraries, no frameworks, no downloads, no image or sound files
- Graphics drawn with the HTML canvas; sounds made with the Web Audio API
- Runs by double-clicking the file. No server, no install

## Game summary
- **Type:** Shooting gallery on one fixed screen, no moving camera
- **Controls:** Mouse to aim, click to shoot
- **Round:** 60 seconds, high-score game (no win/lose)
- **Targets:** Original emoji-style faces drawn on canvas, in different colors and moods
- **Sizes and points:** Small = 3, Medium = 2, Big = 1
- **Behavior:** Faces pop up in random spots, stay 1–2 seconds, then vanish
- **Misses:** No point penalty; accuracy % shown at the end
- **Difficulty:** Gets harder over time: more faces at once, quicker spawns, shorter stay
- **Best score:** This session only (resets when the tab is closed)
- **Extras:** Crosshair cursor, "pop" sound on hit, soft "tick" on miss, Start screen

---

## Step 1 — First playable
**Build:**
- Full-window scene with a simple drawn background
- Emoji-style faces pop up at random spots in 3 sizes (small, medium, big)
- Each face stays 1–2 seconds, then vanishes; new ones keep appearing
- Crosshair replaces the mouse pointer
- Clicking a face makes it burst (particle effect + "pop" sound)
- No score, timer or screens yet

**Acceptance checks:**
- [ ] Double-click `index.html`. Faces of different sizes keep popping up in random spots and disappear on their own after a moment.
- [ ] Move the mouse. A crosshair shows instead of the normal arrow.
- [ ] Click a face. It bursts with a pop sound. Click empty space: nothing breaks and faces keep appearing.

---

## Step 2 — The full game
**Build:**
- Start screen ("Click to start"); timer doesn't run until clicked
- Score by size (small 3, medium 2, big 1) with a floating "+3" / "+2" / "+1" at the hit spot
- 60-second countdown shown at the top, next to the score
- Miss = soft "tick" sound, counted as a miss, no point penalty
- Difficulty ramps up over the round: more faces at once, quicker spawns, shorter stay
- When time hits 0: result screen with score, hits, misses, accuracy %, and best score this session
- "Play again" button resets score, timer, misses, difficulty and faces
- Best score kept only while the tab is open

**Acceptance checks:**
- [ ] Click Start, hit one small face and one big face. Score reads 4, with "+3" and "+1" popping up where you clicked.
- [ ] Play a full round. In the last 15 seconds, faces come faster and leave sooner than at the start. At 0, the result screen appears and clicks no longer add points.
- [ ] Click "Play again". Score shows 0, timer shows 60, and "Best" still shows your earlier score. Close the tab, reopen the file: Best is gone.

---

## Step 3 — Ready to share
**Build:**
- Browser tab title: "Shooting with Ker"
- Small on-screen line: "Aim with mouse · Click to shoot"
- Credits line: "Made by Kerwin Jose with Claude"
- On phone-sized screens, show a friendly "Best played on a computer 🖱️" message instead of the game

**Acceptance checks:**
- [ ] Open the file. The tab reads "Shooting with Ker", and the controls and credits lines are visible without blocking the faces.
- [ ] Make the browser window very narrow (or open the file on a phone). The "Best played on a computer" message appears.
- [ ] Widen the window again. The game comes back and plays normally.

---

## Notes
- Browsers block sound until the first click on the page. Silence before that is normal.
- Test in Chrome or Edge on desktop. Use the narrow-window test for the phone check.
- Finish and check each step before starting the next. The game must open and run after every step.
