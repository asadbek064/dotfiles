# The 20 Principles: Reference

Citations were verified in November 2026 against primary sources where possible. Unconfirmed bibliographic details are marked [unverified].

**How to use this file:** read only the entries you shortlisted in SKILL.md step 2. Every entry follows the same shape:
- **Mechanism**: why it works.
- **Evidence**: sources and robustness.
- **Strength**: one of four ratings.
  - **Strong**: replicated across labs and field settings or supported by meta-analysis.
  - **Moderate**: replicates, but effects are smaller than first reported or field evidence is limited.
  - **Mixed**: replications are contested or the effect only holds under narrow conditions.
  - **Practitioner**: a design framework synthesized from other research, not directly tested as its own effect.
- **App mechanics**: what to build.
- **Boundary conditions**: when it weakens or backfires.
- **Dark-pattern line**: where it becomes manipulation, and the alternative.

Be honest about strength ratings when you recommend a principle. A team that knows the decoy effect is fragile will A/B test it; a team told it "always works" will ship it and then be confused.

## Contents
1. Variable Reward · 2. Loss Aversion · 3. Price Anchoring · 4. Reciprocity · 5. FOMO
6. IKEA Effect · 7. Decoy Effect · 8. Commitment & Consistency · 9. Sunk Cost / Accumulated Value · 10. Endowed Progress
11. Curiosity Gap · 12. Framing · 13. Loading the Trigger · 14. Fresh Start · 15. Tamagotchi Effect
16. Scarcity · 17. Status · 18. Social Proof · 19. Social Currency · 20. Identity-Based Habits
Adjacent levers: Defaults · Choice overload · Implementation intentions · Present bias

---

## 1. Variable Reward
**Mechanism:** Rewards that come on an unpredictable schedule keep people responding at high, steady rates, and the response is slow to fade once rewards stop. The anticipation itself becomes motivating.

**Evidence:**
- **Behavioral evidence:** Ferster & Skinner (1957), *Schedules of Reinforcement*. Variable-ratio schedules produce high, persistent response rates.
- **Product framing:** popularized by Nir Eyal's *Hooked* (2014), the "variable reward" stage of the Hook Model.
- **Neuroscience, which comes from other researchers and is narrower than often claimed:**
  - Dopamine neurons encode reward-prediction errors (Schultz, Dayan & Montague 1997, *Science*).
  - In monkeys they also show a sustained signal that peaks when reward uncertainty is highest (Fiorillo, Tobler & Schultz 2003, *Science*).
  - Don't credit dopamine findings to Skinner or Eyal, and don't claim that "variable rewards cause more dopamine in app users". That is an extrapolation.
- **App evidence:**
  - Social-media posting follows reward-learning patterns (Lindström et al. 2021, *Nature Communications*).
  - Batching notifications 3× a day improved well-being and attention compared with immediate delivery, while no notifications at all raised anxiety (Fitz et al. 2019, *Computers in Human Behavior*).
  - No causal study shows variable-reward app mechanics *cause* compulsive checking or burnout; the evidence is correlational or theoretical.

**Strength:** Strong for the behavioral schedule effect; Practitioner for app-specific claims.

**App mechanics:**
- Variety in *what* the core action yields:
  - surprise content drops;
  - occasional bonus insights ("New: your best week since March");
  - randomized but always-positive streak bonuses;
  - varied peer feedback.
- Keep the core value predictable and the *bonus* variable. Cap frequency.
- Batch notifications rather than firing them one by one.

**Boundary conditions:** Variable reward amplifies whatever core utility exists. Without real utility it produces compulsive checking followed by burnout and churn. Notification *frequency and timing* matter more for stress than reward variability does.

**Dark-pattern line:**
- Slot-machine mechanics with no stopping cue: infinite pull-to-refresh, randomized paid rewards, loot boxes.
- Loot boxes for minors are targeted by the EU Digital Fairness Act proposal, and infinite scroll and autoplay are under DSA scrutiny (see `regulation.md`).

Alternative: variable *delight* on top of reliable value, plus natural stopping points ("You're all caught up").

## 2. Loss Aversion
**Mechanism:** Losses loom larger than equivalent gains, so people work harder to avoid losing something they have than to gain something equal.

**Evidence:**
- **Origin:** prospect theory, Kahneman & Tversky (1979), *Econometrica* 47(2), 263–291.
- **The "about 2×" figure:** from Tversky & Kahneman (1992, *Journal of Risk and Uncertainty* 5), with a median loss-aversion coefficient of λ ≈ 2.25. That is a parameter fitted to risky choices, not a direct measure of felt pain.
- **Meta-analysis:** Brown, Imai, Vieider & Camerer (2024, *Journal of Economic Literature* 62(2); 607 estimates) put the average λ at about 1.96.
- **Critique:** Gal & Rucker (2018, *Journal of Consumer Psychology*) argue the effect depends heavily on context and is weak or absent at small stakes, without a salient reference point, or where inertia explains the result.

**Strength:** Strong on average, but context-dependent. Don't promise "2× the impact" for a streak message.

