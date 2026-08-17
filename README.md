# AI Coding Instructions

[![GitHub license](https://img.shields.io/github/license/thomasmixon2024/ai-coding-instructions)](https://github.com/thomasmixon2024/ai-coding-instructions/blob/main/LICENSE)
[![GitHub release](https://img.shields.io/github/v/release/thomasmixon2024/ai-coding-instructions)](https://github.com/thomasmixon2024/ai-coding-instructions/releases)
[![Build Status](https://img.shields.io/badge/status-passing-brightgreen)](https://github.com/thomasmixon2024/ai-coding-instructions)

## Overview
This repository houses core operational protocols, prompt injection templates, and automated generation scripts designed to maintain strict system alignment, structural integrity, and error-free execution during AI-assisted development.

## What the Program Does
* **Protocol Enforcement (`PROTOCOL.md`)**: Acts as the definitive source of truth, establishing rigid behavioral boundaries, coding standards, and architectural rules for any AI collaborator.
* **Prompt Injection (`INJECTION_PROMPT.md`)**: Provides a plug-and-play block designed to be injected directly into active AI sessions to instantly prime the model with required configurations.
* **Automation Scripter (`Generate-AICodingProtocol.ps1`)**: Handles the dynamic generation, structural scaffolding, and validation of environment-specific instructions across local directories.
* **Runtime Telemetry (`Logs/`)**: Captures diagnostic data, execution history, and runtime telemetry to maintain complete operational transparency.

## Repository Architecture
```text
AI CODING INSTRUCTIONS/
+--- README.md              [You are here]
+--- PROTOCOL.md            [Source of truth]
+--- INJECTION_PROMPT.md    [Ready-to-paste injection]
+--- Logs/                  [Runtime telemetry]
|    +--- .gitkeep
\--- Generate-AICodingProtocol.ps1 [Generator script]
```

## Quick Start & Installation

Clone the repository and initialize your environment via PowerShell:

```powershell
git clone https://github.com/thomasmixon2024/ai-coding-instructions.git "C:\Users\Thomas\OneDrive\Desktop\AI CODING INSTRUCTIONS"
Set-Location "C:\Users\Thomas\OneDrive\Desktop\AI CODING INSTRUCTIONS"
```

## Troubleshooting

* **UTF-8 BOM Errors**: Ensure core markdown files are saved in strict UTF-8 without BOM to prevent parser ingestion failures.
* **Path Binding**: Always use explicit `-Path` and `-ChildPath` parameters during manual PowerShell script expansions to avoid positional argument errors.

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.