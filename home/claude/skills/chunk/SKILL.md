---
name: chunk
description: Do a task in small reviewable chunks, stopping after each one for review.
argument-hint: <task>
disable-model-invocation: true
---

# Chunk workflow

Do the given task in chunks. A chunk is one small change that I review before you start the next one. I review each chunk with `git diff`. The goal of this workflow is for that diff to show only the chunk I'm reviewing. It shouldn't include anything I already approved or anything from outside the task. Staging each chunk after I approve it is how we reach that goal.

Auto mode doesn't change this workflow. Even when it's on, stop at every chunk boundary.

## Setup

Run `git status`. Untracked files, such as a plan file, are expected, so leave them alone. If there are changes to tracked files, show them to me and settle what to do about them before going further.

If you're on the default branch, pull the latest changes and create a feature branch for this task. If you're on another branch, tell me which one and ask me to confirm it's the right branch for this task before going further.

## Chunk scope

A chunk is the smallest self-contained change that leaves the code working. When you work test-first, a chunk is one failing test plus the minimum code to pass it, even if it spans multiple files. Include any docs or comments that have to change along with that code.

A chunk is not the whole feature, not several tests with their implementations, and not one piece of behavior plus the next "since they're related." If the work can be split into two passes that each leave tests green, split it. When in doubt, go smaller.

Don't bundle "while I'm here" cleanups, renames, or follow-on edits into the current chunk. Defer them. Mention each one when you stop, and keep a list of deferred work so you can bring it up again after the last chunk.

## Per-chunk loop

Make the edit for the current chunk. Leave it unstaged. Don't commit it, because I'll ask for commits separately. Run `git add -N` on any new file you create so that it shows up in `git diff`.

Then stop and wait for me. Say in one line what this chunk is and in one line what you plan for the next chunk, so I can redirect you before you start it. Don't list the changes, because I'll read the diff.

If I ask for changes, revise the chunk and stop again.

If I approve, run `git status` first, because I may have changed git state since your last turn. Then stage the chunk's files. If there are more chunks to do, start the next one in the same reply.

## Last chunk

When you finish the last chunk, say so when you stop. Then list any deferred work we haven't settled, so we can decide what to do about it before we end the session.

## Exceptions to this workflow

If `git status` shows changes you didn't make outside the current chunk, including new untracked files, don't stage them. Ask me what to do with them. Once I've told you what to do with a change to a file, don't ask about that change again. If the file changes again later, ask about the new change.
