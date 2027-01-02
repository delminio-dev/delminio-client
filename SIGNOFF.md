# Verify Delminio's change sign-off

For the people who check: auditors, security teams, customers. It says what the trail of a change is made of and how to recompute it on your own computer, without Delminio. How sign-off is set up and used is in the [guide](https://delminio.com/en/guide/change-sign-off). Back to the [README](README.md).

## Check a chain yourself, without Delminio

You need three things: a copy of the repository, the file the team exported with `delminio signoffs export`, and one file of this repository, [`kit/en/firme-client`](kit/en/firme-client). It is a Python script: no account, no server, no network. Inside your copy of the repository:

```
python3 firme-client chain delminio-signoff-<date>.json
```

It recomputes every link, checks the anchors written in the commits, and checks the device signatures one by one. It exits with 0 if everything holds, and with 1 if it doesn't, naming the link where the chain breaks. Outside the repository it still recomputes the chain, and tells you that no commit anchors it. The device signatures need Python's `cryptography` module or `openssl`.

The commands below that start with `delminio signoffs` are run by the team, from a connected computer. For the attestations you only need [cosign](https://github.com/sigstore/cosign).

## The chain and its anchors

Every commit in a repository with sign-off carries a `Delminio-Chain` line at the end (`Delminio-Catena` in commits
from before 1.32.1): the
number and fingerprint of the chain's last link at that moment. It is an **anchor**: it
lives in your git, on every computer and on the git service, and the people who hold
Delminio's database cannot change it. If someone rewrote the chain — even recomputing
every fingerprint — the links up to the anchor would no longer match, and `report` and
`chain` say so.

```
delminio signoffs report origin/main..HEAD report.md
delminio signoffs export
delminio signoffs chain delminio-signoff-<date>.json
```

`report` is the document to give the auditor. For each commit it says:

- who answers for it, and which agent wrote it, or “by hand”;
- the words of each request, checked against their fingerprint;
- the zones, the checks, and the agent's review with its model;
- the signatures: who, when and with what meaning, each device signature checked again;
- when each signer joined the space and who invited them: a colleague created five minutes before their sign-off shows.

At the top it gives the state of the chain and its anchors. At the end, **who governed sign-off**: who turned it on or off, who changed a zone, a CI key or a passkey, who joined or left the space, and when.

It reads the signatures from the chain: if Delminio's database says otherwise, the report says so. If Delminio didn't see a commit being made, it says that the author git reports is not verified.

Every request, record, check, review, signature and act of the people who govern is a link that
carries the fingerprint of the one before: removing or changing a link breaks all the ones
after it. `export` writes the chain to a file; `chain` recomputes it on any computer,
without Delminio, says whether it is intact and, run inside the repository, whether it
respects the commits' anchors. With a second file, an earlier copy (`chain <file>
<copy>`), it also says whether that copy is still its beginning: keeping an export now and
then, outside Delminio, is the simplest proof that nothing has been rewritten.

The same report comes out as a page to read or print (`.html`), a table (`.csv`) or data for a compliance platform (`.json`), depending on the file name you give it. The columns are [at the end of this page](#the-report-for-a-compliance-platform).

**What you need to recheck device signatures.** `report` and `chain` recheck them with Python's `cryptography` module or with `openssl`. If neither is on the computer, the report says so and exits with an error, rather than accepting them. Sign-offs given before sign-off required a passkey are marked as such.

**The most recent links.** Whatever happened after the last commit carrying an anchor, such as the sign-offs on a branch just merged, is anchored by the next commit, in any repository in the space with sign-off.

**Squash and rebase.** Delminio finds the sign-offs of a commit merged with a squash, or redone with a rebase, from its content: the content and the diff of each commit are recorded by the computer that makes it, with its person's token.

## Attestations

If you verify software with code-signing tools such as Sigstore or in-toto, you can get the sign-offs in the form those tools read. For every signed commit, Delminio writes an attestation in in-toto format, signed by Delminio. It does not declare an SLSA level.

```
delminio signoffs attest origin/main~50..origin/main
```

The `delminio-attestations` folder (or the one you write after the range) holds one file
per commit, `<commit>.sigstore.json`, and the space's public key,
`delminio-attestations.pub`. A commit is attested when the check lets it through as signed:
signed itself, or merged with a squash or a rebase from a branch with sign-off. The command
lists the others and leaves them out, like a commit whose words do not match its message.
Each attestation is verified as soon as it arrives, before it is written: the commit and
the type always, the signature with Python's `cryptography` module or with `openssl`. If
neither is on the computer, the command writes the attestations and says the signature was
not verified: cosign then does that check. A person in the space runs it from their
connected computer: the CI read key does not open it.

Inside is the type `https://delminio.com/attestations/sign-off/v1`: who answers for each
change and with which agent, the zones, the checks with their exit code, the reviews, the
signatures with the number of their link in the chain (where the device signature is), the
requests with their fingerprint only, and the chain's last link at that moment. People are
written with their code, as in the chain; people's words are not there.

**The key** is created by the space the first time, and the chain records it: the report
says when and with which fingerprint. Compare the fingerprint `attest`
prints with the one in the report.

With cosign, for each file:

```
cosign verify-blob-attestation --key delminio-attestations.pub \
  --bundle <commit>.sigstore.json --type https://delminio.com/attestations/sign-off/v1 \
  --check-claims=false --insecure-ignore-tlog
```

Two options need explaining. **`--check-claims=false`**: the subject is
the commit, with the `gitCommit` digest that in-toto defines for git, and cosign can only
compare the sha256 digest of a file. Read the commit in the subject yourself: it must be
the one in the file name:

```
jq -r .dsseEnvelope.payload <commit>.sigstore.json | base64 -d | jq -r '.subject[0].digest.gitCommit'
```

**`--insecure-ignore-tlog`**: attestations do not go into a public log, which would tell
everyone when and how much the company works. What ties them to the space is its key, written
in the chain anchored in your git.

## The report for a compliance platform

```
delminio signoffs report origin/main~50..origin/main changes.csv
```

In the table the columns and the status values have fixed English names, in every language, because programs read them (`signed`, `signed_in_branch`, `to_sign`, `outside_zones`, `merge`, `rejected`, `discarded`, `no_signoff`, `no_signoff_in_zone`, `urgent`; signatures `author` and `reviewer`, reviews `clean` and `findings`): the commit, the date, the
status, who answers for it, the agent, the zones, the checks with their exit code, the
reviews, the sign-offs with the time, whether the sign-off devices check out, the urgent
change (who, when, why) and whether the chain is verified.

If the file ends in `.json`, the same rows come out as data, to load with the API of the
platform you use and write your own rules on top (“every commit on the main branch is
signed”, “the sign-off devices check out”): inside `data` one record per commit, with `id`
equal to the commit — so that a platform that supports it updates instead of doubling —,
the table's columns, `url` (the link to the commit), and the values a rule is written on as
yes/no or numbers: `passes`, `signed`, `urgent`, `checks_passed`, `chain_verified`,
`words_verified` (the person's words match the recorded fingerprint),
`signoff_devices_verified`, `author_signoffs`, `reviewer_signoffs`.

```
delminio signoffs report origin/main~50..origin/main changes.json
```

If your platform wants `resources` instead, with `uniqueId`, `displayName`, `externalUrl`
and `customProperties`, jq reshapes the same reading, with the resource identifier your
platform gave you:

```
jq '{resourceId:"<resource id>", resources:[.data[] | {displayName:.subject, uniqueId:.id, externalUrl:.url, customProperties:(del(.id,.url))}]}' changes.json
```

## What the rules ask about changes, and where the report answers

The trail documents who asked for a change, who approved it and which checks were run. It doesn't make anyone compliant: that depends on your procedures, and your auditor decides. It covers only changes that go through git, in the repositories where sign-off is on.

| The rule asks for | Where | In the report |
|---|---|---|
| Approval independent of whoever requests and makes the change | DORA, Delegated Regulation (EU) 2024/1774, art. 17(1)(b) | the author's and the reviewer's sign-offs, from two different accounts, and who invited each person |
| Details of the change, documented | DORA, art. 17(1)(d) · NIS2, Implementing Regulation (EU) 2024/2690, Annex, 6.4.2 | the request in the person's words, the files, the commit, the date |
| Changes tested before they go in | NIS2, Annex, 6.4.2 · SOC 2, CC8.1 | the checks, with the exit code reported by the computer that ran them |
| Emergency changes documented and approved afterwards | DORA, art. 17(1)(f) and (g) · NIS2, Annex, 6.4.3 | the urgent change: who let it in, when, why, and the sign-offs given later |
| Changes authorised, documented, tested and approved | SOC 2, Trust Services Criteria, CC8.1 | the request, the checks, the sign-offs |
| Reason for the change, and approval by authorised parties | PCI DSS 4.0.1, 6.5.1 | the request, and the sign-offs of the people the zone names |

**What the report doesn't cover**: the security impact of a change, how to roll it back, and changes made outside git. With a single sign-off nobody else has reviewed the change, so the first row doesn't apply.
