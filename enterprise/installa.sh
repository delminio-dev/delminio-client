#!/usr/bin/env bash
# © 2026 Delminio — tutti i diritti riservati. Software proprietario: l'uso con Delminio è regolato dal contratto con cui si usa il servizio; la lettura e la verifica da LICENCE.
set -euo pipefail
case "${1:-}" in remove) set -- via "${@:2}" ;; rollback) set -- indietro "${@:2}" ;; esac
[ -n "${DELMINIO_MEMORIA_REMOTO:-}" ] || DELMINIO_MEMORIA_REMOTO=${DELMINIO_MEMORY_REMOTE:-}
cd "$(dirname "$0")"

: '⟦frasi: installa⟧'
M_dentro_un_repo='questa cartella sta dentro il repo {repo}: Delminio si installa fuori da ogni repo (qui si creano un .env col segreto e memoria/). Spostala, per esempio in ~/delminio, e rilancia da lì.'
M_tolto_claude_md='rimosso il CLAUDE.md del kit di prima'
M_manca='manca {cosa}'
M_manca_compose='manca docker compose (il plugin v2: «docker compose», non «docker-compose»)'
M_docker_muto='docker non risponde a questo utente (gruppo docker, o sudo)'
M_passo_licenza='La licenza'
M_kit_incompleto='manca {file}: il kit d'"'"'installazione non è completo, riestrailo dall'"'"'immagine (INSTALLA.md § Prendere Delminio)'
M_leggi_licenza='Prima di installare, leggi {licenza} (cosa puoi fare con Delminio) e
   {informativa} (cosa parte verso di noi: il controllo della licenza, e le segnalazioni che mandate voi).'
M_li_accetti='Li hai letti e li accetti? [s/N]'
M_senza_licenza='senza l'"'"'accettazione della licenza non si installa (o passa DELMINIO_ACCETTO=si)'
M_clausole='{licenza}, in fondo («Approvazione specifica»), elenca le clausole che si
   approvano a parte: divieti, sola lettura, limiti di garanzia e di responsabilità,
   risoluzione, foro.'
M_approva_chi='Per approvarle scrivi nome e cognome e per chi (es. «Mario Rossi per Acme srl»):'
M_senza_approvazione='senza l'"'"'approvazione specifica delle clausole non si installa: serve nome e cognome di chi approva e per chi (DELMINIO_APPROVO="Mario Rossi per Acme srl")'
M_indietro_senza_env='qui non c'"'"'è un'"'"'installazione (manca .env): «indietro» si lancia dalla cartella di Delminio'
M_indietro_senza_versione='qui non c'"'"'è un'"'"'installazione da riportare indietro (nel .env manca DELMINIO_VERSIONE)'
M_copie_illeggibili='non riesco a leggere le copie nel volume {volume} con l'"'"'immagine {immagine}'
M_nessun_prima='nel volume {volume} non c'"'"'è una copia del DB fatta lasciando un'"'"'altra versione: non c'"'"'è un «prima» a cui tornare'
M_manca_immagine_prima='manca l'"'"'immagine {immagine} e il registro non la dà: accedi al registro (docker login, INSTALLA.md § Prendere Delminio) e rilancia'
M_passo_indietro='Indietro: {da} → {a}'
M_db_torna='il DB torna quello della copia {copia}; quello di adesso resta fra le copie'
M_db_non_tornato='il DB non è tornato indietro: Delminio è fermo, le copie sono in /data/copie del volume {volume}'
M_non_risponde_indietro='Delminio non risponde sulla porta {porta} dopo 40 secondi: docker logs {container}'
M_tornato='✅ Delminio è tornato a {prima}, col DB di prima dell'"'"'aggiornamento. Il kit d'"'"'installazione qui è ancora quello di {ora}: «bash installa.sh» riaggiorna.'
M_via_senza_env='qui non c'"'"'è un'"'"'installazione (manca .env): «via» si lancia dalla cartella di Delminio'
M_passo_via='Delminio se ne va da questa macchina'
M_via_spiega='Prima di questo, su ogni macchina dove lavora un agente: delminio stacca
   (dentro il repo collegato): ognuno riceve le sue memorie personali e il suo token si spegne.
   Restano vostri: memoria/ (il clone del repo delle memorie), il volume {volume}, e una
   copia del database che faccio adesso qui accanto. Si fermano il container e l'"'"'immagine.'
