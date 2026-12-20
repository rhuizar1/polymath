# Polymath v0.6

Polymath helps you choose between competing explanations. It starts with the strongest conventional answer, looks for a method from another field that could change the decision, and proposes an observation that could prove the idea wrong.

> Two mechanisms explain the same pattern. Find one affordable observation that distinguishes them. Check the closest precedent, explain what might fool the test, and say when to change direction.

## Choose your version

| Platform | Package | How to use it |
| --- | --- | --- |
| Codex and ChatGPT Skills | [Polymath-Codex-v0.6.zip](Polymath-Codex-v0.6.zip) | Invoke `$polymath` in Codex or upload the ZIP in ChatGPT Skills |
| Claude Code | [Polymath-Claude-v0.6.zip](Polymath-Claude-v0.6.zip) | Run `/polymath` followed by your question |
| Gemini CLI | [Polymath-Gemini-v0.6.zip](Polymath-Gemini-v0.6.zip) | Ask Gemini to use Polymath, then check `/skills list` |

[Read the instructions](SKILL.md). All packages contain the same v0.6 reasoning instructions. Codex includes display metadata. Claude Code adds an argument hint. Gemini CLI uses a single-line skill description.

## Install locally

Extract the package so that the folder named `polymath` sits directly inside the relevant skills directory. Start a fresh session and trust only workspaces you control.

| Platform | Personal | Project |
| --- | --- | --- |
| Codex | `~/.agents/skills/` | `.agents/skills/` |
| Claude Code | `~/.claude/skills/` | `.claude/skills/` |
| Gemini CLI | `~/.gemini/skills/` | `.gemini/skills/` |

Gemini CLI can also read the shared Codex location. Install just one shared copy when using both. Keep a separate Claude Code copy. To uninstall, remove only the corresponding polymath folder.

On Windows, download or clone the repository and run `./Install-Polymath.ps1` from PowerShell in that directory. It installs the shared and Claude Code copies for your user. Existing different files are left intact. Select a single target with `-Target Codex`, `-Target Claude` or `-Target Gemini`.

## Evidence and limits

The exploratory study tested a shorter prompt. Ordinary research averaged 24.5/32 and the discovery prompt 23/32 across two open problems. Historical exercises reached a ceiling. The full integrated skill has no demonstrated overall advantage. Treat new ideas as hypotheses and check the underlying evidence.

No API keys or bundled execution tools are required. Browsing and independent agents depend on the host and your permissions. The download includes no private study transcripts.
