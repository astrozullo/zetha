#!/bin/bash
# prepara.sh 1.1.0 (18/12/2026 sera: LO STORE LIBERO, due modi; 1.0.0 del 18/12/2026) - SD ZETHA CHE SI PREPARA DA SOLA,
# PASSO 2 DI 2 (lavoro F, strada 3). Sulla Pi sta in /usr/local/sbin/zetha-sd-prepara; lo lancia il servizio
# zetha-sd-prepara.service, messo dal passo 1 (primo-avvio.sh), a ogni accensione finche' la console non e' pronta (poi c'e'
# /opt/zetha-nativa/aggiorna/sd-pronta e non parte piu').
# E' sd-nuova-installa.sh 1.3 (12/12/2026) rifatto per i PEZZI PRONTI (lavoro C) e senza nessuno al PC:
#   - niente da compilare: avviatore, carosello e motore arrivano gia' compilati dal repo che la console legge, e ognuno si
#     usa solo se la sua impronta e' quella scritta accanto (pronto.txt);
#   - aspetta la rete e l'orologio, installa i pacchetti di sistema che servono (Debian trixie, anche aggiorna/pacchetti.txt
#     del repo) e il programma di rete per il Wi-Fi del carosello (NetworkManager, solo per il Wi-Fi: passo 2b, dalla
#     1.1.0; e' pi4-rete.sh della strada a mano), poi scarica il repo;
#   - installa avviatore, carosello, motore della generazione 2, audio HDMI, servizio della console, aggiornatore (2.3.0 o
#     quello del ramo) coi suoi servizi; dal primo controllo l'aggiornatore chiude la chiave della console per QUESTA Pi
#     (lucchetto, motore dal 2.49.0) e porta i giochi da solo (ogni 15 minuti);
#   - alla fine fa partire la console (carosello sulla TV) e scrive sd-pronta.
# 1.1.0, I DUE MODI (li decide il passo 1 e li scrive in /root/zetha-sd/console.txt; Andrea, 18/12/2026 15:21: "TUTTE LE
# ZETHA possono invece scaricare liberamente i giochi dallo store"; documenti/STORE-LIBERO-18-12.md):
#   CONSOLE DELLO STORE (STORE=si; quella di tutti). Legge in https il repo PUBBLICO dello store (DEPOSITO, qui sotto):
#     niente chiavi di GitHub, niente iscrizione, niente da aspettare da nessuno. La chiave delle scatole e' quella dello
#     store (/root/zetha-sd/store.der, dal kit: uguale per tutte le ZETHA e NON segreta), il numero e' 9000: si controlla che
#     sia proprio la chiave che il repo dello store conosce (se no il kit e' vecchio). I giochi di partenza sono quelli della
#     riga "base" della tabella dello store e arrivano dal primo controllo; gli altri giochi dello store si scaricano dal
#     negozio del carosello, senza chiedere a nessuno. NON SCRIVE NIENTE A NESSUNO: gli esiti sono spenti (AGG_URL_ESITI
#     vuoto, anche nei servizi dell'aggiornatore con un file accanto: <servizio>.d/10-store.conf).
#   CONSOLE REGISTRATA (quella di Andrea, o una a cui Andrea da' giochi fuori dallo store): com'era la 1.0.0. Legge il repo
#     delle console (zetha_console, privato) con la sua chiave di GitHub; se GitHub non riconosce ancora le chiavi lo scrive
#     sullo schermo e riprova ogni minuto; fa sulla console la chiave delle scatole (RSA 3072: la privata resta qui) e mette
#     la parte pubblica negli esiti (zetha_esiti, console/<NOME>/iscrizione.pub e iscrizione.txt): e' la RICHIESTA DI
#     ISCRIZIONE, i giochi arrivano quando Andrea da' la parola e una chat lancia riempi-console.sh aggiungi <NUMERO>.
# Sullo schermo (prima che parta il carosello) scrive a che punto e'. Com'e' andata: /root/zetha-sd/registro.txt e, nella
# parte della SD che Windows vede, zetha/esito-prepara.txt. Rilanciato riprende da dove serve.
# Al banco: ZSD_RADICE (radice finta), ZSD_FAT, ZSD_URL_CONSOLE (il repo da leggere, nei due modi), ZSD_URL_ESITI,
# ZSD_SENZA_SERVIZI=1 (non tocca systemd), ZSD_APT (comando al posto di apt-get), ZSD_TTY (file al posto di /dev/tty1),
# ZSD_ATTESA (secondi tra due tentativi), ZSD_AGG_AMBIENTE (variabili in piu' per l'aggiornatore).
VERSIONE=1.1.0
DEPOSITO=https://github.com/astrozullo/zetha.git           # 1.1.0: il repo pubblico dello store (lo stesso di aggiorna/riempi-console.sh)
export HOME=/root LC_ALL=C GIT_TERMINAL_PROMPT=0     # git non chiede mai nome e password (repo https non ancora leggibile = errore, si riprova)
R=${ZSD_RADICE:-}
FAT=${ZSD_FAT:-/boot/firmware}
TTY=${ZSD_TTY:-/dev/tty1}
APT=${ZSD_APT:-apt-get}
ATTESA=${ZSD_ATTESA:-60}
D=$R/root/zetha-sd
BASE=$R/opt/zetha-nativa; A=$BASE/aggiorna; REPO=$A/repo; SCAT=$A/scatole
PACCHETTI="ca-certificates git openssh-client openssl libegl1 libgles2 libgbm1 libdrm2 libgl1-mesa-dri libasound2t64 alsa-utils"
UNITA="zetha-aggiorna.service zetha-aggiorna.timer zetha-aggiorna-richiesta.path zetha-aggiorna-richiesta.service"
REG=$D/registro.txt
mkdir -p "$D"
export GIT_TERMINAL_PROMPT=0 GIT_SSH_COMMAND="ssh -o BatchMode=yes -o ConnectTimeout=20 -o ServerAliveInterval=10 -o ServerAliveCountMax=3"
exec 8> "$D/.lucchetto"; flock -n 8 || { echo "un'altra preparazione e' gia' in corso"; exit 0; }
voce() { sed -n "s/^$1=//p" "$D/console.txt" 2>/dev/null | head -1 | tr -cd 'a-z0-9-'; }   # 1.1.0: console.txt si legge, non si esegue
NUMERO=$(voce NUMERO); NOME=$(voce NOME); STORE=$(voce STORE)
case "$NUMERO" in [0-9][0-9][0-9][0-9]) ;; *) echo "ERRORE: manca $D/console.txt (lo scrive primo-avvio.sh)"; exit 1;; esac
if [ "$STORE" = si ]; then URL=${ZSD_URL_CONSOLE:-$DEPOSITO}; URL_ESITI=""; CHI="ZETHA"
else STORE=""; URL=${ZSD_URL_CONSOLE:-git@github-zetha-console:astrozullo/zetha_console.git}; URL_ESITI=${ZSD_URL_ESITI:-git@github-zetha-esiti:astrozullo/zetha_esiti.git}; CHI="ZETHA $NUMERO"; fi