M_procedo='Procedo? [s/N]'
M_niente_di_fatto='Niente di fatto.'
M_copia_fallita='la copia del database non è riuscita: non ho fermato niente'
M_database_in='il database è in {percorso}'
M_spento_db_volume='Delminio non è acceso: il database resta nel volume {volume} (nessuna copia qui accanto)'
M_memoria_sporca='in memoria/ ci sono file non committati: git -C memoria status, e committali voi se servono'
M_tolta_immagine='eliminata l'"'"'immagine {immagine}'
M_immagine_resta='l'"'"'immagine {immagine} resta: docker image rm non è passato (docker image ls per vederla)'
M_immagine_in_uso='l'"'"'immagine {immagine} resta: la usa un altro container su questa macchina'
M_via_fatto='✅ Delminio è fermo ed eliminato da questa macchina. I vostri dati sono ancora qui:
   memoria/ e il repo delle memorie sul vostro git host, {copia}il volume {volume}.
   Cancellarli davvero, quando volete: docker volume rm {volume}, poi questa cartella.
   Tornare: «bash installa.sh» (con l'"'"'accesso al registro) riparte dal volume.'
M_passo_immagine='L'"'"'immagine'
M_env_creato='.env creato da .env.esempio'
M_kit_senza_versione='il kit d'"'"'installazione non dice la sua versione (manca VERSIONE): riestrailo dall'"'"'immagine (INSTALLA.md § Prendere Delminio)'
M_aggiornamento='aggiornamento: {da} → {a} (il database si copia da sé prima di cambiare schema)'
M_manca_immagine='manca l'"'"'immagine {immagine} e il registro non la dà: accedi al registro (docker login, INSTALLA.md § Prendere Delminio) e rilancia'
M_immagine_ce='{immagine} c'"'"'è'
M_passo_env='Il .env'
M_segreto='segreto generato (DELMINIO_JWT_SECRET): non cambiarlo, o gli agenti vanno ricollegati'
M_https_per='HTTPS per l'"'"'app sul telefono, per: {nomi}'
M_porta_https_occupata='la porta HTTPS {occupata} è occupata: uso la {libera}'
M_altrui_container='il container «{container}» (installato da {dove})'
M_altrui_progetto='il container «{container}» (stesso progetto compose «{progetto}», installato da {dove})'
M_senza_padrone='{cosa} «{nome}» c'"'"'è già e non dice di chi è: se non è di questa installazione, cambia il nome nel .env'
M_il_volume='il volume'
M_la_rete='la rete'
M_altrui_tipo='{cosa} «{nome}» (del progetto compose «{progetto}»)'
M_altrui_porta='la porta {porta} (la usa il container «{container}»)'
M_altra_installazione='Su questa macchina c'"'"'è un'"'"'altra installazione, e questa userebbe le sue cose:'
M_altra_spiega='L'"'"'altra non si tocca. Se è la tua e vuoi aggiornarla: LEGGIMI.md § Aggiornare, dalla sua cartella.
   Se questa è un'"'"'installazione separata: nel .env di qui cambia DELMINIO_CONTAINER, DELMINIO_VOLUME,
   DELMINIO_RETE, DELMINIO_PORTA e COMPOSE_PROJECT_NAME (per esempio delminio-2, delminio-2-dati, delminio-2,
   8003, delminio-2) e rilancia.'
M_volume_root='il volume {volume} c'"'"'è già: Delminio resta come l'"'"'hai avviato (root), i .md si creano di root'
M_rootless='docker rootless: Delminio gira come lo 0 del container, che qui sei tu ({utente}): le memorie si creano col tuo utente'
M_gira_come='Delminio girerà come {utente} (uid {uid}): le memorie si creano col tuo utente'
M_da_root='stai installando da root: Delminio girerà da root nel container. Meglio un utente tuo nel gruppo docker (o docker rootless): rilancia da lì su una cartella nuova'
M_riepilogo='versione {versione} · container {container} · porta {porta}'
M_passo_cartelle='Le cartelle'
M_non_scrivibile='{cartella} esiste ma non è scrivibile da {utente}: forse l'"'"'ha creata Docker come root'
M_creata='creata {cartella}'
M_memoria_non_vuota='{cartella} non è vuota e non è un repo git: spostala, o clonaci dentro il repo delle memorie'
M_repo_tuo='Le memorie stanno in un repo tuo: crealo vuoto sul tuo GitHub, Forgejo o Gitea.'
M_indirizzo_clone='L'"'"'indirizzo per clonarlo (ssh o https):'
M_serve_repo='serve il repo delle memorie: passa DELMINIO_MEMORIA_REMOTO=<indirizzo di un repo tuo, vuoto>'
M_clone_fallito='non riesco a clonare {remoto}: controlla l'"'"'indirizzo e le credenziali di git su questa macchina'
M_clone_di='{cartella} è il clone di {remoto}'
M_chmod_fallito='non riesco a chiudere {cartella} agli altri utenti della macchina'
M_senza_remoto='{cartella} è un repo senza remoto: git -C {cartella} remote add origin <il tuo repo delle memorie>'
M_gitignore_token='Il token della macchina: una credenziale, non una memoria.'
M_commit_cartella='Delminio: la cartella delle memorie'
M_chi_sei='git non sa chi sei: git config --global user.name "Nome" && git config --global user.email tu@esempio.it'
M_push_negato='non puoi pushare su {remoto}: serve un repo tuo e le credenziali di git'
M_push_ok='memorie: {remoto}, il push funziona'
M_alias_ssh='memorie: {alias} è un alias del tuo ~/.ssh/config; Delminio, che pusha dal suo container, usa l'"'"'host vero {host}'
M_progetto_vuoto='{cartella} è vuota: clonaci il tuo repo (sola lettura per Delminio) quando vuoi'
M_passo_embedder='L'"'"'embedder'
M_embedder_scarico='scarico bge-m3 da Hugging Face ({mb} MB, una volta sola): il modello che trasforma i testi in vettori, qui su questa macchina'
M_embedder_scarico_fallito='il modello non si scarica da {url}. Su un server senza internet scaricalo da un'"'"'altra macchina e mettilo in {file} (impronta sha256 {impronta}), poi rilancia'
M_embedder_impronta='{file} non è il modello atteso (l'"'"'impronta sha256 non è {impronta}): eliminalo e rilancia, si riscarica'
M_embedder_non_parte='l'"'"'embedder del kit non parte: accendo Delminio lo stesso, e la ricerca va per parole finché non c'"'"'è. Le memorie ci sono tutte. Se il motivo qui sopra è l'"'"'immagine che non si scarica, il tuo server deve raggiungere {immagine}, o un tuo registro che la rispecchia, scritto in DELMINIO_EMBEDDER_IMMAGINE nel .env; se è la memoria, servono circa 1,6 GB liberi (docker logs {contenitore}). Sistemato, rilancia installa.sh. Per farne a meno rimuovi «embedder» da COMPOSE_PROFILES nel .env'
M_embedder_tolto='rimuovo il container dell'"'"'embedder del kit, che nel .env non è più acceso'
M_compose_vecchio='docker compose è alla versione {ha}, e il kit vuole almeno la {serve}: aggiornalo e rilancia'
M_embedder_ce='bge-m3 c'"'"'è ({file}, impronta controllata): Delminio lo usa da sé, e il testo delle memorie non esce da questa macchina'
M_embedder_suo='l'"'"'embedder del kit è spento: Delminio usa {url}'
M_embedder_nessuno='nel .env non c'"'"'è un embedder: se non l'"'"'hai scelto in Impostazioni, la ricerca va per parole. Per bge-m3 su questa macchina scrivi nel .env COMPOSE_PROFILES=embedder e DELMINIO_EMBEDDER_URL=http://embedder:8080/v1, poi rilancia (INSTALLA.md § Aggiornare)'
M_passo_avvio=Avvio
M_non_risponde='Delminio non risponde sulla porta {porta} dopo 40 secondi (sopra, il suo log)'
M_non_scrive='Delminio risponde ma non scrive in {cartella} (qui sopra il suo log): di solito è l'"'"'utente del container (DELMINIO_UID nel .env) che non può scrivere nella cartella'
M_cosa_semina='la semina del primo avvio'
M_cosa_regole='le regole di Delminio della versione {versione}'
M_commit_cosa='Delminio: {cosa}'
M_cosa_pushate='memorie: {cosa}, committate e pushate'
M_cosa_non_entrate='{cosa} non sono entrate nel repo delle memorie: committale tu (git -C {cartella} status)'
M_su='✅ Delminio è su {indirizzo}'
M_su_riserva='Se da un altro computer quell'"'"'indirizzo non si apre, usate {indirizzo}'
M_app_telefono='l'"'"'app sul telefono si accende da Impostazioni → Il progetto → Installazione → «L'"'"'app sul telefono»'
M_codice='Il primo accesso crea l'"'"'amministratore e vuole questo codice:  {codice}'
M_codice_perso='(sparisce dopo; se lo perdi: docker exec {container} cat /data/codice_installazione)'
M_si_ricollegano='I progetti collegati si ricollegano da soli alla prima apertura: non c'"'"'è altro da fare.'
M_poi_dalla_app='Poi, dall'"'"'app:
  1. Impostazioni → Piano e pagamenti: incolla la licenza che ti abbiamo dato.
  2. Impostazioni → Il progetto → Memorie → L'"'"'embedder: premi Prova (c'"'"'è già bge-m3 del kit, o scegli il tuo).
  3. Agenti → «Collega un altro computer»: ti dà il comando da lanciare
     dentro il clone del tuo repo, su questa macchina.'
