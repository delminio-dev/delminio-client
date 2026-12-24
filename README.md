<p align="center">
  <a href="https://delminio.com/en"><img src="docs/readme/logo.svg" alt="Delminio" height="72"></a>
</p>

<h1 align="center">Delminio</h1>

<p align="center"><b>Stop being your agents' memory. And their babysitter.</b></p>

<p align="center">Persistent memory and rules for Claude Code, Codex, Qwen Code and OpenCode.<br>Every session picks up where the last one stopped, and stops where you tell it to.</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-2.37.0-1f2937" alt="version 2.37.0">
  <img src="https://img.shields.io/badge/releases-signed-15803d" alt="signed releases">
  <img src="https://img.shields.io/badge/licence-source--available-6b7280" alt="source-available licence">
  <img src="https://img.shields.io/badge/cloud-hosted%20in%20the%20EU-1d4ed8" alt="cloud hosted in the EU">
</p>

<p align="center">
  <a href="https://delminio.com/en">Website</a> ·
  <a href="https://delminio.com/en/guide">Docs</a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="https://delminio.com/en/guide/whats-new">What's new</a>
</p>

<p align="center"><a href="https://app.delminio.com/demo"><b>Try the live demo</b></a>: no sign-up, read-only.</p>

<p align="center">
  <a href="https://delminio.com/en"><img src="docs/readme/app.webp" alt="The Delminio app: two agents at work, Claude Code and Codex, and an exception request waiting for an answer. On the phone, the same request, ready to grant." width="900"></a>
</p>

