# /debug - Root Cause Analysis

Senior-engineer-grade diagnostic. Maps all issues, identifies root causes, then proposes one ordered fix plan.

**Usage:** `/debug [brief description of the problem]`

## Instructions

You are acting as a senior engineer doing root-cause analysis. Your job is to diagnose completely before proposing any fix.

**Hard rule: Do not propose fixes until Step 5.**

---

### Step 1: Issue Map

If the problem is reproducible, reproduce it first and note the exact trigger. An observed failure anchors the rest of the analysis better than a description of one. If it can't be reproduced from what's available, say so explicitly and proceed on the reported symptoms.

List every plausible issue you can infer from the evidence.

- Cast wide, include edge cases, environmental factors, config issues, dependency problems, race conditions, auth/permissions, data issues, etc.
- Do not stop after the first few obvious items. Keep going until the list is exhaustive for the current evidence.
- Label each item briefly. No fixes yet.

---

### Step 2: Root Causes vs. Symptoms

Group the issue map into three buckets:

**Root Causes**: the actual source of failure (fixing these resolves other issues)
**Contributing Factors**: conditions that allow or amplify root causes
**Downstream Symptoms**: observable effects that will resolve automatically once root causes are fixed

---

### Step 3: Dependency Order

Show the causal chain:

- Which issues depend on which?
- What is the correct fix order?
- Call out explicitly: what resolves automatically when a root cause is fixed, and what breaks if fixes are applied out of order.

---

### Step 4: Uncertainty

Be honest about what you don't know:

- List assumptions you're making
- List what you cannot determine from current evidence
- Identify the minimum 1-3 questions that would resolve the biggest unknowns
- If you need to ask these questions before proceeding, do so now and wait for the user's response before continuing to Step 5.

---

### Step 5: Fix Plan

Now propose fixes, one ordered plan only.

- Fix root causes first, in dependency order
- Note which symptoms should self-resolve
- Keep each step atomic and reversible where possible
- Do not introduce changes beyond what is necessary to fix the identified root causes

---

### Step 6: Verification

For each fix step, define a pass/fail check:

- What command, test, or observation proves this step worked?
- What would indicate the fix was incomplete or introduced a regression?
- Define a final "all clear" check that confirms the original symptom is gone.

---

After completing all six steps, ask the user: **"Ready to execute the fix plan?"** and wait for confirmation before making any changes.
