# Mobile Growth

`growth-mobile` is a Codex skill for finding where iOS and Android users drop out and choosing an experiment to improve that step. It adapts 25 tactics from Growth Hacking Lab into a workflow for organic acquisition, first value, subscriptions, and repeat use.

Start with a screenshot, funnel export, or product description. The skill can produce a prioritized diagnosis, a screen specification, or a test with a clear decision rule. It works without ad spend or a required analytics integration.

## Use in Codex

Open this checkout as a Codex project. Codex discovers [the skill](.agents/skills/growth-mobile/SKILL.md) under `.agents/skills`. To use it from other projects, run these commands from the root of a cloned checkout. Use a fresh destination for the first install. [Codex skill locations](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills)

```sh
mkdir -p "$HOME/.agents/skills"
cp -R .agents/skills/growth-mobile "$HOME/.agents/skills/"
```

Invoke it as `$growth-mobile`. Try one of these prompts with your app's evidence.

> Use $growth-mobile to audit these iOS onboarding screens. Find where the user first gets a usable result and spec one change we can test.

> Use $growth-mobile to review this Android funnel by acquisition source. Installs are steady, but day-7 usage is low. Pick one zero-ad-spend experiment and give me its events and success criteria.

> Use $growth-mobile to compare our App Store paywall with a shorter version. Here are the funnel and refund numbers. Tell me what outcome to measure and when the trial cohorts will be ready to read.

## Repository guide

| Resource | What it covers |
| --- | --- |
| [Skill and routing](.agents/skills/growth-mobile/SKILL.md) | Funnel diagnosis and links to the playbooks |
| [Worked example](examples/first-value-experiment.md) | Original onboarding screen specs, events, and a sample rollout decision |
| [Tactic source map](sources/README.md) | PDF page references for all 25 tactics and how the skill interprets the source |
| [Validation workflow](.github/workflows/validate.yml) | Skill metadata, local links, and source-map consistency |

Run `ruby scripts/check_repo.rb` to run the same checks locally. The checker uses Ruby's standard library. The skill itself consists of Markdown and optional Codex interface metadata.
