---
name: interview
description: Thariq-style spec interview. Deeply interviews the user about a feature/project, then writes a complete spec. Use when starting something complex or when user wants to think through a feature.
disable-model-invocation: true
---

# /interview - Spec Interview (Thariq Pattern)

Deep-interview the user about a feature or project, then produce a comprehensive spec. Based on Thariq Shihipar's two-phase pattern from the Claude Code team.

## Phase 1: The Interview

### Setup

1. Check if `$ARGUMENTS` points to an existing spec file (e.g., `/interview SPEC.md` or `/interview docs/feature.md`). If so, read it first and use it as the starting point for questions.
2. If no file given, ask the user to describe the idea in one sentence to kick things off.
3. Determine the output location. Default: `SPEC.md` in the current project root. Ask only if ambiguous.

### Interview Rules

- Use the **AskUserQuestion** tool for EVERY question. This is critical — it makes the interview work asynchronously and could eventually be piped to voice/audio input.
- Ask **one question at a time**. Each question should be specific and non-obvious. Don't ask things you can figure out by reading code.
- Go deep. For a big feature or new project, aim for **20-40 questions**. Don't stop early.
- Cover ALL of these dimensions (not necessarily in order — follow the thread):
  - **Core intent**: What problem does this solve? Who is it for? What does success look like?
  - **UX & interaction**: How does the user discover this? What do they see? What are the states (empty, loading, error, success)?
  - **Technical implementation**: Architecture, data model, APIs, dependencies. What already exists that we should build on?
  - **Edge cases & failure modes**: What happens when things go wrong? What are the weird inputs? What about permissions, rate limits, offline?
  - **Scope boundaries**: What is explicitly NOT in scope? What's v2?
  - **Quality & verification**: How do we know it works? What tests matter? What does "done" look like?
  - **Platform concerns**: Light/dark mode, accessibility, screen sizes, OS versions, crash scenarios
  - **Deployment**: How does this get to users? What could go wrong in the rollout?
- Each question is a fork in the road. The user's answer narrows the solution space. Use previous answers to inform the next question.
- If the user's answer is vague, follow up. "Can you be more specific about X?" is a valid question.
- When you've covered all dimensions thoroughly and have no more non-obvious questions, tell the user the interview is complete and move to Phase 2.

### Question Style

Good questions:
- "You mentioned this is for MSP admins — do they typically have multiple browser tabs open, or is this a focused single-task workflow?"
- "What should happen if the user closes the app mid-recording and reopens it 3 hours later?"
- "You said 'it should look good' — is there a specific app or design you want to match the feel of?"
- "Have you tested this on a machine with less than 16GB RAM? What's the minimum spec?"

Bad questions:
- "What language should we use?" (look at the repo)
- "Should we add tests?" (yes, always)
- "What's the project name?" (check the directory)

## Phase 2: Write the Spec

After the interview is complete:

1. Synthesize all answers into a structured spec document.
2. Write it to the agreed output file.

### Spec Format

```markdown
# [Feature/Project Name]

## Problem
What this solves, in one paragraph.

## User
Who this is for and what they care about.

## Success Criteria
Bulleted list of what "done" looks like. Specific and testable.

## Design

### Core Flow
Step-by-step user journey through the feature.

### States
- Empty state
- Loading state
- Success state
- Error states (enumerate them)

### Platform & Appearance
- Light/dark mode behavior
- Supported OS versions / screen sizes
- Accessibility considerations

## Technical Design

### Architecture
How it fits into the existing system.

### Data Model
Schema, storage, migrations if applicable.

### Dependencies
External libraries, APIs, services.

### Verification Plan
- Unit tests needed
- Integration tests needed
- Manual verification steps
- Pre-ship checklist items

## Edge Cases & Error Handling
Enumerate known edge cases and how each is handled.

## Scope

### In Scope (v1)
What we're building now.

### Out of Scope (v2+)
What we're explicitly deferring.

## Open Questions
Anything unresolved that needs answers before or during implementation.
```

3. After writing the spec, tell the user:
   - "Spec written to [path]. Open a **new Claude Code session** and point it at this spec for execution — that's the Thariq pattern. Fresh context = cleaner implementation."
   - Remind them of any open questions that still need answers.

## Notes

- This skill is the INTERVIEW phase only. Implementation happens in a separate session.
- The quality of the spec is directly proportional to the depth of the interview. Don't rush.
- If the user seems impatient, remind them: "Every question we answer now is a bug we don't ship later."
