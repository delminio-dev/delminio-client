# Delminio — Software Licence Agreement

_English translation of version 1.9 of 19 December 2026. The Italian text prevails (art. 16)._

**Between** Luigi Casini, with registered office at Via Ubaldo Pasqui 12, 52100 Arezzo (AR), Italy, VAT no. IT02356410510, certified e-mail casini.luigi@pec.it (the "**Licensor**"), **and** the party named in the Order or, during the Trial, in the acceptance given in the installer (the "**Licensee**").

## 1. Definitions

- **Software**: the "Delminio" program in executable form (the container image and the compiled modules it contains), its web interface, the installation and hook scripts, and the updates the Licensor makes available during the Term.
- **Delminio Content**: the texts the Software installs on first start (Delminio's rules, the seeds, the opening prompt and the agents' system prompt) and the documentation.
- **Licensee Data**: everything the Licensee and its users write in the Software (memories, work log, messages between sessions, accounts), and the files the Software derives from it on the Licensee's systems.
- **Order**: the document, accepted by both parties, that states the Licensee, number of Seats, Term, fee and any special conditions. In case of conflict, the Order prevails over this agreement.
- **Trial**: free use of the Software without an Order, with a trial Licence Key (art. 2.5).
- **Seat**: an active user account in the Software.
- **Licence Key**: the signed code the Licensor delivers, which enables writing in the Software for the Seats and the Term of the Order.
- **Vault**: the function of the Software that stores in encrypted form the secrets used by agents (passwords, tokens) and hands them, on the administrator's authorisation, only to the command that requests them. It is included only if the Order says so.

## 2. Subject matter and business use

2.1 The Licensor grants the Licensee a **non-exclusive, non-transferable and non-sublicensable** licence to install and use the Software, on systems the Licensee controls, for the number of Seats and the Term stated in the Order, for the internal needs of its own business.

2.2 The Licensee declares that it acts in the course of its trade, business or profession. The Software is not offered to consumers.

2.3 This agreement covers the Software installed and running at the Licensee ("self-hosted", Enterprise offering). The Licensor does not host the Software and has no access to the Licensee's systems. The service the Licensor hosts on its own systems is governed by its own terms, not by this agreement.

2.4 The Software does not provide artificial intelligence models. The Licensee's agents use models with their own accounts at the respective providers (for example Anthropic, for Claude Code), under the terms the Licensee has with them: the Licensor does not pay for, resell or intermediate that use, and does not receive or store the Licensee's credentials with those providers.

2.5 The Software may be tried free of charge, with no commitment to buy, with a trial Licence Key. During the Trial the Seats and the Term are those written in the Key, and where this agreement refers to the Order, the Key applies. At the end of the Trial, if no Order has been concluded, the Software switches to read-only (art. 7) and the Licensee keeps full access to its Data.

## 3. What the Licensee may do

In addition to the intended use, the Licensee may:
a) make the back-up copies of the Software and of its Data needed for its use;
b) observe, study and test the functioning of the Software, while performing the operations it is entitled to perform, in order to determine its ideas and principles, within the limits of art. 64-ter(3) of Italian Law no. 633 of 22 April 1941;
c) decompile the Software only in the cases and within the limits of art. 64-quater of the same law (interoperability with an independently created program), after asking the Licensor in writing for the necessary information, and if the Licensor has not provided it within thirty days.

No clause of this agreement limits the rights that the law grants to the lawful user of a program and that cannot be excluded by contract.

## 4. What the Licensee may not do

Save as provided in art. 3 and by law, the Licensee may not:
a) copy, modify, translate, decompile, disassemble or otherwise reconstruct the source code of the Software, or extract its modules for use outside the Software;
b) circumvent, disable or alter the verification of the Licence Key, the counting of Seats or the switch to read-only on expiry, or help others to do so;
c) assign, lend, rent, resell or make available to third parties the Software or the Licence Key, including as a service hosted for others;
d) use the Software beyond the number of Seats or the Term of the Order;
e) remove or alter notices of ownership, licence or trade mark;
f) reproduce or distribute the Delminio Content outside the licensed installation. The Licensee may instead modify it freely within it: the modified versions and the new texts it writes are its own;
g) use the Software or the Delminio Content to develop or offer a competing product, without prejudice to art. 3.

