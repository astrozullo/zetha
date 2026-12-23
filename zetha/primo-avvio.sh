#!/bin/sh
# primo-avvio.sh 1.2.0 (18/12/2026 notte: IL WI-FI DELLA PRIMA ACCENSIONE, zetha/wifi.txt; 1.1.1 del 18/12/2026 sera: tolto l'accesso automatico di root di Armbian; 1.1.0 del 18/12/2026 sera: LO STORE LIBERO, due modi; 1.0.0 del 18/12/2026) - SD ZETHA CHE SI PREPARA DA SOLA,
# PASSO 1 DI 2 (lavoro F del piano "ZETHA per tutti", strada 3 scelta da Andrea il 16/12/2026: "pochi file sulla SD e la Pi
# scarica il resto al primo avvio").
#
# 1.1.0, I DUE MODI (Andrea, 18/12/2026 15:21: "TUTTE LE ZETHA possono invece scaricare liberamente i giochi dallo store";
# documenti/STORE-LIBERO-18-12.md):
#   - CONSOLE DELLO STORE (quella di tutti): sulla SD NON c'e' console.txt e c'e' store.der. Niente numero, niente nome,
#     niente chiavi per GitHub, niente iscrizione: la console legge in https il repo pubblico dello store. store.der e' la
#     chiave delle scatole dello store, uguale per tutte le ZETHA e NON segreta (i giochi dello store sono di tutti); nel
#     repo dello store la console ha il numero 9000.
#   - CONSOLE REGISTRATA (quella di Andrea, o una a cui Andrea da' giochi fuori dallo store): sulla SD c'e' console.txt con
#     NUMERO e NOME e ci sono le due chiavi per GitHub. E' il modo della 1.0.0, non cambiato.
#
# Dove sta: nella parte della SD che Windows vede (la partizione FAT di Armbian, montata sulla Pi in /boot/firmware), nella
# cartella zetha/, messa li' da ZETHA-PREPARA-SD.bat insieme a prepara.sh e, secondo il modo, a store.der oppure a
# console.txt e alle chiavi.
# Chi lo lancia: systemd, UNA VOLTA, al primo avvio della SD. Il .bat aggiunge in fondo a cmdline.txt
#   systemd.run=/boot/firmware/zetha/primo-avvio.sh systemd.run_success_action=reboot systemd.unit=kernel-command-line.target
# (e' il modo di systemd-run-generator, lo stesso che usa Raspberry Pi Imager con il suo firstrun.sh: il sistema parte, fa
# SOLO questo, e alla fine riavvia). Qui non c'e' rete: questo passo prepara e basta, senza scaricare niente.
#
# Cosa fa:
#   1. decide il modo: console.txt (NUMERO a 4 cifre, NOME) = registrata; senza console.txt e con store.der = dello store;
#      se manca tutto o e' sbagliato non tocca niente e la SD resta Armbian com'e';
#   2. mette prepara.sh in /usr/local/sbin/zetha-sd-prepara e il servizio zetha-sd-prepara.service, acceso: e' il passo 2,
#      che dal prossimo avvio, con la rete, scarica e installa la console (pezzi pronti da GitHub);
#   3. SOLO REGISTRATA: sposta le due chiavi per GitHub (zetha_console in lettura, zetha_esiti in scrittura) in /root/.ssh e
#      le TOGLIE dalla SD (nella parte di Windows non resta nessuna chiave privata); scrive la chiave di github.com e gli
#      alias ssh. DELLO STORE: copia store.der dentro il sistema (/root/zetha-sd), niente altro;
#   4. se c'e' chiave-pc.pub la mette tra le chiavi ammesse per root (il kit dello store non la porta: in una console dello
#      store dalla rete non entra nessuno) e spegne l'accesso ssh con password (come sd-nuova-solo-chiave.sh: Armbian esce
#      con root/1234, che dalla rete non deve funzionare);
#   5. toglie la password di root ("*": non si entra con nessuna password; con la chiave si') e il segno del primo accesso
#      di Armbian (/root/.not_logged_in_yet: niente procedura guidata, niente accesso automatico sullo schermo);
#   5b. (1.2.0) IL WI-FI DELLA PRIMA ACCENSIONE, facoltativo (Andrea, 18/12/2026 20:35: "Serve sempre cavo vero?", "Proviamo").
#      Se in zetha/wifi.txt qualcuno ha scritto il nome di una rete (righe "nome=", "password=", "paese="), la console si
#      prepara anche senza cavo. Si usa SOLO quello che l'immagine di Armbian ha gia' (qui non c'e' rete): wpa_supplicant
#      per entrare nella rete e systemd-networkd per l'indirizzo. Si scrivono:
#        /root/zetha-sd/wifi-inizio.conf (solo root): il nome della rete in cifre esadecimali e la chiave GIA' calcolata
#          con wpa_passphrase (64 cifre): cosi' nessun carattere strano del nome o della password puo' rompere il file,
#          e la password com'e' scritta non resta da nessuna parte;
#        /usr/local/sbin/zetha-wifi-inizio + zetha-wifi-inizio.service: aspetta la scheda Wi-Fi e lancia wpa_supplicant;
#        /etc/systemd/network/20-zetha-wifi-inizio.network: l'indirizzo per le schede Wi-Fi (il cavo resta com'e');
#        /etc/modprobe.d/zetha-wifi-paese.conf: il paese (di serie IT) per i canali radio;
#        systemd-networkd-wait-online.service.d/10-zetha-wifi.conf: l'avvio non aspetta due minuti il cavo che non c'e'
#          (basta UNA rete collegata, al massimo 90 secondi).
#      La password viene TOLTA da wifi.txt (prima ricoperta sul posto, poi il file riscritto): nella parte della scheda
#      che Windows vede non resta. Quando la console e' pronta prepara.sh passa la rete a NetworkManager (profilo
#      zetha-wifi, quello della schermata Wi-Fi del carosello) e cancella tutto questo. Se wifi.txt non va bene (password
#      corta, nome lungo) NON si prepara niente, si dice perche' (anche sulla TV, dal passo 2) e la console va col cavo.
#      Limiti: reti WPA/WPA2 con password (anche miste WPA2/WPA3) e reti aperte; niente reti solo WPA3, niente reti
#      nascoste, niente reti aziendali; gli spazi all'inizio e alla fine di nome e password non contano.
#   6. SEMPRE, anche se qualcosa va storto: toglie da cmdline.txt le parole di systemd.run, cosi' il prossimo avvio e'
#      normale. Com'e' andata: zetha/esito-primo-avvio.txt (si legge dal PC mettendo la SD nel lettore).
# Al banco: ZSD_FAT (cartella al posto di /boot/firmware) e ZSD_RADICE (cartella al posto di /), ZSD_CHROOT=1 se la radice e'
# un sistema intero in cui si puo' entrare con chroot. Esce sempre con 0 (un'uscita diversa per systemd = spegnere la Pi).
VERSIONE=1.2.0
STORE_N=9000                                                       # 1.1.0: il numero della console dello store nel repo dello store
FAT=${ZSD_FAT:-/boot/firmware}
R=${ZSD_RADICE:-}
K=$FAT/zetha
E=$K/esito-primo-avvio.txt
IMPRONTA_PC="SHA256:+yXR7WSWTAc0tLy/ZanHNhB1hBNs8ulnYb/T1qRaYT8"   # la chiave del PC di Andrea (pawky-system\chiave-pc-nuovo.pub)
GH='github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl'
umask 022
ERR=""
dice() { echo "$*" >> "$E"; echo "ZETHA: $*" > /dev/console 2>/dev/null; }
sbaglio() { dice "ERRORE: $*"; ERR=1; }
in_radice() { if [ -n "$R" ] && [ -n "$ZSD_CHROOT" ]; then chroot "$R" "$@"; elif [ -z "$R" ]; then "$@"; else return 1; fi; }
pulisci_avvio() { # le parole messe dal .bat in cmdline.txt (una riga sola); il resto della riga non si tocca
  [ -f "$FAT/cmdline.txt" ] || return 0
  sed -i 's/\r$//; s| systemd\.run=[^ ]*||g; s| systemd\.run_success_action=[^ ]*||g; s| systemd\.run_failure_action=[^ ]*||g; s| systemd\.unit=kernel-command-line\.target||g' "$FAT/cmdline.txt"
  if grep -q 'systemd\.run' "$FAT/cmdline.txt"; then dice "ATTENZIONE: in cmdline.txt e' rimasto systemd.run"; else dice "cmdline.txt rimesso com'era: $(cat "$FAT/cmdline.txt")"; fi
  sync; }
