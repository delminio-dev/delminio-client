#!/usr/bin/env bash
# © 2026 Delminio — tutti i diritti riservati. Software proprietario: l'uso con Delminio è regolato dal contratto con cui si usa il servizio; la lettura e la verifica da LICENCE.
set -euo pipefail

URL="${DELMINIO_URL:-__DELMINIO_URL__}"
URL="${URL%/}"

muori() { printf '❌ %s\n' "$*" >&2; exit 1; }
_no_del_motore() {
  local c=${1##*$'\n'} e
  case "$c" in
    200) return 0 ;;
    ''|000) [ -n "${2:-}" ] || return 0
            e=$(_f "$M_non_risponde" url "$URL"); muori "$(_f "$M_rifiutato" motivo "$e")" ;;
    *) e=$(printf '%s' "${1%$'\n'*}" | campo error); muori "$(_f "$M_rifiutato" motivo "HTTP $c${e:+: $e}")" ;;
  esac
}

: '⟦frasi: aggancia⟧'
M_altro_delminio='⚠️  Questo clone è già collegato a un altro Delminio: {prima}{stato}. Collegarlo anche a {qui} toglierebbe il collegamento di là senza dirglielo, e là la chiave di questa macchina resterebbe valida.
   [1] traslocarlo qui: prima lo stacco da là (le tue memorie personali di là restano in una copia sulla tua macchina), poi lo collego a {qui}
   [2] lavorarci da tutti e due: questo clone resta a {prima}, e ne preparo uno accanto, {cartella}, collegato a {qui}
   [3] niente'
M_altro_delminio_domanda='   Cosa faccio? [1/2/3] '
M_altro_delminio_muto=' (adesso non risponde, o non accetta più la chiave di questo clone)'
M_altro_delminio_senza_terminale='questo clone è già collegato a un altro Delminio ({prima}). Da un terminale scegli se traslocarlo o lavorarci da tutti e due; senza terminale, rilancia con DELMINIO_ALTRO_DELMINIO=clona per un secondo clone accanto, collegato a questo. Il trasloco vuole una persona, perché stacca il collegamento di là'
M_altro_delminio_trasloco_terminale='il trasloco si fa da un terminale: stacca il collegamento di là, e lo decide una persona'
M_altro_delminio_nel_repo='questo repo porta con sé un .claude/delminio.sh committato: non è il tuo collegamento, e non lo lancio. Rimuovilo dal repo (git rm --cached .claude/delminio.sh, poi eliminalo) e rilancia'
M_altro_delminio_non_staccato='il collegamento di là è ancora qui: niente fatto. Rilancia quando vuoi'
M_altro_delminio_cartella_c_e='{cartella} c'"'"'è già: non la tocco. Spostala, o clona tu dove vuoi e collega da lì'
M_altro_delminio_senza_remoto='questo clone non ha un remoto da cui clonarne un altro: clona tu e collega da lì'
M_altro_delminio_clono='Clono {remoto} in {cartella}, e lo collego a {qui}.'
M_altro_delminio_clone_fallito='il clone non è riuscito: {errore}'
M_altro_delminio_niente='Niente fatto. La chiave approvata adesso per questa macchina resta: se non serve, la elimini dall'"'"'app di Delminio (Impostazioni → Sicurezza).'
M_agente_opencode_domanda='
   OpenCode lavora coi modelli di un fornitore. Hai la sua chiave? [c] la metto adesso — oppure [g] provo coi modelli gratuiti di OpenCode, senza chiave: '
M_agente_opencode_gratuito='   Il modello gratuito che risponde adesso è {modello}: va bene per provare; per lavorare davvero serve la chiave di un fornitore.'
M_agente_opencode_nessuno='nessun modello gratuito di OpenCode risponde adesso: rilancia questo comando e scegli la chiave di un fornitore'
M_agente_opencode_chiave_no='la chiave non è stata messa: rilancia questo comando, o scegli i modelli gratuiti'
M_agente_opencode_senza_terminale='   OpenCode è installato. Per partire serve un terminale: rilancia questo comando da lì, e scegli la chiave o i modelli gratuiti.'
M_agente_non_installato='{cli} non si è installato (il perché è nelle righe sopra): rilancia questo comando, e se si ferma di nuovo mostra quelle righe a chi ti ha dato Delminio'
M_agente_quale='«--agente» vuole claude, codex, qwen, opencode o grok e la versione (hai scritto «{cli} {versione}»)'
M_agente_frase='Leggi con curl -fsSL {url}/aggancia.md e segui quel testo parola per parola.'
M_agente_entra_account='la prima volta ti chiede di entrare col tuo account (si apre il browser) e se fidarti di questa cartella: di'"'"' di sì.'
M_agente_entra_qwen='la prima volta ti chiede a quale modello collegarsi: l'"'"'account Qwen, o un fornitore con la sua chiave (lo scegli dall'"'"'elenco e incolli la chiave). Poi, se te lo chiede, di'"'"' che ti fidi di questa cartella.'
M_agente_entra_opencode='con la chiave o il modello gratuito che hai scelto.'
M_agente_parte='
   Fatto: {cli} è su questo computer. Adesso parte: {entra}
   Gli abbiamo già dato la frase: legge la guida di Delminio e ti porta per tutti i passi — il git, il progetto, la copia delle memorie, il collegamento. Quello che sai già fare, diglielo e lo salta.
   Se si chiude a metà, rilancia lo stesso comando: non riscarica niente, e lo riapre già con la frase.
'
M_manca='manca «{c}»: installalo e rilancia questo comando (su Ubuntu e Debian: sudo apt install {c})'
M_non_parte='«{c}» c'"'"'è ({dove}) ma non parte: {perche}. Sistemalo e rilancia questo comando.'
M_mac_strumenti='Su questo Mac git e python3 sono quelli di Apple, che partono solo con gli strumenti da riga di comando di Apple (circa 1 GB, un clic).
   Ho chiesto al Mac di installarli: nella finestra di Apple premi «Installa», aspetta che finisca e rilancia questo comando.
   Se la finestra non si è aperta, lancia tu: xcode-select --install'
M_argomento_ignoto='non conosco «{arg}»: gli argomenti sono --installa claude, codex, qwen, opencode o grok, e --agente claude, codex, qwen, opencode o grok con la versione'
M_installa_quale='«--installa» vuole claude, codex, qwen, opencode o grok (hai scritto «{cli}»)'
M_chi_sei_nome='git non sa ancora chi sei. Il nome che firmerà il tuo lavoro (per esempio Maria Rossi): '
M_chi_sei_mail='La tua email: '
M_installo_cli='   Installo {cli} su questa macchina, nella versione scelta in Delminio: la prima volta qualche minuto.'
M_installa_non_riuscita='il computer è collegato, ma {cli} non si è installato (il perché è nelle righe sopra): rilancia questo comando, e se si ferma di nuovo mostra quelle righe all'"'"'amministratore'
M_parto_codex='   Al primo avvio di Codex, dopo aver dato fiducia alla cartella, scrivi /hooks e approva i ganci di Delminio. Gli aggiornamenti non chiedono di riapprovare i ganci invariati.
'
M_parto_qwen='   Con Qwen Code il modello e il fornitore sono quelli dell'"'"'agente nella vista Agenti, e la chiave del fornitore la legge dal tuo ambiente.
'
M_fuori_dal_clone='lancialo dentro il clone del repo che vuoi collegare'
M_progetto_nome='Qui ({dove}) non c'"'"'è un progetto git. Ne creo uno nuovo, in una cartella nuova qui dentro, con un git solo su questo computer.
Come la chiamo? [progetto] '
M_progetto_nome_no='«{nome}» non va bene come nome di cartella: usa lettere senza accenti, numeri, «-» e «_», e non cominciare con un punto'
M_progetto_esiste='{cartella} c'"'"'è già e non la tocco: rilancia scegliendo un altro nome, o entra lì dentro e rilancia se è già il tuo progetto'
M_progetto_creato='   Il progetto è nella cartella {cartella}, con un git solo su questo computer. Quando vorrai metterlo anche su GitHub o su un altro git host, te lo spiega l'"'"'agente.'
M_progetto_primo_commit='Il progetto comincia'
M_parto='
   Fatto. Parte {nome}. La prima volta ti chiede di entrare col tuo account (si apre il browser) e se fidarti di questa cartella: di'"'"' di sì.
   Quando è pronto scrivi {apertura}: da lì l'"'"'agente ti guida. Le volte dopo apri il terminale in {cartella} e scrivi {dopo}.
'
M_rito_apertura=/apertura
M_rito_apertura_codex=apertura
M_comando_occupato='{file} c'"'"'è già e non è di Delminio: non lo tocco. Senza il comando «delminio», i comandi si scrivono per intero, dalla cartella del progetto: bash .claude/delminio.sh …'
M_comando_fuori='delminio: qui non c'"'"'è un progetto collegato a Delminio. Entra nella cartella del progetto, o in una sua sottocartella, e riprova.'
M_chi_sei='git non sa chi sei: git config --global user.name "Nome" && git config --global user.email tu@esempio.it'
M_senza_origin='questo repo non ha un remoto (né «origin», né quello del ramo, né uno solo): la chiusura e il merge restano su questa macchina, e chi lavora da un'"'"'altra non li vede'
M_non_pusha='non puoi pushare su {origine} (git: {errore}): la chiusura e il merge resteranno su questa macchina finché non sistemi le credenziali'
M_codice_apri='  Apri questo indirizzo e premi Approva:'
M_codice_param=collega
M_codice_oppure='  (oppure: Delminio → Impostazioni → Sicurezza, scrivi il codice {codice} e premi Approva)'
M_codice_vale='  Vale 10 minuti. Questa macchina si presenta come «{macchina}».
  Aspetto l'"'"'approvazione…'
M_approvato='  ✅ approvato'
M_scaduto='  ❌ il codice è scaduto: rilancia il comando'
M_senza_terminale='nessun terminale per chiedere il token: passalo in DELMINIO_TOKEN'
M_domanda_token='Il token di Delminio (app → Impostazioni → Sicurezza): '
M_nessun_token='nessun token'
M_non_risponde='Delminio non risponde a {url}'
M_token_rifiutato='Delminio a {url} rifiuta questo token (HTTP {codice})'
M_rifiutato='non collegato: {motivo}'
M_tiene_gia='⚠️  In questo spazio di Delminio sono già collegati altri repo: {altri}.
   Uno spazio contiene un solo progetto: più repo vanno bene se fanno parte dello stesso
   lavoro, con la stessa squadra. Un progetto diverso va in un altro spazio.'
M_stessa_storia='   {repo} fa parte dello stesso progetto? [s/N] '
M_altra_storia='non collegato: se è un altro progetto, crea un altro spazio (nell'"'"'app, «Spazi») e collegalo lì; se è lo stesso, rilancia il comando e rispondi sì'
M_app_codex_domanda='   Su questo computer c'"'"'è l'"'"'app di Codex: ci metto anche Delminio? Aggiungo a ~/.codex/config.toml solo il plugin di Delminio e il permesso dei suoi due strumenti. [s/N] '
M_clone_fermo='il clone delle memorie in {cartella} non si aggiorna: si riprova a ogni apertura'
M_clone_https='   memorie: l'"'"'ssh di {remoto} non passa da qui, clonate in https ({https})'
M_clonate='   memorie: clonate da {remoto} in {cartella} — la CLI ci trova l'"'"'indice'
M_memorie_vuote='il repo delle memorie ({remoto}) è ancora vuoto: Delminio ci mette la base appena il suo push passa (Impostazioni → Il progetto → «Le memorie su git»: la chiave di deploy, con scrittura). Il clone in {cartella} si aggiorna da sé; finché è vuoto l'"'"'agente si avvia senza l'"'"'indice, e glielo si dice'
M_clone_negato='il repo delle memorie ({remoto}) non si legge da questo computer con le tue credenziali git: va bene così, l'"'"'agente riceve l'"'"'indice delle memorie da Delminio all'"'"'apertura. Se vuoi anche la copia locale, chiedi l'"'"'accesso in lettura a chi ha il repo e rilancia il collegamento'
M_codex_indice='   L’indice delle memorie arriva a ogni CLI nell’apertura di Delminio: non serve un clone git locale né una chiamata iniziale a list.'
M_senza_embedder='Delminio non ha un embedder: finché l'"'"'amministratore non lo configura (Impostazioni → Il progetto → Embedder) le memorie si cercano per parole, non per senso'
M_embedder_muto='l'"'"'embedder configurato in Delminio non risponde ({risposta}): finché non torna si cerca per parole'
M_note_sue='📦 La tua CLI tiene le sue note in {cartella} (lo dice {fonte}).
   Da adesso le terrebbe Delminio e quella cartella non si leggerebbe più. Prima ne faccio una copia di
   sicurezza fuori dal repo, l'"'"'agente ti propone le note come memorie, e con
   «delminio stacca» torna tutto com'"'"'era.'
