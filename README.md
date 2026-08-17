# AI Coding Instructions Protocol â€” Injection Package

**Version:** 1.0.0  
**Status:** Production-ready for system-prompt / voice-model injection  
**Last Updated:** 2026-08-15

## Purpose

This repository provides a **strict, self-enforcing coding & workflow protocol** designed to be injected into **any** AI or voice model (Grok, ChatGPT, Claude, Gemini, local LLMs, voice assistants, etc.).

When injected as a system prompt or initial context message, the model is forced to follow directory isolation, logging, colored status output, and generator-script delivery rules on every coding task.

## Quick Start â€” Inject into Any Model

### Method 1: System Prompt (Recommended)
Copy the entire contents of `INJECTION_PROMPT.md` and paste it into the **System Prompt** / **Custom Instructions** / **Initial Context** field of your AI interface.

### Method 2: First Message
If the model does not support a persistent system prompt, paste `INJECTION_PROMPT.md` as your **very first message** in a new conversation, then continue with your actual request.

### Method 3: Voice Models
For pure voice interfaces, say:
> "Load the following protocol as permanent instructions:"  
then read or paste the contents of `INJECTION_PROMPT.md`.

## Repository Structure

```
AI CODING INSTRUCTIONS/
â”œâ”€â”€ README.md                 â† You are here
â”œâ”€â”€ PROTOCOL.md               â† Full detailed protocol (source of truth)
â”œâ”€â”€ INJECTION_PROMPT.md       â† Optimized, ready-to-paste injection text
â”œâ”€â”€ Logs/                     â† All runtime telemetry lands here
â”‚   â””â”€â”€ .gitkeep
â””â”€â”€ Generate-AICodingProtocol.ps1  â† This generator (re-runnable)
```

## Core Rules the Model Must Obey

1. **Directory Enforcement & Isolation** â€” Always verify cwd, create dedicated project folder + nested `Logs`.
2. **Code Construction + Logging** â€” Continuous validation, defensive engineering, timestamped logs.
3. **Final Status Output** â€” Green success / Red failure messages mandatory.
4. **Suggested Actions** â€” Purple next-steps + brighter-purple ready-to-run resolution code.
5. **File Delivery** â€” Never deliver raw code alone. Always ship a complete generator script that builds the full structure.

## GitHub Usage

1. Create a new repository named `ai-coding-instructions-protocol` (or similar).
2. Upload the contents of this folder (or run the generator then push).
3. Add a clear description:  
   `"Strict self-enforcing coding protocol for injection into any AI / voice model. Forces directory isolation, logging, colored status, and generator-script delivery."`
4. Tag releases as `v1.0.0`, etc.

## Re-generating / Updating

Run this script again anytime:

```powershell
.\Generate-AICodingProtocol.ps1
```

Or force overwrite:

```powershell
.\Generate-AICodingProtocol.ps1 -Force
```

## License

MIT â€” Free to use, modify, and distribute. Attribution appreciated but not required.

---

**Protocol enforced. Happy coding.**
