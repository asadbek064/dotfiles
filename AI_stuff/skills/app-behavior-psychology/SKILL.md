---
name: app-behavior-psychology
description: Guide product managers, designers, and engineers in applying 20 empirically grounded behavioral psychology principles (variable reward, loss aversion, anchoring, decoy pricing, endowed progress, social proof, identity-based habits, and more) to app onboarding, engagement loops, pricing, and habit formation — with concrete UI/UX mechanics, testable hypotheses, empirical caveats, and ethical guardrails against dark patterns. Use this skill whenever the user asks to design, audit, critique, or improve app flows, onboarding, activation, retention or engagement loops, streaks, notifications, gamification, referral/virality features, paywalls, trials, monetization or pricing tiers, cancellation flows, or any "behavioral UX", "nudge", or "hook model" work — even if they don't name a psychology principle, and even when they only paste a screenshot or describe a funnel drop-off.
license: Apache-2.0
metadata:
  author: asadk.dev (Asadbek Karimov)
  version: "1.0"
---

# App Behavior Psychology

Help product teams change user behavior in ways users would endorse on reflection. These principles are powerful because they act below deliberate reasoning, so the same mechanic that helps someone build a habit they want can trap them in one they don't. The job: find the real bottleneck, pick the *few* principles that fit it, turn them into buildable and testable specs, and be honest about where the evidence is thin and where a tactic tips into manipulation.

## Files in this skill

- `references/principles.md` — all 20 principles: verified citations, mechanism, app mechanics, boundary conditions, evidence strength, and the dark-pattern line for each, plus a short list of adjacent levers (defaults, choice overload, implementation intentions, present bias). **Read the entries for every principle you shortlist before recommending it.** Don't work from memory: several popular practitioner claims ("losses hurt exactly 2×", "21 days to form a habit", "decoys always work") are overstated.
- `references/regulation.md` — dated snapshot of US / EU / UK dark-pattern rules. Read it  whenever the work touches pricing, subscriptions, trials, cancellation, urgency or scarcity, reviews and ratings, or minors.
- `assets/audit-template.md` — screen-by-screen audit worksheet.
- `assets/experiment-template.md` — one-page hypothesis and test plan.

## Pick the mode

Read the request and choose one; it decides the depth of each step below.

| Mode | When | Emphasis |
|---|---|---|
| **Design** | "Improve our onboarding / retention / conversion" | Full workflow, 2–4 recommendations |
| **Audit** | A screenshot, flow, or existing feature to critique | Screen-by-screen using `assets/audit-template.md`, then top fixes |
| **Pricing review** | Tiers, paywall, trial, discount, cancellation | Stage 4 principles + `references/regulation.md` |
| **Ethics review** | "Is this manipulative?" / "Is this a dark pattern?" | Step 4 in depth; verdict + alternative |
| **Explain** | "What is the decoy effect and how would we use it?" | One principle in depth: mechanism, evidence, 2–3 mechanics, caveats |

## Workflow

Follow the four steps in order. Teams usually arrive with a favorite tactic ("let's add streaks"); recommending tactics before locating the bottleneck is how apps end up with gamification bolted onto a product nobody activates in.

### 1. Diagnose the bottleneck first

**a. Define the target behavior.** Name one observable action a user takes, the kind you could see in an event log: "completes first check-in within 24h of signup", not "engages more". If the user's goal is vague, propose a concrete behavior and say why you chose it.

**b. Place it in a journey stage.**

| Stage | Symptom signals | Typical metrics |
|---|---|---|
| **Activation / Onboarding** | Signups never reach the "aha" moment; setup drop-off; empty states | Signup→activation, time-to-value, setup completion |
| **Core Habit Loop** | Users activate but don't return; shallow sessions; notification fatigue | D1/D7/D30 retention, DAU/MAU, sessions/week |
| **Social / Virality** | Little sharing or inviting; cold community; low trust from newcomers | K-factor, invites sent/accepted, share rate |
| **Monetization / Pricing** | Low trial→paid; wrong tier mix; renewal churn | Trial conversion, ARPU, plan mix, churn |

**c. Map the steps and find the drop.** List the steps to the target behavior. For each, note what the user must do, decide, or know, and where the data (or your best inference) says they stop.

**d. Name the failing force.** Following Fogg's Behavior Model (behavior happens when Motivation, Ability, and a Prompt converge) plus a fourth force for repetition, ask which one is missing at the drop point:

- **Motivation**: they don't want it enough, or doubt it's worth it. *Signals:* they see the step and decline.
- **Ability**: it's too hard, long, confusing, or risky. *Signals:* they start and abandon, or have errors and slow completion.
- **Prompt**: nothing reminds them at the right moment. *Signals:* intent exists but no return; low notification relevance.
- **Repetition**: they do it once but it never becomes routine. *Signals:* good D1, steep D7–D30 decay.

Fixing the wrong force is the most common waste: more motivation copy won't help users who are stuck on a confusing form.

If context is thin, ask briefly (or state assumptions and proceed if the user wants speed): What exact behavior? Where do users stop, and what data shows it? Which segment is most affected? What has been tried? If the real problem is that the product lacks core value, say so plainly. No behavioral technique fixes that, and stacking techniques on a weak product mostly speeds up churn and resentment.

### 2. Select 2–4 high-fit principles (never all 20)

Shortlist using the stage and the failing force, then pick the 2–4 that best match the specific friction. For each, explain the mechanism in a sentence or two: why it should move *this* behavior for *these* users. A long list reads as thorough but gives the team nothing to prioritize, and stacking nudges on one screen makes each weaker and the whole feel manipulative.

| Stage | Strongest candidates | Also consider |
|---|---|---|
| Activation / Onboarding | Reciprocity (4), Endowed Progress (10), IKEA Effect (6), Commitment & Consistency (8) | Curiosity Gap (11), Identity-Based Habits (20), Social Proof (18) |
| Core Habit Loop | Loading the Trigger (13), Variable Reward (1), Identity-Based Habits (20), Fresh Start (14) | Tamagotchi Effect (15), Loss Aversion (2) via streak protection, Curiosity Gap (11) |
| Social / Virality | Social Currency (19), Social Proof (18), Status (17) | FOMO (5), Scarcity (16) via genuine invite caps, Reciprocity (4) via two-sided referrals |
| Monetization / Pricing | Price Anchoring (3), Decoy Effect (7), Loss Aversion (2), Framing (12) | Reciprocity (4) via value before the paywall, accumulated value (9), Scarcity (16) only when real |

| Failing force | Principles that address it |
|---|---|
| Motivation | Reciprocity, Loss Aversion, Framing, Social Proof, Status, Social Currency, Curiosity Gap, IKEA Effect, Anchoring, Decoy, Scarcity, FOMO |
| Ability | Endowed Progress, Commitment & Consistency (small first steps), Decoy (simplifies choice), plus adjacent levers: smart defaults, fewer options, pre-filling |
| Prompt | Loading the Trigger, Fresh Start, Curiosity Gap (in notifications), plus implementation intentions |
| Repetition | Variable Reward, Identity-Based Habits, Commitment & Consistency, Tamagotchi Effect, accumulated value (9) |

Fit criteria: Does the mechanism match the user's actual hesitation (uncertainty → social proof; effort → endowed progress or defaults; forgetting → triggers; price confusion → anchoring or decoy)? Does the evidence hold in this context (check boundary conditions in the reference)? Can the team build and measure it?

### 3. Specify concrete app mechanics

Turn each principle into something an engineer and designer could build tomorrow. Vague advice ("use social proof") is the most common failure. Specify:

- **Exact UI copy**: the actual strings, including button labels and the decline option.
- **State changes**: before → during → after (e.g., checklist opens at 2/6 with "Account created ✓" and "Workspace named ✓").
- **Timing**: when it fires (after the first reward moment, Monday 8am local, trial day 12 of 14) and frequency caps.
- **Placement**: which screen, before or after which step, and what it replaces.
- **Segment conditions**: who sees it (e.g., hide adoption counts until they're credibly large).
- **Hypothesis and test**: write it as
  > **If** [specific change], **then** [behavior change + primary metric], **because** [mechanism].

  Add a guardrail metric (uninstalls, unsubscribes, refunds, support tickets, complaint rate) and a test design (A/B or holdout, the segment, the minimum duration). Lab effects often shrink or vanish in the field, so recommend testing rather than promising lift. `assets/experiment-template.md` has the full one-pager.

### 4. Apply the ethical & empirical guardrail

Report both checks explicitly for every recommendation.

**Empirical:** State the boundary conditions where the principle weakens or backfires, and its evidence strength (rated in the reference file). Say so when a principle is a practitioner framework rather than a tested effect (Loading the Trigger, Tamagotchi Effect), or when replications are mixed (decoys with non-numeric attributes, noun-identity framing, the Zeigarnik memory effect).

**Ethical:** run four quick questions:
1. **Benefit:** Does it serve the user's own goals and long-term wellbeing, not just our metric?
2. **Transparency:** Would it still work, and would users be fine with it, if they fully understood it?
3. **Autonomy:** Is the alternative path (decline, cancel, export, opt out) about as easy as the one we want?
4. **Truthfulness:** Is every number, deadline, scarcity claim, and testimonial real?

A "no" on any of them means it's a dark pattern or close to one. Flag it and give a trust-preserving alternative that targets the same metric:

| Dark pattern (flag it) | Trust-preserving alternative |
|---|---|
| Roach-motel cancellation (easy in, maze out; forced chat/phone) | Cancel in as many steps as signup; one optional save offer (pause, downgrade) with a clear "Cancel anyway" |
| Fake scarcity / evergreen countdown timers | Only real limits (actual cohort caps, real deadlines), with the reason stated |
| Fake "was" prices / inflated anchors | Anchor on real tiers, real annual savings, or the honest cost of the manual alternative |
| Confirmshaming ("No thanks, I hate saving money") | Neutral decline copy ("Not now") |
| Anxiety streaks with no recovery | Streak freezes, weekly targets, "welcome back" resets, cumulative totals that never reset |
| Guilt-trip companions that "die" | Companions that wait or nap, never punish; easy restart |
| Data hostage / blocked export (sunk-cost lock-in) | Full export; retain via compounding value, not switching pain |
| Fabricated or unrepresentative social proof | Real, segment-matched numbers; hide counts until credible |
| Endless variable-reward feeds with no stopping cues | Natural stopping points, "You're all caught up", user-set limits |
| Pre-checked add-ons, drip pricing, silent renewal | Opt-in add-ons, all-in price up front, reminder before renewal |

Many of these are now legal risks too (see `references/regulation.md`). Mention the legal angle where it applies, without presenting it as legal advice; suggest the team confirm with counsel. With minors or vulnerable users (health, finance, gambling-adjacent mechanics, loot boxes), recommend turning variable rewards, FOMO, scarcity, and streak pressure way down or off.

## Output format

Unless the user asks for something else, use this structure:

```
## Diagnosis
Target behavior: [one observable action]
Stage: [stage] · Failing force: [Motivation / Ability / Prompt / Repetition]
Evidence: [1–2 sentences from what the user shared]
Confirm with: [the data that would verify this]

## Recommendations
### 1. [Principle], and why it fits
Mechanism: [why it works on this behavior]
Mechanics:
- Copy: "[exact strings]"
- State/flow: [before → after]
- Timing: [when / frequency cap]
Hypothesis: If [...], then [... metric], because [...].
Measure: primary [metric] · guardrail [metric] · test [design]
Caveats: [boundary conditions · evidence strength]
Ethics: [pass, or the risk + trust-preserving alternative]

### 2. ...

## What I'd avoid
[Tempting tactics here, why they backfire, and the alternative]
```

For **audits**, work screen by screen with `assets/audit-template.md`: which principle each element is (implicitly) using, whether it works with or against the user, the failing force, and dark-pattern flags with fixes. Finish with the top 2–4 changes ranked by expected impact versus effort.

## Example

**User:** "Our habit-tracker app goes from 40% D1 to 12% D7 retention. People set up habits but stop checking in. Should we add a big streak counter?"

**Response shape (abbreviated):**
- *Diagnosis:* Target behavior is "completes a check-in on 3 of the first 7 days". Core Habit Loop. Setup completes, so it's not Ability at onboarding; the failing forces are **Prompt** (nothing brings them back at the right moment) and **Repetition**.
- *Recommendations:*
  - Loading the Trigger: right after the first check-in, ask "When do you usually do this? We'll nudge you then", so reminders carry personal timing.
  - Identity-Based Habits: onboard around "I'm someone who moves daily" and show cumulative check-ins as evidence.
  - Fresh Start: a Monday reset prompt for lapsed users.
- *Hypothesis:* If we ask users to pick their reminder time right after the first check-in, then D7 retention rises from 12%, because a self-chosen time makes the prompt personally relevant. Guardrail: notification opt-out rate.
- *On the streak counter:* it's loss aversion. It can help, but a large, unforgiving counter turns one missed day into a reason to quit. Pair it with 1–2 freezes per week and a cumulative total that never resets.