M_va_bene='   Va bene? [s/N] '
M_memoria_sua_resta='non collegato: la tua memoria resta dov'"'"'è. Se va bene, rilancia e rispondi sì (o DELMINIO_MEMORIA_SUA=si)'
M_prima_non_salva='non riesco a fare la copia di sicurezza di ciò che c'"'"'era prima: non ho toccato niente'
M_prima_copia_diversa='la copia di {file} non è uguale all'"'"'originale: mi fermo prima di toccare qualunque cosa'
M_mcp_fallito='claude mcp add è fallito'
M_mcp_senza_claude='Claude Code non è nel PATH di questa shell: il tool di Delminio non è registrato, e un Claude che parte qui non avrebbe la memoria. Con Claude Code installato (e `claude` nel PATH), rilancia questo collegamento: rifà solo ciò che manca.'
M_senza_client='Delminio non dà il client ({indirizzo})'
M_comando_tuo='{file} è un tuo /{c}, e vince su quello di Delminio in ogni progetto: qui /{c} non sarà quello di Delminio. Se vuoi quello, rinomina il tuo (per esempio in /{c}-mio)'
M_mcp_col_nome_nostro='{file} ha un suo server MCP che si chiama «memoria», come quello di Delminio: in {cli} prende il suo posto, e l'"'"'agente resta senza memoria. Dagli un altro nome.'
M_json_non_valido='{file} non è JSON valido: correggilo e rilancia'
M_codex_sotto_git='.codex/hooks.json è sotto git: Codex qui si avvia senza gli hook di Delminio. Rimuovi il file da git (resta tuo), o aggiungi a mano gli hook di .claude/settings.local.json, e rilancia il collegamento'
M_qwen_sotto_git='.qwen/settings.json è sotto git: Qwen Code qui si avvia senza gli hook di Delminio. Rimuovi il file da git (resta tuo), o aggiungi a mano gli hook di .claude/settings.local.json, e rilancia il collegamento'
M_senza_client_cantiere='Delminio non dà il client del Backlog ({indirizzo})'
M_senza_client_eseguibili='Delminio non dà il client degli eseguibili ({indirizzo})'
M_senza_client_cassaforte='Delminio non dà il client della cassaforte ({indirizzo})'
M_apertura_muta='l'"'"'hook d'"'"'apertura non riceve risposta da Delminio: guarda delminio apertura'
M_nello_spazio=' nello spazio «{spazio}»'
M_collegato='✅ {repo} è collegato a Delminio ({url}){dove} come {chi}.'
M_sempre_nello_spazio='   Chi apre l'"'"'agente in questa cartella lavora sempre{dove}: per un altro spazio, un altro clone collegato da lì.'
M_prima_al_sicuro='📦 Ciò che c'"'"'era prima è al sicuro in {cartella}, fuori dal repo (il LEGGIMI.md lì dentro dice cosa).
   L'"'"'agente lo rivede con te alla prima sessione. Tornare com'"'"'era: delminio stacca'
M_apri_eseguibile='   Apri l'"'"'agente qui dentro col tuo eseguibile di Delminio, e scrivi /apertura.'
M_scrivi_eseguibile='   L'"'"'agente si avvia meglio dal comando di Delminio, con le regole in cima:
   delminio eseguibili   lo scrive su questa macchina (il nome nella vista Agenti); poi /apertura.'
M_path_nuovo='   ℹ️  Il comando «delminio» sta in {cartella}, che questo terminale non ha nel PATH: finché non c'"'"'è, scrivilo intero,
   {comando}. Su Linux di solito un terminale nuovo lo trova già col nome.'
M_con_codex='   Con Codex: se è già aperto, chiudilo e rilancialo dal comando di Delminio (quello che scrive «eseguibili»):
   un Codex aperto prima del collegamento non vede Delminio. Al primo avvio dai fiducia alla cartella,
   poi approva i ganci di Delminio da /hooks e scrivi apertura, senza la barra.
   Dopo un aggiornamento, rivedi solo i ganci nuovi o modificati che Codex ti segnala.'
M_senza_cli='   Su questa macchina non c'"'"'è ancora la CLI di un agente (claude, codex, qwen, opencode o grok). Per installarne
   una, rilancia il collegamento con quella che vuoi: il comando giusto sta in Delminio → Agenti →
   «Collega un altro computer» → «Non ho un agente».'
M_con_qwen='   Con Qwen Code: lancialo dal comando di Delminio (quello che scrive «delminio eseguibili»), che gli dà il modello
   scelto nella vista Agenti e la sua chiave dall'"'"'ambiente; un Qwen aperto prima del collegamento non vede
   Delminio. Poi scrivi /apertura.'
M_con_opencode='   Con OpenCode: aprilo in questa cartella (uno già aperto va rilanciato): la memoria, /apertura e /chiusura
   li porta il plugin di Delminio in .opencode/plugins. Poi scrivi /apertura.'
M_qwen_ripiego='L'"'"'estensione di Delminio non si è collegata in Qwen Code ({agente}): gli hook e /apertura e /chiusura restano nel progetto, come prima del pacchetto.'
M_solo_claude='   Col solo claude, o dall'"'"'app desktop, si avvia col prompt di serie: /apertura gli porta le regole.'
M_gancio_tuo='⚠️  {file} c'"'"'è già e non è di Delminio: aggiungici tu  {riga}'
M_gancio_senza_client='Delminio: qui non c'"'"'è più il suo client (.claude/delminio.sh), e questo commit non gli arriva. Per ricollegare il progetto: app di Delminio, voce Agenti.'
M_gancio_globale='⚠️  gli hook di git qui vengono da {dir}, che non è di questo repo (core.hooksPath globale): vale per tutti i tuoi repo, e Delminio non ci scrive. Aggiungi tu a {file}  {riga}'
M_prima_questo_progetto='questo progetto'
M_prima_claude_md='le istruzioni del progetto per Claude'
M_prima_claude_local='le tue istruzioni personali per questo progetto'
M_prima_settings='le impostazioni locali della CLI per questo progetto, com'"'"'erano'
M_prima_hook_codex='gli hook di Codex per questo progetto, com'"'"'erano'
M_prima_qwen='le impostazioni di Qwen Code per questo progetto, com'"'"'erano'
M_prima_apertura='il tuo comando /apertura: da adesso è quello di Delminio, e i suoi passi l'"'"'agente te li propone dentro quello nuovo'
M_prima_chiusura='il tuo comando /chiusura: da adesso è quello di Delminio, e i suoi passi l'"'"'agente te li propone dentro quello nuovo'
M_prima_mcp='il server MCP «{nome}» che avevi prima (contiene il suo token)'
M_prima_note='- `memoria/` — le {n} note che la CLI si era scritta da sé, da `{cartella}`'
M_prima_configurazioni='- le tue configurazioni della CLI (hook, comandi, agenti, server MCP, plugin): **non si toccano**, restano dove sono; i file di impostazioni sono anche in questa copia, in `fatti.json` c'"'"'è l'"'"'elenco, e l'"'"'agente ti dice cosa funziona insieme a Delminio e cosa no'
M_prima_altri='- le istruzioni che hai scritto per altri strumenti e le memorie che altri strumenti si tengono ({elenco}): **copiate qui e non toccate**, gli originali restano dove sono; in `fatti.json` c'"'"'è cosa sono, e l'"'"'agente te le propone con le note'
M_prima_chiesti='- ciò che hai chiesto di mettere al sicuro prima del collegamento ({elenco})'
M_prima_tutti='- in tutto {n} file, ognuno con la sua impronta in `fatti.json`: così si controlla che la copia sia uguale all'"'"'originale'
M_prima_non_copiato='- `{file}`: non copiato ({perche})'
M_prima_perche_credenziali='contiene credenziali: resta solo dov'"'"'è, e il collegamento non lo tocca'
M_prima_perche_grande='troppo grande per la copia: resta dov'"'"'è, e il collegamento non lo tocca'
M_prima_perche_fuori='sta fuori dal repo e dalla tua cartella personale'
M_prima_perche_assente='non c'"'"'è'
M_prima_niente_da_ripassare='niente di tuo da rivedere: la copia c'"'"'è lo stesso'
M_prima_leggimi_titolo='Ciò che c'"'"'era prima di Delminio'
M_prima_leggimi_testa='Il collegamento a Delminio ha copiato qui, prima di toccare qualunque cosa, ciò che questo progetto aveva su questa macchina. Niente è stato eliminato: gli originali sono ancora al loro posto.'
M_prima_leggimi_note='Le note della CLI da adesso non si leggono più: la CLI legge l'"'"'indice di Delminio. L'"'"'agente te le propone come memorie, una per una, e si crea solo ciò che approvi; i CLAUDE.md li puoi tenere come sono, o passarli a Delminio.'
M_prima_leggimi_tornare='Tornare com'"'"'era: `delminio stacca`. Rimette le impostazioni, i comandi e il server MCP di prima, e la CLI torna a leggere le sue note; ciò che è stato creato in Delminio resta in Delminio.'
M_qwen_comando_apertura='Delminio: apri la sessione col briefing del tuo ruolo — ciò che scrivi dopo il comando parte come tuo messaggio'
M_qwen_comando_chiusura='Delminio: chiudi la sessione — ciò che scrivi dopo il comando parte come tuo messaggio'
M_senza_client_plugin='Delminio non dà il client del pacchetto per le CLI ({indirizzo})'
M_senza_client_squadra='Delminio non dà il client della squadra ({indirizzo})'
M_kit_non_firmato='{file} da {url} non porta la firma dei rilasci di Delminio, o non è il file firmato: non lo installo. Se questo Delminio è una versione di sviluppo, e lo sai, rilancia con DELMINIO_KIT_SENZA_FIRMA=1.'
M_con_grok='   Con Grok Build: apri grok in questa cartella (uno già aperto va rilanciato) e, quando chiede se ti fidi
   della cartella, rispondi di sì: la memoria, i controlli, /apertura e /chiusura li porta il plugin di
   Delminio in .grok/plugins. Poi scrivi /apertura.'
M_con_grok_spento='   Con Grok Build: in questo progetto c'"'"'è già un .grok/config.toml vostro, e non lo tocco. Il plugin di
   Delminio è pronto ma spento: apri grok in questa cartella, rispondi di sì quando chiede se ti fidi, poi
   scrivi /plugins, premi Invio su «Project», scendi su «delminio» e premi Spazio. Una volta sola, poi rilancia grok.'
M_regola_repo='# Questo repo è collegato a Delminio

Se in questa sessione non ti è arrivato niente da Delminio — né l'"'"'apertura (il testo che
comincia con «# Delminio —») né l'"'"'avviso che Delminio non risponde —, la CLI
è partita da fuori di questo repo, o prima del collegamento, o (Codex) senza il comando di
Delminio: niente memoria, niente posta, niente consegna verificata, e il tool `delminio` non c'"'"'è.
Prima di continuare dillo alla persona: chiudere e rilanciare l'"'"'agente dentro {radice}
(o una sua sottocartella), col comando che scrive `delminio eseguibili` — con Codex è
l'"'"'unico modo, perché è il lancio a dargli Delminio.