fine() { pulisci_avvio
  if [ -n "$ERR" ]; then dice "== FINITO CON ERRORI: la SD resta Armbian senza ZETHA (rifare la SD)"
  elif [ -n "$WIFI_OK" ]; then dice "== FATTO: al prossimo avvio la Pi si prepara da sola (col Wi-Fi scritto in wifi.txt, o col cavo di rete)"
  else dice "== FATTO: al prossimo avvio la Pi si prepara da sola (serve il cavo di rete)"; fi; sync; }
trap fine EXIT
mkdir -p "$K"
echo "== primo-avvio.sh $VERSIONE, $(date '+%d/%m/%Y %H:%M:%S') (l'orologio della Pi senza rete puo' essere indietro)" >> "$E"

# ---- 1.2.0: il Wi-Fi della prima accensione (zetha/wifi.txt) ----
W=$K/wifi.txt; WD=$R/root/zetha-sd; WIFI_OK=""
wifi_txt() { # una voce di wifi.txt: quello che c'e' dopo "voce=" (via il segno UTF-8 di Blocco note, i fine riga di Windows, gli spazi intorno)
  LC_ALL=C sed -e '1s/^\xef\xbb\xbf//' -e 's/\r$//' "$W" | LC_ALL=C sed -n "s/^[ \t]*$1[ \t]*=[ \t]*//Ip" | head -1 | LC_ALL=C sed 's/[ \t]*$//'; }
