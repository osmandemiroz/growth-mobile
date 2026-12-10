# Worked example · Preview a study plan before setup

Weeknote is a fictional study planner. All figures below are synthetic. Among 1,000 eligible first opens in the previous release, 910 showed setup, 620 submitted it, and 520 saved a plan within 24 hours. Setup had the largest observed loss. Pair [tactics 04 and 07](../.agents/skills/growth-mobile/references/activation.md) into a single treatment that makes the outcome visible before asking for inputs.

## Test design

- **Hypothesis** Seeing the plan format before entering settings will increase saves by showing why setup is worth doing.
- **Audience** Organic first opens on iOS in one storefront and app version. Assign a stable new-install identifier before rendering onboarding and keep assignment across launches. Explain that reinstalls can appear as new installs.
- **Control** The existing setup form without an opening sample.
- **Treatment** Add a small sample plan above the same setup form. Keep the actual fields, save flow, optional reminders, and premium offer unchanged between groups.

## Treatment screen specification

```mermaid
flowchart LR
    A["Plan preview and setup"] -->|Build my plan| B["Editable plan"]
    A -->|Skip for now| D["Planner home"]
    B -->|Save plan| C["Planner home with saved plan"]
    B -->|Back| A
```

| State | Content and layout | Actions and recovery |
| --- | --- | --- |
| Plan preview and setup | **Make a study plan for this week.** Show a visibly labeled example before the form. The sample reads “Monday · Review notes · 20 min” and “Wednesday · Practice questions · 25 min.” Below it, ask for a subject and available days. | **Build my plan** opens the editable result after validation. **Skip for now** goes to planner home. Preserve fields when the user returns from the result. |
| Editable plan | **Your study plan.** Show the generated sessions in day order, with editable labels and durations. | **Save plan** commits the draft. Back returns to setup with edits retained. If saving fails, keep the draft and show an inline retry. |
| Planner home | Show the completed plan or, after skipping, an empty state with **Create a plan**. | Let users edit a saved plan or start setup again. Keep optional reminders in the same position in both groups. |

Read the labeled sample before the fields in the accessibility order. Support larger text by stacking the preview rows and letting the page scroll. Make the skip action reachable with the keyboard and a screen reader. Keep focus on the first invalid field when a build request fails validation.

## Events and decision

| Event | Fire when |
| --- | --- |
| `experiment_assigned` | An eligible install receives a persistent variant, once per install |
| `onboarding_rendered` | Assigned onboarding surfaces successfully, once per install |
| `plan_saved` | Persistence succeeds, deduplicated by plan ID. Analyze the first success per assigned install. |
| `study_session_completed` | A real session completes. Count each assigned install once for day-7 use. |

Include experiment ID, variant, event time, and the pseudonymous install ID. Leave subject names and session text out of events.

The primary metric is plan saves within 24 hours per assigned install. The guardrail is completion of a study session on cohort day 7 per assigned install, with a tolerated decrease of 2 percentage points. Plan for 2,500 installs per arm, approximately enough for 80% power to detect a 4-point change from a 52% baseline at a two-sided 5% significance level. At the fixed readout, after day 7 matures, ramp if the estimated lift is at least 3 points with a positive 95% confidence interval and the guardrail's interval excludes a decrease greater than 2 points. Treat the thresholds as specific to this example.

For example, 1,300/2,500 saves in control and 1,385/2,500 in treatment yield 52.0% and 55.4%, a lift of 3.4 points with an approximate 95% interval of +0.6 to +6.2 points. If day-7 completion were 450/2,500 and 400/2,500, its estimated change would be −2.0 points with an interval of roughly −4.1 to +0.1 points. Hold rollout and investigate whether the new screen helps people save plans they will use.
