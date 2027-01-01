# Everything Delminio does

Every feature, by area. All of it is included during the beta, with change sign-off on request. Items marked Enterprise need your own server. What each plan will include is in [Pricing](https://delminio.com/en/pricing).

[Starting a session that already knows](#starting-a-session-that-already-knows) ·
[Memory](#memory) ·
[Handoffs](#handoffs) ·
[Several agents at once](#several-agents-at-once) ·
[Protected decisions: stopping before the damage](#protected-decisions-stopping-before-the-damage) ·
[Secrets](#secrets) ·
[Backlog](#backlog) ·
[Agents on your computers](#agents-on-your-computers) ·
[An outside agent: a reviewer, a consultant](#an-outside-agent-a-reviewer-a-consultant) ·
[Skills, commands and plugins for the team](#skills-commands-and-plugins-for-the-team) ·
[Several projects, several clients](#several-projects-several-clients) ·
[People](#people) ·
[The app and your phone](#the-app-and-your-phone) ·
[Measuring and reviewing](#measuring-and-reviewing) ·
[Change sign-off (on request)](#change-sign-off-on-request) ·
[Your data, and the way out](#your-data-and-the-way-out)

## Starting a session that already knows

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

## Memory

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

## Handoffs

- **Every session closes with a handoff**, and an incomplete one goes back with the reason.
- **You close it**, with a command or by saying goodbye. The agent never suggests it.
- **From a line of code to the session that wrote it**, and to its handoff.
- **The same mistake in three sessions becomes a proposal**: fix the cause, write a rule, write a skill, or nothing.
- **A wrong handoff can be corrected**: the next session gets the corrected one, and git history stays as it was.
- **Past handoffs are searchable**: the agent finds the session that already solved the problem.
- **An interrupted session is recognised**, with the folder and the uncommitted files it left behind.
- **The text of a handoff or a commit can be deleted** from the service.

## Several agents at once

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

## Protected decisions: stopping before the damage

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

## Secrets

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

## Backlog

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

## Agents on your computers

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

## An outside agent: a reviewer, a consultant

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

## Skills, commands and plugins for the team

- **Skills, commands, agents and MCP servers** reach the team's agents on every computer.
- **For everyone, or only for some roles.**
- **Bring a skill you already have to the team** with one tap.
- **Members propose, the person who decides answers**, with the reason.
- **Which skills are used, and which nobody loads**, on Claude Code and Qwen Code.
- **Plugins for the whole team** on Claude Code, Codex, Qwen Code and Grok Build, once the person at each computer accepts them. On Claude Code and Codex, you also turn the ones already installed on and off from the app.

## Several projects, several clients

- **One space per project or client.** The folder decides which, so there's nothing to choose.
- **Separate memories, Backlog and decisions**: people see only the spaces they're in.
- **Read your main space from the others**, and only what you could read there anyway.
- **Fix something in another space** by writing `name@space`, without opening another agent.
- **A shared base** of roles, memories, agents and decisions for every space. What a space changes stays its own (Enterprise).
- **One repository in several spaces**, and its owner's decisions warn the others too (Enterprise).
- **An outside collaborator only in their project**, who sees nothing of the rest.
- **A repository missing on this computer**: the agent offers to clone and connect it.

## People

- **Admins and members.** On Delminio Cloud an invitation works once, for that email address only.
- **Who decides, area by area**: agents, roles, team, plugins, decisions. You can hand a member just one.
- **Members who read only what their role opens.**
- **A person approves every new computer**, with a code to compare.
- **Sign in with Google or GitHub** on Delminio Cloud, and two-step verification.
- **Where you're signed in**: every browser and phone. Close one, or all the others at once.
- **Company accounts** through OpenID Connect: Microsoft Entra, Google Workspace, Okta, Keycloak (Enterprise).
- **When our documents change**, you read what's new in them before you confirm.

## The app and your phone

- **An Android app** for Delminio Cloud, a web app for Enterprise.
- **A notification when an agent is waiting for you.**
- **“For you, now”**: only what needs a decision from you.
- **A photo or a PDF from your phone** straight into an agent's folder, and files from the agent back to you.
- **The whole guide inside**, and your agent reads it too.
- **A live demo**, with no sign-up.
- **In English and Italian**: app, rules, commands and messages.
- **HTTPS on your own network** without buying a certificate (Enterprise).

## Measuring and reviewing

- **The searches that find nothing**: that's the memory you're missing.
- **The memories that matter**, and the ones nobody opens.
- **How sessions end**: with a handoff, or without.
- **Reviews on your own schedule**, by sessions, days or changed lines of code.
- **As many reviews as you need**, each with its own pace and repositories.
- **Your agent can report a problem to us**, and the answer comes back to it.

## Change sign-off (on request)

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

→ [`SIGNOFF.md`](../SIGNOFF.md)

## Your data, and the way out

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

[Back to the README](../README.md)
