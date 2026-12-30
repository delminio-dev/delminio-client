<p align="center">
  <a href="https://delminio.com/en"><img src="docs/readme/logo.svg" alt="Delminio" height="72"></a>
</p>

<h1 align="center">Delminio</h1>

<p align="center"><b>Stop being your agents' memory. And their babysitter.</b></p>

<p align="center">Persistent memory and rules for Claude Code, Codex, Grok Build, Qwen Code and OpenCode.<br>Every session picks up where the last one stopped, and stops where you tell it to.</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-2.40.0-1f2937" alt="version 2.40.0">
  <img src="https://img.shields.io/badge/releases-signed-15803d" alt="signed releases">
  <img src="https://img.shields.io/badge/licence-source--available-6b7280" alt="source-available licence">
  <img src="https://img.shields.io/badge/cloud-hosted%20in%20the%20EU-1d4ed8" alt="cloud hosted in the EU">
</p>

<p align="center">
  <a href="#quick-start">Quick start</a> ·
  <a href="#everything-it-does">Everything it does</a> ·
  <a href="CHANGELOG.md">Changelog</a> ·
  <a href="https://delminio.com/en/guide">Docs</a> ·
  <a href="https://delminio.com/en">Website</a>
</p>

<p align="center"><a href="https://app.delminio.com/demo"><b>Try the live demo</b></a>: no sign-up, read-only.</p>

<p align="center">
  <a href="https://app.delminio.com/demo"><img src="docs/readme/app.webp" alt="The Delminio app: two agents at work, Claude Code and Codex, and an exception request waiting for an answer. On the phone, the same request, ready to grant." width="900"></a>
</p>