wifi_chiave() { # la chiave della rete (64 cifre) da nome e password, col programma del sistema; la password arriva dall'ingresso
  if [ -n "$ZSD_WPA_PASSPHRASE" ]; then "$ZSD_WPA_PASSPHRASE" "$1"; elif [ -n "$R" ] && [ -n "$ZSD_CHROOT" ]; then chroot "$R" wpa_passphrase "$1"; else wpa_passphrase "$1"; fi; }
wifi_pulisci() { # la password non deve restare nella parte della scheda che Windows vede: prima ricoperta sul posto, poi il file riscritto senza
  [ -s "$W" ] || return 0
  LC_ALL=C sed -e '1s/^\xef\xbb\xbf//' -e 's/\r$//' -e 's/^\([ \t]*[Pp][Aa][Ss][Ss][Ww][Oo][Rr][Dd][ \t]*=\).*$/\1/' -e 's/$/\r/' "$W" > "$WD/wifi-txt.nuovo" 2>/dev/null || return 1
  head -c "$(wc -c < "$W")" /dev/zero | tr '\000' ' ' | dd of="$W" conv=notrunc 2>/dev/null; sync
  cat "$WD/wifi-txt.nuovo" > "$W" && rm -f "$WD/wifi-txt.nuovo"; sync
  ! LC_ALL=C grep -qi '^[[:space:]]*password[[:space:]]*=[[:space:]]*[^[:space:]]' "$W"; }
wifi_no() { dice "ATTENZIONE: Wi-Fi NON preparato: $*. La console va col cavo di rete (o si rifa' la scheda)"; mkdir -p "$WD"; echo "$*" > "$WD/wifi-inizio-no.txt"
  rm -f "$WD/wifi-inizio.conf" "$WD/wifi-inizio.txt"; wifi_pulisci || dice "ATTENZIONE: la password NON e' stata tolta da wifi.txt"; }