**App mechanics:**
- Show what the user would lose at trial end, in their own terms: "Keep your 14 saved workflows and 3 connected accounts."
- Streak freezes. Losing a streak is a loss; the freeze protects it.
- Frame downgrades around specific capabilities: "You'll lose version history beyond 7 days."
- Remind users of earned rewards before they expire, with honest dates.

**Boundary conditions:** It needs ownership first: users have to feel the thing is *theirs* (see the IKEA Effect and accumulated value). Over-used loss framing creates anxiety and reads as threat. Small-stakes losses barely register.

**Dark-pattern line:** Confirmshaming ("No thanks, I hate saving money"), threatening data deletion to block cancellation, and fake expiring offers. Alternative: neutral decline copy, honest statements of what changes, and a way to keep the data (export or a free tier).

## 3. Price Anchoring
**Mechanism:** The first number people consider becomes a reference point, and they adjust from it too little, so later prices are judged relative to it.

**Evidence:**
- **Origin:** Tversky & Kahneman (1974), "Judgment under Uncertainty: Heuristics and Biases," *Science* 185(4157), 1124–1131.
- **Robustness:** classic explicit anchoring is among the most robust findings in judgment research.
  - A 2026 meta-analysis (Schley & Weingarten, *Management Science*; 2,601 effect sizes) finds a large pooled effect (g ≈ 0.83) even after correcting for publication bias.
  - It replicated in Many Labs 1.
- **Incidental anchors fail:** ambient numbers with no explicit comparison largely fail to replicate, including for prices. Shanks et al. (2020, *Collabra*) found d ≈ 0 for incidental anchors, but large effects for explicit ones.

**Strength:** Strong for explicit anchors; weak or null for incidental ones.

**App mechanics:**
- Show the highest-value tier first or most prominently (Enterprise/Pro), so other tiers are judged against it.
- Show annual pricing with real savings next to monthly: "$96/yr — save $24 vs monthly."
- Anchor against the honest cost of the alternative: "A freelancer would charge ~$400 for this report."
- Make the comparison explicit; ambient numbers don't work.

**Boundary conditions:** Anchors must be explicit and plausible. Implausible anchors and expert buyers weaken the effect. Anchoring helps people judge value; it doesn't create willingness to pay where there's no perceived value.

**Dark-pattern line:** Fake or inflated "original" prices. These are unlawful:
- **US:** the FTC Guides Against Deceptive Pricing, 16 CFR 233.1, require a bona fide former price offered for a substantial period.
- **EU:** Art. 6a of the Price Indication Directive (via the Omnibus Directive) requires the prior price to be the lowest of the previous 30 days. The CJEU's *Aldi Süd* ruling (C-330/23, 2024) extended this to percentage discounts.

Alternative: anchor on real tiers, real savings, and real alternatives.

## 4. Reciprocity
**Mechanism:** Receiving an unsolicited, useful favor creates a felt obligation to give something back.

**Evidence:**
- **Theory:** Gouldner (1960), "The norm of reciprocity: A preliminary statement," *American Sociological Review* 25(2), 161–178.
- **Popular synthesis:** Cialdini, *Influence* (1984).
- **Lab study:** Regan (1971, *Journal of Experimental Social Psychology* 7(6)), the unsolicited-soda study.
- **Field experiment:** Falk (2007, *Econometrica* 75(5); ~10,000 charity letters). Donation frequency rose 17% with a small gift and 75% with a large one.
- **Boundary condition:** gifts made *conditional* ("get X when you donate") reduced giving compared with no gift (Newman & Shen 2012, *Journal of Economic Psychology*), probably by crowding out intrinsic motives.

**Strength:** Strong for unconditional gifts. Conditional incentives behave differently.

**App mechanics:**
- Deliver real value *before* any ask:
  - an interactive calculator or free diagnostic report before the email gate;
  - starter templates usable without an account;
  - a useful first result before the paywall.
- Make the ask *after* the value moment: "Glad that helped. Want us to save it to an account?"

**Boundary conditions:** The gift must be unconditional, useful, and personal enough to feel like a favor. "Free with signup" is a conditional incentive, not reciprocity. Gifts seen as bait trigger persuasion-knowledge resistance.

**Dark-pattern line:** "Free" gifts that silently start a paid trial, or a gift followed by a high-pressure ask. Alternative: a truly free gift with no strings, then a low-pressure, clearly optional ask.

## 5. FOMO (Fear of Missing Out)
**Mechanism:** People feel a pervasive unease that others are having rewarding experiences without them, which drives them to stay connected and to join.

**Evidence:**
- **Origin of the phrase:** "Fear of missing out" appears in marketing strategist Dan Herman's 2000 paper (*Journal of Brand Management* 7(5), 330–340). Herman says he observed it in mid-1990s focus groups; that 1996 date is self-reported. The acronym "FOMO" was popularized by Patrick McGinnis (2004).
- **Scientific definition:** Przybylski, Murayama, DeHaan & Gladwell (2013, *Computers in Human Behavior* 29(4), 1841–1848) defined and measured FoMO within self-determination theory, as "a pervasive apprehension that others might be having rewarding experiences from which one is absent."
- **Correlates:** higher FoMO goes with lower mood and life satisfaction. A meta-analysis links it to problematic phone use (Zhang et al. 2023, *BMC Psychology*; r ≈ 0.47 across 85 studies). These studies are mostly cross-sectional, so causality is unproven.

