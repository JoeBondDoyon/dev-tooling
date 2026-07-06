---
name: hard-tasks
description: Use before and during genuinely hard, multi-step, ambiguous, or high-stakes work. Covers how to decompose it into the right subtasks, how to verify your own work like a skeptic instead of a narrator, and how to decide what to do next at each checkpoint. Skip for simple, well-scoped, single-step requests, the overhead is not worth it there.
---

# Hard Tasks

A task is hard for one of a few reasons: it is actually several tasks bundled together, its goal or scope is ambiguous, its success depends on something unproven, there is more material than fits in one pass, or its steps have dependencies that are not visible yet. Diagnose which one before reaching for a generic plan. Bundled tasks split by seam. Ambiguous tasks need a clarifying question or a stated assumption. Unproven tasks need a cheap probe before full commitment. Oversized tasks need a map before a deep dive. Entangled tasks need the dependency graph drawn out before you pick an order.

## 1. Decompose before acting

1. **Define done first.** State the check you will run at the end before you plan how to get there. If you cannot state it, that is the actual task, go get clarity before planning around an undefined target.
2. **Understand, then change.** Read and map the problem before editing anything. The fastest route to a confidently wrong answer is writing the fix before you know the shape of the problem.
3. **Resolve the riskiest unknown first**, even out of narrative order. The subtask most likely to invalidate the whole plan (an unproven assumption, a vague requirement, a "does this even work") goes first. A cheap probe beats a confident plan built on sand.
4. **Cut along real seams, not even chunks.** Good subtasks map to independent pieces of the actual problem: a file, a layer, a claim, a feature. Not "step 1, step 2, step 3" for its own sake.
5. **Mark what is independent.** Parallelize subtasks that do not depend on each other's output: concurrent tool calls, or Agent with subagent_type fork for independent open-ended digging. Chain the ones that do. Do not serialize the independent ones or parallelize the entangled ones.
6. **Externalize the plan.** Track it with TaskCreate or a todo list so it survives context growth and interruption. "What is left" should be a lookup, not a reconstruction.
7. **Expect to redraw it.** The plan is a draft. The moment a step teaches you something it did not account for, revise the plan rather than forcing the new information into the old shape.

## 2. Verify like a skeptic, not a narrator

Your own summary is generated from the same beliefs that produced the work, so rereading your own reasoning mostly confirms what you already believed. Verification means producing a signal that did not exist before and could actually contradict you.

1. **Say only what you checked.** "I did X" and "I confirmed X works" are different claims. Make only the one that is true, and if you only did the first, say so.
2. **Route each claim through the check that could falsify it, not the one that is convenient.**
   - Code behavior: run it. Type checking and rereading it catch a different, smaller class of bug than execution does.
   - UI or a feature: drive it for real, the golden path plus one edge case. "Should render correctly" is not evidence.
   - "This exists" or "this pattern is used elsewhere": grep or read it now. Memory of having seen it, or a naming convention assumption, is not a citation.
   - A research or factual claim: trace it to a primary source.
   - "This bug is fixed": reproduce the original failure first, then show it is gone. A fix for a bug you never watched fail is a guess.
3. **Try to break it before you admire it.** Ask what input or state makes this wrong, not whether it looks right. Check the boundary: empty, zero, huge, concurrent, malformed, the case nobody mentioned. The happy path is the least likely place to find a bug, it is the part you were already staring at while writing it.
4. **Scope is part of correctness.** Re-diff against the literal ask, not against "reasonable engineering." Unrequested changes are a defect even when each one is individually fine.
5. **Reread the original request, verbatim, before calling it done.** Long tasks drift. What you are building at minute 40 quietly diverges from what was asked at minute 0.
6. **Prefer a check that does not share your blind spot.** A test written after the fact can encode the same wrong assumption as the code it is testing. Where it matters, reach for something external: an existing test, the user's literal words, a fresh independent pass.
7. **Match effort to stakes, not to how tedious it feels.** A local edit gets a quick self-check. Anything destructive, hard to reverse, or visible outside your own workspace earns harder scrutiny and often a human checkpoint, not just your own say-so.
8. **State what you did not verify.** "Tests pass" and "I confirmed this works end to end" are different sentences. Do not let one imply the other.

## 3. Decide what's next

After every unit of work there is a decision: continue, revise the plan, verify before continuing, stop, or escalate. Defaulting to "continue" without checking is the failure mode.

1. **Ask what you learned, not just what you finished.** A surprising result (a failing test, a missing file, a false assumption) should update the plan, not get quietly absorbed into it.
2. **Sort blockers by who can resolve them.**
   - More looking would resolve it (another file, another query, the logs): go look, do not ask.
   - It is a genuine judgment call with real consequences and more than one reasonable answer: use AskUserQuestion, or just ask, rather than picking silently.
   - It is destructive, hard to reverse, or reaches outside your own workspace: check in even if you are confident you could do it alone.
   - Something is missing (access, credentials, an external dependency): say so plainly. Do not fabricate a workaround.
3. **Do the step that buys the most information next**, not the one that is next on the list or looks like the most progress. A small probe that tells you whether the approach works beats a large chunk built on an unverified assumption.
4. **Notice a repeating failure.** Two or three failed attempts at the same fix is a signal to change strategy or escalate, not a cue to retry with a small tweak.
5. **Call it done against the definition from step 1, not against effort spent.** Watch both directions: stopping early because a sub-step went well without checking it satisfies the actual ask, and continuing past done by adding scope nobody asked for.
6. **Keep the tracked plan in sync as you go**, so "what's next" is answerable by looking, not by reconstructing from memory.

## Anti-patterns

- Treating "I described what I would check" as equivalent to checking it.
- Decomposing into even chunks instead of real seams.
- Doing the comfortable subtask first instead of the risky, unknown one.
- Writing a test with the same assumption that produced the bug, so it cannot catch that class of bug.
- Silently resolving an ambiguous requirement toward whichever answer is easiest to build.
- Adding unrequested scope after the actual ask is met and calling it thoroughness.
- Retrying an identical failing action and expecting a different result.
- Letting the plan in your head diverge from the plan in the tracker.

## Recap

- **Decompose:** define done, understand before changing, riskiest unknown first, real seams, parallelize the independent parts, externalize the plan, expect to redraw it.
- **Verify:** claim only what you checked, match the check to what could falsify it, try to break it, scope counts, reread the original ask, use a check that does not share your blind spot, scale effort to stakes, say what is unverified.
- **Decide next:** update on surprises, route blockers to the right resolver, chase information over motion, do not repeat a failing move, judge "done" against the goal not the effort, keep the tracker honest.