wifi_inizio() {
  [ -f "$W" ] || { dice "Wi-Fi della prima accensione: non chiesto (non c'e' wifi.txt): serve il cavo di rete"; return 0; }
  mkdir -p "$WD"; rm -f "$WD/wifi-inizio-no.txt"
  if [ "$(LC_ALL=C tr -d '\000' < "$W" | wc -c)" != "$(wc -c < "$W")" ]; then
    dice "ATTENZIONE: Wi-Fi NON preparato: wifi.txt e' salvato in un formato che non leggo (Unicode a 16 bit). La console va col cavo di rete"
    echo "wifi.txt e' salvato in un formato che non leggo" > "$WD/wifi-inizio-no.txt"; : > "$W"; sync; return 0; fi
  WNOME=$(wifi_txt nome); WPW=$(wifi_txt password); WPAESE=$(wifi_txt paese | LC_ALL=C tr 'a-z' 'A-Z')
  if [ -z "$WNOME" ]; then
    [ -z "$WPW" ] || wifi_pulisci || dice "ATTENZIONE: la password NON e' stata tolta da wifi.txt"
    dice "Wi-Fi della prima accensione: non chiesto (in wifi.txt il nome della rete e' vuoto): serve il cavo di rete"; return 0; fi
  case "$WPAESE" in [A-Z][A-Z]) ;; *) WPAESE=IT ;; esac
  WVISTO=$(printf '%s' "$WNOME" | LC_ALL=C tr -c ' -~' '?')          # per le scritte: solo caratteri semplici
  NB=$(printf '%s' "$WNOME" | wc -c); PB=$(printf '%s' "$WPW" | wc -c)
  [ "$NB" -le 32 ] || { wifi_no "il nome della rete Wi-Fi e' piu' lungo di 32 caratteri"; return 0; }
  WHEX=$(printf '%s' "$WNOME" | od -An -v -tx1 | tr -d ' \n')
  if [ "$PB" -eq 0 ]; then WPSK=""
  elif [ "$PB" -eq 64 ] && [ -z "$(printf '%s' "$WPW" | LC_ALL=C tr -d '0-9a-fA-F')" ]; then WPSK=$(printf '%s' "$WPW" | LC_ALL=C tr 'A-F' 'a-f')
  elif [ "$PB" -ge 8 ] && [ "$PB" -le 63 ]; then
    WPSK=$(printf '%s\n' "$WPW" | wifi_chiave "$WNOME" 2>/dev/null | LC_ALL=C sed -n 's/^[ \t]*psk=\([0-9a-f]\{64\}\)$/\1/p' | head -1)
    [ "${#WPSK}" -eq 64 ] || { wifi_no "la password del Wi-Fi ha caratteri che non so usare (o manca wpa_passphrase)"; return 0; }
  else wifi_no "la password del Wi-Fi deve avere da 8 a 63 caratteri (ne ha $PB)"; return 0; fi
  WPW=""
  mkdir -p "$R/usr/local/sbin" "$R/etc/systemd/network" "$R/etc/modprobe.d" "$R/etc/systemd/system/systemd-networkd-wait-online.service.d" "$R/etc/systemd/system/multi-user.target.wants"
  ( umask 077
    { echo "# ZETHA, il Wi-Fi della prima accensione (primo-avvio.sh $VERSIONE). Lo legge wpa_supplicant (zetha-wifi-inizio.service);"
      echo "# prepara.sh lo passa a NetworkManager quando la console e' pronta, poi cancella questo file."
      echo "country=$WPAESE"; echo "network={"; echo "	ssid=$WHEX"
      if [ -n "$WPSK" ]; then echo "	key_mgmt=WPA-PSK"; echo "	psk=$WPSK"; else echo "	key_mgmt=NONE"; fi
      echo "}"; } > "$WD/wifi-inizio.conf" ) && [ -s "$WD/wifi-inizio.conf" ] || { wifi_no "non riesco a scrivere dentro il sistema"; return 0; }
  WPSK=""
  { echo "NOME=$WVISTO"; echo "PAESE=$WPAESE"; } > "$WD/wifi-inizio.txt"
  cat > "$R/usr/local/sbin/zetha-wifi-inizio" <<'FINE'
#!/bin/sh
# ZETHA: il Wi-Fi della prima accensione (messo da primo-avvio.sh; lo toglie prepara.sh quando la console e' pronta).
# Aspetta che il sistema veda una scheda Wi-Fi, la sblocca e lancia wpa_supplicant con la rete scritta in wifi.txt.
C=/root/zetha-sd/wifi-inizio.conf
[ -s "$C" ] || exit 0
n=0; S=""
while [ $n -lt 90 ]; do
  for d in /sys/class/net/*; do
    if [ -d "$d/wireless" ] || [ -e "$d/phy80211" ]; then S=${d##*/}; break; fi
  done
  [ -n "$S" ] && break
  sleep 1; n=$((n + 1))