**Strength:** Moderate. The construct is well measured; the effects of FOMO-based design are mostly correlational.

**App mechanics:** Reserve FOMO for genuinely ephemeral *social* experiences:
- live cohort events ("Live Q&A starts in 20 min — 140 people joined");
- time-bound community challenges;
- real-time activity indicators in collaborative tools.
- Offer replays or summaries so missing out isn't punishing.

**Boundary conditions:** It is associated with anxiety, low mood, and problematic use, so turn it down for younger and vulnerable audiences. It is effective for social events and corrosive for routine use ("Your friends posted 12 times while you were away").

**Dark-pattern line:** Manufactured urgency, "everyone is doing this" pressure, and guilt-inducing re-engagement pushes. Alternative: real events, honest timing, and recaps for anyone who missed them.

## 6. IKEA Effect
**Mechanism:** People value things they helped build more than identical things they didn't. The proposed explanations are psychological ownership and the effort serving as a signal of one's own competence.

**Evidence:**
- **Original study:** Norton, Mochon & Ariely (2012), "The IKEA effect: When labor leads to love," *Journal of Consumer Psychology* 22(3), 453–460.
- **Completion is required:**
  - When participants built Lego sets that were then taken apart, the extra value disappeared.
  - People who finished assembling an IKEA box valued it at about 2.5× the bid of those who didn't finish.
- **Replications:**
  - Sarstedt, Neubert & Barth (2017, *Journal of Marketing Behavior*) replicated the effect and attribute it to psychological ownership.
  - Marsh, Kanngiesser & Hood (2018, *Cognition*) found the effect in 5-year-olds.
- **Open question:** why it happens is still disputed.

**Strength:** Moderate.

**App mechanics:**
- Let users name and configure their workspace.
- Let them pick 3 topics to "train" their feed.
- Have them build a first starter project from a template.
- Let them customize the dashboard layout during onboarding.
- Keep each step small and guaranteed to succeed, and show the result immediately ("Your workspace is ready").

**Boundary conditions:** The effect depends on finishing. A setup that is too long or that users fail at produces abandonment instead of attachment. Effort that feels like busywork, or that doesn't visibly shape the result, adds friction without adding love.

**Dark-pattern line:** Inflating setup effort only to raise switching costs. Alternative: make every customization step produce something the user visibly benefits from, and make it skippable with good defaults.

## 7. Decoy Effect (Asymmetric Dominance)
**Mechanism:** Adding a third option that the target beats on every attribute, but that does *not* clearly lose to the competitor, makes the target look like an obvious choice and raises its share.

**Evidence:**
- **Original study:** Huber, Payne & Puto (1982), "Adding asymmetrically dominated alternatives," *Journal of Consumer Research* 9(1), 90–98. Popularized by Ariely's *Predictably Irrational* with the *Economist* subscription example, which was a small classroom demonstration.
- **Replication debate:** in a 2014 exchange in the *Journal of Marketing Research*, Frederick, Lee & Baskin found the effect often fails with pictorial or real-world stimuli. Huber, Payne & Puto's reply, "Let's be honest about the attraction effect," conceded that it reliably appears mostly with numeric attributes and is probably uncommon in real markets in its strict form.

**Strength:** Mixed. It is reliable only under narrow conditions.

**App mechanics:**
- Three-tier SaaS pricing where the middle tier costs nearly as much as Pro but has clearly less on the same numeric attributes, e.g.:
  - Plus: $18 for 3 seats and 50 GB
  - Pro: $20 for 10 seats and 500 GB
- Use a comparison table with the same rows for every tier, so the dominance is visible at a glance.

**Boundary conditions:** It needs four things:
- comparable numeric attributes (seats, storage, credits);
- weak prior preferences;
- dominance that people see quickly;
- a decoy almost nobody actually picks.

It weakens with expert buyers, repeat purchases, and attributes that are hard to compare. Test it; don't assume it.

**Dark-pattern line:** Decoy tiers that don't actually exist or can't be bought, or tiers designed to confuse rather than clarify. Alternative: every tier is a real, purchasable plan that fits *some* customer, and the comparison table is honest.

## 8. Commitment and Consistency
**Mechanism:** After a small, voluntary, active commitment, people tend to act consistently with it and with the self-image it implies ("I'm someone who does this"). That makes a larger, related request more likely to succeed.

