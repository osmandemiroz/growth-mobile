# Measurement and decisions

## Establish a baseline

Treat event counts as evidence only once the unit, cohort, clock, and source align. Report numerator, denominator, date range or observation window, and unknowns. Reconcile client events with store or billing records when appropriate. Store views and first launches are different populations when there is no reliable join. Present them as separate aggregates in that case.

| Question | Example metric, counted once per eligible unit |
| --- | --- |
| Is the store listing convincing? | First-time acquisitions ÷ eligible listing visitors, using the store's scoped definitions |
| Is onboarding useful? | New users who complete first value within 24 hours ÷ assigned eligible first opens |
| Does the product become a habit? | Users completing the core action on cohort day 7 ÷ new users with a complete day-7 observation window |
| Does the offer produce paid users? | Users with a verified first paid charge by day 14 ÷ assigned eligible users with a full day-14 window |
| Does a channel earn its cost? | Net proceeds over a shared mature window ÷ eligible visitors to the compared entry surface |

Choose a denominator consistent with the decision. Trial-to-paid among trial starters diagnoses trial quality. First paid charges per eligible assignee measures a paywall variant's overall effect. Keep billing intervals, offer eligibility, and cohort maturity comparable. For net proceeds, state whether amounts are already net of fees or taxes and deduct each cost only once.

## Write the experiment

- **Evidence and mechanism** Record the observed bottleneck, why the change could help, and what would disprove it.
- **Audience and assignment** Define eligibility and the unit before exposure. Keep an assigned user in their variant across sessions. Log eligibility, assignment, exposure, and outcome separately.
- **Control and treatment** Name the exact difference. Keep adjacent surfaces stable where practical. When testing a bundle, attribute any effect to the bundle.
- **Primary metric and guardrails** Set a practical lift worth shipping and acceptable changes in one or two downstream measures before looking at results. State whether thresholds use percentage points or relative change. For opt-ins, measure useful actions after the authorization decision.
- **Instrumentation and QA** Define the event, firing condition, identifier, timestamp, segment keys, and deduplication. Test retries, abandonments, and alternate paths. Keep raw account details, notification content, and sensitive onboarding answers out of event payloads.
- **Sample and decision** Set a planned sample or readout schedule against traffic, baseline, and minimum detectable effect. Allow the full outcome window to mature and account for common traffic cycles. Monitor for safety or data-quality stops. Use a fixed readout or a valid sequential method for efficacy.

## Read the result

Check assignment balance, missing exposure/outcome data, contamination, and cohort maturity before comparing rates. Use all assigned eligible units for the main estimate. Report absolute rates, percentage-point effect, and uncertainty. Breakdowns that were chosen after seeing the data are exploratory. Compare to the practical threshold and inspect guardrails before recommending rollout, iteration, or rollback.

When traffic is too low, collect task observations, fix instrumentation, or run a clearly labeled directional pilot. A before/after read can identify a hypothesis and is vulnerable to concurrent releases, seasonality, and changes in traffic. Never fill data gaps with numbers from the source report.