: '⟦fine frasi⟧'
LINGUA=""
_l=${DELMINIO_LINGUA:-${DELMINIO_LANGUAGE:-${LC_ALL:-${LC_MESSAGES:-${LANG:-}}}}}; _l=${_l%%[.@]*}; _l=${_l/_/-}
for _c in "$_l" "${_l%%-*}"; do
  if [ -n "$_c" ] && [ -f "frasi.$_c.sh" ]; then . "./frasi.$_c.sh"; LINGUA=$_c; break; fi
done
_f() {
  local t=$1 k v fuori
  shift
  while [ $# -ge 2 ]; do
    k="{$1}"; v=$2; fuori=""
    while [ "${t#*"$k"}" != "$t" ]; do fuori=$fuori${t%%"$k"*}$v; t=${t#*"$k"}; done
    t=$fuori$t; shift 2
  done
  printf '%s\n' "$t"
}

passo() { printf '\n▸ %s\n' "$*"; }
muori() { printf '❌ %s\n' "$*" >&2; exit 1; }
ha_tty() { { : </dev/tty; } 2>/dev/null; }

if dentro=$(git rev-parse --show-toplevel 2>/dev/null); then
  muori "$(_f "$M_dentro_un_repo" repo "$dentro")"
fi

if [ -f CLAUDE.md ] && [ "$(head -1 CLAUDE.md)" = "# Delminio — la cartella dell'installazione" ]; then
  rm CLAUDE.md && echo "   $M_tolto_claude_md"
fi

command -v docker >/dev/null || muori "$(_f "$M_manca" cosa docker)"
docker compose version >/dev/null 2>&1 || muori "$M_manca_compose"
versione_compose=$(docker compose version --short 2>/dev/null | sed 's/^v//')
if [[ $versione_compose =~ ^([0-9]+)\.([0-9]+) ]] && (( BASH_REMATCH[1] < 2 || (BASH_REMATCH[1] == 2 && BASH_REMATCH[2] < 20) )); then
  muori "$(_f "$M_compose_vecchio" ha "$versione_compose" serve 2.20)"
fi
docker info >/dev/null 2>&1 || muori "$M_docker_muto"

if [ "${1:-}" != indietro ] && [ "${1:-}" != via ] && ! grep -q '^DELMINIO_LICENZA_ACCETTATA=.' .env 2>/dev/null; then
  passo "$M_passo_licenza"
  for f in LICENZA.md INFORMATIVA.md; do [ -f "$f" ] || muori "$(_f "$M_kit_incompleto" file "$f")"; done
  lic=LICENZA.md; inf=INFORMATIVA.md
  if [ -n "$LINGUA" ]; then
    [ -f "LICENZA.$LINGUA.md" ] && lic=LICENZA.$LINGUA.md
    [ -f "INFORMATIVA.$LINGUA.md" ] && inf=INFORMATIVA.$LINGUA.md
  fi
  echo "   $(_f "$M_leggi_licenza" licenza "$lic" informativa "$inf")"
  risposta="${DELMINIO_ACCETTO:-${DELMINIO_ACCEPT:-}}"
  if [ -z "$risposta" ] && ha_tty; then
    read -rp "   $M_li_accetti " risposta </dev/tty || true
  fi
  case "$risposta" in
    s|S|si|sì|SI|y|yes) accettata="$(date -u +%Y-%m-%dT%H:%M:%SZ) v$(grep -m1 -o 'Versione [0-9.]*' LICENZA.md | cut -d' ' -f2)${LINGUA:+ $LINGUA}" ;;
    *) muori "$M_senza_licenza" ;;
  esac
  echo "   $(_f "$M_clausole" licenza "$lic")"
  approva="${DELMINIO_APPROVO:-${DELMINIO_APPROVE:-}}"
  if [ -z "$approva" ] && ha_tty; then
    read -rp "   $M_approva_chi " approva </dev/tty || true
  fi
  case "${approva,,}" in
    ""|s|si|sì|y|yes|no|n) muori "$M_senza_approvazione" ;;
  esac
  approvata="$(date -u +%Y-%m-%dT%H:%M:%SZ) $(printf '%s' "$approva" | tr -d '\n="' | cut -c1-120)"