The same rules apply to the automated tools — including artificial intelligence agents — that the Licensee uses on its systems: what the Licensee may not do, it may not have done.

## 5. Ownership

5.1 The Software, the Delminio Content, the name and the signs "Delminio" remain the property of the Licensor or of its licensors. This agreement transfers no right beyond the licence in art. 2.

5.2 The Software contains third-party components distributed under their own licences, listed in the file `TERZE-PARTI.en.md` delivered with the Software; those components are governed by their respective licences.

## 6. Licensee Data

6.1 **Licensee Data are and remain the Licensee's.** The Software stores them on the Licensee's systems; the Licensor does not access, receive or process them, unless the Licensee hands them over voluntarily (for example in a support request).

6.2 The Licensee is the controller of any personal data it enters in the Software and is responsible for it under Regulation (EU) 2016/679. Since the Licensor does not access that data, it does not act as processor for it.

6.3 The Software also writes the memories as text files in a folder of the Licensee and allows their export: the Data remain readable and portable even without the Software. The authoritative copy is the one in the Licensee's repository (art. 9).

6.4 The key that opens the Vault is generated and kept only on the devices enrolled by the Licensee. The Licensor cannot read the secrets or recover them: if the Licensee loses all enrolled devices and the recovery code, the secrets can no longer be recovered.

## 7. Licence Key, expiry and read-only

7.1 Writing in the Software requires a valid Licence Key. Without a valid Key — missing, expired, revoked or not verifiable — the Software **switches to read-only**: the Data remain viewable and exportable, and agents keep receiving them; no new Data can be written.

7.2 The switch to read-only is a technical measure protecting the Software and is not a breach by the Licensor.

## 8. The daily check

8.1 Once a day the Software sends to the Licensor's licence service: the Licence Key, a random identifier of the installation, the version of the Software and the number of active accounts. **It never sends Licensee Data**, except for the reports in art. 8.4. The service's reply is signed, and states whether the Key has been revoked and which is the latest available version of the Software, which the panel shows when it is newer than the installed one.

8.2 If the service cannot be reached, the Software keeps working normally for fifteen days from the last successful check, then switches to read-only until the next check.

8.3 The processing of the data of the check and of the reports is described in the file `INFORMATIVA.en.md`.

8.4 At the request of a user, or with their consent, the agents may send the Licensor a **report**: a text written for the purpose of requesting a feature or describing a defect of the Software, with the identifier of the Key and of the installation, the version and the account name. The Software masks the credentials it recognises before sending. The Licensor uses it only to reply and to improve the Software, and the reply returns to the agents through the check in art. 8.1. The Licensee's administrator can turn reports off from the panel.

## 9. The memories in the Licensee's repository

9.1 The Software keeps a copy of the memories in a git repository that the Licensee designates and controls (on its own server or with a provider of its choice). The Software records and pushes the changes there with an access key generated on the Licensee's systems, which the Licensee authorises and can revoke at any time.

9.2 That copy travels from the Licensee's systems to the Licensee's repository: **the Licensor does not receive it and has no access to it**. The repository provider, if external, is chosen by the Licensee and acts on its behalf.

9.3 The Software also keeps, on the Licensee's systems, a log of the agents' work sessions (number, account, repository and reference of the closing commit), used to find the work done in another repository of the same project. The log does not contain the text of the closing messages, which stays in the repositories.

## 10. Updates and support

During the Term the Licensor makes the updates of the Software available. Support, response times and channels are those stated in the Order; if the Order says nothing, support is provided by e-mail with no guaranteed times. Before any update that changes the data structure, the Software makes a copy of its own database.