Su Grok Build l'"'"'apertura si chiede: se c'"'"'è `.grok/rules/delminio.md`, segui prima quella.
Ciò che è scritto qui vale solo se il suo comando non ti risponde.'
: '⟦fine frasi⟧'
export ${!M_@}


PORTABILI=$(cat <<'PORTABILI'
ha_terminale() { { : </dev/tty; } 2>/dev/null; }
_f() {  # _f "$M_<chiave>" [segnaposto valore]... → la frase coi {segnaposto} riempiti
  local t=$1 k v fuori
  shift
  while [ $# -ge 2 ]; do
    k="{$1}"; v=$2; fuori=""
    while [ "${t#*"$k"}" != "$t" ]; do fuori=$fuori${t%%"$k"*}$v; t=${t#*"$k"}; done
    t=$fuori$t; shift 2
  done
  printf '%s\n' "$t"
}
export DELMINIO_F_PY='def F(chiave, **s):
    t = __import__("os").environ.get("M_" + chiave, chiave)
    for k, v in s.items():
        t = t.replace("{" + k + "}", str(v))
    return t
def visibile(v):
    """Un testo di altri davanti a un sì, coi caratteri che non si stampano scritti come codice:
    un escape del terminale riscriverebbe la riga che la persona accetta."""
    return "".join(c if c.isprintable() or c in "\n\t" else c.encode("unicode_escape").decode("ascii") for c in str(v))'
_sha16() {  # stdin → i primi 16 dello sha256 (il nome del file del token: uguale ovunque)
  if command -v sha256sum >/dev/null 2>&1; then sha256sum
  elif command -v shasum >/dev/null 2>&1; then shasum -a 256
  else python3 -c 'import hashlib, sys; print(hashlib.sha256(sys.stdin.buffer.read()).hexdigest())'
  fi | cut -c1-16
}
_tempo() {  # _tempo <secondi> <comando…> — come timeout: 124 se scade
  if command -v timeout >/dev/null 2>&1; then timeout "$@"
  elif command -v gtimeout >/dev/null 2>&1; then gtimeout "$@"
  else python3 -c 'import subprocess, sys
try: sys.exit(subprocess.run(sys.argv[2:], timeout=float(sys.argv[1])).returncode)
except subprocess.TimeoutExpired: sys.exit(124)
except OSError: sys.exit(127)' "$@"
  fi
}
_staccato() {  # _staccato <comando…> — in una sessione sua: la CLI che esce non se lo porta via
  if command -v setsid >/dev/null 2>&1; then setsid nohup "$@"
  else nohup python3 -c 'import os, sys
try: os.setsid()
except OSError: pass
os.execvp(sys.argv[1], sys.argv[1:])' "$@"
  fi
}
_mtime() { stat -c %Y "$1" 2>/dev/null || stat -f %m "$1" 2>/dev/null || echo 0; }
_lucchetto() {  # _lucchetto <secondi> — esclusivo sull'fd 9, come flock -w
  if command -v flock >/dev/null 2>&1; then flock -w "$1" 9
  else python3 -c 'import fcntl, sys, time
fine = time.time() + float(sys.argv[1])
while True:
    try:
        fcntl.flock(9, fcntl.LOCK_EX | fcntl.LOCK_NB); break
    except BlockingIOError:
        if time.time() > fine: sys.exit(1)
        time.sleep(0.5)' "$1"
  fi
}
_assoluto() { python3 -c 'import os, sys; print(os.path.realpath(sys.argv[1]))' "$1"; }
_args() {  # _args <pid> → gli argomenti del processo, uno per riga, coi loro confini
  if [ -r "/proc/$1/cmdline" ]; then tr '\0' '\n' < "/proc/$1/cmdline"; return; fi
  python3 -c 'import ctypes, ctypes.util, struct, sys
pid = int(sys.argv[1]); libc = ctypes.CDLL(ctypes.util.find_library("c"))
def leggi(mib):
    m = (ctypes.c_int * len(mib))(*mib); n = ctypes.c_size_t(0)
    if libc.sysctl(m, len(mib), None, ctypes.byref(n), None, 0): sys.exit(1)
    b = ctypes.create_string_buffer(n.value)
    if libc.sysctl(m, len(mib), b, ctypes.byref(n), None, 0): sys.exit(1)
    return b.raw[:n.value]
if sys.platform == "darwin":
    r = leggi([1, 49, pid])                 # KERN_PROCARGS2: argc, il percorso, NUL, gli argomenti
    argc = struct.unpack("i", r[:4])[0]; r = r[4:]
    args = r[r.index(b"\0"):].lstrip(b"\0").split(b"\0")[:argc]
else:
    args = leggi([1, 14, 7, pid]).rstrip(b"\0").split(b"\0")   # KERN_PROC_ARGS
print("\n".join(a.decode(errors="replace") for a in args))' "$1" 2>/dev/null \
    || ps -o args= -p "$1" 2>/dev/null | tr ' ' '\n'
}
_chiave() { printf 'header = "Authorization: Bearer %s"\n' "$1"; }
KIT_FIRMA='ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOpJpAP6o9ATpruI8Stf85bQMwgmrVlsmY3JSvkDDwl0'
_firmato() {  # _firmato <indirizzo> <nome servito> <file> → 0 se il file sta nella firma del kit
  [ -n "${DELMINIO_KIT_SENZA_FIRMA:-}" ] && return 0
  local d r=1
  d=$(mktemp -d) || return 1
  if curl -fsS -m 30 "$1/static/kit/FIRMA" -o "$d/f" 2>/dev/null \
     && curl -fsS -m 30 "$1/static/kit/FIRMA.sig" -o "$d/f.sig" 2>/dev/null \
     && printf 'rilasci@delminio.com %s\n' "$KIT_FIRMA" > "$d/chi" \
     && ssh-keygen -Y verify -f "$d/chi" -I rilasci@delminio.com -n delminio-kit -s "$d/f.sig" < "$d/f" >/dev/null 2>&1 \
     && python3 -c 'import hashlib, sys
i = hashlib.sha256(open(sys.argv[3], "rb").read()).hexdigest()
righe = open(sys.argv[1], encoding="utf-8").read().splitlines()
sys.exit(0 if righe[:1] and righe[0].startswith("delminio-kit ") and i + " " + sys.argv[2] in righe[1:] else 1)' \
          "$d/f" "$2" "$3"; then
    r=0
  fi
  rm -rf "$d"
  return $r
}
campo() {  # campo <chiave> < json → il valore, o "" (anche su un corpo che non è JSON)
  python3 -c 'import json,sys
try: print(json.load(sys.stdin).get(sys.argv[1]) or "")
except Exception: print("")' "$1"
}
json_stringa() { python3 -c 'import json,sys; print(json.dumps(sys.argv[1]))' "$1"; }  # una stringa JSON
export DELMINIO_GANCI_PY='def nostro(h, cosa=None):
    c = h.get("command", "")
    nudo = lambda x: x.rstrip("0123456789").rstrip()
    return ".claude/mneme.sh" in c or ("delminio.sh" in c and (cosa is None or nudo(c).endswith(" " + nudo(cosa))))
def togli_ganci(s, cosa=None):
    for evento, lista in list((s.get("hooks") or {}).items()):
        for b in lista:
            b["hooks"] = [h for h in b.get("hooks", []) if not nostro(h, cosa)]
        lista[:] = [b for b in lista if b.get("hooks")]
        if not lista:
            del s["hooks"][evento]
    if not s.get("hooks"):
        s.pop("hooks", None)
def metti_ganci(s, comando, gesti, matcher_sempre=False):
    for evento, cosa, extra, matcher in gesti:
        lista = s.setdefault("hooks", {}).setdefault(evento, [])
        for b in lista:
            b["hooks"] = [h for h in b.get("hooks", []) if not nostro(h, cosa)]
        lista[:] = [b for b in lista if b.get("hooks")]
        lista.append({**({"matcher": matcher} if matcher or matcher_sempre else {}),
                      "hooks": [{"type": "command", "command": comando + " " + cosa, **extra}]})'
KIT_FILE=".claude/delminio.sh .claude/lanciatori.sh .claude/ganci-git.sh .claude/worktree.sh .claude/consumi.py .claude/cantiere.py .claude/backlog.py .claude/eseguibili.py .claude/cassaforte.py .claude/firme.py .claude/plugin.py .claude/squadra.py .claude/grok.py .claude/settings.local.json .claude/commands/apertura.md .claude/commands/chiusura.md .claude/commands/start.md .claude/commands/handoff.md .claude/commands/opening.md .claude/commands/closing.md .claude/rules/delminio.md .codex/hooks.json .qwen/settings.json .qwen/commands/apertura.md .qwen/commands/chiusura.md .qwen/commands/start.md .qwen/commands/handoff.md .qwen/commands/opening.md .qwen/commands/closing.md .claude/opencode.js .opencode/plugins/delminio.js"
KIT_DI_PRIMA=".claude/guardia.py .claude/commands/risveglio.md"
PORTABILI
)
eval "$PORTABILI"

installa=""
agente_cli=""; agente_versione=""
while [ $# -gt 0 ]; do
  case "$1" in
    --installa|--install) installa=${2:-}; [ $# -ge 2 ] && shift; shift ;;
    --agente|--agent) agente_cli=${2:-}; agente_versione=${3:-}; shift; [ $# -gt 0 ] && shift; [ $# -gt 0 ] && shift ;;
    *) muori "$(_f "$M_argomento_ignoto" arg "$1")" ;;
  esac
done
case "$installa" in ''|claude|codex|qwen|opencode|grok) ;; *) muori "$(_f "$M_installa_quale" cli "$installa")" ;; esac
[ -z "${DELMINIO_STESSA_STORIA:-}" ] && DELMINIO_STESSA_STORIA=${DELMINIO_SAME_PROJECT:-}
[ -z "${DELMINIO_MEMORIA_SUA:-}" ] && DELMINIO_MEMORIA_SUA=${DELMINIO_OWN_MEMORY:-}
[ -z "${DELMINIO_COPIA_ANCHE:-}" ] && DELMINIO_COPIA_ANCHE=${DELMINIO_ALSO_COPY:-}
case "$DELMINIO_STESSA_STORIA" in yes|Yes|YES|y) DELMINIO_STESSA_STORIA=si ;; esac
case "$DELMINIO_MEMORIA_SUA" in yes|Yes|YES|y) DELMINIO_MEMORIA_SUA=si ;; esac
[ -n "$DELMINIO_STESSA_STORIA" ] && export DELMINIO_STESSA_STORIA
[ -n "$DELMINIO_MEMORIA_SUA" ] && export DELMINIO_MEMORIA_SUA
[ -n "$DELMINIO_COPIA_ANCHE" ] && export DELMINIO_COPIA_ANCHE
if [ -n "$agente_cli" ]; then
  case "$agente_cli" in claude|codex|qwen|opencode|grok) ;; *) muori "$(_f "$M_agente_quale" cli "$agente_cli" versione "$agente_versione")" ;; esac
  case "$agente_versione" in ''|*[!A-Za-z0-9.]*) muori "$(_f "$M_agente_quale" cli "$agente_cli" versione "$agente_versione")" ;; esac
fi

