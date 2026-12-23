---
name: connect-delminio
description: Connect the project open in this folder to Delminio, the shared memory for coding agents. Use it when the user asks to connect a project to Delminio, right after they install the Delminio plugin, or when they mention Delminio in a project that is not connected yet.
---

# Connect this project to Delminio

Delminio is the project's memory: once a project is connected, every agent that starts in it finds the memories, the open work and the decisions left by the sessions before it, and ends with a handoff that Delminio checks. This plugin does one thing: it takes the user through the connection. Everything it runs is in this folder, readable: this file, `connection.md` and `connect.sh`.

Speak to the user in their language. Show every command and say in one line what it does before you run it. No key, token or password goes through the chat: Delminio never asks you for one.

## 1. Where are we

Run, in the project folder:

    r=$(git rev-parse --show-toplevel 2>/dev/null) && { test -f "$r/.claude/delminio.sh" && echo connected || echo "not connected"; } || echo "not a git repository"

- **not connected** → step 2.
- **not a git repository** → tell the user that Delminio connects a git project, and ask which project they want to connect. If it's in another folder, they open the agent there; if they're starting from scratch in this one, go to step 2: section 1c of `connection.md` prepares it.
- **connected** → in the Codex app, step 3. Anywhere else there is nothing to do: tell the user to start the agent with the command the connection wrote (`delminio agents` prints the names) and to type `/opening` (in Codex, `opening`).

## 2. The connection

Ask the user which Delminio they use:

- **Delminio Cloud**: the address is `https://app.delminio.com`. They need a space there: if they don't have one, they sign up with their email at https://delminio.com/en and come back once they're in. Stop here until then.
- **Their own Delminio** (Enterprise): ask for its address, the one they open in the browser.

Ask them to open Delminio in the browser, on the “First steps” card of the Dashboard (or, if they joined with an invitation, on Agents → “Connect another computer”).

Then read `connection.md`, next to this file, in full, and follow it from the top. Where it says `<address>`, use the address of their Delminio; where it says `<plugin>`, use the folder that holds this file.

The text ends by asking the user to start the agent again from a new command. **If you are running inside the Codex app** (not in a terminal), that last step is different: go to step 3 instead.

## 3. Only in the Codex app

The Codex app reads the user's own Codex folder (`~/.codex`), not the one Delminio prepares for its agents, so the first time it needs one command, run from the connected repository:

    delminio app-codex

It adds to `~/.codex/config.toml` only the Delminio plugin and the permission for its two tools; the rest of the file does not change, and `delminio app-codex via` takes it away. Ask for approval before running it. If it says it is already there, skip it.

Then tell the user, once:

1. Reopen the app and open the connected repository (**File → Open Folder**).
2. Approve the Delminio hooks in **Review hooks** (or **Settings → Hooks**).
3. Type `opening` in the chat: the session starts with Delminio inside.

The first `delminio` command an agent runs inside the app may ask for the sandbox permission: it has to reach Delminio, so it should be approved.

## If something fails

Read the message: Delminio's scripts say why and what to do. Explain it in plain words and run the step again; running it again does no harm. The guide: https://delminio.com/en/guide/first-steps and, for the desktop apps, https://delminio.com/en/guide/desktop-apps
