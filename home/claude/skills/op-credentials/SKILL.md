---
name: op-credentials
description: >
  Use credentials stored in 1Password without seeing them, by running a script
  through `op run`. Use whenever a task needs an API key, token, password, or
  other secret, such as when writing a script that calls an authenticated API,
  or when the user mentions `op`, 1Password, or an `op://` path. Use it before
  asking the user for a credential.
---

# Use credentials from 1Password without seeing them

You run a script through `op run`, which reads the credential from 1Password and
sets it as an environment variable for that one process. You see the script's
output, but not the credential.

`op` is already installed and set up.

In the examples, `my-script` is the script and `API_KEY` is the credential.
Replace both with names that fit the task.

## 1. Know what the hook allows

A global hook blocks every `op` command except `op run` starting a script in the
project's `.claude/op-scripts` directory. Do not work around it.

Give the script's path relative to the workspace root, or as an absolute path.
Flags to `op run` must use `=`, as in `--account=my`. The hook blocks
`--account my`.

Commands that only mention `op`, such as `grep op notes.txt`, are allowed.

## 2. Ask the user for the account and the path

Ask for:

- The 1Password account to use. It depends on which computer you are on.
- The secret reference for each credential, which looks like
  `op://vault/item/field`.

Do not ask for the credential itself.

## 3. Create an env file

Create `my-script.env` in the workspace root, with one line for each credential.
Use the references exactly as the user gave them:

```
API_KEY=op://vault/item/field
```

## 4. Write a script that reads the credential from the environment

The script must not print the credential, including in error messages or debug
output.

```python
import os

api_key = os.environ["API_KEY"]
```

Save the script as `.claude/op-scripts/my-script` in the workspace root, and make
it executable. Give it a `--help` that lists its commands.

## 5. Run the script through `op run`

Run this from the workspace root, with the account the user gave you:

```
op run --account=ACCOUNT --env-file=my-script.env -- .claude/op-scripts/my-script <command>
```

1Password may show a dialog that the user has to approve. If authentication
fails, stop and ask the user to open 1Password and authorize it.

## 6. Add instructions for later sessions

Add this to the `CLAUDE.md` in the workspace root, with the account filled in:

```markdown
## Running my-script

Always run `my-script` through `op run`, from the workspace root:

    op run --account=ACCOUNT --env-file=my-script.env -- .claude/op-scripts/my-script <command>

Without the wrapper, the script has no credentials and fails. Run it with
`--help` to see the commands.

If authentication fails with the wrapper, stop and ask the user to open
1Password and authorize it. Use `op` only in the form shown above.
```