ora() { date '+%d/%m %H:%M:%S'; }
schermo() { { printf '\033[2J\033[H\n\n   %s - LA CONSOLE SI PREPARA DA SOLA\n\n' "$CHI"; printf '   %s\n' "$@"; printf '\n   Non spegnere. Serve il cavo di rete.\n'; } >> "$TTY" 2>/dev/null; }
dice() { echo "$(ora) $*" | tee -a "$REG"; [ -d "$FAT/zetha" ] && cp "$REG" "$FAT/zetha/esito-prepara.txt" 2>/dev/null; }
muori() { dice "ERRORE: $*"; schermo "Qualcosa non va:" "$*" "" "Riprovo fra un minuto."; sync; exit 1; }
imp() { sha256sum "$1" 2>/dev/null | cut -c1-64; }
campo() { sed -n "s/^$1=//p" "$2" 2>/dev/null | head -1 | tr -cd '0-9a-f.'; }
sc() { [ -n "$ZSD_SENZA_SERVIZI" ] && { echo "(banco) systemctl $*" >> "$D/servizi-banco.txt"; return 0; }; systemctl "$@"; }
dice "== prepara.sh $VERSIONE, $( [ -n "$STORE" ] && echo "console dello store" || echo "console registrata $NUMERO ($NOME)" ), repo $URL"

# ---- 1. rete e orologio ----
N=0
until getent hosts github.com > /dev/null 2>&1; do
  N=$((N + 1)); [ $N = 1 ] && dice "aspetto la rete"
  schermo "1/6  Aspetto la rete (cavo di rete collegato?)" "     tentativo $N"; sleep 10
done
dice "rete: c'e'"
if [ -z "$R" ] && command -v timedatectl > /dev/null; then
  for i in $(seq 1 24); do [ "$(timedatectl show -p NTPSynchronized --value 2>/dev/null)" = yes ] && break; schermo "1/6  Rimetto l'orologio"; sleep 5; done
  dice "orologio: $(date '+%d/%m/%Y %H:%M') (sincronizzato: $(timedatectl show -p NTPSynchronized --value 2>/dev/null))"
