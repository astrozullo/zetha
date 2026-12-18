#!/bin/sh
# zetha-guardia.sh 1.0.0 (20/11/2026) - IL GUARDIANO dell'aggiornatore della console ZETHA.
VERSIONE_GUARDIA=1.0.0
# I servizi (zetha-aggiorna.service e zetha-aggiorna-richiesta.service) non lanciano l'aggiornatore: lanciano questo, che
# lancia l'aggiornatore con le stesse parole (controlla | richiesta). Serve a una cosa sola: da quando l'aggiornatore sa
# cambiare se stesso (1.0.0), se quello nuovo non parte ci vuole qualcuno che rimetta quello di prima, senza il PC.
#
# COSA FA, in ordine:
# 1. Se zetha-aggiorna.sh manca, e' vuoto o ha un errore di scrittura (sh -n): rimette aggiorna/prima/zetha-aggiorna.sh.
# 2. Se c'e' il segno "in prova" (aggiorna/in-prova, lo scrive l'aggiornatore quando cambia se stesso) conta i controlli
#    lanciati: l'aggiornatore nuovo toglie il segno quando un controllo arriva in fondo. Se dopo 6 controlli il segno e'
#    ancora li', rimette quello di prima.
# 3. Lancia l'aggiornatore. Se esce con 10 ("mi sono cambiato: rilanciami") lo rilancia subito, una volta.
# 4. Se e' in prova ed esce con un codice che non e' 0, 1 o 10 (non e' partito): rimette subito quello di prima.
# Quando rimette quello di prima lo scrive in aggiorna/aggiornatore-rifiutato: l'aggiornatore lo riporta negli esiti.
#
# REGOLA: questo file resta piccolo e cambia il meno possibile. Lo cambia l'aggiornatore insieme a se stesso; un guardiano
# nuovo deve funzionare anche con l'aggiornatore di prima (le parole sono sempre: controlla, richiesta; i codici: 0, 1, 10).
# Le variabili AGG_ servono solo alle prove al banco.
BASE=${AGG_BASE:-/opt/zetha-nativa}
A=${AGG_DIR:-$BASE/aggiorna}
IO=$A/zetha-aggiorna.sh
PRIMA=$A/prima/zetha-aggiorna.sh
PROVA=$A/in-prova
RIFIUTATO=$A/aggiornatore-rifiutato
LOG=${AGG_LOG:-$BASE/registri/aggiorna.txt}
GIRI_MASSIMI=${AGG_GIRI:-6}
log() { mkdir -p "$(dirname "$LOG")" 2>/dev/null; echo "$(date '+%Y-%m-%d %H:%M:%S') guardiano: $*" >> "$LOG"; }
ver() { sed -n 's/^VERSIONE_AGG=\([0-9][0-9.]*\).*/\1/p' "$1" 2>/dev/null | head -1; }
buono() { [ -s "$1" ] && sh -n "$1" 2>/dev/null; }
rimetti() { # rimetti <perche'>: torna l'aggiornatore di prima
  buono "$PRIMA" || { log "l'aggiornatore non va ($1) e quello di prima non c'e' o non e' buono: serve il PC"; return 1; }
  VN=$(ver "$IO"); VP=$(ver "$PRIMA")
  cp -p "$PRIMA" "$IO.torna" && mv -f "$IO.torna" "$IO" || { log "non riesco a rimettere l'aggiornatore di prima"; return 1; }
  echo "l'aggiornatore ${VN:-nuovo} non e' partito ($1): il guardiano ha rimesso il ${VP:-precedente}" > "$RIFIUTATO"
  rm -f "$PROVA"; sync
  log "RIMESSO l'aggiornatore ${VP:-di prima}: il ${VN:-nuovo} $1"
}
conta() { # un controllo in piu' lanciato con l'aggiornatore in prova; se sono troppi, torna quello di prima
  [ -f "$PROVA" ] && [ "$1" = controlla ] || return 0
  G=$(sed -n 's/^giri=\([0-9]*\).*/\1/p' "$PROVA" | head -1); G=${G:-0}
  if [ "$G" -ge "$GIRI_MASSIMI" ]; then rimetti "non si e' confermato in $G controlli"
  else sed "s/^giri=.*/giri=$((G + 1))/" "$PROVA" > "$PROVA.tmp" && mv -f "$PROVA.tmp" "$PROVA"; fi
}

buono "$IO" || rimetti "non si legge o ha un errore di scrittura"
conta "$1"
buono "$IO" || { log "nessun aggiornatore buono da lanciare"; exit 1; }
sh "$IO" "$@"; E=$?
if [ $E = 10 ]; then
  buono "$IO" || rimetti "non si legge o ha un errore di scrittura"
  conta "$1"
  if buono "$IO"; then sh "$IO" "$@"; E=$?; else E=1; fi
  [ $E = 10 ] && E=0
fi
if [ -f "$PROVA" ] && [ "$1" = controlla ] && [ $E != 0 ] && [ $E != 1 ]; then rimetti "e' uscito con il codice $E"; fi
exit $E
