#!/bin/sh
# primo-avvio.sh 1.1.1 (18/12/2026 sera: tolto l'accesso automatico di root di Armbian; 1.1.0 del 18/12/2026 sera: LO STORE LIBERO, due modi; 1.0.0 del 18/12/2026) - SD ZETHA CHE SI PREPARA DA SOLA,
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
#   6. SEMPRE, anche se qualcosa va storto: toglie da cmdline.txt le parole di systemd.run, cosi' il prossimo avvio e'
#      normale. Com'e' andata: zetha/esito-primo-avvio.txt (si legge dal PC mettendo la SD nel lettore).
# Al banco: ZSD_FAT (cartella al posto di /boot/firmware) e ZSD_RADICE (cartella al posto di /), ZSD_CHROOT=1 se la radice e'
# un sistema intero in cui si puo' entrare con chroot. Esce sempre con 0 (un'uscita diversa per systemd = spegnere la Pi).
VERSIONE=1.1.1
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
fine() { pulisci_avvio; [ -n "$ERR" ] && dice "== FINITO CON ERRORI: la SD resta Armbian senza ZETHA (rifare la SD)" || dice "== FATTO: al prossimo avvio la Pi si prepara da sola (serve il cavo di rete)"; sync; }
trap fine EXIT
mkdir -p "$K"
echo "== primo-avvio.sh $VERSIONE, $(date '+%d/%m/%Y %H:%M:%S') (l'orologio della Pi senza rete puo' essere indietro)" >> "$E"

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
  if [ -f "$K/chiave-pc.pub" ]; then cp "$K/chiave-pc.pub" "$R/root/zetha-sd/"; fi   # 1.1.0: console.txt dentro il sistema e' quello scritto qui sopra, controllato
  dice "passo 1 finito alle $(date '+%H:%M:%S')"
}
lavoro
sync
exit 0