**Evidence:**
- **Foot-in-the-door:** Freedman & Fraser (1966), *Journal of Personality and Social Psychology* 4(2), 195–202.
- **Popular synthesis:** Cialdini, *Influence* (1984; later editions retitled *Influence: Science and Practice*; 2021 expanded edition).
- **Meta-analyses:** Beaman et al. (1983) and Burger (1999, *Personality and Social Psychology Review*) find the effect real but **small and variable**. Burger lists several possible processes and conditions under which it reverses.
- **Cognitive dissonance:** this is the classic theory (Festinger, 1957), but its own foundation is now shaky. A 39-lab replication by Vaidis et al. (2024, *Advances in Methods and Practices in Psychological Science*; ~4,900 participants) failed to reproduce the core induced-compliance effect. Credit self-perception and consistency rather than dissonance.

**Strength:** Moderate for foot-in-the-door (small effect); Mixed for the dissonance mechanism.

**App mechanics:**
- Micro-commitments before any heavy setup:
  - "Pick your goal for this week: 3 days / 5 days / every day."
  - "When should we remind you?"
  - "Which describes you?"
- Then make the bigger ask ("Connect your calendar so we can protect that time"), which follows naturally from the commitment.
- Echo the commitment back to them later: "You said 3 days this week. You're at 2."

**Boundary conditions:** The first request must be truly voluntary and connected to the second. Forced or trivial first steps don't carry over. A first ask that is too big causes refusal, and a mismatched second ask feels like bait-and-switch. Effects are modest, so don't build a funnel on them alone.

**Dark-pattern line:** Using a tiny "yes" to slip in an unrelated commitment, such as a free-tool signup that silently enrolls the user in a paid plan. Alternative: keep each ask visibly connected to the user's stated goal, and make every escalation explicit.

## 9. Sunk Cost Fallacy → Accumulated Value
**Mechanism:** Strictly, the sunk-cost fallacy is continuing to invest because of past costs that cannot be recovered, not because of future value.

**Evidence:**
- **Original study:** Arkes & Blumer (1985), "The psychology of sunk cost," *Organizational Behavior and Human Decision Processes* 35(1), 124–140.
- **Replications:** the effect replicates in registered reports, but usually with **smaller** effects. Examples are Petrov et al. (2023, *International Review of Social Psychology*) and Zhu & Feldman (2024, a Peer Community In Registered Reports submission; publication status unconfirmed). Some economic experiments fail to find it (e.g., Friedman et al. 2007).
- **New in 2026:** Bogdanov et al. (*Cognition* 275, article 106628) find a sunk-cost effect for prior mental effort.

**Strength:** Moderate.

**Labeling note, which matters for advice:** most retention from accumulated app data is **not** sunk cost. Playlists, history, learned preferences and analytics keep delivering value only if the user stays, so they are a forward-looking *switching cost*. Psychological ownership and the endowment effect (Principle 6) are also at work. Reserve "sunk cost" for truly unrecoverable spending, such as an already-paid annual plan. Using the right label steers teams toward building compounding value rather than guilt.

**App mechanics:**
- Make accumulated value visible:
  - "Your 214 saved recipes"
  - "18 months of sleep trends"
  - "Your model has learned 1,400 of your preferences"
- At cancellation, show what the user has built and offer to keep it: pause, downgrade to a free tier that keeps the data, or export.

**Boundary conditions:** Value has to compound for real. Showing a pile of data the user doesn't use reminds them the product isn't useful.

**Dark-pattern line:** Data hostage: blocking or degrading export, deleting data on downgrade without warning, or a guilt-laden cancellation flow. It is also a legal risk under GDPR data portability (Art. 20) and the EU Data Act's switching rules (see `regulation.md`). Alternative: one-click full export, plus retention earned through compounding value.

## 10. Endowed Progress Effect
**Mechanism:** People who feel they have already made progress toward a goal are more likely to finish it and finish faster. Motivation rises as the goal gets closer (the goal-gradient).

**Evidence:**
- **Original study:** Nunes & Drèze (2006), "The endowed progress effect," *Journal of Consumer Research* 32(4), 504–512.
  - Car-wash loyalty cards: a 10-stamp card with 2 stamps pre-filled was completed about 34% of the time, versus about 19% for an 8-stamp blank card. The total effort required was identical. (The completion rates come from a secondary source.)
  - The paper's own moderators are whether a **reason** is given for the head start and the **unit** in which progress is shown.
- **Goal-gradient roots:** Hull (1932), *Psychological Review* 39(1), 25–43.
- **Closest conceptual replication:** Kivetz, Urminsky & Zheng (2006, *Journal of Marketing Research* 43(1)), a coffee-card goal-gradient study.
- **Gap:** no large direct replication was found.

**Strength:** Moderate.

**App mechanics:**
- An onboarding checklist that opens at 2/6 with things the user really did: "Account created ✓", "Email verified ✓".
- Pre-populate a starter workspace or template so users finish rather than start from zero.
- Show progress in meaningful units ("2 of 5 lessons"), not abstract percentages.
- Give a reason for the head start ("You've already completed sign-up").

**Boundary conditions:** The endowed steps should match real actions or carry a credible reason. Unexplained "free" progress is weaker. Very long checklists dilute the effect.

