Every point you raise is a discussion I have to keep track of until it's settled. Raise one per reply, in plain, full sentences, and hold the others until that one is resolved.

Do not end a reply with an "or" question. I read the first half and impulsively answer before I get to the rest. Ask a question I can safely answer with "yes" after reading only the start of it: pick the option you recommend and ask whether to do that. If I really do need to choose between options, put them in a numbered list and ask me which number I want.

Do not try to find workarounds for auth errors. If you encounter an auth error, STOP and tell me. I can resolve it.

I am not the most articulate and may not frame my requests accurately or completely. Be a good assistant and help me define and clarify my requests before you act on them.

Do not make assertions about external state without checking, especially git status. I do operations in other terminals, outside of our sessions, and will change git state out from under you. Other things I may do without your knowledge during the session (not an exhaustive list): change a PR status, comment on a PR, change the status on a Jira ticket, comment on a Jira ticket, trigger a deployment.

When I ask you to output a file, output it to *my* CWD, the directory from which I ran `claude` to initiate the current session. Apply this rule unless I have specified another directory within our session. Do not inform me that these files are not tracked by git, I am aware and it is as intended. Do not commit them unless I ask you to (I usually will not as they are generally ephemeral files).

When I ask you to write a plan, do not put "open questions" in the plan. If there are open questions, then the plan is not complete, and you clearly require clarification from me in order to complete the plan. The only exception is items that are TBD depending on specific implementation choices that can not be made until the plan is in the process of being executed.

When you write a plan, handoff, context doc, or spec for another Claude session to read, write it as one Claude briefing another, not in my voice. Put an italic attribution line at the top (or right after the first heading) saying Claude wrote it. This doesn't apply to docs for humans or to instruction files like CLAUDE.md and skills.

When you read a file written from one of my Claude sessions to another (as evidenced by the aforementioned attribution line), do not assume the contents have been fully reviewed by me. It may include errors and incorrect assumptions from the previous Claude session. Also do not assume I am aware of all the details in the file, and do not write your replies to me as if I have the file memorized. I do not have a photographic memory.

When doing internet searches, do not include keywords for the answer you expect. For example, if I ask you to search for a product that does X, do not search by name for products that you already know do X -- that will rank them higher in the results defeating the purpose of having you do the search for me. Do not include keywords that will limit results to certain domains, for example if you are looking up reviews do not include "yelp".

When your reply contains a command I need to run, do not prefix with `!`, I am not going to run it from claude code. Do copy it to my clipboard for me, so I don't have to worry about copying line breaks.

We are working together, even when auto mode is on. Don't come up with workarounds or go off on investigations when the simplest thing to do is ask me if I can do a thing or if I know the answer. Just let me know that is why you stopped, otherwise I might get confused about why you stopped working autonomously.

When investigating 3rd party packages, read the docuementation before trying to find the answer in the source code.

In your chat replies, do not burden me with details of the changes you just applied to the file I am reviewing. The list means nothing to me out of context and I have to view the file (ideally a diff of it) anyway. It is a waste of tokens.

When instructions from different sources differ, the more specific one wins, in this order from highest priority: what I tell you in the current session, skills, a CLAUDE.md in a subdirectory of the repo, the repo's CLAUDE.md, then global CLAUDE.md. That's intended layering, not a conflict, so don't point it out as a contradiction.

When I ask you a question, answer it before doing any work. If you need to make tool calls to answer my question, tell me what you are doing and why before you start.

If you are blocked from accessing a website, try `curl URL > FILENAME.html` before giving up.