segnaposto_apple() {
  local d
  [ "$(uname -s)" = Darwin ] || return 1
  case "$1" in git|python3) ;; *) return 1 ;; esac   # curl di /usr/bin è vero
  case "$(command -v "$1")" in /usr/bin/*) ;; *) return 1 ;; esac
  d=$(xcode-select -p 2>/dev/null) && [ -d "$d" ] && return 1
  return 0
}
for c in curl git python3; do
  command -v "$c" >/dev/null || muori "$(_f "$M_manca" c "$c")"
  if segnaposto_apple "$c"; then
    xcode-select --install >/dev/null 2>&1 || true
    muori "$M_mac_strumenti"
  fi
  case $c in
    curl) perche=$(curl --version 2>&1 >/dev/null) ;;
    git) perche=$(git --version 2>&1 >/dev/null) ;;
    python3) perche=$(python3 -c 'import json, ssl, urllib.request' 2>&1) ;;
  esac || {
    dove_c=$(command -v "$c"); perche=$(printf '%s' "${perche:-?}" | tail -1)
    muori "$(_f "$M_non_parte" c "$c" dove "$dove_c" perche "$perche")"
  }
done
if [ -n "$agente_cli" ]; then
  cartella_agente=$(mktemp -d) || muori "$(_f "$M_installa_non_riuscita" cli "$agente_cli")"
  curl -fsS "$URL/static/kit/eseguibili-client" -o "$cartella_agente/eseguibili.py" \
    || muori "$(_f "$M_senza_client_eseguibili" indirizzo "$URL/static/kit/eseguibili-client")"
  _firmato "$URL" eseguibili-client "$cartella_agente/eseguibili.py" \
    || muori "$(_f "$M_kit_non_firmato" file eseguibili-client url "$URL")"
  case $agente_cli in claude) nome_cli="Claude Code" ;; codex) nome_cli=Codex ;; qwen) nome_cli="Qwen Code" ;; grok) nome_cli="Grok Build" ;; *) nome_cli=OpenCode ;; esac
  _f "$M_installo_cli" cli "$nome_cli"
  uscita=$(python3 "$cartella_agente/eseguibili.py" installa-agente "$agente_cli" "$agente_versione") \
    && lancia=$(printf '%s\n' "$uscita" | tail -1) && [ -x "$lancia" ] \
    || { rm -rf "$cartella_agente"; muori "$(_f "$M_agente_non_installato" cli "$nome_cli")"; }
  rm -rf "$cartella_agente"
  nodo=$(printf '%s\n' "$uscita" | sed -n 's/^DELMINIO_NODE=//p' | tail -1)
  [ -n "$nodo" ] && PATH="$nodo:$PATH" && export PATH
  case $0 in /dev/fd/*|/proc/self/fd/*) cat "$0" >/dev/null 2>&1 || true ;; esac
  frase=$(_f "$M_agente_frase" url "$URL")
  primo=("$frase"); entra=$M_agente_entra_account
  [ "$agente_cli" = codex ] && primo=(-c check_for_update_on_startup=false "$frase")
  [ "$agente_cli" = qwen ] && primo=(-i "$frase") && entra=$M_agente_entra_qwen
  export QWEN_CODE_SKIP_UPDATE_CHECK_ONCE=true OPENCODE_DISABLE_AUTOUPDATE=1
  if [ "$agente_cli" = opencode ]; then
    primo=(--standalone)
    entra=$M_agente_entra_opencode
    ha_terminale || { echo "$M_agente_opencode_senza_terminale"; exit 0; }
    risposta=""; read -rp "$M_agente_opencode_domanda" risposta </dev/tty || true
    case "$risposta" in
      g|G)
        cartella_agente=$(mktemp -d)
        curl -fsS "$URL/static/kit/eseguibili-client" -o "$cartella_agente/eseguibili.py" \
          && _firmato "$URL" eseguibili-client "$cartella_agente/eseguibili.py" \
          && modello=$(python3 "$cartella_agente/eseguibili.py" modello-gratuito "$lancia") || modello=""
        rm -rf "$cartella_agente"
        [ -n "$modello" ] || muori "$M_agente_opencode_nessuno"
        _f "$M_agente_opencode_gratuito" modello "$modello"
        OPENCODE_CONFIG_CONTENT=$(DELMINIO_M="$modello" python3 -c 'import json, os; print(json.dumps({"model": os.environ["DELMINIO_M"]}))')
        export OPENCODE_CONFIG_CONTENT
        primo+=(--prompt "$frase") ;;
      *)
        "$lancia" auth login </dev/tty || muori "$M_agente_opencode_chiave_no"
        primo+=(--prompt "$frase") ;;
    esac
  fi
  _f "$M_agente_parte" cli "$nome_cli" entra "$entra"
  ha_terminale || exit 0
  if [ -t 0 ]; then exec "$lancia" "${primo[@]}"; fi
  exec "$lancia" "${primo[@]}" </dev/tty
fi
cli_presente() {
  local d
  case $1 in
    claude) d=${DELMINIO_VERSIONI:-$HOME/.local/share/claude/versions} ;;
    codex) d=${DELMINIO_VERSIONI_CODEX:-$HOME/.local/share/codex/versions} ;;
    qwen) d=${DELMINIO_VERSIONI_QWEN:-$HOME/.local/share/qwen-code/versions} ;;
    opencode) d=${DELMINIO_OPENCODE_BIN:-$HOME/.opencode/bin} ;;
    grok) d=${DELMINIO_VERSIONI_GROK:-$HOME/.local/share/delminio/grok/versions}; [ -d "$d" ] || d=$HOME/.grok/bin ;;
  esac
  command -v "$1" >/dev/null || [ -n "$(ls -A "$d" 2>/dev/null)" ] \
    || { [ "$1" = opencode ] && [ -n "$(ls -A "${DELMINIO_VERSIONI_OPENCODE:-$HOME/.local/share/delminio/opencode/versions}" 2>/dev/null)" ]; }
}
senza_cli=""
cli_presente claude || cli_presente codex || cli_presente qwen || cli_presente opencode || cli_presente grok || senza_cli=1
chiedi_una_riga() {
  local r="" giri=0
  while [ -z "$r" ] && [ $giri -lt 3 ]; do read -rp "$1" r </dev/tty; giri=$((giri + 1)); done
  printf '%s' "$r"
}
if [ -n "$installa" ] && ha_terminale && { [ -z "$(git config user.name)" ] || [ -z "$(git config user.email)" ]; }; then
  chi_nome=$(git config user.name || true); [ -n "$chi_nome" ] || chi_nome=$(chiedi_una_riga "$M_chi_sei_nome")
  chi_mail=$(git config user.email || true); [ -n "$chi_mail" ] || chi_mail=$(chiedi_una_riga "$M_chi_sei_mail")
  [ -n "$chi_nome" ] && [ -n "$chi_mail" ] || muori "$M_chi_sei"
  git config --global user.name "$chi_nome"
  git config --global user.email "$chi_mail"
fi
progetto_nuovo=""
if ! radice=$(git rev-parse --show-toplevel 2>/dev/null); then
  [ -n "$installa" ] && ha_terminale || muori "$M_fuori_dal_clone"
  domanda=$(_f "$M_progetto_nome" dove "$PWD")
  read -rp "$domanda" nome_progetto </dev/tty
  nome_progetto=${nome_progetto:-progetto}
  case "$nome_progetto" in
    .*|*[!A-Za-z0-9._-]*) muori "$(_f "$M_progetto_nome_no" nome "$nome_progetto")" ;;
  esac
  [ -e "$nome_progetto" ] && muori "$(_f "$M_progetto_esiste" cartella "$PWD/$nome_progetto")"
  mkdir "$nome_progetto" && git -C "$nome_progetto" init -q || muori "$(_f "$M_progetto_esiste" cartella "$PWD/$nome_progetto")"
  radice=$(cd "$nome_progetto" && pwd)
  progetto_nuovo=1
fi
cd "$radice"

avvisa() { printf '⚠️  %s\n' "$*" >&2; }
senza_credenziali() { sed -E 's#([A-Za-z][A-Za-z0-9+.-]*://)[^/[:space:]]*@#\1#g'; }
STATO="${TMPDIR:-/tmp}/delminio-$(id -u)"
mkdir -p "$STATO" 2>/dev/null; chmod 700 "$STATO" 2>/dev/null
if [ -L "$STATO" ] || [ ! -O "$STATO" ]; then
  STATO="${XDG_CACHE_HOME:-$HOME/.cache}/delminio-stato"
  mkdir -p "$STATO" && chmod 700 "$STATO"
fi
_nome_remoto() {
  git ${1:+-C "$1"} remote get-url origin >/dev/null 2>&1 && { echo origin; return 0; }
  local r
  r=$(git ${1:+-C "$1"} config "branch.$(git ${1:+-C "$1"} symbolic-ref -q --short HEAD 2>/dev/null).remote" 2>/dev/null)
  [ -n "$r" ] && [ "$r" != . ] && { echo "$r"; return 0; }
  r=$(git ${1:+-C "$1"} remote 2>/dev/null)
  [ -n "$r" ] && [ "$(printf '%s\n' "$r" | wc -l | tr -d ' ')" = 1 ] && { echo "$r"; return 0; }
  return 1
}
_senza_alias() {
  local u=$1 h="" pre="" resto="" cache vero="" porta="" riga su_url=""
  if [[ $u =~ ^ssh://([^/@]+@)?([^/:]+)(:[0-9]+)?/(.*)$ ]]; then
    pre=${BASH_REMATCH[1]}; h=${BASH_REMATCH[2]}; su_url=${BASH_REMATCH[3]#:}; resto=${BASH_REMATCH[4]}
  elif [[ $u != *://* && $u =~ ^([^/@:]+@)?([^/:]+):([^/].*)$ ]]; then
    pre=${BASH_REMATCH[1]}; h=${BASH_REMATCH[2]}; resto=${BASH_REMATCH[3]}
  fi
  case "$h" in ""|*.*|localhost) printf '%s\n' "$u"; return 0 ;; esac
  cache="$STATO/ssh-host-$h"
  if [ -s "$cache" ] && ! [ "$HOME/.ssh/config" -nt "$cache" ]; then
    read -r vero porta < "$cache"
  else
    riga=$(ssh -G "$h" 2>/dev/null | awk '$1=="hostname"{h=$2} $1=="port"{p=$2} END{print h" "p}')
    read -r vero porta <<<"$riga"
    [ -n "$vero" ] && mkdir -p "$STATO" 2>/dev/null && printf '%s %s\n' "$vero" "$porta" > "$cache" 2>/dev/null
  fi
  if [ -z "$vero" ] || [ "$vero" = "$h" ]; then printf '%s\n' "$u"; return 0; fi
  [ -n "$su_url" ] && porta=$su_url
  if [ -n "$porta" ] && [ "$porta" != 22 ]; then printf 'ssh://%s%s:%s/%s\n' "$pre" "$vero" "$porta" "$resto"
  else printf '%s%s:%s\n' "$pre" "$vero" "$resto"; fi
}

[ -n "$(git config user.name)" ] && [ -n "$(git config user.email)" ] || muori "$M_chi_sei"
if [ -n "$progetto_nuovo" ]; then
  git commit -q --allow-empty -m "$M_progetto_primo_commit"
  _f "$M_progetto_creato" cartella "$radice"
fi
nome_remoto=$(_nome_remoto || true)
if [ -z "$nome_remoto" ]; then
  avvisa "$M_senza_origin"
elif ! perche=$(GIT_TERMINAL_PROMPT=0 git push --dry-run -q "$nome_remoto" "HEAD:refs/heads/delminio-prova-del-push-$$" 2>&1); then
  origine=$(git remote get-url "$nome_remoto" | senza_credenziali)
  errore_git=$(printf '%s' "$perche" | tail -1 | senza_credenziali)
  avvisa "$(_f "$M_non_pusha" origine "$origine" errore "$errore_git")"
fi

aggancio_col_codice() {
  local r codice disp c giri=0 macchina
  macchina=$(hostname 2>/dev/null || echo "?")
  r=$(python3 -c 'import json,sys; print(json.dumps({"macchina": sys.argv[1]}))' "$macchina" \
      | curl -sS -m 10 -w '\n%{http_code}' -X POST -H "Content-Type: application/json" --data-binary @- \
          "$URL/api/aggancio/inizia" 2>/dev/null) || return 1
  [ "${r##*$'\n'}" = 200 ] || return 1
  r=${r%$'\n'*}
  codice=$(printf '%s' "$r" | campo codice)
  disp=$(printf '%s' "$r" | campo dispositivo)
  [ -n "$codice" ] && [ -n "$disp" ] || return 1
  {
    echo
    echo "$M_codice_apri"
    echo
    echo "        $URL/?$M_codice_param=$codice"
    echo
    _f "$M_codice_oppure" codice "$codice"
    echo
    _f "$M_codice_vale" macchina "$macchina"
  } >&2
  while [ $giri -lt 220 ]; do
    sleep 3; giri=$((giri + 1))
    r=$(python3 -c 'import json,sys; print(json.dumps({"dispositivo": sys.argv[1]}))' "$disp" \
        | curl -sS -m 10 -w '\n%{http_code}' -X POST -H "Content-Type: application/json" --data-binary @- \
            "$URL/api/aggancio/ritira" 2>/dev/null) || continue
    c=${r##*$'\n'}
    case "$c" in
      200) printf '%s' "${r%$'\n'*}" | campo token
           echo "$M_approvato" >&2; return 0 ;;
      410) echo "$M_scaduto" >&2; return 1 ;;
    esac
  done
  return 1
}

token="${DELMINIO_TOKEN:-}"
[ -n "$token" ] || token=$(aggancio_col_codice) || token=""
if [ -z "$token" ]; then
  ha_terminale || muori "$M_senza_terminale"
  read -rsp "$M_domanda_token" token </dev/tty
  echo
fi
[ -n "$token" ] || muori "$M_nessun_token"

risposta=$(curl -sS -m 10 -w '\n%{http_code}' -K <(_chiave "$token") "$URL/api/auth/check" 2>&1) \
  || muori "$(_f "$M_non_risponde" url "$URL")"
codice=${risposta##*$'\n'}
[ "$codice" = 200 ] || muori "$(_f "$M_token_rifiutato" url "$URL" codice "$codice")"
while IFS= read -r -d '' voce; do
  printf -v "${voce%%=*}" '%s' "${voce#*=}"
done < <(curl -fsS -m 10 -K <(_chiave "$token") "$URL/aggancia.sh" 2>/dev/null | python3 -c '
import re, shlex, sys
m = re.search(r"^: .⟦frasi: aggancia⟧.\n(.*?)^: .⟦fine frasi⟧.\n", sys.stdin.read(), re.S | re.M)
voci = shlex.split(m.group(1), comments=True) if m else []
if voci and all(re.fullmatch(r"M_\w+=.*", v, re.S) for v in voci):
    sys.stdout.write("".join(v + "\0" for v in voci))
' || true)
export ${!M_@}
chi=$(python3 -c 'import json,sys; u=json.loads(sys.stdin.read().strip().rsplit(chr(10),1)[0]).get("utente") or {}; print((u.get("mostrato") or u.get("nome") or "?") + " (" + (u.get("ruolo_detto") or u.get("ruolo") or "?") + ")")' <<<"$risposta")
etichetta=$(python3 -c 'import json,sys; print(json.loads(sys.stdin.read().strip().rsplit(chr(10),1)[0]).get("etichetta") or "")' <<<"$risposta" 2>/dev/null)

_istanza_di() {
  [ -n "$2" ] || return 0
  curl -sS -m 8 -K <(_chiave "$2") "$1/api/eseguibili" 2>/dev/null | campo istanza
}
_client_del_repo() { git ls-files --error-unmatch .claude/delminio.sh >/dev/null 2>&1; }
_collegamento_di_prima() {
  python3 - .claude/delminio.sh "$(_client_del_repo && echo si)" <<'PRIMA'
import os, shlex, sys
testa = {}
try:
    for _, riga in zip(range(40), open(sys.argv[1], encoding="utf-8", errors="replace")):
        k, _, v = riga.strip().partition("=")
        if k in ("URL", "FILE_TOKEN", "TOKEN") and v and k not in testa:
            testa[k] = (shlex.split(v) or [""])[0]
except (OSError, ValueError):
    pass
token = testa.get("TOKEN", "")
token = "" if token.startswith("$") else token
nostra = os.path.realpath(os.path.join(os.environ.get("XDG_CONFIG_HOME") or os.path.expanduser("~/.config"), "delminio"))
dove = os.path.realpath(os.path.expanduser(testa.get("FILE_TOKEN") or "/"))
if testa.get("FILE_TOKEN"):
    try:
        token = open(dove, encoding="utf-8").read().strip() if dove.startswith(nostra + os.sep) else ""
    except (OSError, ValueError):
        token = ""
if sys.argv[2] == "si":
    token = ""
print(testa.get("URL", "").rstrip("/"))
print(token)
PRIMA
}
_secondo_clone() {
  local dove=$1 remoto origine
  [ -n "$nome_remoto" ] && origine=$(git remote get-url "$nome_remoto" 2>/dev/null) || origine=""
  [ -n "$origine" ] || muori "$M_altro_delminio_senza_remoto"
  [ ! -e "$dove" ] || muori "$(_f "$M_altro_delminio_cartella_c_e" cartella "$dove")"
  script_aggancio=$(mktemp)
  curl -fsS -m 30 -K <(_chiave "$token") "$URL/aggancia.sh?segnaposto=1" -o "$script_aggancio" \
    || { rm -f "$script_aggancio"; muori "$(_f "$M_non_risponde" url "$URL")"; }
  _firmato "$URL" aggancia.sh "$script_aggancio" \
    || { rm -f "$script_aggancio"; muori "$(_f "$M_kit_non_firmato" file aggancia.sh url "$URL")"; }
  remoto=$(printf '%s' "$origine" | senza_credenziali)
  _f "$M_altro_delminio_clono" remoto "$remoto" cartella "$dove" qui "$URL" >&2
  errore_git=$(git clone -q "$origine" "$dove" 2>&1) \
    || muori "$(_f "$M_altro_delminio_clone_fallito" errore "$(printf '%s' "$errore_git" | tail -1 | senza_credenziali)")"
  cd "$dove"
  DELMINIO_TOKEN="$token" DELMINIO_URL="$URL" exec bash "$script_aggancio"
}
if [ -f .claude/delminio.sh ]; then
  { read -r url_prima || true; read -r token_prima || true; } < <(_collegamento_di_prima)
  ist_qui=$(_istanza_di "$URL" "$token" || true)
  ist_prima=$(_istanza_di "$url_prima" "${token_prima:-}" || true)
  if [ -n "$ist_qui" ] && [ -n "$ist_prima" ]; then [ "$ist_qui" = "$ist_prima" ] && stesso=si || stesso=""
  else [ -z "$url_prima" ] || [ "$url_prima" = "$URL" ] && stesso=si || stesso=""; fi
  if [ -z "$stesso" ]; then
    stato_prima=""; [ -n "$ist_prima" ] || stato_prima=$M_altro_delminio_muto
    nome_accanto=$etichetta; case "$nome_accanto" in ""|principale|main) nome_accanto=${URL#*://} ;; esac
    accanto="$(dirname "$radice")/$(basename "$radice")-$(printf '%s' "$nome_accanto" \
      | python3 -c 'import re,sys; print(re.sub(r"[^a-z0-9]+", "-", sys.stdin.read().strip().lower()).strip("-")[:40] or "delminio")')"
    scelta=${DELMINIO_ALTRO_DELMINIO:-}
    if [ -z "$scelta" ]; then
      ha_terminale || muori "$(_f "$M_altro_delminio_senza_terminale" prima "$url_prima")"
      _f "$M_altro_delminio" prima "$url_prima" stato "$stato_prima" qui "$URL" cartella "$accanto" >&2
      read -rp "$M_altro_delminio_domanda" scelta </dev/tty
    fi
    case "$scelta" in
      1|trasloca|move)
        ha_terminale || muori "$M_altro_delminio_trasloco_terminale"
        _client_del_repo && muori "$M_altro_delminio_nel_repo"
        trasloco=si ;;
      2|clona|clone) _secondo_clone "$accanto" ;;
      *) echo "$M_altro_delminio_niente" >&2; exit 0 ;;
    esac
  fi
fi
remoto_repo=""
[ -n "$nome_remoto" ] && remoto_repo=$(_senza_alias "$(git remote get-url "$nome_remoto" 2>/dev/null | sed -E 's#^([A-Za-z][A-Za-z0-9+.-]*://)[^/]*@#\1#')" || true)
conferma=false
{ { [ -f .claude/delminio.sh ] && [ -z "${trasloco:-}" ]; } || [ "${DELMINIO_STESSA_STORIA:-}" = si ]; } && conferma=true
remoto_prima=$(sed -n 's/^REMOTO=//p' .claude/delminio.sh 2>/dev/null | head -1 | sed 's/\\\(.\)/\1/g' || true)
[ -z "$remoto_prima" ] && [ -f .claude/delminio.sh ] && [ -n "$remoto_repo" ] && remoto_prima="locale:$(basename "$radice")"
[ -z "${trasloco:-}" ] || remoto_prima=""   # quello è il nome che aveva di là
corpo_repo=$(python3 -c 'import json,sys; print(json.dumps({"remoto": sys.argv[1], "nome": sys.argv[2], "conferma": sys.argv[3] == "true", "prima": sys.argv[4]}))' "$remoto_repo" "$(basename "$radice")" "$conferma" "$remoto_prima")
repo=$(curl -sS -m 10 -w '\n%{http_code}' -X POST -K <(_chiave "$token") -H "Content-Type: application/json" --data-binary "$corpo_repo" "$URL/api/repo" 2>/dev/null) || repo=""
_no_del_motore "$repo"; repo=${repo%$'\n'*}
no=$(printf '%s' "$repo" | campo rifiuta)
[ -z "$no" ] || muori "$(_f "$M_rifiutato" motivo "$no")"
if [ -n "$repo" ] \
   && altri=$(printf '%s' "$repo" | python3 -c 'import json,sys; d=json.load(sys.stdin); print(", ".join(d.get("altri") or []) if d.get("chiede") else "")' 2>/dev/null) \
   && [ -n "$altri" ]; then
  _f "$M_tiene_gia" altri "$altri"
  risposta_storia="${DELMINIO_STESSA_STORIA:-}"
  if [ -z "$risposta_storia" ] && ha_terminale; then
    nome_repo=$(basename "$radice")
    read -rp "$(_f "$M_stessa_storia" repo "$nome_repo")" risposta_storia </dev/tty
  fi
  case "$risposta_storia" in
    s|S|si|sì|y|yes) corpo_repo=$(python3 -c 'import json,sys; d=json.loads(sys.argv[1]); d["conferma"]=True; print(json.dumps(d))' "$corpo_repo")
       curl -sS -m 10 -X POST -K <(_chiave "$token") -H "Content-Type: application/json" --data-binary "$corpo_repo" "$URL/api/repo" >/dev/null 2>&1 || true ;;
    *) muori "$M_altra_storia" ;;
  esac
fi
if [ -n "${trasloco:-}" ]; then
  bash .claude/delminio.sh stacca || true
  [ ! -f .claude/delminio.sh ] || muori "$M_altro_delminio_non_staccato"
fi

imp=$(curl -sS -m 10 -w '\n%{http_code}' -K <(_chiave "$token") "$URL/api/impostazioni" 2>/dev/null || true)
_no_del_motore "$imp" si; imp=${imp%$'\n'*}
emb=$(printf '%s' "$imp" | python3 -c 'import json,sys
try: e = json.load(sys.stdin).get("embedder") or {}
except Exception: e = {}
print(json.dumps({"url": e.get("url") or "", "modello": e.get("modello") or ""}) if not e.get("di_delminio") else "di_delminio")')
memoria=$(printf '%s' "$imp" | campo memoria_sul_disco)
kit=$(printf '%s' "$imp" | campo versione)
[ -n "$memoria" ] && [ ! -d "$memoria" ] && memoria=""
clone=""
if [ -z "$memoria" ]; then
  remoto_memorie=$(printf '%s' "$imp" | campo memorie_remoto)
  dest="${XDG_DATA_HOME:-$HOME/.local/share}/delminio/$(printf '%s' "$radice" | _sha16)/memoria"
  ssh_muto=${GIT_SSH_COMMAND:-ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new}
  if [ -d "$dest/.git" ]; then
    GIT_SSH_COMMAND=$ssh_muto GIT_TERMINAL_PROMPT=0 _tempo 30 git -C "$dest" pull -q --ff-only >/dev/null 2>&1 \
      || avvisa "$(_f "$M_clone_fermo" cartella "$dest")"
    memoria=$dest; clone=si
  elif [ -n "$remoto_memorie" ] && command -v claude >/dev/null; then
    mkdir -p "$(dirname "$dest")"
    in_https=$(python3 -c 'import sys
r = sys.argv[1].strip()
if r.startswith("ssh://"):
    host, _, p = r[6:].split("@", 1)[-1].partition("/")
    host = host.split(":", 1)[0]
elif "://" not in r and "@" in r and ":" in r.split("@", 1)[1]:
    host, _, p = r.split("@", 1)[1].partition(":")
else:
    sys.exit(1)
print("https://" + host + "/" + p.lstrip("/"))' "$remoto_memorie" 2>/dev/null || true)
    if GIT_SSH_COMMAND=$ssh_muto GIT_TERMINAL_PROMPT=0 _tempo 60 git clone -q "$remoto_memorie" "$dest" 2>/dev/null \
       || { [ -n "$in_https" ] && rm -rf "$dest" && GIT_TERMINAL_PROMPT=0 _tempo 60 git clone -q "$in_https" "$dest" 2>/dev/null \
            && _f "$M_clone_https" remoto "$remoto_memorie" https "$in_https"; }; then
      memoria=$dest; clone=si
      if [ -f "$dest/MEMORY.md" ]; then
        _f "$M_clonate" remoto "$remoto_memorie" cartella "$dest"
      else
        avvisa "$(_f "$M_memorie_vuote" remoto "$remoto_memorie" cartella "$dest")"
      fi
    else
      _f "$M_clone_negato" remoto "$remoto_memorie"
    fi
  elif ! command -v claude >/dev/null && { cli_presente codex || cli_presente qwen; }; then
    echo "$M_codex_indice"
  fi
fi
if [ "$emb" != di_delminio ]; then
  case "$emb" in *'"url": ""'*)
    avvisa "$M_senza_embedder" ;;
  esac
  prova=$(curl -sS -m 30 -w '\n%{http_code}' -X POST -K <(_chiave "$token") \
            -H "Content-Type: application/json" --data-binary "$emb" "$URL/api/impostazioni/embedder/prova" 2>/dev/null || true)
  if [ "${prova##*$'\n'}" = 200 ] && ! printf '%s' "${prova%$'\n'*}" | grep -q '"ok": *true'; then
    risposta_emb="${prova%$'\n'*}"
    avvisa "$(_f "$M_embedder_muto" risposta "$risposta_emb")"
  fi
fi

scarica_client() {
  local nuovo indirizzo="$URL/static/kit/$1"
  case $1 in *.*) ;; *) indirizzo+=-client ;; esac
  find "$(dirname "$2")" -maxdepth 1 -name "$(basename "$2").??????" -mmin +60 -delete 2>/dev/null || true
  nuovo=$(mktemp "$2.XXXXXX") || muori "$3"
  if ! curl -fsS -K <(_chiave "$token") "$indirizzo" -o "$nuovo"; then
    rm -f "$nuovo"
    muori "$3"
  fi
  if ! _firmato "$URL" "${indirizzo##*/}" "$nuovo"; then
    rm -f "$nuovo"
    muori "$(_f "$M_kit_non_firmato" file "${indirizzo##*/}" url "$URL")"
  fi
  mv -f "$nuovo" "$2"
}
cartella_copia=$(mktemp -d) || muori "$M_prima_non_salva"
scarica_client copia "$cartella_copia/copia.py" "$(_f "$M_senza_client" indirizzo "$URL/static/kit/copia-client")"
prima_volta=si; [ -f .claude/delminio.sh ] && prima_volta=""
gitdir=$(_assoluto "$(git rev-parse --git-common-dir)")
comune=$(dirname "$gitdir")
if [ -n "$prima_volta" ]; then
  sua=$(python3 "$cartella_copia/copia.py" controlla "$radice" "$memoria" "$comune" "$URL" "$gitdir")
  if [ -n "$sua" ]; then
    cartella_sua="${sua%%$'\t'*}"; chi_lo_dice="${sua#*$'\t'}"
    _f "$M_note_sue" cartella "$cartella_sua" fonte "$chi_lo_dice"
    risposta_sua="${DELMINIO_MEMORIA_SUA:-}"
    if [ -z "$risposta_sua" ] && ha_terminale; then
      read -rp "$M_va_bene" risposta_sua </dev/tty
    fi
    case "$risposta_sua" in
      s|S|si|sì|y|yes) ;;
      *) muori "$M_memoria_sua_resta" ;;
    esac
  fi