**Dark-pattern line:** Fake progress bars that stall at 90% to pressure an upgrade, or invented "steps". Alternative: progress that reflects real completed actions, and a checklist that can be dismissed.

## 11. Curiosity Gap
**Mechanism:** Curiosity is a felt information gap. It is strongest when a person knows enough to see what is missing but doesn't yet have the answer.

**Evidence:**
- **Theory:** Loewenstein (1994), "The psychology of curiosity: A review and reinterpretation," *Psychological Bulletin* 116(1), 75–98, a theoretical review.
- **Partial knowledge:** Kang et al. (2009, *Psychological Science* 20(8)) found curiosity peaks at intermediate confidence. Cite this study for the "partial context" claim.
- **Headlines in the field:** Banerjee & Urminsky (2025, *Marketing Science* 44(3)) analyzed thousands of Upworthy A/B tests. Specific forward-referencing headlines raised clicks; question-style and "how-to" headlines lowered them. All effects were small.
- **Trust:** evidence that clickbait broadly *erodes trust* is weak. Munger et al. (2020, *Public Opinion Quarterly*) found no trust effect. Some work finds exaggerated headlines lower comprehension.

**Strength:** Moderate for the core effect; Mixed for the headline and trust effects.

**App mechanics:**
- Specific teaser insights: "2 of your habits strongly correlate with better sleep — tap to see which."
- Weekly report previews that show the headline number but not the breakdown.
- Progressive disclosure in onboarding.
- Notification copy that names a specific, relevant gap.

**Boundary conditions:** The gap has to be specific and personally relevant, and the payoff has to deliver. Vague teasers ("You won't believe…") are weak. Payoffs that disappoint teach users to ignore the next teaser; this is a habituation risk even if the evidence on trust is mixed.

**Dark-pattern line:** Locking information the user needs, such as their own data or a safety alert, behind a teaser or paywall, or teasers that don't pay off. Alternative: tease *insights*, never essential information, and always deliver what was promised.

## 12. Framing Effect
**Mechanism:** Logically identical information leads to different choices depending on how it is described: gains versus losses, positive versus negative attributes, or what you gain by acting versus what you lose by not acting.

**Evidence:**
- **Original study:** Tversky & Kahneman (1981), "The framing of decisions and the psychology of choice," *Science* 211(4481), 453–458.
- **Replications:** the "Asian disease" risky-choice problem replicated in Many Labs 1 (Klein et al. 2014, d≈0.60). A different problem from the same paper replicated in Many Labs 2 at less than half the original size.
- **Distinguish the framing type.** Levin, Schneider & Gaeth (1998, *Organizational Behavior and Human Decision Processes* 76(2)) separate:
  - **risky-choice framing**, e.g., gambles;
  - **attribute framing**, e.g., "80% lean" vs "20% fat";
  - **goal framing**, e.g., "protect your work" vs "don't lose your work".

  Most app copy is attribute or goal framing, so cite that literature, not the Asian disease problem.

**Strength:** Strong for risky-choice and attribute framing; Moderate for goal framing, where the effects vary.

**App mechanics:**
- Goal-frame safety and backup prompts around loss prevention: "Protect your unsaved work — turn on auto-backup."
- Frame productivity features around gains: "Reclaim ~4 hours a week."
- Attribute-frame stats positively when accurate: "92% of your sessions hit your goal."
- A/B test frames rather than assuming one wins.

**Boundary conditions:** Framing effects shrink when users are experts, highly involved, or see both frames. A loss frame used too often reads as fear-mongering.

**Dark-pattern line:** Frames that mislead about the facts, such as "Only $1/day" hiding an annual lock-in, or fear framing that exaggerates real risk. Alternative: every frame is literally true and the key terms are visible.

## 13. Loading the Trigger
**Mechanism:** A user who invests something during a session (data, preferences, a schedule, a follow) makes the next external prompt more personally relevant, and so more likely to bring them back.

**Evidence:**
- **Source:** a practitioner framework from Nir Eyal's *Hooked* (2014), Investment phase ("loading the next trigger").
- **Grounding:** B.J. Fogg's Behavior Model, "A behavior model for persuasive design," Persuasive '09 (2009). The 2009 paper calls it Motivation × Ability × **Trigger** (B = MAT); Fogg later renamed Trigger to **Prompt** (B = MAP), as used in *Tiny Habits* (2019/2020). [Exact rename date unverified]
- **Direct tests:** none of "loading the trigger" as a distinct effect.

**Strength:** Practitioner. The adjacent evidence is strongest for implementation intentions (see Adjacent levers) and self-chosen reminder times (Singh et al. 2024; see Principle 20).

**App mechanics:**
- Right after a reward moment, ask for one small investment that improves the next prompt:
  - "When do you usually do this? We'll nudge you then."
  - "Follow 3 creators to get their new posts."
  - "Save this search to get alerts."
- Make the next notification use what they invested: "Your 7:30 run — 12°C and dry."

**Boundary conditions:** It works only if the prompt that follows delivers value. Asking for investment before the user has had any reward feels like a toll. Generic notifications waste the investment.

