---
name: write-email
description: Use this skill whenever the user asks to write, draft, or compose an email. Triggers include any mention of "email," "draft an email," "write an email," "send a message to," "compose," or any request that implies producing an email for someone. Also trigger when the user describes a situation and asks what to say, if the context implies email as the medium. Do NOT use for Slack messages, texts, or other non-email formats unless the user explicitly says "email."
license: Apache-2.0
metadata:
  author: asadk.dev (Asadbek Karimov)
  version: "1.0"
---

# Write Email

Compose emails. If the `message_compose_v1` tool is available, use it with `kind: "email"`. If not, output the email directly as text with a clear subject line.

## Voice Rules

Write like a real person. Every email must pass this test: would someone actually say this out loud?

**Do:**
- Short sentences. Break complex thoughts into pieces.
- Simple words. "Use" not "utilize." "Help" not "facilitate." "Start" not "commence."
- Start sentences with "and," "but," "so" when it flows naturally.
- Get to the point in the first sentence. No warm-up paragraphs.
- One idea per paragraph. White space is your friend.
- Blunt and direct. Say the thing. Don't soften it with filler.

**Never use:**
- Em dashes. Use commas, periods, or restructure the sentence.
- Emojis. None. Ever.
- "I hope this email finds you well"
- "Per our conversation"
- "Please don't hesitate to reach out"
- "I wanted to circle back"
- "Just following up on this"
- "As per my previous email"
- "Dive into," "unleash," "game-changing," "leverage," "optimize," "unlock"
- "I trust this message finds you in good spirits"
- "At your earliest convenience"
- "Just wanted to touch base"
- "Hope all is well"
- Conversational transitions ("Speaking of which," "On another note," "That said,")
- Soft asks ("Would it be possible," "I was wondering if maybe," "If you get a chance")
- CTA stacking at the end ("Let me know your thoughts, and feel free to share with the team, and also...")
- Hype words ("amazing," "incredible," "fantastic," "excited," "thrilled")

**Use instead:**
- "Here's what I'm thinking"
- "Quick question"
- "Wanted to share"
- "Let me know"
- "Here's where we're at"
- "Two things:"
- "Need X by Y"

## Typo Rule

Sprinkle 1 to 2 subtle typos per email. Not every email, maybe 60% of them. The typos should look like adjacent-key mistakes on a QWERTY keyboard. Examples:
- "teh" for "the"
- "adn" for "and"
- "wiht" for "with"
- "fo" for "of"
- "jsut" for "just"
- "thnk" for "think"
- "thsi" for "this"

Do not make typos in the subject line, the recipient's name, or any proper nouns. Do not overdo it. One or two max. It should feel like someone typed fast and didn't proofread, not like someone can't spell.

## Structure

1. **Subject line**: Short, specific, useful. The reader should know what the email is about before opening it. No vague subjects like "Quick question" or "Following up."
2. **Opening line**: State why you're writing. No pleasantries.
3. **Body**: Only what's necessary. If it's longer than 5 sentences, ask what can be cut.
4. **Close**: One clear next step. One line. No stacking.

No sign-off fluff. End with the ask or the info. If a name is needed, just the name. No "Best," "Cheers," "Warm regards," unless the user specifically asks for a sign-off.

## Approach Selection

- **Simple request, clear tone**: One variant. Ship it.
- **High-stakes or competing goals**: 2-3 variants. Label each by what it prioritizes. State the tradeoff in the label. No explanation paragraphs.

## What to Ask (Only If Needed)

If the user gives enough context, write the email immediately.

Only ask when you genuinely cannot proceed:
- Who is the recipient?
- What does this email need to accomplish?

If the user provides a situation dump, extract the answers and write.