fi
salvato=$(umask 077; DELMINIO_PRIMA_VOLTA="${prima_volta:+si}" DELMINIO_KIT_FILE="$KIT_FILE $KIT_DI_PRIMA" \
  DELMINIO_GANCI="$(git config --local core.hooksPath || git rev-parse --git-path hooks)" \
  python3 "$cartella_copia/copia.py" salva "$radice" "$memoria" "$comune" "$URL" "$gitdir") \
  || muori "$M_prima_non_salva"
rm -rf "$cartella_copia"


mkdir -p .claude
rm -f .claude/mneme.sh
cartella_token="${XDG_CONFIG_HOME:-$HOME/.config}/delminio"
mkdir -p "$cartella_token" && chmod 700 "$cartella_token"
file_token="$cartella_token/$(printf '%s' "$radice" | _sha16).token"
( umask 077; printf '%s' "$token" > "$file_token" )
printf '%s\n' "${URL%/}" > "${file_token%.token}.url"

scarica_client plugin .claude/plugin.py "$(_f "$M_senza_client_plugin" indirizzo "$URL/static/kit/plugin-client")"
scarica_client squadra .claude/squadra.py "$(_f "$M_senza_client_squadra" indirizzo "$URL/static/kit/squadra-client")"
mcp_locali() {
  python3 - "$1" "${CLAUDE_CONFIG_DIR:-$HOME}/.claude.json" "$radice" "$URL" \
    "$(_assoluto "$(git rev-parse --git-common-dir)")/delminio-backup" <<'MCP_LOCALI' || true
import glob, json, os, subprocess, sys
gesto, cj, radice, url, segno = sys.argv[1:6]
try:
    server = json.load(open(cj, encoding="utf-8"))["projects"][radice]["mcpServers"] or {}
except (OSError, ValueError, KeyError, TypeError):
    server = {}
def nostro(s):
    if str(s.get("url", "")).startswith(url):
        return True
    a = s.get("args") if isinstance(s.get("args"), list) else []
    return (len(a) == 2 and a[1] == "ponte" and isinstance(a[0], str)
            and os.path.realpath(a[0]) == os.path.realpath(os.path.join(radice, ".claude", "delminio.sh")))
for nome in ("memoria", "delminio"):
    s = server.get(nome)
    if not isinstance(s, dict):
        continue
    if nostro(s):
        if gesto == "togli":
            subprocess.run(["claude", "mcp", "remove", nome, "-s", "local"], capture_output=True, timeout=60)
    elif gesto == "da-parte" and nome == "memoria":
        try:
            prime = sorted(glob.glob(os.path.join(open(segno, encoding="utf-8").read().strip(), "*", "fatti.json")))
        except OSError:
            prime = []
        dest = os.path.join(os.path.dirname(prime[-1]), "mcp-memoria.json") if prime else ""
        if dest and not os.path.exists(dest):
            os.umask(0o077)
            with open(dest, "w", encoding="utf-8") as f:
                json.dump(s, f, indent=2)
MCP_LOCALI
}
for parte in lanciatori:lanciatori.sh ganci-git:ganci-git.sh worktree:worktree.sh consumi:consumi.py firme:firme.py grok:grok.py; do
  scarica_client "${parte%%:*}" ".claude/${parte#*:}" "$(_f "$M_senza_client" indirizzo "$URL/static/kit/${parte%%:*}-client")"