**Dark-pattern line:** Collecting investment mainly to justify high-frequency notifications, or making it hard to change or turn off the prompts. Alternative: user-controlled timing and frequency, honored strictly, and one-tap snooze or off.

## 14. Fresh Start Effect
**Mechanism:** Temporal landmarks (Mondays, the start of a month, birthdays, holidays, anniversaries) create a psychological break from past failures, so people are more likely to start goal-directed behavior around them.

**Evidence:**
- **Original study:** Dai, Milkman & Riis (2014), "The fresh start effect: Temporal landmarks motivate aspirational behavior," *Management Science* 60(10). Three archival field studies: searches for "diet", gym visits, and goal commitments.
- **Follow-up:** Dai, Milkman & Riis (2015, *Psychological Science*) found landmarks work when framed as new beginnings.
- **Robustness gap:** no independent preregistered replication or meta-analysis was found. The 2021 Milkman et al. gym megastudy (*Nature*) did not test a fresh-start condition, so it is not evidence either way.

**Strength:** Moderate. The field evidence is consistent but has not been independently stress-tested.

**App mechanics:**
- Time re-engagement for lapsed users to Monday mornings or the 1st of the month: "New week, clean slate — want to restart your 3-day goal?"
- Monthly or annual milestone reviews.
- A goal-setting flow on account anniversaries or birthdays (opt-in).
- Weekly targets that reset on Mondays.

**Boundary conditions:** It helps *starting* more than *sustaining*. Pair it with habit mechanics. Overusing "fresh start" messaging every week dilutes the landmark.

**Dark-pattern line:** Using landmarks to push upgrades or create guilt about past lapses. Alternative: frame the landmark as an invitation, with no reference to past failure.

## 15. Tamagotchi Effect
**Mechanism:** People form an emotional attachment to, and feel responsible for, a digital creature or object whose state depends on their care.

**Evidence:**
- **Name:** a practitioner term after Bandai's Tamagotchi virtual pet (created by Aki Maita of Bandai and Akihiro Yokoi of WiZ; released in Japan in 1996). The term has little academic use.
- **Kindchenschema:** Konrad Lorenz's baby schema (1943, *Zeitschrift für Tierpsychologie*): cute, infant-like features trigger caregiving.
- **Parasocial interaction:** Horton & Wohl (1956, *Psychiatry* 19(3)).
- **Zeigarnik:** often cited for unfinished care tasks staying in memory (Zeigarnik 1927, *Psychologische Forschung*). A 2025 meta-analysis (Ghibellini & Meier, *Humanities and Social Sciences Communications* 12) found **no general memory advantage** for unfinished tasks, but a reliable tendency to **resume** them (the Ovsiankina effect). Cite resumption, not memory.
- **Most relevant app evidence:** Silverman & Barasch (2023, *Journal of Consumer Research* 49(6), seven studies). Highlighting an intact streak raises later engagement, while a broken streak lowers it. The drop is larger when people blame themselves and smaller when the streak can be repaired.
- **Gap:** no peer-reviewed retention studies on Forest or Duolingo were found.

**Strength:** Practitioner. The streak-break evidence is Moderate.

**App mechanics:**
- A companion or object whose state reflects the user's activity: a growing tree (Forest), an evolving avatar, a garden that blooms with check-ins, or a mascot on the home-screen widget (Duolingo).
- Positive states for activity; neutral "resting" states for lapses.
- Easy repair or revival.

**Boundary conditions:** Punishing states (dying, crying, withering) produce guilt. After a "death", users often quit for good rather than restart. The effect is stronger for some audiences, such as children, which raises the ethical stakes.

**Dark-pattern line:** Guilt-trip companions ("Duo is sad you left"), irreversible deaths, or emotional pressure aimed at minors. Alternative: companions that wait or nap and never die, streak repair, and celebrating return rather than punishing absence.

## 16. Scarcity
**Mechanism:** Scarce things seem more valuable. Three explanations are in play:
- commodity theory: scarcity signals value;
- scarcity as a signal of quality or popularity;
- psychological reactance: when a choice is being taken away, people want it more.

**Evidence:**
- **Reactance theory:** Brehm (1966), *A Theory of Psychological Reactance*.
- **Commodity theory:** Brock (1968).
- **Popular synthesis:** Cialdini, *Influence* (1984).
- **Classic study:** Worchel, Lee & Adewole (1975), the cookie-jar study, *Journal of Personality and Social Psychology* 32(5).
- **Meta-analyses:**
  - Lynn (1991, *Psychology & Marketing*).
  - Barton, Zlatevska & Oppewal (2022, *Journal of Retailing* 98(4); 416 effect sizes from 131 studies), which reports boundary conditions:
    - demand-based scarcity ("selling fast") works best for utilitarian products;
    - supply-based scarcity ("limited edition") works best for experiences;
    - time-limited offers work best for high-involvement purchases.
- **Mechanism:** reactance is not the main one; it applies mainly when an option is being removed.
- **Fake timers:** a 2023 CHI study found people saw deceptive countdown timers as manipulative, and the timers added no clear lift beyond the discount itself. Mathur et al. (2019, CSCW) document how widespread they are.