fi

_contenitore() { local n; n=$(leggi_env DELMINIO_CONTAINER); printf '%s' "${n:-delminio}"; }
senza_embedder=""
accendi() {
  local immagine
  if [ -z "$senza_embedder" ]; then
    docker compose up -d && return 0
    case ",$(leggi_env COMPOSE_PROFILES)," in *,embedder,*) ;; *) return 1 ;; esac
  fi
  immagine=$(leggi_env DELMINIO_EMBEDDER_IMMAGINE)
  COMPOSE_PROFILES="" docker compose up -d || return 1
  echo "   ⚠️ $(_f "$M_embedder_non_parte" immagine "${immagine:-ghcr.io/ggml-org/llama.cpp}" contenitore "$(_contenitore)-embedder")" >&2
}
leggi_env() { grep -m1 "^$1=" .env | cut -d= -f2- || true; }
scrivi_env() {
  if grep -q "^$1=" .env; then
    python3 - "$1" "$2" <<'EOF' 2>/dev/null || sed -i "s|^$1=.*|$1=$2|" .env
import sys, pathlib
k, v = sys.argv[1], sys.argv[2]
p = pathlib.Path(".env")
p.write_text("".join(f"{k}={v}\n" if r.startswith(k + "=") else r
                     for r in p.read_text().splitlines(keepends=True)))
EOF
  else
    printf '%s=%s\n' "$1" "$2" >> .env
  fi
}

if [ "${1:-}" = indietro ]; then
  [ -f .env ] || muori "$M_indietro_senza_env"
  ora=$(leggi_env DELMINIO_VERSIONE)
  [ -n "$ora" ] || muori "$M_indietro_senza_versione"
  img=$(leggi_env DELMINIO_IMMAGINE); img=${img:-registry.delminio.com/delminio}
  volume=$(leggi_env DELMINIO_VOLUME); volume=${volume:-delminio-dati}
  utente="$(leggi_env DELMINIO_UID):$(leggi_env DELMINIO_GID)"; [ "$utente" = ":" ] && utente=0:0
  dati() { docker run --rm --user "$utente" --entrypoint python -v "$volume:/data" "$img:$ora" -c "$@"; }
  copia=$(dati 'import glob, os, sys
c = [p for p in sorted(glob.glob("/data/copie/delminio-*-da-*.db") + glob.glob("/data/copie/delminio-*-da-*.db.gz"))
     if not p.endswith(("-da-%s.db" % sys.argv[1], "-da-%s.db.gz" % sys.argv[1]))]
print(os.path.basename(c[-1]) if c else "")' "$ora") \
    || muori "$(_f "$M_copie_illeggibili" volume "$volume" immagine "$img:$ora")"
  [ -n "$copia" ] || muori "$(_f "$M_nessun_prima" volume "$volume")"
  prima=${copia##*-da-}; prima=${prima%.gz}; prima=${prima%.db}
  if ! docker image inspect "$img:$prima" >/dev/null 2>&1; then
    altra=$(docker images --format '{{.Repository}}:{{.Tag}}' | grep -m1 -E "(^|/)delminio:$prima\$" || true)
    if [ -n "$altra" ]; then docker tag "$altra" "$img:$prima"
    else docker pull -q "$img:$prima" >/dev/null 2>&1 \
      || muori "$(_f "$M_manca_immagine_prima" immagine "$img:$prima")"; fi
  fi
  passo "$(_f "$M_passo_indietro" da "$ora" a "$prima")"
  echo "   $(_f "$M_db_torna" copia "$copia")"
  docker compose down
  dati 'import datetime, gzip, os, shutil, sqlite3, sys
ora, copia, prima = sys.argv[1:4]
db = "/data/delminio.db"
def copia_db(da, a):
    s, d = sqlite3.connect(da), sqlite3.connect(a)
    with d:
        s.backup(d)
    s.close(); d.close()
if os.path.exists(db):
    copia_db(db, "/data/copie/delminio-%s-da-%s.db" % (datetime.datetime.now().strftime("%Y%m%d-%H%M%S"), ora))
for f in (db + "-wal", db + "-shm"):
    if os.path.exists(f):
        os.remove(f)
if copia.endswith(".gz"):
    with gzip.open("/data/copie/" + copia, "rb") as da, open(db + ".indietro", "wb") as a:
        shutil.copyfileobj(da, a, 1 << 20)
    os.replace(db + ".indietro", db)
else:
    copia_db("/data/copie/" + copia, db)
open("/data/versione_ultimo_avvio", "w").write(prima)' "$ora" "$copia" "$prima" \
    || muori "$(_f "$M_db_non_tornato" volume "$volume")"
  scrivi_env DELMINIO_VERSIONE "$prima"
  accendi
  porta=$(leggi_env DELMINIO_PORTA); porta=${porta:-8002}
  for _ in $(seq 1 40); do
    [ "$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:$porta/api/auth/check")" != 000 ] && break
    sleep 1
  done
  [ "$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:$porta/api/auth/check")" != 000 ] \
    || muori "$(_f "$M_non_risponde_indietro" porta "$porta" container "$(leggi_env DELMINIO_CONTAINER)")"
  echo "$(_f "$M_tornato" prima "$prima" ora "$ora")"
  exit 0
fi

if [ "${1:-}" = via ]; then
  [ -f .env ] || muori "$M_via_senza_env"
  ora=$(leggi_env DELMINIO_VERSIONE)
  img=$(leggi_env DELMINIO_IMMAGINE); img=${img:-registry.delminio.com/delminio}
  volume=$(leggi_env DELMINIO_VOLUME); volume=${volume:-delminio-dati}
  contenitore=$(leggi_env DELMINIO_CONTAINER); contenitore=${contenitore:-delminio}
  passo "$M_passo_via"
  echo "   $(_f "$M_via_spiega" volume "$volume")"
  risposta="${DELMINIO_VIA:-}"
  if [ -z "$risposta" ] && ha_tty; then
    read -rp "   $M_procedo " risposta </dev/tty || true
  fi
  case "$risposta" in s|S|si|sì|y|yes) ;; *) echo "$M_niente_di_fatto"; exit 0 ;; esac
  copia="delminio-finale-$(date +%Y%m%d-%H%M%S).db"
  if docker ps --format '{{.Names}}' | grep -qxF "$contenitore"; then
    docker exec "$contenitore" python -c 'import sqlite3, sys
