# Delminio

Shared memory for coding agents. Every session starts knowing what the project already knows: the memories, the open work, the decisions already taken. Every session ends with a handoff that Delminio checks before it is accepted. It works with Claude Code, Codex, Qwen Code and OpenCode on the same memories, one agent or a whole team.

This plugin connects the project you have open to your Delminio, on Delminio Cloud or on your own server. It contains one skill, the text the agent follows and a short script: no hooks and no MCP server of its own.

## Install it

In Claude Code:

    /plugin install delminio --marketplace delminio-dev/delminio-client

## Use it

Open Claude Code in your project folder and ask, for example:

- "Connect this project to Delminio"
- "Connect this project to our own Delminio, at https://delminio.example.com"
- "I installed the Delminio plugin: is this project already connected?"

or type `/delminio:connect-delminio`. You need a Delminio space: sign up with your email at [delminio.com](https://delminio.com/en). To look around first, there is a [live demo](https://app.delminio.com/demo), read-only, with no sign-up.

You need Linux, macOS or WSL on Windows, with `git`, `curl`, `python3` and `ssh-keygen`.

## What it runs, step by step

The agent shows you every command before running it, and you approve the computer yourself, in the browser.

1. It looks at the project: git, and the instructions, hooks and settings already there. It tells you what it found, and waits for your approval.
2. It runs `skills/connect-delminio/connect.sh` with the address of your Delminio. The script downloads Delminio's connection script from that address, checks its signature against Delminio's release key, and runs it only if the check passes. The connection script is public: [`kit/en/aggancia.sh`](https://github.com/delminio-dev/delminio-client/blob/main/kit/en/aggancia.sh).
3. The connection makes a backup on your computer, in `~/.local/share/delminio/backup/`, of everything it is about to touch and of the agent instructions and settings it finds. The backup is never sent anywhere.
4. It installs Delminio's client for this project. The client adds hooks, the `/opening` and `/closing` commands and an MCP server to Claude Code, only in this project.

`delminio disconnect` removes it all and puts back what was there before.

## What leaves your computer

The plugin itself sends no data: it only downloads files from the address you give it. Once a project is connected, Delminio's client sends to your Delminio, among other things, every message you write to the agent with the end of its previous answer (to find the relevant memories: they are not kept), the model name and the token counts, and the handoff at the end of a session. Your code is not sent. The full list: [what leaves your computer](https://github.com/delminio-dev/delminio-client/blob/main/VERIFY.md#what-leaves-your-computer) and [your data](https://delminio.com/en/guide/your-data).

## If something goes wrong

The scripts say why they stopped and what to do. Running a step again does no harm. "Not signed by Delminio: nothing was run" means that the files at that address are not ours: check the address, and write to us.

- Guide: [first steps](https://delminio.com/en/guide/first-steps)
- Help: [info@delminio.com](mailto:info@delminio.com)
- Security: [security@delminio.com](mailto:security@delminio.com)
- Privacy: [privacy notice](https://delminio.com/en/legal/privacy-notice) · Terms: [legal](https://delminio.com/en/legal)
