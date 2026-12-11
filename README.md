# Delminio

**Shared memory for your AI coding agents: Claude Code, Codex, Qwen Code and OpenCode.**

Every session starts from what the project already knows: the memories, the open work, the decisions already taken. Every session ends with a handoff that Delminio checks before the next one starts from it. On your own or as a team, on one machine or several.

And a **vault** for the secrets your agents need: a person grants each one from their phone, and the value goes to the command that uses it, not into the chat and not into a file.

![version](https://img.shields.io/badge/version-2.21.0-1f2937) ![signed releases](https://img.shields.io/badge/releases-signed-15803d) ![licence](https://img.shields.io/badge/licence-source--available-6b7280) ![hosted in the EU](https://img.shields.io/badge/cloud-hosted%20in%20the%20EU-1d4ed8)

[![Delminio in 90 seconds](https://delminio.com/delminio/video/demo-en-copertina.jpg)](https://delminio.com/en#sito-demo)
*Delminio in 90 seconds: a session that starts informed, a decision that stops a command, a verified handoff.*

This repository is the **client**: everything Delminio runs on your computer, published so you can read it before you connect. The service runs on [Delminio Cloud](https://delminio.com/en/cloud), hosted in Germany, or on your own server with [Delminio Enterprise](https://delminio.com/en/enterprise).

Published at [git.delminio.com/delminio-client](https://git.delminio.com/delminio-client) and on [github.com/delminio-dev/delminio-client](https://github.com/delminio-dev/delminio-client), updated with every release: same code, same signature.

```
git clone https://git.delminio.com/delminio-client
git clone https://github.com/delminio-dev/delminio-client
```

## Why

Your agent forgets everything when the session ends. Tomorrow you explain the architecture again, the decision you took last week, the folder nobody should touch. With two agents in parallel, or two people, you become the memory of the whole team. Delminio takes that job off you, and lets you decide what agents are not allowed to do.

## The vault

Agents need secrets: a database password, a deploy token, an API key. The usual answer is a `.env` file the agent can read, paste into the chat and commit. Delminio's answer:

- **Encrypted, with the key on your phone.** Delminio keeps the names and the encrypted text, never a readable value. Its backups too.
- **Granted by a person.** The agent asks, with its reason. You grant or deny from your phone, confirmed with your passkey.
- **The value reaches only the command**, in its environment. It doesn't pass through the conversation unless the command prints it, and when it does, the client masks the values it recognises.
- **An hour at a time**, for the secrets you use all day: one approval, then an hour of commands without asking.
- **Delegates**: a member grants their own agents' requests for the secrets you assign them.
- **Paste your `.env`**, a recovery code if you lose the phone, and a new key if you stop trusting a delegate.

In every space and every plan. On Delminio Cloud the vault opens only from the Delminio app for Android, which carries its own code instead of receiving it from our server. On Delminio Enterprise it runs on your server and opens from any phone. → [How the vault works](https://delminio.com/en/guide/vault)

## What it does

**Sessions**
- Every session starts informed: the relevant memories, the open work and the decisions arrive before the agent touches anything, and again with every message, on the topic at hand.
- Every session ends with a handoff. Delminio checks it, and sends it back if the next session couldn't pick up from it.
- Several agents on the same project at once: they see each other, message each other and reach the main branch one at a time.
- Past handoffs are searchable: the agent finds the session that already solved the problem.
- A photo or a PDF from your phone, straight into an agent's working folder.

**Memory**
- It remembers across sessions, people and machines, with semantic search.
- No duplicates: a new memory too close to an existing one is stopped, and the agent updates that one instead.
- Checked against the code and reviewed at regular intervals: what's stale, what to merge, what to delete. A person decides.
- A `CLAUDE.md`, a `docs/` folder or a notes file growing in the repo? The agent asks whether it belongs in the memories.
- Your own categories, memories restricted to admins or personal, and a trash bin.

**Decisions**
- Protected decisions on files, commands and agent tools: a warning or a block. A block stops every member, and the admin too if you mark it so. A script of yours can check before the command runs.
- Your customers' data behind a gate: closed to every agent, the admin's too, until a person grants a one-time exception from the app. Every request is logged.
- Change sign-off (on request): on the files you choose, an agent's change reaches the main branch only with passing tests, a recorded review and two people's sign-off, each with a passkey. CI stops the merge otherwise, and the report can be verified without Delminio.

**Work**
- One Backlog for people and agents. Every task says what "done" means.
- Follow-ups come back on the right day. New work opens with a person's approval, and the admin's if you want.

**The team**
- Agent roles: the system prompt each agent starts from, as it really is.
- Agents machine by machine, with the CLI version you chose. Nothing updates itself unless you say so.
- Skills, commands, MCP servers and plugins reach every agent of the team, on every computer.
- Usage: every call the agents made, and the tokens each session is using, live.
- When the same mistake shows up in three handoffs, the admin gets a proposal to turn it into a rule or a skill.
- An outside agent, such as a reviewer or an adviser, with its own memory, reading only what you open to it.
- Turn off whatever you don't need. Memory stays.

**Where it works**
- Claude Code, Codex, Qwen Code and OpenCode, also together on the same memories. With Qwen Code and OpenCode, any OpenAI-compatible model, including one you run yourself.
- In the terminal and in the Claude and Codex desktop apps. Linux and macOS; on Windows, through WSL. OpenCode on Linux for now.
- Delminio Cloud, hosted in Germany, or Delminio Enterprise on your own Linux server, with sign-in through your company account (Microsoft Entra, Google Workspace, Okta, Keycloak).

**Your data**
- The shared memories are copied to a git repository of yours, if you connect one.
- When an Enterprise licence expires, Delminio goes read-only. It is never switched off, and your data stays readable.

Everything, with screenshots: [delminio.com/en/features](https://delminio.com/en/features)

## Get started

Delminio is in closed beta, by invitation, and free for the whole beta. [Ask for an invitation](https://delminio.com/en#invite-card).

- **Delminio Cloud**: nothing to install by hand. The Dashboard gives you one sentence for your agent (Claude Code, Codex, Qwen Code or OpenCode), opened in your project folder. The agent reads the steps, runs the commands and tells you how to restart it with Delminio inside.
- **No agent on your computer yet?** The same box gives you one command that installs the agent you picked and starts it with that sentence.
- **Delminio Enterprise**, on request: your agent installs it from our registry, following [the public install text](https://app.delminio.com/installa.en.md). [The whole installation on video](https://youtu.be/nVwot9R-1yQ), 18 minutes on a clean server.

Before connecting, read what the agent will run: [`agent/aggancia.en.md`](agent/aggancia.en.md). Your project's code is not touched, nothing needs admin rights, and `delminio disconnect` puts your settings back as they were. → [First steps](https://delminio.com/en/guide/first-steps)

## Read it before you run it

Every file this client installs is listed in a manifest signed with Delminio's release key, and that key is not on the server: a file changed on the server, Delminio Cloud included, never reaches your computer. How to check a release yourself, what the client writes and where, and exactly what leaves your machine: [`VERIFY.md`](VERIFY.md).

Security issues: [security@delminio.com](mailto:security@delminio.com) · [`SECURITY.md`](SECURITY.md)

## More

[Guide](https://delminio.com/en/guide) · [Your data](https://delminio.com/en/guide/your-data) · [Security](https://delminio.com/en/security) · [Changelog](CHANGELOG.md) · [Licence](LICENCE): you may read and verify this code, not reuse it.

File names are in Italian, as the service serves them: `aggancia` means connect, and `FIRMA` is the signed manifest.

In italiano: [delminio.com](https://delminio.com)