s, d = sqlite3.connect("/data/delminio.db"), sqlite3.connect("/data/" + sys.argv[1])
with d:
    s.backup(d)' "$copia" && docker cp "$contenitore:/data/$copia" "./$copia" \
      && docker exec "$contenitore" rm -f "/data/$copia" \
      || muori "$M_copia_fallita"
    chmod 600 "./$copia"
    echo "   $(_f "$M_database_in" percorso "$(pwd)/$copia")"
  else
    copia=""
    echo "   ⚠️ $(_f "$M_spento_db_volume" volume "$volume")"
  fi
  if [ -d memoria/.git ] && [ -n "$(git -C memoria status --porcelain 2>/dev/null)" ]; then
    echo "   ⚠️ $M_memoria_sporca"
  fi
  docker compose down
  if [ -n "$ora" ]; then
    altri=$(docker ps -a -q --filter "ancestor=$img:$ora")
    if [ -z "$altri" ]; then
      if docker image rm "$img:$ora" >/dev/null 2>&1; then echo "   $(_f "$M_tolta_immagine" immagine "$img:$ora")"
      else echo "   ⚠️ $(_f "$M_immagine_resta" immagine "$img:$ora")"; fi
    else
      echo "   $(_f "$M_immagine_in_uso" immagine "$img:$ora")"
    fi
  fi
  echo "$(_f "$M_via_fatto" copia "${copia:+$copia, }" volume "$volume")"
  exit 0
fi

passo "$M_passo_immagine"
[ -f .env ] || { cp .env.esempio .env; echo "   $M_env_creato"; }
v=$(leggi_env DELMINIO_VERSIONE)
v_kit=$(cat VERSIONE 2>/dev/null || true)
[ -n "$v_kit" ] || muori "$M_kit_senza_versione"
if [ "$v" != "$v_kit" ]; then
  [ -n "$v" ] && aggiornato=si && echo "   $(_f "$M_aggiornamento" da "$v" a "$v_kit")"
  v=$v_kit; scrivi_env DELMINIO_VERSIONE "$v"
fi
img=$(leggi_env DELMINIO_IMMAGINE); img=${img:-registry.delminio.com/delminio}
docker image inspect "$img:$v" >/dev/null 2>&1 || docker pull -q "$img:$v" >/dev/null 2>&1 \
  || muori "$(_f "$M_manca_immagine" immagine "$img:$v")"
echo "   $(_f "$M_immagine_ce" immagine "$img:$v")"

passo "$M_passo_env"
if [ -z "$(leggi_env DELMINIO_JWT_SECRET)" ]; then
  segreto=$(openssl rand -hex 32 2>/dev/null || head -c 32 /dev/urandom | od -An -tx1 | tr -d ' \n')
  scrivi_env DELMINIO_JWT_SECRET "$segreto"
  echo "   $M_segreto"
fi
if [ -z "$(leggi_env DELMINIO_HTTPS_NOMI)" ]; then
  if [ "$(uname)" = Darwin ]; then
    ips=$(ifconfig 2>/dev/null | awk '/inet /{print $2}')
  else
    ips=$(ip -4 -o addr show scope global 2>/dev/null | awk '$2 !~ /^(docker|br-|veth|virbr|lxc)/ {sub(/\/.*/, "", $4); print $4}')
  fi
  nomi=$(printf '%s\n' $ips | grep -E '^(10\.|192\.168\.|172\.(1[6-9]|2[0-9]|3[01])\.)' | paste -sd, - || true)
  nome=$(hostname -s 2>/dev/null || hostname 2>/dev/null || true)
  nome=$(printf '%s' "$nome" | tr 'A-Z' 'a-z')
  if printf '%s' "$nome" | grep -qE '^[a-z0-9][a-z0-9-]*$' && [ "$nome" != localhost ]; then
    nomi="${nomi:+$nomi,}$nome,$nome.local"
  fi
  if [ -n "$nomi" ]; then
    scrivi_env DELMINIO_HTTPS_NOMI "$nomi"
    echo "   $(_f "$M_https_per" nomi "$nomi")"
  fi
