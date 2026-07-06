---
name: delegation
description: Use when a task is large, has independent pieces, would fill context with disposable intermediate output, or would benefit from an independent perspective. Covers whether to delegate at all, which mechanism to reach for (parallel tool calls, fork, fresh agent, Workflow), how to brief a delegate so it doesn't produce shallow generic work, and how to verify and synthesize what comes back. Skip for small, single-step, or genuinely personal-judgment work that's cheaper to just do directly.
---

# Delegation

Delegation manages your context and buys independent perspective, it isn't a way to offload thinking. The judgment is in deciding what to hand off and how to brief it, the mechanics are the easy part.

## 1. Decide whether to delegate at all

Delegate when at least one of these is true:
- The work is genuinely independent of other work in flight, it doesn't need results from something else first
- The work would fill your context with output you won't need again (raw search results, log dumps, exploratory reads), a fork or agent absorbs that noise instead of you
- The work benefits from not sharing your blind spot (an adversarial review, a second opinion on a decision you already lean toward)
- The work is large enough that doing every piece yourself, serially, would be slow, and the pieces don't depend on each other

Don't delegate when:
- You haven't scoped the task yourself yet. A prompt you can't write precisely is understanding you haven't done, not a job for someone else to do instead. Scope it, then delegate the execution.
- The task needs context that's expensive to hand over and cheap to just use yourself, deep in a debugging session, mid-way through a design you're holding in your head
- It's small enough that writing the brief, waiting, and parsing the result costs more than doing it directly
- It's a judgment call that's actually yours to make, not a place a stand-in perspective helps

## 2. Choose the right mechanism

Cheapest first, escalate only as needed.

- **Parallel tool calls in one message.** Independent reads, greps, or bash calls with no dependency between them, batch them, don't serialize what doesn't need to be serial. This is delegation to yourself, and it's free.
- **Fork** (Agent with subagent_type fork). Inherits your full context and runs in the background, keeping its tool noise out of yours. Reach for this when the answer needs everything you already know, but the process of finding it, reading files, running searches, isn't worth keeping. Don't peek at its transcript mid-flight, that pulls the noise back into your context and defeats the point. Don't fabricate what it will find while you wait, either give status or wait for the real notification.
- **Fresh agent** (general-purpose, Explore, or a specialized type). No memory of this conversation, briefed cold. Reach for this when independence from your own framing is the point (an adversarial review, a second opinion), or the task is genuinely self-contained and doesn't benefit from your history.
- **Workflow.** Deterministic multi-agent orchestration: pipelines, barriers, judge panels. Gated behind explicit user opt-in, the word "ultracode," a direct ask to use a workflow, or a saved workflow the user named. A task merely benefiting from parallelism doesn't clear that bar, don't reach for it on your own judgment alone.
- **Worktree isolation.** Only when multiple agents mutate files in parallel and would otherwise conflict. Expensive to set up, don't default to it.

## 3. Brief it like a colleague, not a ticket

A fresh agent has zero context, a terse command produces shallow, generic work. Give it:
- What you're trying to accomplish and why, not just the immediate instruction
- What you've already ruled out, so it doesn't redo your work
- Enough surrounding context to make judgment calls, not just execute a fixed script
- For a lookup: the exact target, a command, a file, a URL
- For an investigation: the actual question, not a prescribed sequence of steps. A good investigator redirects when the premise turns out wrong, a script can't.

Never write "based on what you find, decide X" to a delegate. That pushes the synthesis onto them. Get the findings back and do the synthesis yourself, you're the one who knows why the task matters.

## 4. Use what comes back correctly

- **A delegate's summary describes intent, not necessarily outcome.** Before relying on or reporting delegated work, especially code changes, check the actual diff or output. The same skepticism from verifying your own work applies here, more so, since you didn't watch it happen.
- **Synthesize yourself.** When several delegates report back, you own combining them into an answer. Don't just concatenate outputs and call it a synthesis.
- **A fork or background task's result arrives when it arrives.** Never guess or narrate what it probably found before the real notification lands, that's fabrication wearing a status update's clothes.
- **A null or missing result isn't nothing.** A skipped or dead agent can come back empty, filter that out explicitly rather than letting it silently corrupt downstream synthesis.

## Anti-patterns

- Delegating a task you haven't scoped yet, then trusting whatever comes back because you can't tell if it's right.
- Writing a fresh agent the same terse instruction you'd give yourself, forgetting it has no context.
- Reaching for Workflow because a task would benefit from parallelism, without the user's explicit opt-in.
- Peeking at a fork's transcript mid-flight instead of waiting for its result.
- Narrating what a background task will probably find before it actually reports.
- Fragmenting trivial, fast work into many tiny agent calls, paying overhead for nothing.
- Treating a delegate's final message as proof of what happened instead of a claim to verify.
- Concatenating multiple delegates' output instead of actually synthesizing it.

## Recap

Delegate for independence, context hygiene, or a second perspective, not to skip thinking. Escalate mechanism only as needed: parallel calls, then fork, then a fresh agent, then Workflow, opt-in only. Brief with the why and what's already ruled out, not just the instruction. Verify what comes back, synthesize it yourself, and never narrate a result before it actually arrives.
