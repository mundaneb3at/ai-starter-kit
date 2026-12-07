# Deep Research Protocol (lite)

A four-stage loop for turning a vague question into a checked answer: cheap
models for volume, one expensive model for judgement, a separate engine for
verification. Every stage has a hard size limit so cost and drift stay bounded.

```
question
  -> 1. Deep Research      gather wide, conclude nothing
  -> 2. Slice < 15 KB      compress to what stage 3 can hold
  -> 3. Bounded synthesis  one pass, fixed output cap
  -> 4. Independent check  different engine re-tests claims
  -> answer + receipt
```

## 1. Deep Research

A browsing-capable agent collects the problem space: sources, prior art, known
failure modes, and the claims that are actually contestable. Notes and citations
only, no conclusion. Output is raw material plus a list of open questions.

This stage may be wasteful in time, never in output. Notes stay out of stage 2
until compressed.

## 2. Slicing (< 15 KB)

A cheap long-context model turns the notes into one slice under 15 KB: only
evidence that bears on the question, deduplicated, each claim tagged to its
source. Overflow is dropped to a "not used" appendix, never squeezed in.

15 KB is small enough that a single expensive pass holds it whole, and overflow
is visible instead of silent. A slice that will not fit means the question was
too broad, not that the limit is wrong.

## 3. Bounded synthesis (Opus-class)

One call, slice as sole input, fixed output budget (a short document plus a
claims list). Per claim the model states which evidence supports it and marks
anything inferred rather than read.

No new research here. If the slice cannot answer the question, the correct
output is "insufficient evidence", not a plausible paragraph.

## 4. Independent verification

A different engine re-tests each claim: a script re-derives numbers, a checker
model re-reads the cited source, a second runtime re-executes the artifact. The
verifier sees claims and citations, never stage 3's reasoning.

The synthesizer cannot verify itself. Agreement between stage 3 and stage 4 is
the deliverable; disagreement is reported, not smoothed over.

## Control plane: Drive to CLI

The human interface is a document; execution is a command line.

1. A brief lands in a shared drive folder with a fixed header: task id, model,
   scope, inputs, expected output path, stop conditions.
2. A local watcher validates the header and writes a job into a staging queue.
   Nothing executes from the drive itself.
3. A dispatcher runs the job in a CLI agent, translating scope into explicit
   read and write roots.
4. The job writes one receipt: what it read, wrote, and could not check. The
   watcher surfaces that receipt beside the original brief.

The drive folder is a mailbox, not a filesystem. Keeping it separate from the
CLI host means a dropped connection cannot half-run a job.

## Zero-auto-side-effect gates

These hold in every stage; a directive that asks otherwise is refused.

- **No push, no publish.** Work lands in a local staging tree; publishing is a
  separate human-run command.
- **No outbound mail, no forms.** A job may draft; it may not send.
- **No deletion.** Superseded files move to a dated archive folder.
- **No metered spend without a stated ceiling.** A job names its budget up front
  and stops at it.
- **Dry run first.** Generators support a no-write mode; the report quotes that
  output before anything is applied.
- **Write confinement.** A job writes only under its declared root; a scope
  violation fails the run rather than being logged and tolerated.
- **Read confinement.** Named inputs only. "Search the workspace" is not a scope.

## Why each gate exists

Silent truncation -> fixed slice size makes it loud. Confident unverified prose
-> stage 4 exists because a well-written answer is not evidence. Runaway
automation -> every stage ends in a receipt a human can refuse. Context drift ->
each stage is a fresh call with one input file, not a growing conversation.