fi
ph=$(leggi_env DELMINIO_HTTPS_PORTA); ph=${ph:-8402}
mio_c=$(leggi_env DELMINIO_CONTAINER); mio_c=${mio_c:-delminio}
occupata() {
  docker port "$mio_c" 2>/dev/null | grep -q ":$1\$" && return 1
  docker ps --format '{{.Ports}}' | grep -qE ":$1->" && return 0
  if command -v ss >/dev/null; then ss -Hltn "sport = :$1" 2>/dev/null | grep -q . && return 0
  elif command -v lsof >/dev/null; then lsof -iTCP:"$1" -sTCP:LISTEN >/dev/null 2>&1 && return 0; fi
  return 1
}
p0=$ph
while occupata "$ph"; do ph=$((ph + 1)); [ "$ph" -gt $((p0 + 50)) ] && break; done
if [ "$ph" != "$(leggi_env DELMINIO_HTTPS_PORTA)" ]; then
  scrivi_env DELMINIO_HTTPS_PORTA "$ph"
  [ "$ph" != "$p0" ] && echo "   $(_f "$M_porta_https_occupata" occupata "$p0" libera "$ph")"
fi
c=$(leggi_env DELMINIO_CONTAINER); c=${c:-delminio}
dove=$(docker inspect "$c" --format '{{index .Config.Labels "com.docker.compose.project.working_dir"}}' 2>/dev/null || true)
mio=$(leggi_env COMPOSE_PROJECT_NAME)
if [ -z "$mio" ]; then
  progetto_nuovo=si; mio=$c
  if [ -n "$dove" ] && [ "$(readlink -f "$dove")" = "$(pwd -P)" ]; then
    mio=$(docker inspect "$c" --format '{{index .Config.Labels "com.docker.compose.project"}}')
  fi
fi
altrui=""
[ -n "$dove" ] && [ "$(readlink -f "$dove")" != "$(pwd -P)" ] && altrui="$altrui\n   · $(_f "$M_altrui_container" container "$c" dove "$dove")"
while read -r nome wd; do
  [ -n "$wd" ] && [ "$(readlink -f "$wd")" != "$(pwd -P)" ] \
    && altrui="$altrui\n   · $(_f "$M_altrui_progetto" container "$nome" progetto "$mio" dove "$wd")"
done < <([ -n "$mio" ] && docker ps -a --filter "label=com.docker.compose.project=$mio" \
           --format '{{.Names}} {{.Label "com.docker.compose.project.working_dir"}}' 2>/dev/null)
for tipo in volume network; do
  case $tipo in volume) n=$(leggi_env DELMINIO_VOLUME); n=${n:-delminio-dati} ;; network) n=$(leggi_env DELMINIO_RETE); n=${n:-delminio} ;; esac
  docker $tipo inspect "$n" >/dev/null 2>&1 || continue
  suo=$(docker $tipo inspect "$n" --format '{{index .Labels "com.docker.compose.project"}}' 2>/dev/null || true)
  if [ $tipo = volume ]; then cosa_t=$M_il_volume; else cosa_t=$M_la_rete; fi
  if [ -z "$suo" ]; then
    echo "   ⚠️ $(_f "$M_senza_padrone" cosa "$cosa_t" nome "$n")"
  elif [ -n "$mio" ] && [ "$suo" != "$mio" ]; then
    altrui="$altrui\n   · $(_f "$M_altrui_tipo" cosa "$cosa_t" nome "$n" progetto "$suo")"
  fi
done
p=$(leggi_env DELMINIO_PORTA); p=${p:-8002}
occupa=$(docker ps --format '{{.Names}} {{.Ports}}' | grep -E ":$p->" | awk '{print $1}' | grep -vx "$c" | head -1 || true)
[ -n "$occupa" ] && altrui="$altrui\n   · $(_f "$M_altrui_porta" porta "$p" container "$occupa")"
if [ -n "$altrui" ]; then
  printf '❌ %s%b\n' "$M_altra_installazione" "$altrui" >&2
  echo "   $M_altra_spiega" >&2
  exit 1
fi
[ -n "${progetto_nuovo:-}" ] && scrivi_env COMPOSE_PROJECT_NAME "$mio"

if [ -z "$(leggi_env DELMINIO_UID)" ]; then
  volume=$(leggi_env DELMINIO_VOLUME); volume=${volume:-delminio-dati}
  if docker volume inspect "$volume" >/dev/null 2>&1; then
    echo "   ⚠️ $(_f "$M_volume_root" volume "$volume")"
  elif docker info --format '{{.SecurityOptions}}' 2>/dev/null | grep -q 'name=rootless'; then
    scrivi_env DELMINIO_UID 0; scrivi_env DELMINIO_GID 0
    echo "   $(_f "$M_rootless" utente "$(id -un)")"
  else
    scrivi_env DELMINIO_UID "$(id -u)"; scrivi_env DELMINIO_GID "$(id -g)"
    echo "   $(_f "$M_gira_come" utente "$(id -un)" uid "$(id -u)")"
    if [ "$(id -u)" = 0 ]; then
      echo "   ⚠️ $M_da_root"
    fi
  fi
