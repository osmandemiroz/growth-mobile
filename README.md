# Mobile Growth

`growth-mobile` is an Agent Skill for finding where iOS and Android users drop out and choosing an experiment to improve that step. It adapts 25 tactics from Growth Hacking Lab into a workflow for organic acquisition, first value, subscriptions, and repeat use. [Agent Skills specification](https://agentskills.io/specification)

Start with a screenshot, funnel export, or product description. The skill can produce a prioritized diagnosis, a screen specification, or a test with a clear decision rule. It works without ad spend or a required analytics integration.

## Install

This checkout includes project discovery links for Claude Code and Codex. With symlinks enabled, open the checkout in either client to use the skill.

To install it in another project or across your projects, copy the entire [`skills/growth-mobile`](skills/growth-mobile) folder into one of these directories. Use the same folder for any other client that supports `SKILL.md` skills.

| Client | Project directory | User directory | Invoke |
| --- | --- | --- | --- |
| Claude Code | `.claude/skills/` | `~/.claude/skills/` | `/growth-mobile` · [Claude Code skills](https://code.claude.com/docs/en/skills) |
| Codex | `.agents/skills/` | `~/.agents/skills/` | `$growth-mobile` · [Codex skills](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills) |
| GitHub Copilot CLI and VS Code | `.github/skills/` | `~/.copilot/skills/` | `/growth-mobile` · [Copilot CLI skills](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-skills) · [VS Code skills](https://code.visualstudio.com/docs/agents/reference/agent-skills-reference) |
| OpenCode | `.opencode/skills/` | `~/.config/opencode/skills/` | Ask for `growth-mobile` by name · [OpenCode skills](https://opencode.ai/docs/skills/) |

For example, run this from the checkout to install for the current Claude Code user. The same copy works if your checkout stores symlinks as plain files.

```sh
mkdir -p "$HOME/.claude/skills"
cp -R skills/growth-mobile "$HOME/.claude/skills/"
```

## Try it

> Use the growth-mobile skill to audit these iOS onboarding screens. Find where the user first gets a usable result and spec one change we can test.

> Use the growth-mobile skill to review this Android funnel by acquisition source. Installs are steady, but day-7 usage is low. Pick one zero-ad-spend experiment and give me its events and success criteria.

> Use the growth-mobile skill to compare our App Store paywall with a shorter version. Here are the funnel and refund numbers. Tell me what outcome to measure and when the trial cohorts will be ready to read.

## Repository guide

| Resource | What it covers |
| --- | --- |
| [Skill and routing](skills/growth-mobile/SKILL.md) | Funnel diagnosis and links to the playbooks |
| [Worked example](examples/first-value-experiment.md) | Original onboarding screen specs, events, and a sample rollout decision |
| [Tactic source map](sources/README.md) | PDF page references for all 25 tactics and how the skill interprets the source |
| [Validation workflow](.github/workflows/validate.yml) | Skill metadata, discovery links, and source-map consistency |

Run `ruby scripts/check_repo.rb` to run the same checks locally in a checkout with symlinks enabled. The skill itself consists of Markdown and has no runtime dependencies.