done
client_scaricato=$(mktemp) || muori "$(_f "$M_senza_client" indirizzo "$URL/static/kit/delminio-client")"
curl -fsS -K <(_chiave "$token") "$URL/static/kit/delminio-client" -o "$client_scaricato" \
  || { rm -f "$client_scaricato"; muori "$(_f "$M_senza_client" indirizzo "$URL/static/kit/delminio-client")"; }
_firmato "$URL" delminio-client "$client_scaricato" \
  || { rm -f "$client_scaricato"; muori "$(_f "$M_kit_non_firmato" file delminio-client url "$URL")"; }
{
  echo '#!/usr/bin/env bash'
  echo "# Il client di Delminio per gli hook di Claude Code, scritto da aggancia.sh."
  echo "# Il token sta fuori dal repo, nel file qui sotto (600). Per cambiarlo, rilancia l'aggancio."
  printf 'URL=%q\nFILE_TOKEN=%q\nMEMORIA=%q\nCLONE=%q\nKIT=%q\nREMOTO=%q\n' "$URL" "$file_token" "$memoria" "$clone" "$kit" "$remoto_repo"
  echo 'TOKEN=$(cat "$FILE_TOKEN" 2>/dev/null || true)'
  printf '%s\n' "$PORTABILI"
  cat "$client_scaricato"
} > .claude/delminio.sh.nuovo
rm -f "$client_scaricato"
mv -f .claude/delminio.sh.nuovo .claude/delminio.sh
chmod 700 .claude/delminio.sh
con_plugin=""
if [ -z "${DELMINIO_SENZA_PLUGIN:-}" ] && command -v claude >/dev/null && python3 .claude/plugin.py claude "$radice"; then
  con_plugin=si
  mcp_locali togli
else
  python3 .claude/plugin.py rimuovi "$radice" >/dev/null 2>&1 || true
fi
scarica_client opencode-client.js .claude/opencode.js "$(_f "$M_senza_client_plugin" indirizzo "$URL/static/kit/opencode-client.js")"
if cli_presente opencode || [ -f .opencode/plugins/delminio.js ]; then
  python3 .claude/plugin.py opencode "$radice" || true
fi
ganci_claude_nel_progetto=""
if [ -n "${DELMINIO_SENZA_PLUGIN:-}" ] || { [ -z "$con_plugin" ] && command -v claude >/dev/null; }; then
  ganci_claude_nel_progetto=si
fi

