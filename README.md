<p align="center">
  <a href="https://delminio.com/en"><img src="docs/readme/logo.svg" alt="Delminio" height="72"></a>
</p>

<h1 align="center">Delminio</h1>

<p align="center"><b>Stop being your agents' memory. And their babysitter.</b></p>

<p align="center">Persistent memory and rules for Claude Code, Codex, Grok Build, Qwen Code and OpenCode.<br>Every session picks up where the last one stopped, and stops where you tell it to.</p>

<p align="center">
  <a href="https://app.delminio.com/demo"><b>Live demo</b></a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="#everything-it-does">Everything it does</a> ·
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
- **A check in your CI.** On the files you choose, the merge waits for your signature, with a passkey. On a team, for two or more people's. [`SIGNOFF.md`](SIGNOFF.md)

[Everything it does, by area](#everything-it-does)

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

## Everything it does

The whole list, by area. Open the ones you care about. All of it is included during the beta. Items marked Enterprise need your own server. What each plan will include is in [Pricing](https://delminio.com/en/pricing).

<details>
<summary><b>Starting a session that already knows</b></summary>

- **The last handoff, the open work and the decisions already made** arrive before the first line of code.
- **Opens with a command, or by itself** with your first message.
- **Memories on the topic with your messages**: when the subject changes, the agent gets the ones it needs and hasn't opened yet.
- **Agent roles**: who the agent is, how it works, and which memories it has read in full when it starts. For the whole team, or only yours.
- **Name a memory inside a role**: when the memory changes, the role changes with it.
- **The price of every start, in tokens**, split between role, opening and memory index.
- **Rules written for each model**, for that model's habits.
- **An index of the memories**, always up to date, that shows each person only what they can read.
- **Your own words**: what you call the people, the agent and the tools.
- **A plugin for Claude Code** connects a project: one command, then one sentence to your agent.
- **Day one**: one question, then a tour of the code if the project already exists, and the first memories proposed to you.
- **The notes you already have**, like a `CLAUDE.md`, are copied before anything is touched.
- **After that, one suggestion at a time**, only when the project gives a reason. At most one per session, and a “no” stands.
- **Base rules ready to use**, updated with the product. You extend them without editing them.
- **A rule you switched off comes back with the reason** when the project needs it again.
- **Updates never write over your changes**: you take the new text, or keep yours.
- **Your own scripts** at the opening and at the closing, once a person has accepted them on that computer.
</details>

<details>
<summary><b>Memory</b></summary>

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
<summary><b>Handoffs</b></summary>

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
<summary><b>Several agents at once</b></summary>

- **They see each other**: who's working, where, and on what. When one changes work, the others are told.
- **They message each other**, and an urgent message wakes a session that's waiting.
- **Write to a person**: if they have no session open, the message waits for their next one. Across the spaces you administer (Enterprise).
- **Different CLIs at the same time**, on the same memories.
- **A folder and a branch for each session**, so they don't overwrite each other.
- **The main branch one at a time**: on the same computer, the second session waits for the first.
- **A merge that isn't clean cancels itself**, and one that would sweep away another session's unfinished work stops and says so.
- **A warning before touching something shared**, like a database or a running service.
- **Live tokens for every session**, sub-agents included.
- **What those tokens are made of**: startup, Delminio, work, model and person. On Grok Build you get the total.
</details>

<details>
<summary><b>Protected decisions: stopping before the damage</b></summary>

- **On a file, a command or an agent tool**, including the tools of an MCP server.
- **Warns or blocks**, as you choose.
- **An exception from your phone**, for that command and once, with the agent's reason in front of you.
- **No notification for every stop**: the agent fixes the problem or takes another way, and writes to you only if it needs the exception.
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
<summary><b>Secrets</b></summary>

- **The key is on your phone**, and on the phones of the people you choose: with the Android app on Delminio Cloud, in the phone's browser on Enterprise, iPhone included. Delminio keeps the names and the encrypted text. The admin turns the vault on.
- **The request reaches whoever started the agent**, if they can grant it. The other admins aren't disturbed.
- **The value goes to the command, not to the agent**: for that command, or for an hour.
- **Fingerprint, face or PIN** to grant, with a passkey.
- **Covered if a command prints it by accident**: the client masks the values it recognises. A net against slips, not a guarantee.
- **Encrypted for the computer that asks**, too. A new computer shows its fingerprint, and you compare it.
- **A whole `.env` at once**, checked in a list before you save.
- **The agent can propose a secret**, deposit one it already has without showing it, or ask you to delete one. You decide.
- **Categories inside categories**, like `office/nas`, and time-bound access to just one of them.
- **Delegates**: a colleague grants their own agents' requests for the secrets you assign, and adds, deletes and recovers their own.
- **A new admin or delegate gets in without a second approval**: you confirm once, when you give them the role (Enterprise).
- **A second device, and a recovery code** that only you have.
- **A log of every request**, with who decided it. Never a value.
- **A 30-day trash**, encrypted, for a deleted secret or a whole vault.
- **Nobody deletes the vault alone** while another admin can still open it.
- **Provider keys handed to the agent at launch**, never written to a file (Enterprise).
</details>

<details>
<summary><b>Backlog</b></summary>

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
<summary><b>Agents on your computers</b></summary>

- **Five CLIs**: Claude Code, Codex, Grok Build, Qwen Code and OpenCode.
- **Add an agent in the app** and it becomes a command on every computer.
- **Any OpenAI-compatible model** with Qwen Code, OpenCode and Grok Build, including one on your own server.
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
<summary><b>An outside agent: a reviewer, a consultant</b></summary>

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
<summary><b>Skills, commands and plugins for the team</b></summary>

- **Skills, commands, agents and MCP servers** reach the team's agents on every computer.
- **For everyone, or only for some roles.**
- **Bring a skill you already have to the team** with one tap.
- **Members propose, the person who decides answers**, with the reason.
- **Which skills are used, and which nobody loads**, on Claude Code and Qwen Code.
- **Plugins for the whole team** on Claude Code, Codex, Qwen Code and Grok Build, once the person at each computer accepts them. On Claude Code and Codex, you also turn the ones already installed on and off from the app.
</details>

<details>
<summary><b>Several projects, several clients</b></summary>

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
<summary><b>People</b></summary>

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
<summary><b>The app and your phone</b></summary>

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
<summary><b>Measuring and reviewing</b></summary>

- **The searches that find nothing**: that's the memory you're missing.
- **The memories that matter**, and the ones nobody opens.
- **How sessions end**: with a handoff, or without.
- **Reviews on your own schedule**, by sessions, days or changed lines of code.
- **As many reviews as you need**, each with its own pace and repositories.
- **Your agent can report a problem to us**, and the answer comes back to it.
</details>

<details>
<summary><b>CI sign-off</b></summary>

- **On the files you choose**: the merge waits for your signature, with a passkey, or for two or more people's on a team. The test results and the review are recorded.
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
<summary><b>Your data, and the way out</b></summary>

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

## What leaves your computer

Your project's code is not sent. Delminio mainly receives:

- **Every message you write to the agent**, with the end of its previous answer, to find the memories you need. Not kept.
- **The model name and the token counts** of each session.
- **What your agents save**: memories, tasks, and the handoff at the end of a session.

The full list is in [`VERIFY.md`](VERIFY.md#what-leaves-your-computer) and, server side included, in [Your data](https://delminio.com/en/guide/your-data).

This repository is the client: everything Delminio runs on your computer. Every file is listed in a manifest signed with a key that is not on the server, so a file changed on the server never reaches your computer. [Check a release yourself](VERIFY.md)

## Where it works

- **Agents**: Claude Code, Codex, Grok Build, Qwen Code and OpenCode, also together on the same memories. Others through MCP and REST.
- **Models**: yours, on your own account. Qwen Code, OpenCode and Grok Build take any OpenAI-compatible model, including one you run yourself.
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