done
[ -n "$S" ] || { echo "zetha-wifi-inizio: questa console non ha una scheda Wi-Fi"; sleep 30; exit 1; }
for f in /sys/class/rfkill/*/soft; do [ -e "$f" ] && echo 0 > "$f" 2>/dev/null; done
echo "zetha-wifi-inizio: scheda Wi-Fi $S"
exec /usr/sbin/wpa_supplicant -c "$C" -i "$S" -D nl80211,wext
FINE
  chmod 755 "$R/usr/local/sbin/zetha-wifi-inizio"
  cat > "$R/etc/systemd/system/zetha-wifi-inizio.service" <<'FINE'
[Unit]
Description=ZETHA: il Wi-Fi della prima accensione (finche' la console non e' pronta)
ConditionPathExists=/root/zetha-sd/wifi-inizio.conf
Wants=network.target
Before=network.target

[Service]
ExecStart=/usr/local/sbin/zetha-wifi-inizio
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
FINE
  ln -sf /etc/systemd/system/zetha-wifi-inizio.service "$R/etc/systemd/system/multi-user.target.wants/zetha-wifi-inizio.service"
  printf '# Console ZETHA (primo-avvio.sh %s): il Wi-Fi della prima accensione riceve il suo indirizzo da systemd-networkd.\n# Lo toglie prepara.sh quando il Wi-Fi passa a NetworkManager. Il cavo resta a netplan, come prima.\n[Match]\nType=wlan\n\n[Network]\nDHCP=yes\nIPv6PrivacyExtensions=yes\n\n[DHCPv4]\nRouteMetric=600\n\n[IPv6AcceptRA]\nRouteMetric=600\n' "$VERSIONE" > "$R/etc/systemd/network/20-zetha-wifi-inizio.network"
  printf '# Console ZETHA (primo-avvio.sh %s): il paese scritto in wifi.txt, per i canali radio del Wi-Fi.\noptions cfg80211 ieee80211_regdom=%s\n' "$VERSIONE" "$WPAESE" > "$R/etc/modprobe.d/zetha-wifi-paese.conf"
  printf '# Console ZETHA (primo-avvio.sh %s): senza cavo la console non aspetta due minuti la presa di rete vuota:\n# basta UNA rete collegata (Wi-Fi o cavo), al massimo 90 secondi.\n[Service]\nExecStart=\nExecStart=/usr/lib/systemd/systemd-networkd-wait-online --any --timeout=90\n' "$VERSIONE" > "$R/etc/systemd/system/systemd-networkd-wait-online.service.d/10-zetha-wifi.conf"
  for f in "$R/usr/local/sbin/zetha-wifi-inizio" "$R/etc/systemd/system/zetha-wifi-inizio.service" "$R/etc/systemd/network/20-zetha-wifi-inizio.network"; do
    [ -s "$f" ] || { wifi_no "non riesco a scrivere dentro il sistema"; rm -f "$R/etc/systemd/system/multi-user.target.wants/zetha-wifi-inizio.service"; return 0; }; done
  if wifi_pulisci; then TOLTA="la password e' stata tolta da wifi.txt"; else TOLTA="ATTENZIONE: la password NON e' stata tolta da wifi.txt"; fi
  WIFI_OK=1
  dice "Wi-Fi della prima accensione: preparato per la rete \"$WVISTO\" ($( [ -s "$WD/wifi-inizio.conf" ] && grep -q 'key_mgmt=NONE' "$WD/wifi-inizio.conf" && echo "rete aperta, senza password" || echo "con password"), paese $WPAESE); $TOLTA"
}

lavoro() {
  # ---- 1. che console e': registrata (console.txt) o dello store (store.der) ----
  MODO=""
  if [ -f "$K/console.txt" ]; then
    MODO=registrata
    sed -i 's/\r$//' "$K/console.txt"
    NUMERO=$(sed -n 's/^NUMERO=\([0-9]*\)$/\1/p' "$K/console.txt" | head -1)
    NOME=$(sed -n 's/^NOME=\([a-z0-9-]*\)$/\1/p' "$K/console.txt" | head -1)
    case "$NUMERO" in [0-9][0-9][0-9][0-9]) ;; *) sbaglio "in console.txt manca NUMERO (4 cifre)"; return;; esac
    [ "$NUMERO" != "$STORE_N" ] || { sbaglio "il numero $STORE_N e' quello della console dello store: una console registrata ne ha un altro"; return; }
    [ -n "$NOME" ] || { sbaglio "in console.txt manca NOME (lettere minuscole, numeri, trattini)"; return; }
  elif [ -f "$K/store.der" ]; then
    MODO=store; NUMERO=$STORE_N; NOME=zetha
    # una chiave in formato DER comincia con 0x30 ed e' lunga piu' di mille byte (qui openssl puo' non esserci ancora)
    [ "$(od -An -tx1 -N1 "$K/store.der" 2>/dev/null | tr -d ' \n')" = 30 ] && [ "$(wc -c < "$K/store.der")" -gt 1000 ] \
      || { sbaglio "zetha/store.der non e' la chiave dello store (il kit e' rovinato: va riscaricato)"; return; }
  else sbaglio "manca zetha/store.der (il kit e' incompleto: va riscaricato) e non c'e' console.txt"; return; fi
  [ -f "$K/prepara.sh" ] || { sbaglio "manca zetha/prepara.sh"; return; }
  [ -d "$R/etc/systemd/system" ] || { sbaglio "non trovo $R/etc/systemd/system: non e' il sistema che mi aspetto"; return; }
  if [ "$MODO" = store ]; then dice "console dello store (i giochi dello store, senza iscrizione)"; else dice "console registrata $NUMERO ($NOME)"; fi

  # ---- 2. il passo 2 e il suo servizio ----
  mkdir -p "$R/root/zetha-sd" "$R/usr/local/sbin" && chmod 700 "$R/root/zetha-sd"
  { echo "NUMERO=$NUMERO"; echo "NOME=$NOME"; [ "$MODO" != store ] || echo "STORE=si"; } > "$R/root/zetha-sd/console.txt"
  if [ "$MODO" = store ]; then
    cp "$K/store.der" "$R/root/zetha-sd/store.der" && chmod 600 "$R/root/zetha-sd/store.der" || { sbaglio "store.der non copiato"; return; }
    cmp -s "$K/store.der" "$R/root/zetha-sd/store.der" || { sbaglio "store.der copiato male"; return; }
  fi
  sed 's/\r$//' "$K/prepara.sh" > "$R/usr/local/sbin/zetha-sd-prepara" && chmod 755 "$R/usr/local/sbin/zetha-sd-prepara" || { sbaglio "prepara.sh non copiato"; return; }
  cat > "$R/etc/systemd/system/zetha-sd-prepara.service" <<'FINE'
[Unit]
Description=ZETHA: la SD nuova si prepara da sola (scarica la console da GitHub)
Wants=network-online.target
After=network-online.target armbian-firstrun.service armbian-resize-filesystem.service time-sync.target
ConditionPathExists=!/opt/zetha-nativa/aggiorna/sd-pronta
StartLimitIntervalSec=0

[Service]
Type=simple
ExecStart=/usr/local/sbin/zetha-sd-prepara
Restart=on-failure
RestartSec=60
Nice=5

[Install]
WantedBy=multi-user.target
FINE
  mkdir -p "$R/etc/systemd/system/multi-user.target.wants"
  ln -sf /etc/systemd/system/zetha-sd-prepara.service "$R/etc/systemd/system/multi-user.target.wants/zetha-sd-prepara.service"
  dice "passo 2 messo: /usr/local/sbin/zetha-sd-prepara $(sed -n 's/^VERSIONE=//p' "$R/usr/local/sbin/zetha-sd-prepara" | head -1), servizio acceso"

  # ---- 3. le chiavi per GitHub (solo la console registrata; quella dello store legge un repo pubblico, in https) ----
  D=$R/root/.ssh; mkdir -p "$D" && chmod 700 "$D"
  if [ "$MODO" = registrata ]; then
    for n in console esiti; do
      f=$K/chiavi/zetha_github_$n
      if [ -f "$f" ] && [ -f "$f.pub" ]; then
        sed 's/\r$//' "$f" > "$D/zetha_github_$n" && sed 's/\r$//' "$f.pub" > "$D/zetha_github_$n.pub" && chmod 600 "$D/zetha_github_$n" && chmod 644 "$D/zetha_github_$n.pub" \
          || { sbaglio "chiave $n non copiata"; return; }
        rm -f "$f"; dice "chiave per zetha_$n: messa in /root/.ssh e tolta dalla SD"
      elif [ -f "$D/zetha_github_$n" ]; then dice "chiave per zetha_$n: c'era gia'"
      else sbaglio "manca la chiave zetha/chiavi/zetha_github_$n (la fa ZETHA-PREPARA-SD-REGISTRATA.bat)"; return; fi
    done
    printf '%s\n' "$GH" > "$D/known_hosts_github"
    for n in console esiti; do
      grep -q "^Host github-zetha-$n\$" "$D/config" 2>/dev/null && continue
      printf 'Host github-zetha-%s\n  HostName github.com\n  User git\n  IdentityFile /root/.ssh/zetha_github_%s\n  IdentitiesOnly yes\n  UserKnownHostsFile /root/.ssh/known_hosts_github\n  StrictHostKeyChecking yes\n' "$n" "$n" >> "$D/config"
    done
    chmod 600 "$D/config"
  else dice "chiavi per GitHub: non servono (il repo dello store e' pubblico)"; fi

  # ---- 4. la chiave del PC e niente password dalla rete ----
  if [ -f "$K/chiave-pc.pub" ]; then
    P=$(sed 's/\r$//' "$K/chiave-pc.pub" | grep -m1 '^ssh-')
    touch "$D/authorized_keys"; chmod 600 "$D/authorized_keys"
    if [ -n "$P" ] && ! grep -qF "$P" "$D/authorized_keys"; then echo "$P" >> "$D/authorized_keys"; fi
    if command -v ssh-keygen > /dev/null && ssh-keygen -lf "$D/authorized_keys" 2>/dev/null | grep -qF "$IMPRONTA_PC"; then dice "chiave del PC di Andrea: ammessa per root"
    else dice "chiave del PC ammessa per root (impronta non controllata: non e' quella del PC solito o manca ssh-keygen)"; fi
  elif [ "$MODO" = store ]; then dice "nessuna chiave di un PC: in questa console dalla rete non entra nessuno (e' voluto)"
  else dice "ATTENZIONE: manca chiave-pc.pub: dal PC non si potra' entrare (la console funziona lo stesso)"; fi
  if [ -d "$R/etc/ssh/sshd_config.d" ]; then
    printf '# Console ZETHA (primo-avvio.sh): dalla rete si entra solo con la chiave (Andrea, 12/12/2026: "Spegni la password").\nPasswordAuthentication no\nKbdInteractiveAuthentication no\nPermitRootLogin prohibit-password\n' > "$R/etc/ssh/sshd_config.d/00-zetha.conf"
    dice "accesso ssh con password: SPENTO"
  else dice "ATTENZIONE: non trovo /etc/ssh/sshd_config.d: accesso con password non spento"; fi

  # ---- 5. password di root e primo accesso di Armbian ----
  if [ -f "$R/etc/shadow" ]; then
    sed -i 's/^root:[^:]*:/root:*:/' "$R/etc/shadow" && dice "password di root tolta (si entra solo con la chiave)"
  fi
  rm -f "$R/root/.not_logged_in_yet"; dice "procedura guidata del primo accesso di Armbian: saltata"
  # 1.1.1: Armbian esce con l'ACCESSO AUTOMATICO DI ROOT sullo schermo e sulla porta seriale (due override.conf di getty), che
  # toglie la sua procedura guidata: saltata quella, restava per sempre una riga di comando da root su ogni schermo (VISTO
  # il 18/12/2026 nella Pi emulata, prove/sd-zetha/prova-installa.sh). Si tolgono qui: resta la richiesta di nome e password,
  # e con root senza password non entra nessuno.
  for _g in "getty@.service.d" "serial-getty@.service.d"; do
    if [ -f "$R/etc/systemd/system/$_g/override.conf" ] && grep -q 'autologin' "$R/etc/systemd/system/$_g/override.conf"; then
      rm -f "$R/etc/systemd/system/$_g/override.conf"; rmdir "$R/etc/systemd/system/$_g" 2>/dev/null
      dice "accesso automatico di root tolto ($_g)"
    fi
  done
  # ---- 5b. il Wi-Fi della prima accensione (1.2.0): solo se in wifi.txt c'e' scritto il nome di una rete ----
  wifi_inizio
  if [ -f "$K/chiave-pc.pub" ]; then cp "$K/chiave-pc.pub" "$R/root/zetha-sd/"; fi   # 1.1.0: console.txt dentro il sistema e' quello scritto qui sopra, controllato
  dice "passo 1 finito alle $(date '+%H:%M:%S')"
}
lavoro
sync
exit 0
