<p align="center">
  <a href="https://delminio.com/en"><img src="docs/readme/logo.svg" alt="Delminio" height="72"></a>
</p>

<h1 align="center">Delminio</h1>

<p align="center"><b>Stop being your agents' memory. And their babysitter.</b></p>

<p align="center">Persistent memory and rules for Claude Code, Codex, Grok Build, Qwen Code and OpenCode.<br>Every session picks up where the last one stopped, and stops where you tell it to.</p>

<p align="center">
  <a href="https://app.delminio.com/demo"><b>Live demo</b></a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="docs/features.md">All features</a> ·
  <a href="CHANGELOG.md">Changelog</a> ·
  <a href="https://delminio.com/en/guide">Docs</a>
</p>

<p align="center">
  <a href="https://app.delminio.com/demo"><img src="docs/readme/app.webp" alt="The Delminio app: Codex and Claude Code at work on the same project. On the phone, an agent asks for an exception, with the buttons to grant or deny it." width="900"></a>
</p>

Delminio is in open beta, free for the whole beta. [Create your space](https://delminio.com/en#invite-card). Or look around first in the [live demo](https://app.delminio.com/demo): no sign-up, read-only.

## It stops where you decide

Choose the commands, files and tools that need you. If you want, the agent stops before it acts and asks, with its reason. You grant it from your phone, for that command, once.

<img src="docs/readme/si-ferma.gif" alt="An agent is stopped before it reads the production database. It asks for an exception, and Sarah grants it from her phone." width="800">

It stops honest mistakes, not someone determined to get around it. Keep branch protection on your git server.

## It picks up where it stopped

Close a session in Claude Code and open the next one in Codex. It starts from the last handoff, the open work and the decisions already made. Delminio checks every handoff: if the next session couldn't start from it, it goes back.

<img src="docs/readme/riparte.webp" alt="A handoff in the app: what the session did, where the work stands, and the memories it changed." width="800">

## Secrets go to the command, not to the agent

The agent asks for a password or a token, with its reason. You grant it with your passkey, and Delminio gives the value to the command. The key that opens the vault is on your phone and on the phones of the people you choose. Delminio keeps only the names and the encrypted text.

<img src="docs/readme/cassaforte.webp" alt="The vault on the phone: an agent asks for a token for 60 minutes and says why." width="320">

On Delminio Cloud you need the Android app. On Enterprise any phone's browser will do, iPhone included. [How the vault works](https://delminio.com/en/guide/vault)

## And also

- **Several agents on one project.** They see each other and message each other. On the same computer, they reach the main branch one at a time.
- **Why is this line like this?** `delminio why <file>:<line>` shows the session that wrote it, and its handoff.
- **Work that comes back by itself.** A task waiting on another reopens when that one closes. A follow-up returns on the day you chose.
- **One space per client.** Memories, tasks and decisions stay separate, and the folder decides which space you're in.
- **Your memories in your git.** Connect a repository, and the shared ones are also text files you can read without Delminio.
- **A check in your CI**, on request. On the files you choose, a change needs passing tests, a recorded review and two people's sign-off before it's merged. [`SIGNOFF.md`](SIGNOFF.md)

[All features, by area](docs/features.md)

## Quick start

You need Linux, macOS or Windows with WSL, and `git`, `curl`, `python3` and `ssh-keygen`.

**1. Create your space** at [delminio.com](https://delminio.com/en#invite-card) with your email, or [sign in with Google or GitHub](https://app.delminio.com).

**2. Connect your project.** In Claude Code, opened in your project folder, install the plugin:

```
/plugin install delminio --marketplace delminio-dev/delminio-client
```

Then write: “Connect this project to Delminio”.

With any other agent, paste the sentence you find in your Dashboard. No agent yet? The Dashboard gives you one command that installs it. OpenCode's free models are enough to try: no subscription, no key.

**3. Work as usual.** Write what you need, and close with `/closing` (in Codex, `closing`). The next session starts from there.

Connecting doesn't touch your project's code and needs no admin rights. `delminio disconnect` puts everything back as it was. [Read what the agent will run](agent/aggancia.en.md) · [All commands](https://delminio.com/en/guide/commands)

## What leaves your computer

Your project's code is not sent. Delminio mainly receives:

- **Every message you write to the agent**, with the end of its previous answer, to find the memories you need. Not kept.
- **The model name and the token counts** of each session.
- **What your agents save**: memories, tasks, and the handoff at the end of a session.

The full list is in [`VERIFY.md`](VERIFY.md#what-leaves-your-computer) and, server side included, in [Your data](https://delminio.com/en/guide/your-data).

This repository is the client: everything Delminio runs on your computer. Every file is listed in a manifest signed with a key that is not on the server, so a file changed on the server never reaches your computer. [Check a release yourself](VERIFY.md)

## Where it works

- **Agents**: Claude Code, Codex, Grok Build, Qwen Code and OpenCode, also together on the same memories. Others through MCP and REST.
- **Models**: yours, on your own account. Qwen Code and OpenCode take any OpenAI-compatible model, including one you run yourself.
- **Systems**: Linux, macOS, and Windows through WSL. Grok Build and OpenCode on Linux for now.
- **Delminio Cloud**: hosted by us in Germany, with a separate database for each customer.
- **Delminio Enterprise**: on your own Linux server, on request. [Watch the whole installation](https://youtu.be/nVwot9R-1yQ).

## FAQ

**I already have a CLAUDE.md. Why this?**
If you have one project, one agent at a time and a short CLAUDE.md, you don't need it. Delminio is for when projects, agents or rules pile up. Connecting doesn't change your CLAUDE.md. Delminio adds the work left open, the same memory for every CLI, and rules that can stop a command.

**What if my CLI gets its own team memory tomorrow?**
It will remember. But a memory doesn't stop a command, doesn't keep a customer's data closed and doesn't ask a person before a secret leaves the vault. Delminio does, for all five CLIs at once.

**How much does it cost?**
Nothing, for the whole beta: up to five people and three spaces. If we ever close it, you'll know thirty days ahead. [Pricing](https://delminio.com/en/pricing)

**Is it open source?**
The client is source-available: you may read and verify every file, not reuse it. The [licence](LICENCE) says exactly what you can do.

---

[Security](https://delminio.com/en/security) · [For teams](https://delminio.com/en/teams) · [Contributing](https://github.com/delminio-dev/.github/blob/main/CONTRIBUTING.md) · [Report a security issue](SECURITY.md) · [In italiano](https://delminio.com)

Some file names are in Italian, as the service serves them: `aggancia` means connect, and `FIRMA` is the signed manifest.