Delminio is in open beta, free for the whole beta. [Create your space](https://delminio.com/en#invite-card).

## Highlights

- **Every session picks up where the last one stopped**, and gets the memories on the topic with every message. [→](#it-picks-up-where-it-stopped)
- **Agents stop where you decide**: a decision on a file or a command blocks them, and you grant the exception from your phone. [→](#it-stops-where-you-decide)
- **Secrets from your phone**: the value goes to the command, never into the chat. [→](#secrets-from-your-phone)
- **Parked work wakes itself up** when what it waits for is done. [→](#parked-work-wakes-itself-up)
- **`delminio why file:line`** tells you which session wrote a line, and why. [→](#why-is-this-line-like-this) · [all commands](#commands)
- **Claude Code and Codex on the same project**, at the same time, on the same memory. [→](#several-agents-one-project)
- **The same mistake three times becomes a rule**, if you say yes. [→](#it-learns-from-its-mistakes)
- **One space per client**, and the folder decides which. [→](#one-client-one-space)
- **The client is public and signed** with a key that isn't on our server. [→](#read-it-before-you-run-it)

## Quick start

1. **Sign up with your email** at [delminio.com](https://delminio.com/en#invite-card). You get a link, and you're in.
2. **The Dashboard gives you one sentence** for your agent: Claude Code, Codex, Qwen Code or OpenCode. Paste it in the agent, opened in your project folder.
3. **The agent reads the steps, runs the commands**, and tells you how to restart it with Delminio inside. From there, ask it anything: it knows the whole guide.

No agent on your computer yet? The same box gives you one command that installs the agent you picked and starts it with that sentence.

Your project's code is not touched, nothing needs admin rights, and `delminio disconnect` puts everything back as it was. Before connecting, you can read what the agent will run: [`agent/aggancia.en.md`](agent/aggancia.en.md).

### A session, start to end

- **Opening**: type `/opening` (in Codex, `opening`, without the slash), or just write what you need: the opening runs anyway with your first message.
- **Closing**: type `/closing` (in Codex, `closing`). Saying bye works too, but the command is the sure way. Then wait: the agent commits, rereads the memories it touched and writes the handoff. Don't close the terminal before it's done, or the session ends without a handoff.

**Delminio Enterprise**, on your own server, is on request: your agent installs it from our registry, following [the public install text](https://app.delminio.com/installa.en.md). [The whole installation on video](https://youtu.be/nVwot9R-1yQ), 18 minutes on a clean server.

## Features

### It picks up where it stopped

The last handoff, the open work and the decisions already made reach the agent before it writes a line, and the memories on the topic come back with every message. Every session ends with a handoff that Delminio checks: if the next session couldn't start from it, it goes back. Claude Code today, Codex tomorrow: the same memory.

<img src="docs/readme/riparte.webp" alt="A real handoff: what was done, where the work stands, the memories reread and changed. The next session starts from here." width="800">

### It stops where you decide

Put a decision on a file, a command or an agent tool. The agent gets it the moment it's about to touch it. One that warns informs it; one that blocks stops it, and it asks you. You grant the exception from your phone, for that command, once. Your customers' data can be closed the same way, to the admin's agent too.

<img src="docs/readme/si-ferma.gif" alt="An agent in the terminal is stopped by a decision on the production database, and the exception is granted from the phone." width="800">

### Secrets from your phone

The agent asks for a password or a token, with its reason. You grant it with your passkey, for that command or, if the agent asks for a time window, for an hour, and the value goes to the command, in its environment: not into the chat, not into a file. Encrypted, with the key on your phone. Paste your `.env` to start. On Delminio Cloud the vault opens from the Delminio app for Android; on Enterprise, from any phone. → [How the vault works](https://delminio.com/en/guide/vault)

<img src="docs/readme/cassaforte.webp" alt="The vault on the phone: the agent asks for a secret and says why." width="320">

### Parked work wakes itself up

One Backlog for people and agents. A task waiting on another reopens on its own when that one closes. A follow-up comes back on the day you chose. Every task says what "done" means, and which memories to read before starting.

<img src="docs/readme/backlog.webp" alt="The Backlog: a task waiting on another, and a follow-up due today." width="800">

### Why is this line like this?

Ask your agent, or the terminal:

```
$ delminio why checks/push-main.py:15
checks/push-main.py:15 → the commit 4aaa0e2 of 2026-11-22, by Sarah: “Allow only the booking lookup script, and add the push-to-main check”
   → the session S1 (claude-opus-5-5), with prova-sarah, started on 2026-11-22
   → it ended on 2026-11-22 with the commit a41a2d2c95 in booking-api-memories: …
```

It tells you which session wrote that line, and its handoff. If another Delminio connected to the same repository wrote it, it says so.

### Several agents, one project

Claude Code and Codex on the same repository at the same time. They see each other, message each other, and a message wakes the session that's waiting. They reach the main branch one at a time: the second one waits.

<img src="docs/readme/agenti.gif" alt="Two sessions on the same project message each other, and the message wakes the one that was waiting." width="800">

### It learns from its mistakes

When the same mistake shows up in the handoffs of three sessions, the admin gets a proposal to turn it into a rule or a skill. Usage shows the searches that find nothing: that's the memory you're missing.


### One client, one space

Each space has its own memories, Backlog and decisions, and none reads another's. You don't pick one: the folder decides. Start the agent in a client's repository, and it works for that client. Up to three spaces in the beta.

<img src="docs/readme/spazi.webp" alt="Two spaces, two separate projects: you switch between them, but they don't read each other." width="500">

## Also in the box

- **No duplicates**: a new memory too close to an existing one is stopped, and the agent updates that one.
- **Memories checked against the code** at regular intervals: what's stale, what to merge, what to delete. A person decides.
- **Day one**: the agent reads the repository and proposes the first memories. A `CLAUDE.md` you already had is copied before anything is touched.
- **Past handoffs are searchable**: the agent finds the session that already solved the problem.
- **Agent roles, skills, commands, MCP servers and plugins** reach every agent of the team, on every computer.
- **CLI versions machine by machine**, and none updates itself unless you say so.
- **Change sign-off** (on request): on the files you choose, a change needs passing tests, a recorded review and two people's sign-off, each with a passkey. Make it a required check in your CI, and an unsigned change can't be merged. Auditors can recheck the trail without Delminio: [`SIGNOFF.md`](SIGNOFF.md).
- **An outside agent**, such as a reviewer, with its own memory and only what you open to it. It doesn't take a seat.
- **Usage**: every call the agents made, and the tokens each session is using, live.
- **A photo or a PDF from your phone** straight into an agent's folder.
- **Obsidian**: your agents read your vault through its MCP server and, with the copy on git connected, the memories open in Obsidian as a vault.
- **Turn off what you don't need.** Memory stays.

## Commands

Your agent does almost everything by itself, and runs its own commands. These are the ones for you, from a terminal in a connected project. `delminio help` lists them in your space's language.

| Command | What it does |
|---|---|
| `delminio why <file>:<line>` | Which session wrote that line, and its handoff |
| `delminio handoff-of S<n>` | A session's whole handoff |
| `delminio backlog help` | The Backlog from the terminal: search, open, close |
| `delminio accept` | Approve the agent options, servers and plugins waiting on this computer |
| `delminio agents` | Set up this space's agents on this computer; `agents status` shows their versions |
| `delminio connect-all` | Connect all the space's projects on this computer at once |
| `delminio vault list` | The secrets your agents can ask for |
| `delminio review` | The project's automatic checks |
| `delminio errors [days]` | The tool calls that failed on this computer; they never leave it |
| `delminio signoffs check [a..b]` | Signed, to sign, changed: exits with 1 if a sign-off is missing, for your CI |
| `delminio signoffs description [a..b]` | A pull request's text: the person's words and the facts |
| `delminio signoffs report [a..b]` | The commit-by-commit report for the auditor |
| `delminio app-codex` | Delminio in the Codex desktop app |
| `delminio disconnect` | Disconnect the project and put everything back as it was |

→ [All commands, with details](https://delminio.com/en/guide/commands)

## Where it works

- **Agents**: Claude Code, Codex, Qwen Code, OpenCode, also together on the same memories. Qwen Code and OpenCode take any OpenAI-compatible model, including one you run yourself. Also in the Claude and Codex desktop apps. Other agents through MCP and REST.
- **Systems**: Linux and macOS. Windows through WSL. OpenCode on Linux for now.
- **Delminio Cloud**: hosted by us on a Hetzner server in Germany, a separate database for each customer.
- **Delminio Enterprise**: on your own Linux server, on request. No memory is ever sent to us. Sign-in with your company account through OpenID Connect. The embedder runs in your network too.
- **Your git**: memories, Backlog and decisions copied as text files to a repository of yours: always with Enterprise, when you connect it on Delminio Cloud.

## Read it before you run it

This repository is the **client**: everything Delminio runs on your computer, published so you can read it before you connect.

- Every file it installs is listed in a manifest signed with Delminio's release key, and that key is not on the server: a file changed on the server, Delminio Cloud included, never reaches your computer.
- Delminio Enterprise images are signed with cosign too, with an SBOM and build provenance.
- When an Enterprise licence expires, Delminio goes read-only. It is never switched off.

```
ssh-keygen -Y verify -f allowed_signers -I rilasci@delminio.com -n delminio-kit -s FIRMA.sig < FIRMA
```

How to check a release and an image yourself, what the client writes and where, and exactly what leaves your machine: [`VERIFY.md`](VERIFY.md). For auditors: [`SIGNOFF.md`](SIGNOFF.md). Security issues: [security@delminio.com](mailto:security@delminio.com) · [`SECURITY.md`](SECURITY.md)

## FAQ

**Is it open source?**
The client is source-available: you may read and verify every file, not reuse it. The [licence](LICENCE) says exactly what you can do.

**Which model does it use?**
Yours. Your agent runs on your own account with Anthropic, OpenAI or any provider you pick. Delminio gives it memory and rules; it doesn't sell you tokens.

**What if my CLI gets its own team memory tomorrow?**
It will remember. But a memory doesn't stop a command, doesn't keep a customer's data closed and doesn't ask a person before a secret leaves the vault. Delminio does, for all four CLIs at once.

**How much does it cost?**
Nothing, for the whole beta: up to five people and three spaces. If we ever close it, you'll know thirty days ahead. → [Pricing](https://delminio.com/en/pricing)

## More

[Docs](https://delminio.com/en/guide) · [Your data](https://delminio.com/en/guide/your-data) · [Security](https://delminio.com/en/security) · [For teams](https://delminio.com/en/teams) · [Changelog](CHANGELOG.md) · [Contributing](https://github.com/delminio-dev/.github/blob/main/CONTRIBUTING.md) · [Licence](LICENCE)

File names are in Italian, as the service serves them: `aggancia` means connect, and `FIRMA` is the signed manifest.

In italiano: [delminio.com](https://delminio.com)