fi

# ---- 2. pacchetti di sistema (Debian) ----
manca() { for p in $PACCHETTI; do dpkg-query -W -f='${Status}' "$p" 2>/dev/null | grep -q 'ok installed' || echo "$p"; done; }
M=$( [ -n "$R" ] && [ -z "$ZSD_CHROOT" ] && echo "" || manca )
if [ -n "$M" ]; then
  schermo "2/6  Installo i programmi di sistema (qualche minuto)"
  dice "pacchetti da installare: $(echo $M)"
  export DEBIAN_FRONTEND=noninteractive
  $APT update > "$D/apt.txt" 2>&1 || { tail -n 5 "$D/apt.txt" >> "$REG"; muori "apt-get update non e' andato"; }
  APT_LETTO=si
  $APT install -y --no-install-recommends $M >> "$D/apt.txt" 2>&1 || { tail -n 5 "$D/apt.txt" >> "$REG"; muori "apt-get install non e' andato"; }
  dice "pacchetti installati"
else dice "pacchetti di sistema: ci sono gia'"; fi

# ---- 2b. il programma di rete per il Wi-Fi del carosello (1.1.0) ----
# Il carosello sceglie la rete Wi-Fi con nmcli, cioe' NetworkManager (launcher/wifi.h); l'Armbian minimale non ce l'ha: usa
# systemd-networkd con netplan (MISURATO sulla Pi 4 il 22/11/2026, documenti/WIFI-CAROSELLO-21-11.md punto 8). E' il passo 4
# della strada a mano (prove/pi4/pi4-rete.sh 1.1), rifatto uguale: PRIMA la regola per cui NetworkManager governa SOLO il
# Wi-Fi (il cavo resta a systemd-networkd, cosi' la rete non cade mentre la console si prepara), POI i pacchetti. Non si
# installa se in /etc/NetworkManager c'e' gia' un'altra regola sulle schede, o se nmcli c'e' gia' (sistema diverso dal
# minimale: non si tocca). Non scrive nomi di reti ne' password: la rete si sceglie dal carosello (Impostazioni > Wi-Fi).
# SE NON RIESCE NON FERMA LA PREPARAZIONE: la console va col cavo, la schermata del Wi-Fi dice che manca il programma di
# rete e il registro lo scrive. Al banco gira solo con un apt finto (ZSD_APT) o dentro un sistema vero (ZSD_CHROOT).
PACCHETTI_RETE="network-manager wpasupplicant wireless-regdb"
RETE_CONF=$R/etc/NetworkManager/conf.d/90-zetha-solo-wifi.conf
ha_nmcli() { if [ -n "$R" ]; then [ -x "$R/usr/bin/nmcli" ]; else command -v nmcli > /dev/null 2>&1; fi; }
if [ -n "$R" ] && [ -z "$ZSD_CHROOT" ] && [ -z "$ZSD_APT" ]; then :
elif ha_nmcli; then dice "programma di rete per il Wi-Fi (NetworkManager): c'e' gia', non tocco niente"
else
  ALTRE=$(for f in $(find "$R/etc/NetworkManager" -name '*.conf' -not -path '*system-connections*' 2>/dev/null); do [ "$f" = "$RETE_CONF" ] && continue
    awk '/^[ \t]*\[/{s=$0} /^[ \t]*(unmanaged-devices|match-device)[ \t]*=/{x=1} s ~ /^[ \t]*\[device/ && /^[ \t]*managed[ \t]*=/{x=1} END{exit !x}' "$f" && echo "$f"; done)
  if [ -n "$ALTRE" ]; then dice "Wi-Fi NON preparato: in /etc/NetworkManager ci sono gia' regole sulle schede ($(echo $ALTRE)); la console va col cavo"
  else
    schermo "2/6  Installo il programma per il Wi-Fi"
    MR=$( [ -n "$R" ] && [ -z "$ZSD_CHROOT" ] && echo "$PACCHETTI_RETE" || { PACCHETTI=$PACCHETTI_RETE; manca; } )
    mkdir -p "${RETE_CONF%/*}"
    { echo "# Console ZETHA: NetworkManager governa solo il Wi-Fi (il carosello lo comanda con nmcli)."
      echo "# Il cavo resta a systemd-networkd (netplan di Armbian), come prima. Scritto da prepara.sh $VERSIONE il $(date +%d/%m/%Y)."
      echo "[main]"; echo "no-auto-default=*"
      [ -L "$R/etc/resolv.conf" ] || echo "rc-manager=unmanaged"
      echo "[keyfile]"; echo "unmanaged-devices=*,except:type:wifi"
      echo "[device-zetha-cavo]"; echo "match-device=type:ethernet"; echo "managed=0"; } > "$RETE_CONF.tmp" && mv -f "$RETE_CONF.tmp" "$RETE_CONF"
    if [ ! -s "$RETE_CONF" ]; then dice "Wi-Fi NON preparato: la regola per NetworkManager non si scrive; la console va col cavo"
    else
      dice "programma di rete per il Wi-Fi: regola scritta (NetworkManager governa solo il Wi-Fi), installo: $(echo $MR)"
      export DEBIAN_FRONTEND=noninteractive
      [ -n "$APT_LETTO" ] || $APT update >> "$D/apt.txt" 2>&1
      if [ -n "$MR" ] && { $APT install -y --no-install-recommends $MR >> "$D/apt.txt" 2>&1 || { sleep 5; $APT install -y --no-install-recommends $MR >> "$D/apt.txt" 2>&1; }; }; then
        if [ -z "$R" ]; then
          sleep 3
          dice "NetworkManager installato: $(systemctl is-enabled NetworkManager 2>/dev/null) / $(systemctl is-active NetworkManager 2>/dev/null); schede: $(nmcli -t -f DEVICE,TYPE,STATE device status 2>/dev/null | tr '\n' ' ')"
          # la rete col cavo deve essere rimasta com'era: se i nomi non si risolvono piu' NetworkManager si ferma (la console va col cavo)
          N=0; until getent hosts github.com > /dev/null 2>&1; do N=$((N + 1)); [ $N -ge 6 ] && break; sleep 5; done
          if [ $N -ge 6 ]; then systemctl disable --now NetworkManager >> "$REG" 2>&1
            dice "ATTENZIONE: dopo NetworkManager la rete non rispondeva piu': l'ho fermato (Wi-Fi NON preparato, la console va col cavo)"; fi
        else dice "NetworkManager installato"; fi
      else tail -n 5 "$D/apt.txt" >> "$REG"; dice "Wi-Fi NON preparato: il programma di rete non si installa (la regola resta, non fa danni); la console va col cavo"; fi
    fi
  fi