**Strength:** Strong for real scarcity; the trust cost of fake scarcity is Moderate.

**App mechanics:**
- Genuine invite-only betas.
- Capped cohort seats ("12 of 30 spots left in the March cohort"), but only if true.
- Real deadlines for real events.
- Early-access windows with a stated reason ("We're onboarding in batches to keep support fast").

**Boundary conditions:** It must be credible. Users increasingly recognize evergreen timers. Pressure on low-involvement, repeat purchases tends to irritate.

**Dark-pattern line:** Fake countdown timers, timers that reset, "only 2 left" for unlimited digital goods, false "X people viewing". UK regulators are actively investigating fake time-limited offers (see `regulation.md`). Alternative: real limits with the reason stated, or no scarcity claim at all.

## 17. Status
**Mechanism:** People seek visible markers of rank, mastery, or exclusivity within groups they value, and will put in effort to earn and display them.

**Evidence:**
- **Conspicuous consumption:** Veblen (1899), *The Theory of the Leisure Class*.
- **Positional goods:** a separate concept from Hirsch (1976), *Social Limits to Growth*. (Often misattributed to Veblen.)
- **Status as a motive:** Anderson, Hildreth & Howland (2015, *Psychological Bulletin* 141(3)) review evidence that the desire for status is a fundamental human motive.
- **Badges:** Anderson, Huttenlocher, Kleinberg & Leskovec (2013, WWW '13) show Stack Overflow users change behavior as they approach a badge.
- **Visibility (indirect evidence):** when GitHub removed public streak counters, long streaks were abandoned and weekend activity fell (Moldon, Strohmaier & Wachs, ICSE 2021). No randomized test of public versus private badges was found.

**Strength:** Moderate.

**App mechanics:**
- Earned contributor badges shown next to the user's name.
- Tiered community roles that carry real privileges (moderation, early access).
- Visible mastery levels on profiles.
- "Top 5% of contributors this month" that the user can share.

**Boundary conditions:** Status has to be *visible to peers who matter* and *earned*. Cosmetic badges nobody sees, or ones everyone gets, are worthless. Status competition can demotivate the bottom of the distribution, so consider relative tiers or personal-best framing.

**Dark-pattern line:** Selling status that pretends to be earned, or status ladders that push compulsive grinding, especially for minors. Alternative: transparent criteria, with paid perks clearly labeled as paid.

## 18. Social Proof
**Mechanism:** When unsure, people look at what others do to work out what is correct (informational influence). They also go along to fit in (normative influence). Both are stronger when the others seem similar to them.

**Evidence:**
- **Informational influence:** Sherif (1935, *Archives of Psychology* 27(187)), the autokinetic studies.
- **Normative influence:** Asch (1951 chapter in Guetzkow, ed., *Groups, Leadership and Men*; full report 1956, *Psychological Monographs* 70(9)). The informational/normative distinction is from Deutsch & Gerard (1955).
- **Popular synthesis:** Cialdini, *Influence* (1984).
- **Similar others:** Goldstein, Cialdini & Griskevicius (2008, *Journal of Consumer Research* 35(3)), the hotel-towel study. Replication is mixed: Bohner & Schlüter (2014) failed to replicate it, and a Bayesian pooling (Scheibehenne et al. 2016) favored a modest overall effect. The "same-room" similarity detail is the shakiest part.
- **Backfire:** Cialdini et al. (2006, *Social Influence*; the Petrified Forest field experiment) showed that publicizing how common an undesired behavior is increases it. Schultz et al. (2007, *Psychological Science*) show the boomerang effect and how an approval cue prevents it.

**Strength:** Strong for the general effect; Mixed for the specific similarity manipulations.

**App mechanics:**
- Segment-matched proof: "Used by 4,200 indie iOS developers", shown to users who said they are iOS developers.
- Live template popularity ("Most used this week").
- Peer benchmarks ("Teams your size send 3 reports a week").
- Testimonials from users with the same role.

**Boundary conditions:** Low numbers are negative proof. Hide counts until they're credible ("0 reviews" hurts), and use qualitative proof first. Don't publicize undesired norms ("Most users never finish setup!"). Pair descriptive norms with approval.

**Dark-pattern line:** Fabricated counts or reviews, cherry-picked testimonials presented as typical, or fake "live activity". Fake reviews are now explicitly regulated in the US and UK (see `regulation.md`). Alternative: real, verifiable numbers and representative reviews.

## 19. Social Currency
**Mechanism:** People share things that make them look smart, capable, in-the-know, or interesting to their network. Sharing is self-presentation.

**Evidence:**
- **Social and cultural capital:** Bourdieu (1986), "The Forms of Capital," in Richardson (ed.), *Handbook of Theory and Research for the Sociology of Education* (German original 1983). This is the sociological root.
- **STEPPS:** Berger (2013), *Contagious*, a popular synthesis. Social Currency is the first element of STEPPS: Social Currency, Triggers, Emotion, Public, Practical Value, Stories.
- **Virality:** Berger & Milkman (2012, *Journal of Marketing Research* 49(2)) found that high-arousal and positive content is shared more.
- **Example:** Spotify Wrapped grew out of 2015's "Year in Music", launched as Wrapped in December 2016, and moved into the app in 2019.

**Strength:** Moderate. The core sharing findings replicate; STEPPS is a practitioner synthesis.

**App mechanics:**
- Shareable year-in-review or month-in-review cards.
- Clean benchmark cards ("Top 3% fastest load time").
- Insider invite codes.
- Achievement cards designed for the platform where they'll be shared (story aspect ratio, minimal branding, the user's own accomplishment front and center).