fi
[ -n "${accettata:-}" ] && scrivi_env DELMINIO_LICENZA_ACCETTATA "$accettata"
[ -n "${approvata:-}" ] && scrivi_env DELMINIO_CLAUSOLE_APPROVATE "\"$approvata\""
chmod 600 .env
echo "   $(_f "$M_riepilogo" versione "$v" container "$(leggi_env DELMINIO_CONTAINER)" porta "$(leggi_env DELMINIO_PORTA)")"

passo "$M_passo_cartelle"
memoria=$(leggi_env DELMINIO_MEMORIA); memoria=${memoria:-./memoria}
progetto=$(leggi_env DELMINIO_PROGETTO); progetto=${progetto:-./progetto}
radici=$(leggi_env DELMINIO_RADICI); radici=${radici:-./radici}
command -v git >/dev/null || muori "$(_f "$M_manca" cosa git)"
for d in "$memoria" "$progetto" "$radici"; do
  if [ -d "$d" ]; then
    [ -w "$d" ] || muori "$(_f "$M_non_scrivibile" cartella "$d" utente "$(id -un)")"
  else
    mkdir -p "$d" && echo "   $(_f "$M_creata" cartella "$d")"
  fi
done
if [ ! -d "$memoria/.git" ]; then
  [ -z "$(ls -A "$memoria" 2>/dev/null)" ] || muori "$(_f "$M_memoria_non_vuota" cartella "$memoria")"
  remoto="${DELMINIO_MEMORIA_REMOTO:-}"
  if [ -z "$remoto" ] && ha_tty; then
    echo "   $M_repo_tuo"
    read -rp "   $M_indirizzo_clone " remoto </dev/tty || true
  fi
  [ -n "$remoto" ] || muori "$M_serve_repo"
  GIT_TERMINAL_PROMPT=0 git clone -q "$remoto" "$memoria" 2>/dev/null \
    || muori "$(_f "$M_clone_fallito" remoto "$remoto")"
  echo "   $(_f "$M_clone_di" cartella "$memoria" remoto "$remoto")"
fi
chmod 700 "$memoria" || muori "$(_f "$M_chmod_fallito" cartella "$memoria")"
git -C "$memoria" remote get-url origin >/dev/null 2>&1 \
  || muori "$(_f "$M_senza_remoto" cartella "$memoria")"
grep -qx '.hook_token' "$memoria/.gitignore" 2>/dev/null || {
  printf '# %s\n.hook_token\n' "$M_gitignore_token" >> "$memoria/.gitignore"
}
if ! git -C "$memoria" rev-parse -q --verify HEAD >/dev/null; then
  git -C "$memoria" add .gitignore && git -C "$memoria" commit -q -m "$M_commit_cartella" \
    || muori "$M_chi_sei"
  GIT_TERMINAL_PROMPT=0 git -C "$memoria" push -q -u origin HEAD 2>/dev/null \
    || muori "$(_f "$M_push_negato" remoto "$(git -C "$memoria" remote get-url origin)")"
else
  GIT_TERMINAL_PROMPT=0 git -C "$memoria" push --dry-run -q origin HEAD >/dev/null 2>&1 \
    || muori "$(_f "$M_push_negato" remoto "$(git -C "$memoria" remote get-url origin)")"
fi
echo "   $(_f "$M_push_ok" remoto "$(git -C "$memoria" remote get-url origin)")"
alias_ssh=""
url_mem=$(git -C "$memoria" remote get-url origin)
if [[ $url_mem =~ ^ssh://([^/@]+@)?([^/:]+)(:[0-9]+)?/ ]] || { [[ $url_mem != *://* ]] && [[ $url_mem =~ ^([^/@:]+@)?([^/:.]+): ]]; }; then
  nome_ssh=${BASH_REMATCH[2]}
  case "$nome_ssh" in *.*|localhost) ;; *)
    vero=$(ssh -G "$nome_ssh" 2>/dev/null | awk '$1=="hostname"{h=$2} $1=="port"{p=$2} $1=="user"{u=$2} END{print h" "p" "u}')
    read -r host_vero porta_vera utente_vero <<<"$vero"
    if [ -n "$host_vero" ] && [ "$host_vero" != "$nome_ssh" ]; then
      [ -n "${BASH_REMATCH[1]}" ] && utente_vero=""
      alias_ssh="$nome_ssh=${utente_vero:+$utente_vero@}$host_vero"; [ "$porta_vera" = 22 ] || alias_ssh="$alias_ssh:$porta_vera"
      echo "   $(_f "$M_alias_ssh" alias "$nome_ssh" host "$host_vero:$porta_vera")"
    fi ;;
  esac
fi
scrivi_env DELMINIO_MEMORIA_SSH_ALIAS "$alias_ssh"
scrivi_env DELMINIO_MEMORIA_SUL_DISCO "$(cd "$memoria" && pwd)"
[ -z "$(ls -A "$progetto" 2>/dev/null)" ] && \
  echo "   $(_f "$M_progetto_vuoto" cartella "$progetto")"