fi

# ---- 3. GitHub: il repo da leggere (dello store, pubblico; oppure delle console, con le chiavi) ----
if [ ! -d "$REPO/.git" ]; then
  N=0
  until timeout 120 git ls-remote "$URL" refs/heads/console > "$D/ls-remote.txt" 2>&1 && grep -q refs/heads/console "$D/ls-remote.txt"; do
    N=$((N + 1)); [ $N = 1 ] && dice "GitHub non mi fa ancora leggere il repo $( [ -n "$STORE" ] && echo "dello store" || echo "delle console" ): $(tail -n 1 "$D/ls-remote.txt" | cut -c1-200)"
    if [ -n "$STORE" ]; then schermo "3/6  Non riesco ancora a leggere i giochi da internet" "     (il cavo di rete e' collegato? internet funziona?)" "     tentativo $N, riprovo ogni minuto"
    else schermo "3/6  Aspetto il permesso su GitHub" "     Andrea deve aggiungere le due chiavi di questa console" "     (file DA-INCOLLARE-SU-GITHUB.txt sul PC)" "     tentativo $N, riprovo ogni minuto"; fi
    sleep "$ATTESA"
  done
  schermo "3/6  Scarico la console da internet (qualche minuto)"
  mkdir -p "$A"; rm -rf "$REPO.tmp"; T0=$(date +%s)
  timeout 3600 git -c advice.detachedHead=false clone --quiet --depth 1 --branch console "$URL" "$REPO.tmp" > "$D/scarica.txt" 2>&1 || { tail -n 3 "$D/scarica.txt" >> "$REG"; rm -rf "$REPO.tmp"; muori "non riesco a scaricare la console da internet"; }
  mv "$REPO.tmp" "$REPO"
  dice "repo scaricato in $(( $(date +%s) - T0 )) s: commit $(git -C "$REPO" rev-parse --short HEAD), $(du -sm "$REPO" | cut -f1) MB"
fi
[ -f "$REPO/pronto.txt" ] || muori "il repo scaricato non e' fatto di pezzi pronti (manca pronto.txt): questa SD non sa compilare"
for f in sistema/zetha-avvia sistema/zetha-pilota sistema/joystick.conf sistema/pronto.txt launcher/launcher launcher/pronto.txt motore-g2/gm motore-g2/pronto.txt aggiorna/zetha-aggiorna.sh aggiorna/zetha-guardia.sh; do
  [ -s "$REPO/$f" ] || muori "nel repo scaricato manca $f"; done