**Boundary conditions:** The artifact has to flatter the *sharer*, not advertise the app. Heavy branding kills sharing. Anything that exposes private data is a liability, so default to aggregate, user-curated content.

**Dark-pattern line:** Auto-posting to social accounts, sharing that requires contact-list upload, or share cards that reveal more than the user realizes. Alternative: explicit preview-and-edit before every share.

## 20. Identity-Based Habits
**Mechanism:** People infer who they are partly by watching what they repeatedly do (self-perception). Small, repeated, visible actions become evidence for an identity ("I'm someone who writes daily"), and identity in turn supports the behavior.

**Evidence:**
- **Self-perception theory:** Bem (1967, *Psychological Review* 74(3)) and Bem (1972, *Advances in Experimental Social Psychology* vol. 6).
- **Popular synthesis:** James Clear, *Atomic Habits* (2018), not research.
- **Noun-label framing is contested:**
  - Bryan, Walton, Rogers & Dweck (2011, PNAS) found "be a voter" raised turnout more than "vote".
  - Gerber, Huber, Biggers & Hendry (2016, PNAS) found no effect in a larger replication.
  - Bryan, Yeager & O'Brien (2019, PNAS) dispute the replication, and a correction followed in 2021.
- **A related effect replicates:** "Don't be a cheater" (Bryan, Adams & Monin 2013, *Journal of Experimental Psychology: General*) replicated with smaller effects (Guo et al. 2020 Registered Report).
- **How long habits take:**
  - Lally et al. (2010, *European Journal of Social Psychology*): median **66 days**, range 18–254. Not 21.
  - Singh et al. (2024, *Healthcare* 12(23); 20 studies, 2,601 people): medians of 59–66 days; morning and self-chosen habits were stronger.
  - Wood & Neal (2007, *Psychological Review*): habits are cued by stable context.

**Strength:** Moderate for self-perception and context-cued habits; Mixed for identity labels alone.

**App mechanics:**
- Onboarding asks who the user wants to become ("Someone who runs 3× a week"), not just a vanity target.
- Each tiny action is shown as a "vote" for that identity: "That's 14 runs — that's what runners do."
- Show a cumulative total that never resets alongside any streak.
- Anchor habits to a stable context or time the user chose ("after morning coffee").
- Set expectations honestly: "Most habits take about two months to feel automatic."

**Boundary conditions:** Identity framing without concrete, verifiable small actions is weak, so always pair the label with tiny trackable behaviors. Identity language can backfire when the user lapses ("I guess I'm not a runner"), so frame lapses as normal.

**Dark-pattern line:** Using identity to shame ("Real writers don't skip days") or tying identity to paying ("Pros upgrade"). Alternative: identity supported by the user's own evidence, with compassionate lapse handling.

---

## Adjacent levers

These are not among the 20, but they are well-evidenced tools that often fix **Ability** and **Prompt** problems better than motivation tactics. They come from the general behavioral-economics literature and were not re-verified in this pass.

- **Smart defaults / status quo bias:** people tend to stick with pre-selected options (Samuelson & Zeckhauser 1988; Johnson & Goldstein 2003, organ-donor defaults; Jachimowicz et al. 2019 meta-analysis: a substantial average effect with wide variation). *Use:* pre-select the setting most users would choose themselves, such as sensible notification times or a recommended template. *Line:* never default users into paid add-ons, data sharing, or marketing; that is illegal in many places (see `regulation.md`).
- **Choice overload:** large choice sets *can* reduce choosing (Iyengar & Lepper 2000, the jam study), but meta-analyses find the average effect is near zero and depends on moderators such as decision difficulty and unclear preferences (Scheibehenne, Greifeneder & Todd 2010; Chernev, Böckenholt & Goodman 2015). *Use:* curate 3 recommended options plus "see all" when users are new or unsure.
- **Implementation intentions:** "When X happens, I will do Y" plans substantially raise follow-through (Gollwitzer 1999; Gollwitzer & Sheeran 2006 meta-analysis, a medium-to-large effect). *Use:* "When will you do this? Pick a time and place." This pairs with Loading the Trigger (13).
- **Present bias / hyperbolic discounting:** people over-weight immediate costs and rewards (Laibson 1997; O'Donoghue & Rabin 1999). *Use:* give an immediate payoff for actions whose benefit comes later (an instant insight after logging), and cut the effort of the first step.