EMBEDDER_URL_MODELLO=https://huggingface.co/gpustack/bge-m3-GGUF/resolve/main/bge-m3-FP16.gguf
EMBEDDER_IMPRONTA=daec91ffb5dd0c27411bd71f29932917c49cf529a641d0168496c3a501e3062c
EMBEDDER_MB=1104
passo "$M_passo_embedder"
case ",$(leggi_env COMPOSE_PROFILES)," in
  *,embedder,*)
    modello=$(leggi_env DELMINIO_EMBEDDER_FILE); modello=${modello:-./embedder/bge-m3-FP16.gguf}
    command -v sha256sum >/dev/null || muori "$(_f "$M_manca" cosa sha256sum)"
    if [ ! -f "$modello" ]; then
      echo "   $(_f "$M_embedder_scarico" mb "$EMBEDDER_MB")"
      mkdir -p "$(dirname "$modello")"
      if curl -fL --retry 3 -o "$modello.parziale" "$EMBEDDER_URL_MODELLO"; then mv "$modello.parziale" "$modello"
      else
        rm -f "$modello.parziale"; senza_embedder=si
        echo "   ⚠️ $(_f "$M_embedder_scarico_fallito" url "$EMBEDDER_URL_MODELLO" file "$modello" impronta "$EMBEDDER_IMPRONTA")" >&2
      fi
    fi
    if [ -z "$senza_embedder" ] && [ "$(sha256sum "$modello" | cut -d' ' -f1)" != "$EMBEDDER_IMPRONTA" ]; then
      senza_embedder=si
      echo "   ⚠️ $(_f "$M_embedder_impronta" file "$modello" impronta "$EMBEDDER_IMPRONTA")" >&2
    fi
    [ -n "$senza_embedder" ] || echo "   $(_f "$M_embedder_ce" file "$modello")" ;;
  *)
    if docker inspect "$(_contenitore)-embedder" >/dev/null 2>&1; then
      echo "   $M_embedder_tolto"
      docker rm -f "$(_contenitore)-embedder" >/dev/null 2>&1 || true
    fi
    url_emb=$(leggi_env DELMINIO_EMBEDDER_URL)
    if [ -n "$url_emb" ]; then echo "   $(_f "$M_embedder_suo" url "$url_emb")"
    else echo "   $M_embedder_nessuno"; fi ;;
esac

passo "$M_passo_avvio"
accendi
contenitore=$(leggi_env DELMINIO_CONTAINER); contenitore=${contenitore:-delminio}
porta=$(leggi_env DELMINIO_PORTA); porta=${porta:-8002}
risponde() { [ "$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:$porta/api/auth/check")" != 000 ]; }
for _ in $(seq 1 40); do
  risponde && break
  sleep 1
done
risponde || {
  docker logs "$contenitore" 2>&1 | tail -15
  muori "$(_f "$M_non_risponde" porta "$porta")"
}

for _ in $(seq 1 20); do [ -f "$memoria/MEMORY.md" ] && break; sleep 1; done
if [ ! -f "$memoria/MEMORY.md" ]; then
  docker logs "$contenitore" 2>&1 | grep -m3 -iE 'denied|error' >&2 || true
  muori "$(_f "$M_non_scrive" cartella "$memoria")"
fi
sleep 2
if [ -n "$(git -C "$memoria" status --porcelain)" ]; then
  if [ "$(git -C "$memoria" log -1 --format=%s 2>/dev/null)" = "$M_commit_cartella" ]; then
    cosa=$M_cosa_semina
  else
    cosa=$(_f "$M_cosa_regole" versione "$v")
  fi
  git -C "$memoria" add -A && git -C "$memoria" commit -q -m "$(_f "$M_commit_cosa" cosa "$cosa")" \
    && GIT_TERMINAL_PROMPT=0 git -C "$memoria" push -q origin HEAD 2>/dev/null \
    && echo "   $(_f "$M_cosa_pushate" cosa "$cosa")" \
    || echo "   ⚠️ $(_f "$M_cosa_non_entrate" cosa "$cosa" cartella "$memoria")"
fi

ascolta=$(leggi_env DELMINIO_ASCOLTA)
case "${ascolta:-0.0.0.0}" in
  0.0.0.0) ip=$(ip -4 route get 1.1.1.1 2>/dev/null | sed -n 's/.* src \([0-9.]*\).*/\1/p' | head -1)
           [ -n "$ip" ] || ip=$(hostname -I 2>/dev/null | awk '{print $1}') ;;
  127.*)   ip=localhost ;;
  *)       ip=$ascolta ;;
esac
codice=$(docker exec "$contenitore" cat /data/codice_installazione 2>/dev/null || true)
nome_macchina=""
if [ "${ascolta:-0.0.0.0}" = 0.0.0.0 ] && [ -n "${ip:-}" ]; then
  nome_macchina=$(hostname -s 2>/dev/null || hostname 2>/dev/null || true)
  nome_macchina=$(printf '%s' "$nome_macchina" | tr 'A-Z' 'a-z')
  printf '%s' "$nome_macchina" | grep -qE '^[a-z0-9][a-z0-9-]*$' && [ "$nome_macchina" != localhost ] || nome_macchina=""
fi
echo
if [ -n "$nome_macchina" ]; then
  echo "$(_f "$M_su" indirizzo "http://$nome_macchina:$porta")"
  echo "   $(_f "$M_su_riserva" indirizzo "http://$ip:$porta")"
else
  echo "$(_f "$M_su" indirizzo "http://${ip:-localhost}:$porta")"
fi
nh=$(leggi_env DELMINIO_HTTPS_NOMI)
if [ -n "$nh" ] && [ "$nh" != no ]; then
  echo "   $M_app_telefono"
fi
if [ -n "$codice" ]; then
  echo
  echo "   $(_f "$M_codice" codice "$codice")"
  echo "   $(_f "$M_codice_perso" container "$contenitore")"
fi
if [ "${aggiornato:-}" = si ]; then
  echo
  echo "$M_si_ricollegano"
  exit 0
fi
printf '\n%s\n' "$M_poi_dalla_app"