for u in $UNITA; do [ -s "$REPO/aggiorna/$u" ] || muori "nel repo scaricato manca aggiorna/$u"; done
EXTRA=$(sed 's/#.*//' "$REPO/aggiorna/pacchetti.txt" 2>/dev/null | tr -s ' \n' ' ' | tr -cd 'a-z0-9.+ -')
if [ -n "$EXTRA" ] && { [ -z "$R" ] || [ -n "$ZSD_CHROOT" ]; }; then
  M=$(PACCHETTI=$EXTRA; manca)
  if [ -n "$M" ]; then schermo "3/6  Installo i programmi chiesti dal repo"; dice "pacchetti chiesti dal repo (aggiorna/pacchetti.txt): $(echo $M)"
    DEBIAN_FRONTEND=noninteractive $APT install -y --no-install-recommends $M >> "$D/apt.txt" 2>&1 || { tail -n 5 "$D/apt.txt" >> "$REG"; muori "apt-get install dei pacchetti del repo non e' andato"; }; fi
fi

# ---- 4. la chiave delle scatole: quella dello store, oppure una nata qui con la richiesta di iscrizione ----
pubder() { openssl pkey -pubin -in "$1" -outform DER 2>/dev/null | openssl dgst -sha256 -r | cut -c1-64; }   # impronta di una chiave pubblica
if [ -n "$STORE" ]; then
  schermo "4/6  Preparo la console"
  mkdir -p "$SCAT"; chmod 700 "$SCAT"
  echo "$NOME" > "$A/nome-console"
  [ -f "$REPO/scatole/console/$NUMERO.pub" ] || muori "il repo scaricato non e' quello dello store (non conosce la console dello store)"
  if [ ! -e "$SCAT/console.key" ]; then
    [ -s "$D/store.der" ] || muori "manca la chiave dello store ($D/store.der, la mette il passo 1 dal kit)"
    openssl pkey -inform DER -in "$D/store.der" -out "$SCAT/console.key.tmp" 2> /dev/null && chmod 600 "$SCAT/console.key.tmp" \
      && openssl pkey -in "$SCAT/console.key.tmp" -pubout -out "$SCAT/console.pub" 2> /dev/null \
      || { rm -f "$SCAT/console.key.tmp" "$SCAT/console.pub"; muori "la chiave dello store del kit non si legge (kit rovinato: va riscaricato e la SD rifatta)"; }
    # deve essere proprio la chiave che il repo dello store conosce: se no nessun gioco si aprirebbe
    [ "$(pubder "$SCAT/console.pub")" = "$(pubder "$REPO/scatole/console/$NUMERO.pub")" ] \
      || { rm -f "$SCAT/console.key.tmp" "$SCAT/console.pub"; muori "il kit con cui e' fatta questa SD e' vecchio (la chiave dello store e' cambiata): va riscaricato e la SD rifatta"; }
    mv "$SCAT/console.key.tmp" "$SCAT/console.key" && echo "$NUMERO" > "$SCAT/numero" || muori "chiave dello store non messa"
    sync; dice "chiave dello store messa (uguale per tutte le ZETHA; dal primo controllo l'aggiornatore la chiude per questa Pi)"
  elif [ "$(cat "$SCAT/numero" 2>/dev/null)" != "$NUMERO" ]; then muori "qui c'e' gia' la chiave di un'altra console ($(cat "$SCAT/numero" 2>/dev/null))"
  else dice "chiave dello store: c'era gia'"; fi
  IPUB=$(pubder "$SCAT/console.pub" | cut -c1-16)
  dice "console dello store: nessuna iscrizione, nessuna richiesta (impronta della chiave dello store $IPUB)"
