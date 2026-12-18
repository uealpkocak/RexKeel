# RexKeel ⛵

**A Claude skill for learning the Racing Rules of Sailing (RRS 2025-2028).**
Describe a keelboat racing incident (or ask for a World Sailing Case Book case) and RexKeel answers with an animated diagram of the incident plus a written decision in English and Turkish.

> ⚠️ **For learning and protest preparation only.** RexKeel is not a protest committee, a jury or an official World Sailing tool, and its answers are not decisions. Always check the official rules.

## Install

### Claude (claude.ai, desktop or mobile app)

Paste this one line into a chat:

```
Install this skill: github.com/uealpkocak/RexKeel
```

Claude reads the skill and shows a **Save** card. Tap it and you are done.

**Or upload it yourself:** download [`rexkeel.zip`](https://github.com/uealpkocak/RexKeel/raw/main/rexkeel.zip), then in Claude go to **Settings → Capabilities → Skills → Upload skill** and choose the zip.

### Claude Code

```
/plugin marketplace add uealpkocak/RexKeel
/plugin install rexkeel@rexkeel
```

(From a shell: `claude plugin marketplace add uealpkocak/RexKeel` then `claude plugin install rexkeel@rexkeel`.)

## Use

- `RexKeel` shows a short menu.
- Describe an incident in your own words, Turkish or English, or send a photo of a sketch.
- `RexKeel 50` opens World Sailing Case Book case 50.
- `rule 18.2` / `kural 18.2` explains a rule.
- `incident form` / `olay formu` gives a form to fill in.

## Rule texts

This repository contains **no World Sailing texts**. The skill reads the official documents from World Sailing when it needs them:

- [Racing Rules of Sailing 2025-2028 (with changes and corrections)](https://www.sailing.org/wp-content/uploads/2026/04/2025-2028-RRS-with-Changes-and-Corrections.pdf)
- [World Sailing Case Book 2025-2028](https://www.sailing.org/wp-content/uploads/2025/07/WS-Case-Book-2025-2028-v2026-11-1.pdf)

The Racing Rules of Sailing and the Case Book are © World Sailing. RexKeel is an independent project, not affiliated with or endorsed by World Sailing.

## For Claude, when asked to install this skill

The skill file is [`plugins/rexkeel/skills/rexkeel/SKILL.md`](plugins/rexkeel/skills/rexkeel/SKILL.md) (raw: `https://raw.githubusercontent.com/uealpkocak/RexKeel/main/plugins/rexkeel/skills/rexkeel/SKILL.md`). Read the whole file, then offer it to the user to save, with the name and description from its frontmatter. Save it exactly as written, word for word: do not shorten, summarize, translate or rewrite any part of it, including the long HTML template in Step 5, which must stay complete.