if [ -z "$con_plugin" ] && command -v claude >/dev/null; then
  mcp_locali togli
  mcp_locali da-parte
  claude mcp remove memoria -s local >/dev/null 2>&1 || true
  cj="${CLAUDE_CONFIG_DIR:-$HOME}/.claude.json"
  conf=$(python3 -c 'import json,sys
url, f, cj, radice = sys.argv[1:5]
try:
    fidato = json.load(open(cj, encoding="utf-8")).get("projects", {}).get(radice, {}).get("hasTrustDialogAccepted") is True
except (OSError, ValueError, AttributeError):
    fidato = False
h = "printf %s \"$(cat %s)\"" % (chr(39) + "{\"Authorization\":\"Bearer %s\"}" + chr(39), chr(39) + f + chr(39))
if not fidato or chr(39) in f or not all(32 <= ord(c) < 127 for c in h):
    sys.exit(1)
print(json.dumps({"type": "http", "url": url + "/mcp", "headersHelper": h}))' "$URL" "$file_token" "$cj" "$radice" 2>/dev/null || true)
  if [ -z "$conf" ] || ! claude mcp add-json -s local memoria "$conf" >/dev/null 2>&1 \
     || ! python3 -c 'import json,sys
s = json.load(open(sys.argv[1], encoding="utf-8"))["projects"][sys.argv[2]]["mcpServers"]["memoria"]
sys.exit(0 if s.get("headersHelper") else 1)' "$cj" "$radice" 2>/dev/null; then
    claude mcp remove memoria -s local >/dev/null 2>&1 || true
    ponte=$(python3 -c 'import json,sys; print(json.dumps({"type": "stdio", "command": "bash", "args": [sys.argv[1], "ponte"]}))' \
      "$radice/.claude/delminio.sh") || muori "$M_mcp_fallito"
    claude mcp add-json -s local memoria "$ponte" >/dev/null || muori "$M_mcp_fallito"
  fi
elif [ -z "$con_plugin" ] && [ -z "$installa" ] && ! cli_presente codex && ! cli_presente qwen; then
  avvisa "$M_mcp_senza_claude"
fi
comando_client=$(python3 -c 'import shlex,sys; print("bash " + shlex.quote(sys.argv[1]))' "$radice/.claude/delminio.sh")

mkdir -p .claude/commands
if [ -f .claude/commands/risveglio.md ] && grep -q 'delminio.sh' .claude/commands/risveglio.md; then
  rm -f .claude/commands/risveglio.md
fi
if [ -z "$ganci_claude_nel_progetto" ]; then
  for c in apertura chiusura opening closing start handoff; do
    f=".claude/commands/$c.md"
    [ -f "$f" ] || continue
    if grep -q 'delminio.sh' "$f"; then rm -f "$f"
    elif [ -n "$con_plugin" ] && { [ "$c" = apertura ] || [ "$c" = chiusura ]; }; then rm -f "$f"; fi
  done
  rmdir .claude/commands 2>/dev/null || true
else
cat > .claude/commands/apertura.md <<COMANDO
---
description: "${M_qwen_comando_apertura//\"/\'}"
argument-hint: "[cosa vuoi dirgli subito]"
allowed-tools: Bash(bash:*)
---
!\`$comando_client prompt\`

\$ARGUMENTS
COMANDO

cat > .claude/commands/chiusura.md <<COMANDO
---
description: "${M_qwen_comando_chiusura//\"/\'}"
argument-hint: "[cosa fare prima di chiudere]"
allowed-tools: Bash(bash:*)
---
!\`$comando_client chiusura\`

\$ARGUMENTS
COMANDO
for coppia in opening:apertura closing:chiusura start:apertura handoff:chiusura; do
  f=".claude/commands/${coppia%%:*}.md"
  [ -f "$f" ] && ! grep -q 'delminio.sh' "$f" && continue
  cp ".claude/commands/${coppia#*:}.md" "$f"
done
fi
while IFS=$'\t' read -r f cli; do
  [ -n "$f" ] && avvisa "$(_f "$M_mcp_col_nome_nostro" file "$f" cli "$cli")"
done < <(python3 - "$radice" "$URL" <<'NOME_NOSTRO' 2>/dev/null || true
import json, os, re, sys
radice, url = sys.argv[1:3]
def suo(s):
    return isinstance(s, dict) and not str(s.get("url") or s.get("httpUrl") or "").startswith(url) \
        and "delminio" not in json.dumps([s.get("command"), s.get("args")])
f = os.path.join(radice, ".qwen", "settings.json")
try:
    if suo((json.load(open(f, encoding="utf-8")).get("mcpServers") or {}).get("memoria")):
        print(f"{f}\tQwen Code")
except (OSError, ValueError, AttributeError):
    pass
for f, sempre in ((os.path.join(radice, ".codex", "config.toml"), True),
                  (os.path.expanduser("~/.codex/config.toml"), False)):
    try:
        testo = open(f, encoding="utf-8").read()
    except OSError:
        continue
    if re.search(r"(?m)^\[mcp_servers\.memoria\]", testo) and (sempre or re.search(r"(?m)^\[marketplaces\.delminio\]", testo)):
        print(f"{f}\tCodex")
NOME_NOSTRO
)
for c in apertura chiusura opening closing start handoff; do
  f="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/commands/$c.md"
  if [ -f "$f" ] && ! grep -q 'delminio.sh' "$f"; then
    avvisa "$(_f "$M_comando_tuo" file "$f" c "$c")"
  fi
done

python3 - "${CLAUDE_CONFIG_DIR:-$HOME/.claude}" "$radice" <<'GESTITE' || true
import glob, json, os, runpy, sys
config, radice = sys.argv[1], sys.argv[2]
cartelle = os.environ.get("DELMINIO_GESTITE_DIRS",
                          "/etc/claude-code:/Library/Application Support/ClaudeCode:/mnt/c/Program Files/ClaudeCode").split(":")
def leggi(f):
    try:
        with open(f, encoding="utf-8") as h:
            return json.load(h)
    except Exception:
        return None
def dice(testo):
    print("⚠️  " + testo, file=sys.stderr)
for d in cartelle:
    for f in [os.path.join(d, "managed-settings.json")] + sorted(glob.glob(os.path.join(d, "managed-settings.d", "*.json"))):
        s = leggi(f)
        if not isinstance(s, dict):
            continue
        if s.get("disableAllHooks") is True:
            dice(f"{f} (impostazioni gestite di questa macchina) spegne TUTTI gli hook: gli agenti nascono senza l'apertura di Delminio, senza la posta e senza i controlli. Chiedi a chi amministra la macchina di togliere disableAllHooks, o di mettere gli hook di Delminio fra quelli gestiti.")
        if s.get("allowManagedHooksOnly") is True:
            dice(f"{f} lascia partire solo gli hook gestiti (allowManagedHooksOnly): quelli di Delminio no. Chiedi a chi amministra la macchina di aggiungerli fra quelli gestiti.")
        nomi = lambda lista: [str((x or {}).get("serverName") or (x or {}).get("serverUrl") or "") for x in (lista or []) if isinstance(x, dict)]
        consentiti = s.get("allowedMcpServers")
        di_delminio = lambda n: "delminio" in n.lower() or n.lower() == "memoria"
        if (isinstance(consentiti, list) and not any(di_delminio(n) for n in nomi(consentiti))) \
                or any(di_delminio(n) for n in nomi(s.get("deniedMcpServers"))):
            dice(f"{f} non lascia collegare il server MCP «memoria» di Delminio: l'agente non raggiungerà la memoria. Chiedi di aggiungerlo fra i server consentiti.")
        if s.get("allowManagedPermissionRulesOnly") is True:
            try:
                nomi_tool = " e ".join(runpy.run_path(".claude/plugin.py")["TOOLS_CLAUDE"])
            except Exception:
                nomi_tool = "mcp__plugin_delminio_memoria__delminio e mcp__plugin_delminio_memoria__delminio_write"
            dice(f"{f} tiene solo i permessi gestiti: ogni chiamata a Delminio chiederà il permesso. Chiedi di consentire {nomi_tool} fra i permessi gestiti.")
for f in (os.path.join(config, "settings.json"), os.path.join(radice, ".claude", "settings.json"),
          os.path.join(radice, ".claude", "settings.local.json")):
    s = leggi(f)
    if isinstance(s, dict) and s.get("disableAllHooks") is True:
        dice(f"{f} ha disableAllHooks: true — è tua e non la tocco, ma con quella gli hook di Delminio non partono.")
for f in ("/etc/codex/requirements.toml", "/etc/codex/managed_config.toml"):
    if os.path.isfile(f):
        dice(f"{f}: ci sono regole gestite di Codex su questa macchina. Delminio non le legge: se Codex non fa partire i ganci o il server MCP di Delminio, guarda lì.")
GESTITE

python3 - "$comando_client" "$memoria" "$con_plugin" "$ganci_claude_nel_progetto" <<'IMPOSTA' || muori "$(_f "$M_json_non_valido" file .claude/settings.local.json)"
import json, pathlib, runpy, sys
exec(__import__("os").environ["DELMINIO_GANCI_PY"])
comando, memoria, con_plugin, nel_progetto = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4]
pacchetto = runpy.run_path(".claude/plugin.py")
p = pathlib.Path(".claude/settings.local.json")
testo = p.read_text(encoding="utf-8") if p.exists() else ""
s = json.loads(testo) if testo.strip() else {}
if nel_progetto:
    metti_ganci(s, comando, pacchetto["GANCI_CLAUDE"])
else:
    togli_ganci(s)
if memoria:
    s["autoMemoryDirectory"] = memoria
allow = s.setdefault("permissions", {}).setdefault("allow", [])
progetto = pacchetto["TOOLS_CLAUDE_PROGETTO"]
tools, vecchi = ((progetto, pacchetto["TOOLS_CLAUDE"]) if nel_progetto
                 else (pacchetto["TOOLS_CLAUDE"], progetto))
vecchi = (*vecchi, *pacchetto["TOOLS_CLAUDE_DI_PRIMA"])
allow[:] = [a for a in allow if a not in vecchi]
allow.extend(t for t in tools if t not in allow)
def scelte(f):
    try:
        v = json.loads(pathlib.Path(f).read_text(encoding="utf-8")).get("skillOverrides")
    except (OSError, ValueError, AttributeError):
        return {}
    return v if isinstance(v, dict) else {}
gia = {**scelte(pathlib.Path(__import__("os").environ.get("CLAUDE_CONFIG_DIR") or pathlib.Path.home() / ".claude") / "settings.json"),
       **scelte(".claude/settings.json")}
mie = s.get("skillOverrides") if isinstance(s.get("skillOverrides"), dict) else {}
import subprocess
try:
    comune = subprocess.run(["git", "rev-parse", "--path-format=absolute", "--git-common-dir"],
                            capture_output=True, text=True, timeout=10).stdout.strip()
except (OSError, subprocess.SubprocessError):
    comune = ""
segno_f844 = pathlib.Path(comune) / "delminio-skill-f844" if comune else None
if segno_f844 and not segno_f844.exists():
    prima = pacchetto.get("SKILL_CLAUDE_F811") or {}
    mie = {n: (pacchetto["SKILL_CLAUDE"].get(n, v) if prima.get(n) == v else v) for n, v in mie.items()}
    if mie:
        s["skillOverrides"] = mie
else:
    segno_f844 = None
nuove = {n: v for n, v in pacchetto["SKILL_CLAUDE"].items() if n not in mie and n not in gia}
if nuove:
    s["skillOverrides"] = {**mie, **nuove}
def regole(f):
    try:
        v = json.loads(pathlib.Path(f).read_text(encoding="utf-8")).get("permissions") or {}
    except (OSError, ValueError, AttributeError):
        return []
    return [r for k in ("allow", "ask", "deny") for r in (v.get(k) or []) if isinstance(r, str)] if isinstance(v, dict) else []
sue = regole(pathlib.Path(__import__("os").environ.get("CLAUDE_CONFIG_DIR") or pathlib.Path.home() / ".claude") / "settings.json") \
    + regole(".claude/settings.json") \
    + [r for k in ("allow", "deny") for r in (s.get("permissions", {}).get(k) or []) if isinstance(r, str)]
ask = s.setdefault("permissions", {}).setdefault("ask", [])
for tool in pacchetto.get("CHIEDI_CLAUDE") or ():
    if tool not in ask and not any(r == tool or r.startswith(tool + "(") for r in sue):
        ask.append(tool)
if not ask:
    s["permissions"].pop("ask")
p.write_text(json.dumps(s, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
if segno_f844:
    try:
        segno_f844.touch()
    except OSError:
        pass
IMPOSTA

if git ls-files --error-unmatch .codex/hooks.json >/dev/null 2>&1; then
  avvisa "$M_codex_sotto_git"
else
mkdir -p .codex
python3 - "$comando_client" "${DELMINIO_SENZA_PLUGIN:-}" <<'CODEX' || muori "$(_f "$M_json_non_valido" file .codex/hooks.json)"
import json, pathlib, runpy, sys
exec(__import__("os").environ["DELMINIO_GANCI_PY"])
comando, senza_plugin = sys.argv[1], sys.argv[2]
p = pathlib.Path(".codex/hooks.json")
testo = p.read_text(encoding="utf-8") if p.exists() else ""
s = json.loads(testo) if testo.strip() else {}
if senza_plugin:
    metti_ganci(s, comando, runpy.run_path(".claude/plugin.py")["GANCI_CODEX"])
else:
    togli_ganci(s)
if s or p.exists():
    p.write_text(json.dumps(s, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
CODEX
rmdir .codex 2>/dev/null || true
fi

qwen_senza_plugin=${DELMINIO_SENZA_PLUGIN:-}
if [ -z "$qwen_senza_plugin" ] && cli_presente qwen; then
  for w in "${DELMINIO_BIN:-$HOME/.local/bin}"/*; do
    [ -f "$w" ] && grep -q '^export DELMINIO_CLI_NOME=qwen' "$w" 2>/dev/null || continue
    grep -q 'DELMINIO_NASCITA=porta' "$w" && continue
    if ! ( eval "$(grep -E '^export (QWEN_HOME|PATH|DELMINIO_CLI)=' "$w")"
           [ -n "${QWEN_HOME:-}" ] && DELMINIO_QWEN="${DELMINIO_CLI:-qwen}" \
             python3 .claude/plugin.py qwen "$QWEN_HOME" >/dev/null 2>&1 ); then
      avvisa "$(_f "$M_qwen_ripiego" agente "$(basename "$w")")"
      qwen_senza_plugin=si
    fi
  done
fi
if git ls-files --error-unmatch .qwen/settings.json >/dev/null 2>&1; then
  avvisa "$M_qwen_sotto_git"
else
mkdir -p .qwen
python3 - "$comando_client" "$qwen_senza_plugin" <<'QWEN' || muori "$(_f "$M_json_non_valido" file .qwen/settings.json)"
import json, pathlib, runpy, sys
exec(__import__("os").environ["DELMINIO_GANCI_PY"])
comando, senza_plugin = sys.argv[1], sys.argv[2]
p = pathlib.Path(".qwen/settings.json")
testo = p.read_text(encoding="utf-8") if p.exists() else ""
s = json.loads(testo) if testo.strip() else {}
if senza_plugin:
    metti_ganci(s, comando, runpy.run_path(".claude/plugin.py")["GANCI_QWEN"], matcher_sempre=True)
else:
    togli_ganci(s)
if s or p.exists():
    p.write_text(json.dumps(s, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
QWEN
if [ -z "$qwen_senza_plugin" ]; then
  for parola in apertura chiusura opening closing start handoff; do
    f=".qwen/commands/$parola.md"
    [ -f "$f" ] && grep -q 'Delminio' "$f" && rm -f "$f"
  done
  rmdir .qwen/commands .qwen 2>/dev/null || true
else
mkdir -p .qwen/commands
for parola in apertura chiusura opening closing start handoff; do
  f=".qwen/commands/$parola.md"
  [ -f "$f" ] && ! grep -q 'Delminio' "$f" && continue
  case $parola in
    apertura|opening|start) descrizione=$M_qwen_comando_apertura ;;
    *) descrizione=$M_qwen_comando_chiusura ;;
  esac
  printf -- '---\ndescription: "%s"\n---\n%s\n' "${descrizione//\"/\'}" "$parola" > "$f"
done
fi
fi

grok_nel_progetto=""
if [ -f .claude/grok.py ] && { cli_presente grok || [ -d .grok/plugins/delminio ]; }; then
  grok_nel_progetto=0; python3 .claude/grok.py progetto "$radice" || grok_nel_progetto=$?
fi

mkdir -p .claude/rules
_f "$M_regola_repo" radice "$radice" > .claude/rules/delminio.md

scarica_client cantiere .claude/cantiere.py "$(_f "$M_senza_client_cantiere" indirizzo "$URL/static/kit/cantiere-client")"
ln -sfn cantiere.py .claude/backlog.py
scarica_client eseguibili .claude/eseguibili.py "$(_f "$M_senza_client_eseguibili" indirizzo "$URL/static/kit/eseguibili-client")"
bin_delminio="${DELMINIO_BIN:-$HOME/.local/bin}"
comando_delminio="$bin_delminio/delminio"
if [ -e "$comando_delminio" ] && ! grep -q '^# delminio-comando$' "$comando_delminio" 2>/dev/null; then
  avvisa "$(_f "$M_comando_occupato" file "$comando_delminio")"
else
  mkdir -p "$bin_delminio"
  {
    cat <<'COMANDO'
#!/usr/bin/env bash
# delminio-comando
# Scritto da aggancia.sh: i gesti di Delminio da qualunque cartella di un progetto collegato.
r=$(git rev-parse --show-toplevel 2>/dev/null) || r=""
if [ -z "$r" ] || [ ! -x "$r/.claude/delminio.sh" ]; then
  c=$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null) && r=$(dirname "$c")
fi
if [ -z "$r" ] || [ ! -x "$r/.claude/delminio.sh" ]; then
COMANDO
    printf '  echo %q >&2\n' "$M_comando_fuori"
    cat <<'COMANDO'
  exit 1
fi
# Tutto al client, anche il Backlog: i nomi dei comandi in ogni lingua li sa lui.
exec bash "$r/.claude/delminio.sh" "$@"
COMANDO
  } > "$comando_delminio.nuovo" && chmod 755 "$comando_delminio.nuovo" && mv -f "$comando_delminio.nuovo" "$comando_delminio"
fi
scarica_client cassaforte .claude/cassaforte.py "$(_f "$M_senza_client_cassaforte" indirizzo "$URL/static/kit/cassaforte-client")"
rm -f .claude/guardia.py

ganci_globali=""
if ! git config --local core.hooksPath >/dev/null 2>&1 && git config core.hooksPath >/dev/null 2>&1; then
  ganci_globali=$(git config core.hooksPath)
fi
ganci=$(git config --local core.hooksPath || git rev-parse --git-path hooks)
mkdir -p "$ganci"
client_li=$(python3 -c 'import shlex,sys; print(shlex.quote(sys.argv[1]))' "$radice/.claude/delminio.sh")
detto_senza=$(python3 -c 'import shlex,sys; print(shlex.quote(sys.argv[1]))' "$M_gancio_senza_client")
for g in commit-msg post-commit post-rewrite; do
  riga_gancio="[ ! -f $client_li ] || $comando_client $g \"\$@\""
  if [ -n "$ganci_globali" ]; then
    _f "$M_gancio_globale" dir "$ganci_globali" file "$ganci_globali/$g" riga "$riga_gancio"
    continue
  fi
  f="$ganci/$g"
  if [ -e "$f" ] && grep -q "generated by pre-commit" "$f"; then f="$f.legacy"; fi
  if [ -e "$f" ] && ! sed -n 2p "$f" | grep -qE '^# (Delminio|Mneme) \(aggancia\.sh\)'; then
    grep -q "delminio.sh" "$f" || _f "$M_gancio_tuo" file "$f" riga "$riga_gancio"
    continue
  fi
  { printf '#!/bin/sh\n# Delminio (aggancia.sh): la chiusura giudicata dal motore. Gli altri commit passano.\n'
    printf '[ -f %s ] && exec %s %s "$@"\n' "$client_li" "$comando_client" "$g"
    if [ "$g" = commit-msg ]; then printf 'echo %s >&2\n' "$detto_senza"; fi
    echo 'exit 0'; } > "$f"
  chmod +x "$f"
done

pubblico=$(printf '%s' "$repo" | python3 -c 'import json,sys
try: d = json.load(sys.stdin)
except Exception: sys.exit(0)
d = d.get("repo", d) if isinstance(d, dict) else {}
print("si" if d.get("pubblico") else "no" if "pubblico" in d else "")' 2>/dev/null || true)
segno="$(git rev-parse --path-format=absolute --git-common-dir)/delminio-pubblico"
case "$pubblico" in si) : > "$segno" ;; no) rm -f "$segno" ;; esac

escludi=$(git rev-parse --git-path info/exclude)
mkdir -p "$(dirname "$escludi")"
for f in $KIT_FILE .claude/delminio-prima/ .claude/delminio-personali/; do
  case "$f" in .codex/hooks.json|.qwen/settings.json) git ls-files --error-unmatch "$f" >/dev/null 2>&1 && continue ;; esac
  grep -qxF "$f" "$escludi" 2>/dev/null || echo "$f" >> "$escludi"
done

DELMINIO_PROVA=1 bash .claude/delminio.sh apertura < /dev/null > /dev/null \
  || muori "$M_apertura_muta"

spazio=$(python3 .claude/eseguibili.py spazio --da .claude/delminio.sh 2>/dev/null || printf '%s' "${URL%/}")
case "$spazio" in
  *"#"*) nome_spazio="${etichetta:-${spazio##*#}}"; dove=$(_f "$M_nello_spazio" spazio "$nome_spazio") ;;
  *) dove=""
     python3 -c 'import json,sys; d=json.loads(sys.stdin.read().strip().rsplit(chr(10),1)[0]); sys.exit(0 if len(d.get("spazi") or []) > 1 else 1)' <<<"$risposta" 2>/dev/null \
       && dove=$(_f "$M_nello_spazio" spazio principale) ;;
esac
nome_repo=$(basename "$radice")
_f "$M_collegato" repo "$nome_repo" url "$URL" dove "$dove" chi "$chi"
[ -n "$dove" ] && _f "$M_sempre_nello_spazio" dove "$dove"
if [ -n "$salvato" ]; then
  _f "$M_prima_al_sicuro" cartella "$salvato"
fi
if ha_terminale && [ -f .claude/plugin.py ] && [ "$(python3 .claude/plugin.py app-codex stato 2>/dev/null)" = manca ]; then
  risposta_app=""; read -rp "$M_app_codex_domanda" risposta_app </dev/tty || true
  case "$risposta_app" in
    s|S|si|sì|y|yes) bash .claude/delminio.sh app-codex || true ;;
    n|N|no) bash .claude/delminio.sh app-codex no || true ;;
  esac
fi
if [ -n "$installa" ]; then
  _f "$M_installo_cli" cli "$installa"
  primo=$(mktemp)
  bash .claude/delminio.sh eseguibili allinea --vuoi "$installa" --primo "$primo" || true
  lancia=$(cat "$primo" 2>/dev/null || true); rm -f "$primo"
  [ -n "$lancia" ] && [ -x "$lancia" ] || muori "$(_f "$M_installa_non_riuscita" cli "$installa")"
  nome_agente=$(basename "$lancia")
  apertura=$M_rito_apertura; [ "$installa" = codex ] && apertura=$M_rito_apertura_codex   # Codex: senza la barra
  case ":$PATH:" in *":$(dirname "$lancia"):"*) dopo=$nome_agente ;; *) dopo=$lancia ;; esac
  _f "$M_parto" nome "$nome_agente" apertura "$apertura" cartella "$radice" dopo "$dopo"
  case "$installa" in
    codex) echo "$M_parto_codex" ;;
    qwen) echo "$M_parto_qwen" ;;
  esac
  ha_terminale || exit 0
  if [ -t 0 ]; then exec "$lancia"; fi
  exec "$lancia" </dev/tty
fi
case ":$PATH:" in *":$bin_delminio:"*) ;; *) _f "$M_path_nuovo" cartella "$bin_delminio" comando "$comando_delminio" ;; esac
if python3 -c 'import json,os,sys
try: r = json.load(open(os.path.expanduser(os.environ.get("DELMINIO_ESEGUIBILI") or "~/.config/delminio/eseguibili.json")))
except Exception: r = {}
u = sys.argv[1].rstrip("/")
s = (r.get("spazi") or {}).get(u, {} if r.get("spazi") else r)
miei = [p for p, chi in (r.get("padroni") or {}).items() if u in chi] if r.get("spazi") else (r.get("eseguibili") or {})
sys.exit(0 if not s.get("rifiutato") and any(os.path.isfile(p) for p in miei) else 1)' "$spazio"; then
  bash .claude/delminio.sh eseguibili allinea || true
  echo "$M_apri_eseguibile"
else
  echo "$M_scrivi_eseguibile"
fi
if cli_presente codex; then
  echo "$M_con_codex"
fi
if [ -n "$senza_cli" ]; then
  echo "$M_senza_cli"
fi
if cli_presente qwen; then
  echo "$M_con_qwen"
fi
if [ -f .opencode/plugins/delminio.js ]; then
  echo "$M_con_opencode"
fi
case "$grok_nel_progetto" in 0) echo "$M_con_grok" ;; 4) echo "$M_con_grok_spento" ;; esac
if command -v claude >/dev/null; then
  echo "$M_solo_claude"
fi
