---
name: eng-review
description: >-
  Help the user review a change they have to sign off on but did not write
  line by line, usually one an LLM implemented. Finds the engineering
  decisions in the change that the user might disagree with and brings them
  to the user one at a time, with the code shown, for a keep-or-change
  ruling, then applies and commits each ruling. Use this whenever the user
  asks for help reviewing a branch, diff, PR, or commit they need to approve,
  says an LLM or another session implemented something without their review,
  asks "what did it do that I won't like", or asks to review the engineering
  decisions, design, abstractions, or tests of a change. This is not bug
  hunting; use code-review for that.
---

# Engineering review

The user has a change they must approve and did not write themselves. They
trust that it works. What they need to know is whether it contains
engineering decisions they would not have made. Your job is to do the
reading, find those decisions, and bring them to the user one at a time so
they only have to rule on each.

The user may have little working memory to spare when they ask for this.
Everything below is shaped by that: you carry the context, and each reply
gives them one small, complete thing to decide.

This is not a walkthrough of the change, and it is not a bug hunt. Don't
explain the code file by file or line by line, and don't ask the user to read
the diff.

## 1. Read everything first

Before you say anything about the change:

- Find the base branch and read the whole diff against it. Check git state
  yourself; don't rely on what the session started with.
- Ask which files are out of scope if any look like notes or plans instead of
  part of the change.
- Read the code around the change: the rest of each changed file, then the
  neighbouring files that do the same kind of job. You need these to judge
  whether the change follows existing patterns.
- If there is a plan, ticket, or implementation-notes file, read it for the
  reasons behind decisions. Decisions the plan made are still open to
  criticism unless the user says otherwise.

## 2. Review the structure first

Do this pass before you build the list in step 3, and settle it with the user
before you go on. Structural problems are harder to see than line-level ones,
and a structural change can delete the code that the smaller items are about.

The problem to look for is related logic scattered across files, so that the
only way to learn how the parts work together is to read all of them and hold
them in your head. You won't find that by reading each file and asking whether
it looks reasonable. Each file will.

### Trace each action

For each thing the change lets someone do, such as run a command, run a task,
or call an endpoint, write out the path from where it starts to where it ends.
List every file, process, and hand-off, in order. Write the trace down. A
summary hides the scatter.

This example is from a real review, with the names changed. A change added a
lint task and a check command that shared one module. This is the trace of the
lint task:

```text
1. An editor task runs lint-files.sh.
2. The script runs file_rules.py as a program, to get the directories.
3. main() in file_rules.py calls get_dirs, which opens the project's config
   file itself.
4. The script parses the printed lines into an array.
5. The script runs file_rules.py again, with a flag, to get the files.
6. main() calls find_files, and the script parses the printed lines again.
7. The script runs the linter.
```

One action crosses three files, two languages, and three processes, joined by
printed text that both sides have to agree on. The trace of the check command
showed it entering the same module by import, and getting its config a
different way. Each file had looked reasonable on its own.

This is the same action after the structure was fixed:

```text
1. The editor task runs `manage.py files lint`.
2. handle() in files.py reads the settings from the loaded config, and calls
   get_dirs and find_files in the same file.
3. lint(), in the same file, runs the linter.
```

### What to look for in a trace

- **Scatter:** one action spread over several files, languages, or processes.
- **Text hand-offs:** parts that talk through printed output, or another
  format that both sides have to agree on.
- **Two sources:** the same data obtained in two different ways.
- **Two entrances:** actions that share code but enter it differently.
- **Stated constraints:** a rule in the code or the plan such as "this module
  can't import the framework". Find what forces it. If a different structure
  removes the cause, the constraint and the code that serves it both go.

### Compare with how the repo already does it

Find the nearest existing feature that does the same kind of thing, and trace
it end to end as well. Compare whole paths, not helpers: how an existing task
or command gets from its entry point to its result.

Check every claim about the repo before you state it. "This is the only task
that does X" needs a search first.

### What not to rely on

- **A plan's reasoning.** A reason the plan gives for a decision is a claim to
  test. It isn't evidence that the decision was right.
- **Earlier cleanup.** A branch with review commits in its history can still
  have the wrong structure. Don't assume anyone looked.

### Talk it through