## 11. Fees

The fee and the payment terms are stated in the Order. If payment is more than 30 days overdue, the Licensor may revoke the Licence Key after written notice.

## 12. Warranties

12.1 The Licensor warrants that it has the right to grant the licence and that the Software, used as intended, works substantially in accordance with its documentation. If the Licensee reports in writing a reproducible non-conformity within the Term, the Licensor corrects it or, if this is not possible within a reasonable time, refunds the part of the fee relating to the remaining period.

12.2 Except as provided in art. 12.1, and to the extent permitted by law, the Software is provided as is. The Software organises and stores what users and their agents write in it: the Licensor does not warrant the correctness of the content written by users or agents, nor the outcome of the work the agents perform using it, nor the use the agents make of the secrets the Licensee grants them through the Vault.

## 13. Liability

13.1 Each party is liable for the damage caused by its own breach. The Licensor's total liability arising from this agreement is limited to the amount paid by the Licensee in the twelve months before the event (during the Trial, which is free: 100 euros), and is excluded for indirect damage, loss of profit and loss of data that a reasonable back-up would have prevented.

13.2 The limitations in art. 13.1 do not apply in case of wilful misconduct or gross negligence, nor in the other cases in which the law does not allow them (art. 1229 of the Italian Civil Code).

## 14. Term, termination and resolution

14.1 The agreement has the Term stated in the Order and is renewed only if the Order so provides.

14.2 The Licensor may terminate the agreement under art. 1456 of the Italian Civil Code, by written notice, in case of breach of art. 4.

14.3 On termination, for any reason, the Software switches to read-only (art. 7) and the Licensee keeps full access to its Data, which it can export. Arts. 5, 6, 13 and 15 survive.

## 15. Governing law and jurisdiction

The agreement is governed by Italian law. The Court of Florence (Italy) has exclusive jurisdiction over any dispute.

## 16. Final provisions

The agreement, with the Order, is the entire agreement between the parties on its subject matter. Amendments are valid only if in writing and accepted by both parties. If a clause proves invalid, the others remain effective. The agreement is drawn up in Italian; where it is also provided in another language, the Italian text prevails.

---

**Specific approval.** Pursuant to arts. 1341 and 1342 of the Italian Civil Code, the Licensee declares that it specifically approves the following clauses: 4 (restrictions), 7 (read-only), 12.2 (limits of warranty), 13 (limitation of liability), 14.2 (express termination clause), 15 (exclusive jurisdiction).

The specific approval is given by signing the Order. During the Trial it is given in the installer, with a consent separate from the acceptance of this agreement, which records who gives it and on behalf of which party.

---

## Annex — The release key and the image key

Each release of the Software is made available in the Licensor's registry together with its signature, made with the Licensor's key below. The Licensee verifies the signature of each release with this key before installing it (INSTALLA.en.md, § 2 "Getting Delminio"). A release whose signature does not verify does not come from the Licensor and must not be installed.

    ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOpJpAP6o9ATpruI8Stf85bQMwgmrVlsmY3JSvkDDwl0

Identity: `rilasci@delminio.com` · signature namespace: `delminio-rilascio`.

The container image of each release, with the attestations that accompany it, is also signed with the Licensor's image key below. The Licensee may also verify it with this key (INSTALLA.en.md, § 2 "Getting Delminio"). If this verification fails, the release must not be installed, even if the release key signature verifies.

    -----BEGIN PUBLIC KEY-----
    MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAETPU176LEY0Al6uYVDrVC0Swz+VcS
    pKV5ZijJ50d7lKJgU++x8wvtLXQVVgsdyeLXz0Pm0XEZk5nhCCSHt/C5xw==
    -----END PUBLIC KEY-----

For each of the two keys, the key written in the copy of the agreement signed by the parties is authoritative.