else
  schermo "4/6  Preparo la chiave di questa console"
  mkdir -p "$SCAT"; chmod 700 "$SCAT"
  echo "$NOME" > "$A/nome-console"
  if [ ! -e "$SCAT/console.key" ]; then
    openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:3072 -out "$SCAT/console.key.tmp" 2> /dev/null && chmod 600 "$SCAT/console.key.tmp" \
      && openssl pkey -in "$SCAT/console.key.tmp" -pubout -out "$SCAT/console.pub" 2> /dev/null && mv "$SCAT/console.key.tmp" "$SCAT/console.key" \
      && echo "$NUMERO" > "$SCAT/numero" || muori "chiave delle scatole non fatta"
    sync; dice "chiave delle scatole fatta (resta solo qui; dal primo controllo l'aggiornatore la chiude per questa Pi)"
  elif [ "$(cat "$SCAT/numero" 2>/dev/null)" != "$NUMERO" ]; then muori "qui c'e' gia' la chiave di un'altra console ($(cat "$SCAT/numero" 2>/dev/null))"
  else dice "chiave delle scatole: c'era gia'"; fi
  [ -s "$SCAT/console.pub" ] || openssl pkey -in "$SCAT/console.key" -pubout -out "$SCAT/console.pub" 2> /dev/null || [ -s "$SCAT/console.pub" ] || muori "parte pubblica della chiave non letta (chiave gia' chiusa?)"
  IPUB=$(openssl pkey -pubin -in "$SCAT/console.pub" -outform DER 2>/dev/null | openssl dgst -sha256 -r | cut -c1-16)
  ISCRITTA=no
  [ -f "$REPO/scatole/console/$NUMERO.pub" ] && cmp -s <(openssl pkey -pubin -in "$REPO/scatole/console/$NUMERO.pub" -outform DER 2>/dev/null) <(openssl pkey -pubin -in "$SCAT/console.pub" -outform DER 2>/dev/null) && ISCRITTA=si
  if [ "$ISCRITTA" = no ] && [ -f "$REPO/scatole/console/$NUMERO.pub" ]; then
    dice "ATTENZIONE: nel repo delle console il numero $NUMERO c'e' gia' con un'altra chiave: questa SD chiede l'iscrizione lo stesso (Andrea decide: aggiungi o cambia)"; fi
  if [ "$ISCRITTA" = no ] && [ ! -f "$D/iscrizione-mandata" ]; then
    schermo "4/6  Mando la richiesta di iscrizione ad Andrea"
    ES=$D/esiti; rm -rf "$ES"
    timeout 300 git clone -q --depth 1 "$URL_ESITI" "$ES" > "$D/esiti.txt" 2>&1 || { tail -n 3 "$D/esiti.txt" >> "$REG"; muori "non riesco a scaricare il repo degli esiti (la chiave per zetha_esiti e' su GitHub con la scrittura?)"; }
    C=$ES/console/$NOME; mkdir -p "$C"
    cp "$SCAT/console.pub" "$C/iscrizione.pub"
    { echo "CONSOLE $NOME (numero $NUMERO) - CHIEDE L'ISCRIZIONE - $(date '+%d/%m/%Y %H:%M')"; echo
      echo "E' una SD nuova che si e' preparata da sola (sd-zetha/zetha/prepara.sh $VERSIONE). La chiave delle scatole e' nata"
      echo "su questa console e resta qui; qui accanto c'e' solo la parte pubblica: iscrizione.pub (impronta $IPUB)."
      echo "Finche' Andrea non la iscrive la console si accende col carosello vuoto."; echo
      echo "Per iscriverla col bundle, con la parola di Andrea:"
      echo "  sh aggiorna/riempi-console.sh aggiungi $NUMERO <iscrizione.pub> \"<parola di Andrea>\""
      echo "(se il numero $NUMERO c'e' gia' nella tabella con un'altra chiave: riempi-console.sh cambia $NUMERO ...)"; } > "$C/iscrizione.txt"
    git -C "$ES" add -A
    git -C "$ES" -c user.name="console $NOME" -c user.email="console-$NOME@zetha.invalid" commit -q -m "$NOME: chiede l'iscrizione (SD che si prepara da sola)" > /dev/null 2>&1
    timeout 180 git -C "$ES" push -q origin HEAD:refs/heads/main >> "$D/esiti.txt" 2>&1 \
      || { timeout 180 git -C "$ES" fetch -q --depth 20 origin main >> "$D/esiti.txt" 2>&1 && git -C "$ES" rebase -q FETCH_HEAD > /dev/null 2>&1 && timeout 180 git -C "$ES" push -q origin HEAD:refs/heads/main >> "$D/esiti.txt" 2>&1; } \
      || { tail -n 3 "$D/esiti.txt" >> "$REG"; muori "non riesco a scrivere negli esiti"; }
    rm -rf "$ES"; date '+%F %T' > "$D/iscrizione-mandata"
    dice "RICHIESTA DI ISCRIZIONE mandata: zetha_esiti, console/$NOME/iscrizione.pub (impronta $IPUB)"
  elif [ "$ISCRITTA" = si ]; then dice "la console $NUMERO e' gia' iscritta con questa chiave"
  else dice "richiesta di iscrizione gia' mandata il $(cat "$D/iscrizione-mandata")"; fi

fi

