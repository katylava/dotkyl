#!/usr/bin/env python
"""PreToolUse Bash hook: allow `op` only as `op run ... -- <script>`.

<script> must be in the project's .claude/op-scripts directory, given as a path
relative to the project root or as an absolute path.
"""

import json
import os
import re
import sys

payload = json.load(sys.stdin)
command = payload["tool_input"]["command"]
command = command.replace("\\\n", " ")  # join continued lines
project = os.environ.get("CLAUDE_PROJECT_DIR") or payload["cwd"]

# Places where a command can start.
START = r"""
    (?: ^ | [;&|(){}`\n]                              # start, or a separator
      | \b(?:if|then|elif|else|while|until|do)\s | !\s  # shell keywords
      | \s-\w*c\s                                     # bash -c, zsh -lc
      | \s-(?:exec|execdir|ok|okdir)\s                # find -exec
      | \b(?:env|exec|eval|sudo|nohup|nice|time|timeout|xargs
          |command(?!\s+-[vV]))\s                     # programs that run others
        (?:\s*-\S+(?:\s+[^\s-]\S*)?\s | \s*\d\S*\s)*   # and their options
    )
    \s*["']?\s*(?:\w+=\S*\s+)*                        # quote, VAR=value
"""

# op, with or without a path, quotes, or a backslash.
OP = r"""["'\\]?(?:[\w./~-]*/)?op["']?(?![\w:./=-])"""

# The one allowed form: run --flag=value ... -- .claude/op-scripts/<script>
ALLOWED = (
    r"\s+run\s+(?:--(?!no-masking)[\w-]+=[^\s;&|]+\s+)*--\s+"
    rf"(?:\./|{re.escape(project)}/)?\.claude/op-scripts/\w[\w.-]*"
    r"""(?=["']?(?:[\s;&|)<>`]|$))"""
)

if re.search(f"{START}{OP}(?!{ALLOWED})", command, re.VERBOSE):
    print(
        "Blocked: op is only allowed as: op run --flag=value ... -- "
        ".claude/op-scripts/<script> ... See the op-credentials skill.",
        file=sys.stderr,
    )
    sys.exit(2)  # 2 tells Claude Code to block the command