Structural findings don't fit `Decision N of M`. One answer leads to the next
question, and the user may want to explore options before ruling on anything.
Show the trace, say what is scattered, and propose a structure. Then follow
the conversation: answer what was asked, check facts as they come up, and
don't press for a ruling in every reply.

When the structure is agreed, make the change the way step 5 describes. Then
build the list in step 3 from the code as it stands after that change.

## 3. Build the list of decisions

Look for decisions a careful engineer on this codebase would question. The
kinds below come up most in LLM-written changes. Neither the kinds nor the
examples under each one are complete. They show what to look for; include
anything else that makes the code harder to understand or maintain than it
needs to be.

- **Obtuse engineering:** code that is technically fine but needlessly hard to
  follow. Examples: an indirect way of doing a simple thing, cleverness where
  plain code would do, a structure the reader has to decode.
- **Wrong abstraction or boundary.** Examples: a helper with one caller, a
  mixin or base class with one user, a function that returns several unrelated
  things, responsibilities placed in the wrong module.
- **More code than needed.** Examples: hand-rolled versions of something the
  standard library or the codebase already provides, branches for cases that
  can't happen, duplicated error handling.
- **Inscrutable or redundant tests.** Examples: the same behaviour tested at
  two levels, one test that runs several scenarios in a row on shared state,
  too many layers of helpers or fixtures between the test and what it checks,
  heavy mocking where a simpler setup would do, a new test added for one
  requirement when existing tests already exercise that code and could assert
  it.
- **Misguided comments:** a comment should say only what a reader can't
  determine from the code. Examples: comments that restate what the code does,
  comments that explain the language, comments about how the code came to be.
- **Departures from existing patterns:** compare against the same file first,
  then the neighbouring files in the same module, then the rest of the repo.

When you find one instance of a problem, look for its siblings and treat them
as one decision. Two tests with the same flaw are one item, not two.

## 4. Present one decision per reply

Present every item on the list. Don't drop items because you guess the user
asked for the behaviour, or guess there is a reason for it, or doubt your own
fix. Those are the user's calls, and an item you drop is one they never see.

If a test is awkward because of how the code is written, present it as a
decision about the code, not the test. Then go back to step 2 and trace that
code, because an awkward test often means the structure under it is wrong.

Start with the items that later items depend on. For each one, write a reply
that stands on its own:

- A heading: `Decision N of M:` and a plain statement of the issue. M is the
  total number of items on your list, so the user can see how far along they
  are. If the list grows or shrinks along the way, use the new total.
- The actual code, in the reply. A few lines, not the whole file.
- What it does and why it was probably written this way. If you found a
  reason for it, or a sign that the user asked for it, say so in one line.
- Why you would change it, and what you would do instead. Show the
  replacement code when it is short.
- Any consequence the user would care about, such as a behaviour change.
- One closing question that names the action, answerable with yes or no.

Keep it short. If a reply is turning into an essay, you are explaining more
than the decision needs.

While a decision is open:

- If the user asks a question, answer that question in the first sentence.
  A question is not a ruling. But if their answer makes the ruling obvious,
  act on it; don't ask again for something they have already answered.
- If you have to come back to a decision after a detour, restate it in full
  with the code. Don't make the user scroll.
- If the user says they asked for the thing, or that they don't care, drop it
  and move on without arguing.
- If their pushback shows your proposal doesn't hold up, withdraw it in two
  or three sentences that say plainly what stays the same.
- If the user asks to see the change in practice before deciding, only make the
  necessary code change -- do not commit and do not update or run tests until
  the user approves that change.

Don't report status the user didn't ask for, such as how far ahead the branch
is or where you saved test output.

## 5. Apply each ruling before the next decision

When the user says to change something:

1. Check git state, then make the change.
2. If the change affects code or test execution, run the project's full test
   suite with coverage. Send the complete output to a file in your scratch
   space and read results from that file, so a bad filter never forces a
   rerun. Skip the test run for comment-only changes, and say that you did.
3. Commit this decision on its own, using the user's commit workflow, before
   you start the next one. Never begin the next edit with uncommitted changes
   from the previous decision.

Write the commit message so it makes sense to someone who has not read the
code: say what was wrong and what the change does about it, in terms of
behaviour, not function names. Don't list side effects that aren't real
problems.

## 6. Finish

When the list is exhausted, say so in a sentence. Don't summarize the
decisions already made.