Delminio is in open beta, free for the whole beta. [Create your space](https://delminio.com/en#invite-card).

## Latest

**224 versions since 11 October 2026.** Among the big ones:

- **24 December 2026 · Grok Build** joins Claude Code, Codex, Qwen Code and OpenCode, on the same memory.
- **24 December 2026 · A plugin for Claude Code** connects a project: one command, then one sentence to your agent.
- **24 December 2026 · The Android app** is on [Google Play](https://play.google.com/store/apps/details?id=com.delminio.app).
- **23 December 2026 · One question on day one** instead of a setup checklist.
- **23 December 2026 · Sign in with Google or GitHub** on Delminio Cloud.

→ [The whole changelog](CHANGELOG.md), fixes included

## Quick start

1. **Create your space** at [delminio.com](https://delminio.com/en#invite-card) with your email, or with Google or GitHub from the [sign-in page](https://app.delminio.com).
2. **The Dashboard gives you one sentence** for your agent. Paste it in the agent, opened in your project folder.
3. **The agent reads the steps, runs the commands**, and tells you how to restart it with Delminio inside. From there, ask it anything: it knows the whole guide.

No agent on your computer yet? The same box gives you one command that installs the agent you picked and starts it with that sentence.

Already in Claude Code? Install the plugin, then write “connect this project to Delminio”:

```
/plugin install delminio --marketplace delminio-dev/delminio-client
```

Your project's code is not touched, nothing needs admin rights, and `delminio disconnect` puts everything back as it was. Before connecting, you can read what the agent will run: [`agent/aggancia.en.md`](agent/aggancia.en.md).

**Then work as usual.** Open with `/opening`, or just write what you need. Close with `/closing`, and wait for the agent to write the handoff before you close the terminal. In Codex they are `opening` and `closing`, without the slash.

## See it work

### It stops where you decide

Put a decision on a file, a command or an agent tool. The agent gets it the moment it's about to touch it. If you want, it stops and asks, and you grant the exception from your phone, for that command, once. Your agent can't loosen a decision that stops you too: it can only send you a proposal.

<img src="docs/readme/si-ferma.gif" alt="An agent in the terminal is stopped by a decision on the production database, and the exception is granted from the phone." width="800">

### It picks up where it stopped

The last handoff, the open work and the decisions already made reach the agent before it writes a line, and the memories on the topic come back as you talk. Every session ends with a handoff that Delminio checks: if the next session couldn't start from it, it goes back. Claude Code today, Codex tomorrow: the same memory.

<img src="docs/readme/riparte.webp" alt="A real handoff: what was done, where the work stands, the memories reread and changed. The next session starts from here." width="800">

### Secrets from your phone

The agent asks for a password or a token, with its reason. You grant it with your passkey, and Delminio gives the value to the command, not to the agent. The key that opens the vault is on your phone. On Delminio Cloud you need the Android app; on Enterprise, any phone's browser will do, iPhone included. → [How the vault works](https://delminio.com/en/guide/vault)

<img src="docs/readme/cassaforte.webp" alt="The vault on the phone: the agent asks for a secret and says why." width="320">

### Several agents, one project

Claude Code and Codex on the same repository at the same time. They see each other, message each other, and a message wakes the session that's waiting. They reach the main branch one at a time: the second one waits.

<img src="docs/readme/agenti.gif" alt="Two sessions on the same project message each other, and the message wakes the one that was waiting." width="800">

### Why is this line like this?

Ask your agent, or the terminal. You get the session that wrote the line, and its handoff.

```
$ delminio why checks/push-main.py:15
checks/push-main.py:15 → the commit 4aaa0e2 of 2026-11-22, by Sarah: “Allow only the booking lookup script, and add the push-to-main check”
   → the session S1 (claude-opus-5-5), with …, started on 2026-11-22
   → it ended on 2026-11-22 with the commit a41a2d2c95 in booking-api-memories: …
```

### Parked work wakes itself up

One Backlog for people and agents. A task waiting on another reopens on its own when that one closes. A follow-up comes back on the day you chose.

<img src="docs/readme/backlog.webp" alt="The Backlog: a task waiting on another, and a follow-up due today." width="800">

## Everything it does

177 features, by area. Open the ones you care about. All of it is included during the beta, with change sign-off on request; items marked Enterprise need your own server. What each plan will include is in [Pricing](https://delminio.com/en/pricing).

<details>
<summary><b>Starting a session that already knows</b> · 16</summary>

- **The last handoff, the open work and the decisions already made** arrive before the first line of code.
- **Opens with a command, or by itself** with your first message.
- **Memories on the topic with your messages**: when the subject changes, the agent gets the ones it needs and hasn't opened yet.
- **Agent roles**: who the agent is, how it works, and which memories it has read in full when it starts. For the whole team, or only yours.
- **Name a memory inside a role**: when the memory changes, the role changes with it.
- **The price of every start, in tokens**, split between role, opening and memory index.
- **Rules written for each model**, for that model's habits.
- **An index of the memories**, always up to date, that shows each person only what they can read.
- **Your own words**: what you call the people, the agent and the tools.
- **Day one**: one question, then a tour of the code if the project already exists, and the first memories proposed to you.
- **The notes you already have**, like a `CLAUDE.md`, are copied before anything is touched.
- **After that, one suggestion at a time**, only when the project gives a reason. At most one per session, and a “no” stands.
- **Base rules ready to use**, updated with the product. You extend them without editing them.
- **A rule you switched off comes back with the reason** when the project needs it again.
- **Updates never write over your changes**: you take the new text, or keep yours.
- **Your own scripts** at the opening and at the closing, once a person has accepted them on that computer.
</details>

<details>
<summary><b>Memory</b> · 17</summary>

- **Semantic search**, search by words, and search for the exact text.
- **One search** for memories, tasks and past handoffs.
- **Answers with the section that matters**, not the whole page.
- **No duplicates**: a new memory too close to an existing one is stopped, and the agent updates that one.
- **Warns about a dead reference**: a memory that names a file that's gone, or a name that changed in the code.
- **Warns about history**: a memory should say how things are, not how they were.
- **Says what to review and why**: near-duplicates, never opened, too heavy, broken links.
- **Rereads itself at every closing**: the agent updates or confirms the memories on the session's subjects.
- **Reviewed against the code** at regular intervals. The agent finds, a person decides.
- **Your own categories**, each with its size limit.
- **Admin-only memories**, and personal ones that not even the admin sees.
- **What changed in a memory** over the last days, line by line.
- **A trash you can restore from.**
- **Catches stray notes**: if a notes file grows in the repository, the agent asks whether to bring it into the memories.
- **Your choice of embedder**, and the index rebuilds itself when you change it (Enterprise). On Delminio Cloud it's ours, and included.
- **The embedder is in the Enterprise kit**, already on, and runs without a GPU.
- **Opens in Obsidian** from your memories repository, and your agents can read your vault through its MCP server.
</details>

<details>
<summary><b>Handoffs</b> · 8</summary>

- **Every session closes with a handoff**, and an incomplete one goes back with the reason.
- **You close it**, with a command or by saying goodbye. The agent never suggests it.
- **From a line of code to the session that wrote it**, and to its handoff.
- **The same mistake in three sessions becomes a proposal**: fix the cause, write a rule, write a skill, or nothing.
- **A wrong handoff can be corrected**: the next session gets the corrected one, and git history stays as it was.
- **Past handoffs are searchable**: the agent finds the session that already solved the problem.
- **An interrupted session is recognised**, with the folder and the uncommitted files it left behind.
- **The text of a handoff or a commit can be deleted** from the service.
</details>

<details>
<summary><b>Several agents at once</b> · 9</summary>

- **They see each other**: who's working, where, and on what. When one changes work, the others are told.
- **They message each other**, and an urgent message wakes a session that's waiting.
- **Different CLIs at the same time**, on the same memories.
- **A folder and a branch for each session**, so they don't overwrite each other.
- **The main branch one at a time**: on the same computer, the second session waits for the first.
- **A merge that isn't clean cancels itself**, and one that would sweep away another session's unfinished work stops and says so.
- **A warning before touching something shared**, like a database or a running service.
- **Live tokens for every session**, sub-agents included.
- **What those tokens are made of**: startup, Delminio, work, model and person. On Grok Build you get the total.
</details>

<details>
<summary><b>Protected decisions: stopping before the damage</b> · 15</summary>

- **On a file, a command or an agent tool**, including the tools of an MCP server.
- **Warns or blocks**, as you choose.
- **An exception from your phone**, for that command and once, with the agent's reason in front of you.
- **Stops the admin too**, if you say so.
- **The agent can't loosen it**: on a decision that stops the admin too, or that protects third-party data, a change becomes a proposal you approve or reject.
- **Your own check before the command**: a script looks at the command and the folder, and the decision speaks only when it's really broken.
- **If the check doesn't start, the command doesn't slip through**: it stops. The admin goes ahead with a warning, unless the decision stops the admin too.
- **Recognises the command in disguise**: behind `sudo`, `xargs`, `bash -c`, `git -C`, a git alias or a tool that wraps it.
- **Your customers' data closed to every agent**, the admin's included, with a register of every request and who granted it.
- **A tool to use instead**: the agent stopped on customer data is told which script answers without showing it.
- **Only in some repositories**, if you want.
- **Which computers run a check**, and where it still waits to be accepted.
- **Three decisions ready from day one**: no forced push, no skipped commit checks, no throwing away unsaved work. They warn the agent before the command; you can make them block.
- **Built-in safeguards** against actions that break things by themselves, like a command that would close the agent.
- **Counts how often** each one has stopped an agent.

It stops honest mistakes, not someone determined to get around it. Keep branch protection on your git server.
</details>

<details>
<summary><b>Secrets</b> · 12</summary>

- **The key is on your phone**: with the Android app on Delminio Cloud, in the phone's browser on Enterprise, iPhone included. The service keeps the names and the encrypted text. The admin turns the vault on.
- **The value goes to the command, not to the agent**: for that command, or for an hour.
- **Fingerprint, face or PIN** to grant, with a passkey.
- **Covered if a command prints it by accident**: the client masks the values it recognises. A net against slips, not a guarantee.
- **Encrypted for the computer that asks**, too. A new computer shows its fingerprint, and you compare it.
- **A whole `.env` at once**, checked in a list before you save.
- **The agent can propose a secret**, deposit one it already has without showing it, or ask you to delete one. You decide.
- **Categories inside categories**, like `office/nas`, and time-bound access to just one of them.
- **Delegates**: a colleague grants their own agents' requests, only for the secrets you assign.
- **A second device, and a recovery code** that only you have.
- **A log of every request**, with who decided it. Never a value.
- **Provider keys handed to the agent at launch**, never written to a file (Enterprise).
</details>

<details>
<summary><b>Backlog</b> · 12</summary>

- **Tasks, decisions to make and follow-ups** in one place, as a list or a Kanban board.
- **Every task says when it's done**, what harm it does if nobody looks at it, and which memories to read first.
- **A task waiting on another reopens by itself.**
- **A follow-up comes back on the day you chose**, with what must be true that day.
- **A task can check itself**: a command says whether it's done, and closes it.
- **In validation**: a task that's done but has to hold for a while before it closes.
- **New work only with a person's approval**, and the admin's too if you want.
- **Assigned to a person or to an outside agent.**
- **Questions a few at a time**, the most important first.
- **The agent writes your answer**, never one it thought up.
- **No duplicates**: an item too close to an open one has to say how it differs.
- **An alarm when work piles up** faster than it closes.
</details>

<details>
<summary><b>Agents on your computers</b> · 19</summary>

- **Five CLIs**: Claude Code, Codex, Grok Build, Qwen Code and OpenCode.
- **Add an agent in the app** and it becomes a command on every computer.
- **Any OpenAI-compatible model** with Qwen Code and OpenCode, including one on your own server.
- **OpenCode on your own model** makes no calls outside your network.
- **Start free**, with no subscription and no key, on OpenCode's free models.
- **You choose the CLI version**, computer by computer. None updates itself unless you say so.
- **Which CLI versions have been tested** with Delminio.
- **New models without surprises**: an agent moves to its family's new model once it's been tested with Delminio, and one tap takes it back.
- **Try a model before you use it** with Qwen Code: tools, cache, context, and a verdict.
- **Loops are cut**: on OpenCode, a model that makes the same call and gets the same answer is stopped the third time.
- **Installs the missing CLI for you**, and checks its fingerprint.
- **Options written by someone else** run on your computer only after you accept them.
- **Personal agents and roles**, only on your computers. To give one to everyone, you propose it.
- **Your own preferences** on top of the team's.
- **The same agent name in several projects**: the folder decides which one starts.
- **Local conversations deleted for you**, if you choose: at the end of the session, or after every reply.
- **Failed tool calls in a list** that never leaves your computer.
- **The Claude and Codex desktop apps**, too.
- **Which agents run where**, computer by computer.
</details>

<details>
<summary><b>An outside agent: a reviewer, a consultant</b> · 10</summary>

- **Its own memory**, and only what you open to it. It doesn't take a seat.
- **Works on copies** of your repositories, versioned files only: a `.env` outside git never gets there.
- **Knows which client it's working for** from the folder you call it from.
- **The same one in all your spaces**, and a separate one for people who are in just one (Enterprise).
- **Its own tasks**, and what it proposes waits for your approval.
- **Its own checked handoff**: no line leaves its memories without a reason.
- **Rereads all its memories** every five sessions.
- **Its own isolated browser**, with screenshots.
- **Answers every session that writes to it.**
- **Sends you its files** on your phone.
</details>

<details>
<summary><b>Skills, commands and plugins for the team</b> · 6</summary>

- **Skills, commands, agents and MCP servers** reach the team's agents on every computer.
- **For everyone, or only for some roles.**
- **Bring a skill you already have to the team** with one tap.
- **Members propose, the person who decides answers**, with the reason.
- **Which skills are used, and which nobody loads**, on Claude Code and Qwen Code.
- **Plugins for the whole team** on Claude Code, Codex, Qwen Code and Grok Build, once the person at each computer accepts them. On Claude Code and Codex, you also turn the ones already installed on and off from the app.
</details>

<details>
<summary><b>Several projects, several clients</b> · 8</summary>

- **One space per project or client.** The folder decides which, so there's nothing to choose.
- **Separate memories, Backlog and decisions**: people see only the spaces they're in.
- **Read your main space from the others**, and only what you could read there anyway.
- **Fix something in another space** by writing `name@space`, without opening another agent.
- **A shared base** of roles, memories, agents and decisions for every space. What a space changes stays its own (Enterprise).
- **One repository in several spaces**, and its owner's decisions warn the others too (Enterprise).
- **An outside collaborator only in their project**, who sees nothing of the rest.
- **A repository missing on this computer**: the agent offers to clone and connect it.
</details>

<details>
<summary><b>People</b> · 8</summary>

- **Admins and members.** On Delminio Cloud an invitation works once, for that email address only.
- **Who decides, area by area**: agents, roles, team, plugins, decisions. You can hand a member just one.
- **Members who read only what their role opens.**
- **A person approves every new computer**, with a code to compare.
- **Sign in with Google or GitHub** on Delminio Cloud, and two-step verification.
- **Where you're signed in**: every browser and phone. Close one, or all the others at once.
- **Company accounts** through OpenID Connect: Microsoft Entra, Google Workspace, Okta, Keycloak (Enterprise).
- **When our documents change**, you read what's new in them before you confirm.
</details>

<details>
<summary><b>The app and your phone</b> · 8</summary>

- **An Android app** for Delminio Cloud, a web app for Enterprise.
- **A notification when an agent is waiting for you.**
- **“For you, now”**: only what needs a decision from you.
- **A photo or a PDF from your phone** straight into an agent's folder, and files from the agent back to you.
- **The whole guide inside**, and your agent reads it too.
- **A live demo**, with no sign-up.
- **In English and Italian**: app, rules, commands and messages.
- **HTTPS on your own network** without buying a certificate (Enterprise).
</details>

<details>
<summary><b>Measuring and reviewing</b> · 6</summary>

- **The searches that find nothing**: that's the memory you're missing.
- **The memories that matter**, and the ones nobody opens.
- **How sessions end**: with a handoff, or without.
- **Reviews on your own schedule**, by sessions, days or changed lines of code.
- **As many reviews as you need**, each with its own pace and repositories.
- **Your agent can report a problem to us**, and the answer comes back to it.
</details>

<details>
<summary><b>Change sign-off</b> (on request) · 10</summary>

- **On the files you choose**: passing tests, a recorded review and two people's sign-off, each with a passkey.
- **An agent can't sign.**
- **The words the person used to ask for the change** stay tied to the commit.
- **An unsigned change doesn't get merged**, once you make it a required check. Delminio writes the CI file for GitHub and Forgejo, and gives you the lines for GitLab.
- **Rewriting the sign-off history shows.**
- **The pull request text**, with the facts and the person's words.
- **A report for the auditor** in HTML, CSV or JSON.
- **in-toto attestations**, checked with cosign and without Delminio.
- **Urgent changes** go in now, with the reason, and stay marked.
- **A person who leaves can have their name removed**, and the trail still checks out.

→ [`SIGNOFF.md`](SIGNOFF.md)
</details>

<details>
<summary><b>Your data, and the way out</b> · 13</summary>

- **Shared memories, Backlog, decisions and handoffs in your git**, as text files you can read without Delminio.
- **Correct a memory in the repository**, and it comes back in.
- **Delminio creates the GitHub repository for you**, with its own key.
- **Start again from that repository** and find what it holds.
- **Leaves with one command**, and puts everything back as it was.
- **A public, signed client**: a file changed on the server never reaches your computer.
- **Enterprise images signed with cosign**, with an SBOM and build provenance.
- **A backup before every update**, and one command to go back to the previous version (Enterprise).
- **An expired licence turns Delminio read-only.** Nothing is deleted.
- **A copy of your personal data** in a file, from your account.
- **Every feature switches off**, except memory.
- **Grows with your team**: add processes when many agents work at once (Enterprise).
- **Secrets from files, and your company's certificate authority** (Enterprise).
</details>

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

- **Agents**: Claude Code, Codex, Grok Build, Qwen Code and OpenCode, also together on the same memories. Qwen Code and OpenCode take any OpenAI-compatible model, including one you run yourself. Grok Build from version 2, in the terminal, not in the editor. Also in the Claude and Codex desktop apps. Other agents through MCP and REST.
- **Systems**: Linux and macOS. Windows through WSL. Grok Build and OpenCode on Linux for now.
- **Delminio Cloud**: hosted by us on a Hetzner server in Germany, a separate database for each customer.
- **Delminio Enterprise**: on your own Linux server, on request. No memory is ever sent to us. Your agent installs it from our registry, following [the public install text](https://app.delminio.com/installa.en.md): [the whole installation on video](https://youtu.be/nVwot9R-1yQ), 18 minutes on a clean server.
- **Your git**: always with Enterprise, when you connect it on Delminio Cloud.

## Read it before you run it

This repository is the **client**: everything Delminio runs on your computer, published so you can read it before you connect.

Every file it installs is listed in a manifest signed with Delminio's release key, and that key is not on the server: a file changed on the server, Delminio Cloud included, never reaches your computer.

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
It will remember. But a memory doesn't stop a command, doesn't keep a customer's data closed and doesn't ask a person before a secret leaves the vault. Delminio does, for all five CLIs at once.

**How much does it cost?**
Nothing, for the whole beta: up to five people and three spaces. If we ever close it, you'll know thirty days ahead. → [Pricing](https://delminio.com/en/pricing)

## More

[Docs](https://delminio.com/en/guide) · [Your data](https://delminio.com/en/guide/your-data) · [Security](https://delminio.com/en/security) · [For teams](https://delminio.com/en/teams) · [Changelog](CHANGELOG.md) · [Contributing](https://github.com/delminio-dev/.github/blob/main/CONTRIBUTING.md) · [Licence](LICENCE)

File names are in Italian, as the service serves them: `aggancia` means connect, and `FIRMA` is the signed manifest.

In italiano: [delminio.com](https://delminio.com)