# ---- 5. i pezzi pronti: avviatore, carosello, motore ----
schermo "5/6  Installo la console"
mkdir -p "$BASE/sistema" "$BASE/launcher" "$BASE/giochi" "$BASE/registri" "$BASE/salvataggi/launcher" "$BASE/motore-g2"
metti() { # metti <da> <a> <impronta voluta>
  [ "$(imp "$REPO/$1")" = "$3" ] || muori "impronta sbagliata per $1 (nel repo $(imp "$REPO/$1" | cut -c1-16), voluta $(echo "$3" | cut -c1-16))"
  cp "$REPO/$1" "$2.nuovo" && chmod 755 "$2.nuovo" && mv -f "$2.nuovo" "$2" || muori "$1 non copiato"; }
metti sistema/zetha-avvia "$BASE/sistema/zetha-avvia" "$(campo avvia "$REPO/sistema/pronto.txt")"
metti sistema/zetha-pilota "$BASE/sistema/zetha-pilota" "$(campo pilota "$REPO/sistema/pronto.txt")"
cp "$REPO/sistema/joystick.conf" "$BASE/sistema/joystick.conf"
printf 'livello=zetha\npermessi=si\n' > "$BASE/sistema/macchina"
metti launcher/launcher "$BASE/launcher/launcher" "$(campo sha256 "$REPO/launcher/pronto.txt")"
rm -rf "$BASE/launcher/dati" && cp -r "$REPO/launcher/dati" "$BASE/launcher/dati" || muori "dati del carosello non copiati"
metti motore-g2/gm "$BASE/motore-g2/gm" "$(campo sha256 "$REPO/motore-g2/pronto.txt")"
dice "pezzi pronti installati, impronte giuste: avviatore, pilota, carosello $(campo versione "$REPO/launcher/pronto.txt"), motore $(campo versione "$REPO/motore-g2/pronto.txt")"
if [ -z "$R" ]; then "$BASE/motore-g2/gm" --versione > "$D/gm-versione.txt" 2>&1; dice "il motore si apre: $(head -n 1 "$D/gm-versione.txt" | cut -c1-120)"; fi

# ---- audio HDMI (com'e' sd-nuova-installa.sh 1.3) ----
mkdir -p "$R/usr/local/sbin" "$R/etc/systemd/system"
cat > "$R/usr/local/sbin/zetha-audio-hdmi" <<'FINE'
#!/bin/sh
# zetha-audio-hdmi 1.1 (21/11/2026) - console ZETHA sul Raspberry: l'uscita audio "default" e' la presa HDMI con la TV.
N=0
for c in /sys/class/drm/card*-HDMI-A-*; do
  [ "$(cat "$c/status" 2>/dev/null)" = connected ] && { N=$(( ${c##*-} - 1 )); break; }
done
C=vc4hdmi$N
T=$(mktemp)
cat > "$T" <<EOF
# Scritto da /usr/local/sbin/zetha-audio-hdmi (console ZETHA): uscita audio = presa HDMI con la TV. Non modificare a mano.
pcm.!default {
    type plug
    slave.pcm "sysdefault:CARD=$C"
}
ctl.!default {
    type hw
    card $C
}
EOF
if cmp -s "$T" /etc/asound.conf; then rm -f "$T"; echo "zetha-audio-hdmi: uscita $C (gia' cosi')"
else mv "$T" /etc/asound.conf; chmod 644 /etc/asound.conf; echo "zetha-audio-hdmi: uscita $C (scritto /etc/asound.conf)"; fi
FINE
chmod 755 "$R/usr/local/sbin/zetha-audio-hdmi"
cat > "$R/etc/systemd/system/zetha-audio.service" <<'FINE'
[Unit]
Description=ZETHA: uscita audio sulla presa HDMI con la TV
After=sound.target
Before=zetha-nativa.service

[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=/usr/local/sbin/zetha-audio-hdmi

[Install]
WantedBy=multi-user.target
FINE
cat > "$R/etc/systemd/system/zetha-nativa.service" <<'FINE'
[Unit]
Description=ZETHA nativa: avviatore (carosello e giochi)
After=systemd-user-sessions.service sound.target
StartLimitIntervalSec=120
StartLimitBurst=4

[Service]
Environment=ZETHA_RADICE=/opt/zetha-nativa
ExecStartPre=-/bin/sh /opt/zetha-nativa/aggiorna/zetha-aggiorna.sh legame
ExecStart=/opt/zetha-nativa/sistema/zetha-avvia
Restart=on-failure
RestartSec=3

[Install]
WantedBy=multi-user.target
FINE

# ---- 6. l'aggiornatore ----
schermo "6/6  Accendo l'aggiornatore"
cp "$REPO/aggiorna/zetha-aggiorna.sh" "$REPO/aggiorna/zetha-guardia.sh" "$A/" || muori "aggiornatore non copiato"
echo "${URL}" > "$A/indirizzo-codice"
AV=$(sed -n 's/^VERSIONE_AGG=//p' "$A/zetha-aggiorna.sh" | head -1)
if [ ! -f "$A/visti.txt" ]; then
  # 1.1.0: la console dello store non scrive negli esiti (AGG_URL_ESITI vuoto: l'aggiornatore salta "pubblica")
  AGG_BASE=$BASE env ${ZSD_AGG_AMBIENTE:-} ${STORE:+AGG_URL_ESITI=} sh "$A/zetha-aggiorna.sh" inizia > "$D/agg-inizia.txt" 2>&1 || { tail -n 8 "$D/agg-inizia.txt" >> "$REG"; muori "la prima volta dell'aggiornatore non e' andata"; }
fi
dice "aggiornatore $AV acceso ($(grep -c . "$A/visti.txt" 2>/dev/null) pezzi segnati come visti)"
if [ -n "$STORE" ]; then
  # 1.1.0: i giochi di partenza della console dello store: la riga "base" della tabella dello store (quelli che hanno la
  # chiave). Gli altri giochi dello store restano nel negozio del carosello: si scaricano da li', senza chiedere a nessuno.
  CHIAVI=""; for g in $(sed -n 's/^base *| *//p' "$REPO/scatole/TABELLA.txt" 2>/dev/null | head -1 | tr -cd 'a-z0-9 -'); do
    [ -f "$REPO/scatole/chiavi/$NUMERO/$g.chiave" ] && CHIAVI="$CHIAVI$g "; done
  [ -n "$CHIAVI" ] && { for g in $CHIAVI; do echo "$g $(date +%F)"; done > "$A/richiesti.txt"; dice "giochi di partenza (arrivano dal primo controllo): $CHIAVI"; }
  for u in zetha-aggiorna.service zetha-aggiorna-richiesta.service zetha-nativa.service; do   # gli esiti spenti anche nei servizi
    mkdir -p "$R/etc/systemd/system/$u.d"
    printf '# Console dello store (sd-zetha, prepara.sh %s): questa console non scrive niente a nessuno (niente esiti).\n[Service]\nEnvironment=AGG_URL_ESITI=\n' "$VERSIONE" > "$R/etc/systemd/system/$u.d/10-store.conf" || muori "servizio $u: gli esiti non si spengono"
  done
  dice "esiti spenti (questa console non scrive niente a nessuno)"
else
  # i giochi che questa console ha gia' nel repo (se Andrea l'ha iscritta prima che finisse) si chiedono subito
  CHIAVI=$(ls "$REPO/scatole/chiavi/$NUMERO" 2>/dev/null | sed -n 's/\.chiave$//p' | tr '\n' ' ')
  [ -n "$CHIAVI" ] && { for g in $CHIAVI; do echo "$g $(date +%F)"; done > "$A/richiesti.txt"; dice "giochi gia' suoi nel repo: $CHIAVI"; }
fi
for u in $UNITA; do cp "$REPO/aggiorna/$u" "$R/etc/systemd/system/$u" || muori "servizio $u non copiato"; done
sc daemon-reload
sc enable zetha-audio zetha-nativa zetha-aggiorna-richiesta.path zetha-aggiorna.timer >> "$REG" 2>&1
sc disable getty@tty1 >> "$REG" 2>&1
date '+%F %T' > "$A/sd-pronta"; sync
if [ -n "$STORE" ]; then dice "== FATTO: console dello store pronta (preparazione $VERSIONE). $( [ -n "$CHIAVI" ] && echo "I giochi di partenza arrivano dal primo controllo; gli altri si scaricano dal negozio." || echo "I giochi si scaricano dal negozio del carosello.")"
else dice "== FATTO: console $NUMERO pronta (preparazione $VERSIONE). $( [ -n "$CHIAVI" ] && echo "I giochi arrivano dal primo controllo." || echo "Carosello vuoto finche' Andrea non la iscrive; poi i giochi arrivano da soli entro 15 minuti.")"; fi
schermo "Fatto. Parte ZETHA."
sc start zetha-audio
sc start zetha-nativa
sc start zetha-aggiorna-richiesta.path
sc start zetha-aggiorna.timer
# il primo controllo subito: chiude la chiave per questa Pi (lucchetto) e, se c'e' gia' la console in tabella, porta i giochi
[ -z "$ZSD_SENZA_SERVIZI" ] && sc start --no-block zetha-aggiorna.service
dice "servizi accesi: console $(sc is-active zetha-nativa 2>/dev/null), aggiornatore ogni 15 minuti"
exit 0
