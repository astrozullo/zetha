#!/bin/sh
# zetha-aggiorna.sh 2.6.5 (30/12/2026; 2.6.3 del 27/12/2026; 2.6.2 del 24/12/2026; 2.6.1 del 24/12/2026; 2.6.0 del 23/12/2026; 2.5.0 del 21/12/2026; 2.4.0 del 21/12/2026; 2.3.0 del 18/12/2026; 2.2.0 del 18/12/2026; 2.0.0 del 17/12/2026; 1.4.0 del 17/12/2026; 1.3.0 del 12/12/2026 sera; 1.2.0 del 12/12/2026; 1.1.0 dell'11/12/2026; 1.0.5 del 6/12/2026; 1.0.4 del 27/11/2026; 1.0.3 del 23/11/2026; 1.0.2 del 22/11/2026; 1.0.1 del 21/11/2026; 1.0.0 del 20/11/2026; 0.2.0 e 0.1.0 del 18/11/2026) - AGGIORNATORE della console ZETHA nativa.
# La riga qui sotto la leggono il carosello e gli installatori: resta nelle prime righe, scritta cosi'.
VERSIONE_AGG=2.6.5
# 2.6.5 (30/12/2026; Andrea: "Quando vado nella ludoteca e' un po' lento", "Aggiornatore intendevo"). LE RICHIESTE DEL CAROSELLO PIU'
#   VELOCI. Con 33 giochi una "cerca" lanciava circa 1.800 programmini (sed, awk, od...) e il resoconto dopo ogni installazione circa
#   3.400: adesso le versioni di tutti i giochi si leggono con un programma solo (tavola), le cose che non cambiano durante una
#   lettura si chiedono una volta (memo_accendi), "cerca" non rifa' le pulizie di inizio_giro (le fa il controllo di ogni quarto
#   d'ora, e ogni installazione), e piu' richieste di fila si servono subito, col resoconto a GitHub UNA volta alla fine. La firma,
#   il lucchetto, i permessi: stessi controlli di prima. NON contiene la 2.6.4 (tester, sul PC, mai promossa).
#   Prova: prove/aggiorna/prova-veloce.sh.
# 2.6.3 (27/12/2026; Andrea, rientrato: "Ora se accendo la Pi possiamo terminare il discorso sicurezza?"). MODO "RIFIUTA": di un
#   commit non firmato bene con la chiave di ZETHA la console non installa NIENTE e resta all'ultimo firmato bene. Cambia una
#   riga sola (FIRMA_MODO). Si promuove solo con la parola di Andrea e solo dopo aver letto "buona" negli esiti della sua Pi.
# 2.6.2 (24/12/2026; Andrea sceglie "Sul tuo PC, firmo li'"). LA CHIAVE PUBBLICA E' QUI (FIRMA_PUB, impronta 414a50978cae3e31): la
#   privata e' nata sul suo PC il 24/12/2026 alle 11:15 e sta solo li'. Modo "avvisa": dice com'e' la firma, installa lo stesso.
# 2.6.1 (24/12/2026; Andrea: "Occupiamoci della firma si'"). LA CHIAVE STA SOLO SUL PC DI ANDREA. Windows da solo firma con le RSA
#   e non con le Ed25519: firma_controlla accetta una chiave pubblica RSA 3072 (564 lettere) o Ed25519 (60). Il resto e' la 2.6.0.
# 2.6.0 (23/12/2026; Andrea, dopo lo studio "cosa manca a ZETHA per essere una vera console": "Sugli aggiornamenti firmati devi
#   dirmi tu cosa si puo' fare", poi "e la firma?"). LA FIRMA DEGLI AGGIORNAMENTI. aggiorna/firma.sh, documenti/FIRMA-23-12.md.
#   Chi riempie i depositi (riempi-console.sh 2.3.0) mette nella cartella FIRMA/ l'elenco delle impronte di tutti i file,
#   firmato con la chiave privata di ZETHA, che non sta su GitHub. Qui: scaricato un commit nuovo, firma_ramo controlla la
#   firma dell'elenco con la chiave PUBBLICA scritta in questo file (FIRMA_PUB), poi che i file siano quelli dell'elenco, poi
#   che l'elenco non sia piu' vecchio di uno gia' visto. L'esito va nel rapporto e in stato.txt ("firma degli aggiornamenti").
#   FIRMA_MODO=avvisa: lo dice e installa lo stesso (per cominciare, finche' non si e' visto che tutto arriva firmato).
#   FIRMA_MODO=rifiuta: di un commit non firmato bene non installa NIENTE e rimette il deposito all'ultimo commit firmato bene
#   (refs/zetha/firmato); se non ce n'e' ancora uno, si ferma li'. Si passa a "rifiuta" con un aggiornatore nuovo, quando lo
#   dice Andrea.
#   CON FIRMA_PUB VUOTA LA FIRMA E' SPENTA: non controlla niente e lo scrive in stato.txt. La chiave privata nasce sul PC
#   di Andrea (prove/pc/firma/zetha-firma-crea.bat) e non esce da li'; la pubblica e' la riga di pubblica.txt, li' accanto.
#   Al banco: AGG_FIRMA_PUB e AGG_FIRMA_MODO (solo con AGG_BANCO); senza AGG_FIRMA_PUB al banco la firma e' spenta anche se
#   qui dentro c'e' una chiave, cosi' le prove di prima non cambiano. Prova: prove/store/prova-store.sh, punto N.
# 2.5.0 (21/12/2026; Andrea: "la ZETHA in accensione impiega un po' troppo", e il 21/12 "Si" alle due modifiche dell'avvio):
#   1. LA CONSOLE NON ASPETTA PIU' LA RETE (avvio_senza_rete). La riga After= di zetha-nativa.service diceva
#      systemd-user-sessions.service, che parte dopo network.target, cioe' dopo NetworkManager: MISURATO sulla Pi 4 il 21/12,
#      pronta a 5,4 s dall'inizio dei programmi, partita a 7,9. Al carosello la rete non serve. Si toglie solo se la riga e'
#      esattamente quella degli installatori, se "Aggiorna da solo il sistema" e' acceso e se il carosello installato e'
#      almeno il 1.6.0 (che aspetta la scheda e la TV: partendo prima potrebbe trovarle non ancora pronte). Copia di prima in
#      aggiorna/zetha-nativa.service.prima; vale dalla prossima accensione, non si riavvia niente.
#   2. MENTRE IL CAROSELLO ASPETTA LA TV (aspetta_tv: file /run/zetha/aspetta-tv, carosello 1.6.0) il carosello non si cambia e
#      non si giudica, e la prova dei 700 MHz non si fa e non si decide: senza schermo sembrerebbero tutti guasti.
#   Banco: prove/aggiorna/prova-avvio-senza-rete.sh.
# 2.4.0 (21/12/2026; Andrea, dopo aver letto nella scheda tecnica che le console del negozio restano di serie: "Dobbiamo per forza
# andare a 700 pero'. Si puo' se lo diciamo?"; dissipatori obbligatori, ventola consigliata): LA GRAFICA A 700 MHz SU TUTTE LE
# CONSOLE, COME SULLA PI DI ANDREA DAL 15/12 (v3d_freq=700 + over_voltage_delta=50000), CON UNA PROVA DI UNA SOLA ACCENSIONE.
# Perche' la prova: Raspberry Pi tiene di serie la grafica della Pi 4 a 500 MHz e nessuna fonte ufficiale promette i 700 su
# ogni scheda (la rivista ufficiale: a 750 alcune Pi 4 non partono; la Pi di Andrea a 666 senza tensione in piu' non e'
# partita). Niente force_turbo: secondo la documentazione ufficiale di config.txt il bit permanente della garanzia scatta
# solo con force_turbo=1 insieme a over_voltage_*>0. Sopra 85 gradi o con alimentazione debole il firmware torna da solo
# alle frequenze di serie. Solo sul Raspberry Pi 4 Model B e con "Aggiorna da solo il sistema" acceso.
#   1. PROVA (grafica700_prova, in fondo a un controllo): stato vuoto, config.txt senza righe di frequenza/tensione scritte a
#      mano, accensione normale a 500, nessun rallentamento segnalato dal firmware (get_throttled 0x0), accesa da 15 minuti,
#      carosello fermo da 10 minuti, nessun gioco, semaforo libero. Scrive tryboot.txt = config.txt + le due righe e riavvia
#      con reboot '0 tryboot' (documentazione Raspberry Pi, "tryboot"): vale UNA accensione, config.txt NON si tocca.
#   2. ESITO (grafica700_esito, all'inizio di ogni controllo, anche senza rete). Nell'accensione di prova (il firmware lo
#      dice in /proc/device-tree/chosen/bootloader/tryboot), al primo controllo (4 minuti): grafica a 700, nessun
#      rallentamento, meno di 80 gradi, nessun errore della scheda grafica nel registro del kernel, carosello acceso. Se si':
#      le stesse righe in fondo a config.txt (blocco "# ZETHA overclock fisso" ... "# FINE ZETHA overclock fisso", come
#      sulla Pi di Andrea; copia di prima in config.txt.prima-overclock) e da li' sempre 700. Se no: resta a 500, riavvio
#      normale (non con un gioco aperto), non riprova.
#   3. SE LA PROVA NON PARTE (schermo nero): staccare e riattaccare la corrente, la Pi riparte da config.txt, cioe' a 500.
#      Al controllo dopo lo vede (accensione normale con la prova in corso) e ci riprova una volta sola (G7_TENTATIVI=2);
#      alla seconda resta a 500 per sempre.
# Righe dei 700 tolte a mano da config.txt: resta a 500 e non le rimette. Righe gia' presenti (Pi di Andrea): niente da fare.
# Stato in aggiorna/grafica-700.txt; in stato.txt una riga in piu': "grafica: ...". Al banco: G7_BOOT, G7_VC, G7_TRY,
# G7_TEMP, G7_KLOG, G7_UPTIME, G7_RIAVVIO (prove/aggiorna/prova-grafica-700.sh).
# 2.3.0 (17-18/12/2026; nato come 2.1.0 e rinumerato perche' il 2.2.0 e' entrato prima; lavoro D tappa 1, documenti/LAVORO-D-LUCCHETTO-17-12.md; Andrea, sul riquadro del piano: "Lucchetto legato
# alla Pi"): I GIOCHI INSTALLATI CHIUSI PER QUESTA PI. Se il programma del motore di una generazione sa farlo ("gm --lucchetto"
# dice lucchetto=si: motore dal 2.49.0, compilato col segreto vero, su una Pi di cui si legge il numero di serie):
#   - metti_gioco, appena copiato il modulo nuovo, lo chiude sul posto con "gm --chiudi" e lo riprova con "gm --controlla";
#     se qualcosa non va il modulo resta in chiaro, come prima (un gioco non smette mai di aprirsi per colpa del lucchetto);
#   - chiudi_installati, all'inizio di ogni controllo e mai con un lavoro a meta', chiude i gioco.so gia' installati in
#     chiaro (tranne quello del gioco aperto in quel momento), le copie di prima (gioco.so.prima, e i giochi messi da parte
#     in aggiorna/prima dall'ultimo passaggio d'interfaccia) e toglie i moduli in chiaro rimasti fra i sorgenti
#     (sorgenti/comune*/fatti/*.so) quando il ramo e' di pezzi pronti. Lo dice nel rapporto: "CHIUSI PER QUESTA PI".
#   - in stato.txt una riga in piu': "lucchetto: ...".
# Con un motore di prima, o col segreto di prova, o senza numero di serie NON CAMBIA NIENTE. Non c'e' la strada indietro
# automatica: un gioco chiuso si riapre in chiaro solo reinstallandolo dal ramo con un motore che non chiude.
# TAPPA 2, LA CHIAVE DELLA CONSOLE (aggiorna/scatole/console.key, quella che apre le scatole): chiudi_chiave, all'inizio di
# ogni controllo, la chiude sul posto per questa Pi ("gm --chiudi-chiave"), dopo aver controllato che riaperta dia la stessa
# chiave pubblica. Da li' apri_scatola la riceve dal motore in un tubo ("gm --chiave ... | openssl -inkey /dev/stdin"): in
# chiaro non torna mai su un file. Su UN'ALTRA PI la chiave non si apre: pi_giusta dice di no, e allora (come gia' faceva il
# legame del 12/12) i permessi si svuotano, nessuna scatola si apre, nessun gioco si installa o si aggiorna, e il
# carosello mostra "Questa SD appartiene a un'altra ZETHA" (file aggiorna/scatole/altra-pi). Rimessa nella sua Pi torna tutto.
# NON c'e' la strada indietro: se la Pi si rompe la chiave non si riapre piu', la console va iscritta di nuovo da Andrea.
# NON chiude: la scatola aperta sul disco durante l'installazione (pochi secondi, poi cancellata).
# 2.2.0 (18/12/2026; il 2.1.0 e' un numero saltato: era il lavoro D, il lucchetto, diventato il 2.3.0; Andrea: "a 1080 il logo GM e' ancora lento
# e in ritardo"): LO SCHERMO DI AVVIO SEGUE L'IMPOSTAZIONE. MISURATO sulla Pi 4 il 18/12 alle 00:33 (registri dei giochi):
# a 1080p la Pi disegna il logo a 50 fotogrammi al secondo (TIE-BREAK 256 fotogrammi, FREE KICK 255, nessuna fermata oltre
# 27 ms); il ritardo e' la TV. La 1.0.3 ha fissato lo schermo di testo a 1280x720 a 50 Hz: con l'impostazione a 1080p
# (carosello 0.15.0, "schermo":1080 in console.json) a ogni gioco aperto il segnale torna a 720p quando il carosello si
# chiude e va a 1080p quando parte il gioco: la TV si riaggancia due volte, va nera e l'audio verso la TV tace, e il logo
# si vede tardi (lo stesso difetto della 1.0.3). Cosa fa, a OGNI controllo, con "Aggiorna da solo il sistema" acceso e solo
# sul Raspberry: se nella riga di avvio c'e' la coppia video= scritta dalla 1.0.3 (o da questa) e non e' quella
# dell'impostazione, la cambia: 1080 -> "video=HDMI-A-1:1920x1080@50 video=HDMI-A-2:1920x1080@50", 720 -> come prima.
# Il 1080 lo scrive solo se una presa HDMI collegata dice di avere 1920x1080 (/sys/class/drm/*-HDMI-A-*/modes). Un altro
# video= scritto a mano non lo tocca. La copia di prima (cmdline.txt.prima-zetha) resta quella della 1.0.3. NON RIAVVIA:
# vale dalla prossima accensione. Com'e' andata: aggiorna/schermo-avvio.txt (si scrive negli esiti solo quando cambia),
# e la riga "schermo di testo" di stato.txt. Al banco: AGG_DRM=<cartella finta al posto di /sys/class/drm>.
# 2.0.0 (17/12/2026; lavoro C, documenti/LAVORO-C-CONSOLE-PRONTA-17-12.md; Andrea: "nessuno deve poter vedere i sorgenti e
# nemmeno il motore. si trovano la console pronta"): I PEZZI PRONTI. Il ramo puo' portare motore, carosello e giochi GIA'
# COMPILATI (li fa una volta per tutte la fabbrica, fabbrica/fabbrica.sh, sulla stessa distribuzione delle console): la
# console li controlla e li installa, senza compilare e senza ricevere sorgenti. Come si riconoscono, nel ramo:
#   - motore:    <cartella>/pronto.txt (versione=X.Y.Z, sha256=<impronta>) accanto al programma <cartella>/gm;
#   - carosello: launcher/pronto.txt (versione=, sha256=) accanto al programma launcher/launcher;
#   - gioco:     giochi/<id>/pronto.txt (costruito=<motore con cui e' compilato>, sha256=<impronta di gioco.so>); il
#                gioco.so sta nella scatola (o nella cartella, se il gioco non e' chiuso) al posto dei sorgenti;
#   - pronto.txt nella radice del ramo: tutto il ramo e' fatto di pezzi pronti (serve solo alla pulizia qui sotto).
# Ogni programma pronto si usa solo se la sua impronta e' quella scritta accanto; poi valgono i controlli di sempre
# (gm --versione, gm --controlla, tutti i giochi si aprono, carosello che riparte) e, se non passano, resta quello di
# prima. Un gioco pronto vuole sulla console un motore non piu' vecchio di quello con cui e' compilato ("costruito"):
# si porta prima il motore, come per motore_minimo. Il passaggio d'interfaccia prende i giochi pronti dal ramo.
# Un ramo fatto come prima (sorgenti e scatole coi sorgenti) si installa esattamente come con la 1.4.0.
# LA PULIZIA (pulisci_sorgenti, all'inizio di ogni controllo, mai con un lavoro a meta'): quando il ramo e' di pezzi
# pronti e il motore pronto di una generazione e' installato, dalla console spariscono i sorgenti di quella generazione
# (motore, sistema, giochi), le loro copie di riserva e, una volta, i file vecchi rimasti nella copia del ramo (.git).
# 1.4.0 (17/12/2026; prova di SOTTOSCALA coi dati chiusi sulla Pi 4 di Andrea, 17/12 10:28: in aggiorna/prima/giochi/sottoscala/
# dati c'erano 443 file IN CHIARO, la copia di riserva della versione di prima; Andrea: "sisi" al cambio dell'aggiornatore):
# LA COPIA DI RISERVA NON RESTA IN CHIARO. A ogni installazione di un gioco i sorgenti di prima, dati compresi, vanno in
# aggiorna/prima/giochi/<id> (servono solo se il nuovo non compila, dentro la stessa installazione; poi restano li' fino
# all'installazione dopo). Lo stesso fa il passaggio d'interfaccia in aggiorna/prima/<motore>-passaggio/giochi/<id>.
# Adesso, all'inizio di ogni controllo e subito dopo l'installazione di un gioco: se il gioco ha i dati chiusi (nei suoi
# sorgenti c'e' la tabella chiavi-dati.txt, motore 2.40.0) e una di quelle copie ha dati senza nemmeno un file chiuso, la
# cartella dati di quella copia si cancella (non con un lavoro a meta' in corso). Una copia che ha gia' i dati chiusi resta.
# Negli esiti: "PULITO <titolo>: ...". Il ritorno indietro dentro un'installazione non cambia (la copia si fa di nuovo a
# ogni installazione, coi dati). Per i giochi coi dati in chiaro NON CAMBIA NIENTE.
# 1.3.0 (12/12/2026 sera; Andrea, dopo la prova di Recast/Detour sulla Pi 4 e g++ installato a mano sulla sua: "Ma va fatto poi
# a mano per tutte le console fisiche?", poi "Si facciamo in modo che le prendano tutte"): I PACCHETTI DI SISTEMA DAL RAMO.
# Nel ramo c'e' aggiorna/pacchetti.txt: nomi di pacchetti Debian (uno o piu' per riga, # = commento; oggi "g++", per le
# librerie in C++ come Recast/Detour). A ogni controllo, con la voce "Aggiorna da solo il sistema" accesa, la console nativa
# accesa, nessun gioco aperto e il semaforo libero: se ne manca qualcuno, apt-get update e poi apt-get install -y
# --no-install-recommends dei soli pacchetti che mancano (pacchetti ufficiali della distribuzione della console), col
# semaforo preso. Com'e' andata: rapporto ed esiti ("PACCHETTI DI SISTEMA: installati ..."), registro di apt in
# aggiorna/pacchetti.log, segno in aggiorna/pacchetti-stato.txt; se non riesce non riprova lo stesso elenco per un giorno.
# Non toglie mai pacchetti, non aggiorna il sistema (niente upgrade: apt tocca solo quello che serve ai pacchetti chiesti).
# In stato.txt una riga in piu': "pacchetti di sistema: g++ c'e'". SENZA aggiorna/pacchetti.txt NON CAMBIA NIENTE.
# 1.2.0 (12/12/2026; Andrea: "se uno prende la stessa SD e la mette in una altra Pi4, non funziona", "magari si puo' tenere in
# un repo privato l'abbinamento SD Pi?", "si' aggiungilo"): LA SD LEGATA ALLA SUA PI. Solo per le console a scatole con il
# file aggiorna/scatole/legame (l'impronta del numero di serie della Pi, scritta dal preparatore della SD). Se la Pi su cui
# gira non e' quella: nessun gioco ha il permesso (permessi.txt vuoto: il motore non apre niente), niente si installa, e gli
# esiti lo dicono con l'impronta della Pi nuova. L'abbinamento vero sta nel repo delle console (scatole/abbinamenti.txt, lo
# scrive solo riempi-console.sh abbina, con la parola di Andrea): se cambia li', la console lo copia nel suo legame (cosi'
# Andrea rilega una SD a una Pi nuova senza PC). Comando nuovo "legame": lo lancia il servizio della console prima di ogni
# accensione (ExecStartPre), anche senza rete. Il segno aggiorna/scatole/altra-pi (impronta di questa Pi) fa mostrare al
# carosello 0.13.0 la schermata "Questa SD appartiene a un'altra ZETHA". Senza il file legame NON CAMBIA NIENTE.
# 1.1.0 (11/12/2026; Andrea sceglie "Scatole chiuse subito" per la seconda console, poi "Allora procediamo"; come e' fatto:
# documenti/SCATOLE-11-12.md): LE CONSOLE A SCATOLE. Se in <radice>/aggiorna/scatole/ ci sono console.key e numero (li mette
# il preparatore della SD), la console: legge il repo scritto in <radice>/aggiorna/indirizzo-codice (il repo delle console,
# dove i giochi sono chiusi); ha il permesso di un gioco solo se nel ramo c'e' la sua chiave (scatole/chiavi/<numero>/<id>.chiave),
# e da quelle scrive aggiorna/permessi.txt per il motore (con "permessi=si" nel file della macchina il motore apre solo quelli);
# prima di compilare un gioco chiuso apre la scatola (scatola.bin) con la sua chiave privata, che non esce mai dalla SD.
# Un gioco senza chiave chiesto dal carosello diventa una richiesta, come coi permessi di prima; quando Andrea lo da' alla
# console (riempi-console.sh dai) arriva da solo al controllo dopo. SENZA quei due file NON CAMBIA NIENTE (la Pi 4 di Andrea).
# 1.0.5 (6/12/2026, Andrea: "E' da verificare se gli aggiornamenti automatici interrompono involontariamente i giochi in
# corso", poi "Ok"; progetto: console/AGGIORNAMENTI-E-GIOCHI-APERTI.txt): CORREZIONE, UN GIOCO APERTO NON SI CHIUDE PIU'.
# Fino alla 1.0.4: "Aggiorna" del carosello chiesto a mano, e intanto (durante la compilazione, 17-31 s) si apre un gioco
# (il carosello lo permette). riavvia_carosello non trovava il carosello, aspettava 40 s e diceva "non ripartito"; allora
# l'aggiornatore rimetteva il carosello di prima e riavviava il servizio zetha-nativa: IL GIOCO APERTO SI CHIUDEVA, e un
# carosello buono veniva buttato via (VERIFICATO al banco: prove/aggiorna/prova-gioco-aperto.sh, sezione 1; possibile
# causa dell'ERRORE carosello 0.8.1 sulla ZETHA il 5/12/2026 alle 15:10, non dimostrata).
# Adesso: se quando il carosello nuovo e' al suo posto c'e' un gioco aperto, o se ne apre uno mentre riparte, non si chiude
# niente e non si riavvia niente: il carosello nuovo parte da solo quando il gioco finisce (l'avviatore riapre il
# programma dal file) e resta il segno aggiorna/carosello-da-confermare. Il controllo dopo (ogni 15 minuti) guarda se e'
# partito davvero: si', CONFERMATO; no (o la console nativa e' caduta perche' non parte), rimette quello di prima e
# riaccende la console come prima, mai con un gioco aperto e mai col semaforo preso da altri. Caso peggiore (carosello
# nuovo che non parte, arrivato con un gioco aperto): schermo nero fino al controllo dopo, al massimo circa 15 minuti.
# riaccendi_console fa prima "systemctl reset-failed" (dopo 4 cadute in 2 minuti systemd non lo riaccendeva piu').
# Giochi, motori e aggiornatore: non cambiano (gia' non toccavano un gioco aperto).
# 1.0.4 (27/11/2026, Andrea: "fai in ordine tutte le cose che rimangono"): CORREZIONE. Un pezzo gia' installato il cui
# aggiornamento era stato fermato perche' questa console non poteva averlo (segnato "bloccato" in visti.txt: livello o
# generazione, per esempio "Generazione 2 sconosciuta" per un gioco della generazione 2 promosso prima del motore 2) non si
# riprovava piu' finche' non cambiava di nuovo nel ramo (VERIFICATO al banco il 27/11 con la 1.0.3,
# prove/aggiorna/prova-generazione-2.sh, sezione 7). Ora a ogni controllo si riguarda il suo perche': se adesso si puo'
# (e' arrivata la sua generazione nel ramo, o il livello della console), si installa come gli altri, motore compreso.
# Nient'altro cambia.
# 1.0.3 (Andrea, 23/11/2026: "Quando apro un gioco, compare dopo poco logo del motore ma gia' quasi finito e solo l'ultima
# parte di audio"; poi "Procedi" e, senza il PC collegato, "Trova il modo"): LO SCHERMO DI TESTO COME I GIOCHI. Carosello e
# giochi aprono lo schermo a 1280x720 a 50 Hz; quando un programma si chiude raylib rimette il formato dello schermo di
# testo del sistema (VERIFICATO nel codice di raylib 6.2, rcore_drm.c). Se quello e' un altro formato (di solito
# 1920x1080 a 60 Hz, quello che preferisce la TV), a ogni gioco aperto il segnale HDMI cambia due volte: la TV va nera e
# l'audio verso la TV si interrompe, e del logo GAME & MOTIONS si vede e si sente solo la fine (DEDOTTO: sulla Pi 4 il
# formato dello schermo di testo non era stato misurato; lo dice la riga nuova di stato.txt).
# Cosa fa, UNA VOLTA SOLA per console, in fondo a un controllo, con la voce "Aggiorna da solo il sistema" accesa e SOLO
# sul Raspberry (dove la riga di avvio del kernel e' /boot/firmware/cmdline.txt): se lo schermo di testo non e' 1280x720
# e nella riga non c'e' gia' un video=, aggiunge in fondo "video=HDMI-A-1:1280x720@50 video=HDMI-A-2:1280x720@50" (le due
# prese HDMI), dopo averne fatto una copia accanto (cmdline.txt.prima-zetha). NON RIAVVIA: vale dalla prossima
# accensione. Non tocca le frequenze della grafica. Com'e' andata resta in aggiorna/schermo.txt (finche' c'e' quel file
# non ci riprova: se si rimette a mano la riga di prima, resta quella) e negli esiti. In stato.txt una riga in piu':
# "schermo di testo: ...". Sulle altre macchine (la Pawky) la riga la scrive e basta.
# 1.0.2 (Andrea, 22/11/2026: "Nello store dobbiamo dare la possibilita' di eliminare disinstallando i giochi installati
# gia'"): RICHIESTA NUOVA DAL CAROSELLO, "disinstalla gioco:<id>". Toglie dalla console il gioco (la sua cartella in
# giochi/, col modulo e i dati), i suoi sorgenti, il modulo compilato e la copia di prima; i SALVATAGGI RESTANO (si
# cancellano dal Memory Disk), il motore resta. Si puo' sempre, anche per un gioco bloccato o che nel ramo non c'e' piu'
# (poi pero' non si riscarica: il carosello lo dice prima). Non con il gioco aperto, non col semaforo preso. La cartella
# prima si rinomina in giochi/.<id>.via (un passo solo: il gioco sparisce subito dal carosello) e poi si cancella; se
# la corrente va via a meta', il giro dopo finisce di cancellare. Un gioco disinstallato non torna da solo: i controlli
# guardano solo i giochi installati; si riscarica dallo store. Il carosello 0.5.3 mostra il tasto solo da qui in su.
# CORRETTO nella 1.0.2 (trovato al banco il 22/11/2026): gioco_aperto() leggeva in /run/zetha/stato ("cosa=gioco id=<id>
# pid=<n>") l'ultimo "id=", cioe' quello dentro "pid=", e dava il numero del processo invece del gioco. Il controllo a
# tempo non ne soffriva (gli basta che un gioco sia aperto), ma "e' aperto sulla TV" non scattava mai per il gioco giusto.
# 1.0.1 (Andrea, 21/11/2026: "Fai blocco anche per aggiornatore"; console/PAWKY-FERMA.txt): IL BLOCCO PER LIVELLO VALE ANCHE
# PER L'AGGIORNATORE. Se nel ramo c'e' il file aggiorna/livello-minimo (una parola: pawky, zetha, zetha-pro), una console
# di livello piu' basso non prende quell'aggiornatore e tiene il suo, come gia' succede per motore (motore/livello-minimo),
# carosello (launcher/livello-minimo) e giochi ("livello_minimo"). Senza quel file non cambia niente.
# Progetto Claude "Console Zetha". Regole nuove di Andrea del 20/11/2026 (console/PROPOSTA-DA-ZERO.txt): ogni gioco chiede
# una versione minima del motore; il motore va a GENERAZIONI (una console tiene un motore per generazione, uno accanto
# all'altro); un gioco nuovo su una console coi PERMESSI va approvato da Andrea; la ZETHA a un certo punto si ferma e i
# giochi solo PRO li' si vedono ma non si scaricano. Il modo di lavorare resta quello del 18/11/2026: la console si
# aggiorna da sola da GitHub, senza il PC, e il carosello comanda con le sue tre voci (Impostazioni > Aggiornamenti):
# "Aggiorna da solo il sistema" (aggiornatore, motori, carosello), "Aggiorna da solo i giochi gia' scaricati", "Cerca
# nuovi giochi ora". Le due voci stanno in <radice>/salvataggi/launcher/aggiornamenti.json: {"v":1,"sistema":0|1,"giochi":0|1}.
#
# DA DOVE PRENDE: il ramo "console" di astrozullo/zetha_nativa (ci arriva un pezzo solo con la parola di Andrea:
#   aggiorna/promuovi.sh; i permessi con aggiorna/approva.sh). Deploy key di SOLA LETTURA (alias github-zetha-nativa).
# DOVE SCRIVE COM'E' ANDATA: repo astrozullo/zetha_esiti, cartella console/<nome>/ (stato.txt, ultimo.txt, registro/,
#   richieste.txt = i giochi che questa console ha chiesto e aspettano il permesso). Il nome: <radice>/aggiorna/nome-console.
#
#   sh zetha-aggiorna.sh inizia      prima volta: scarica il ramo e segna tutto come gia' visto (NON installa niente)
#   sh zetha-aggiorna.sh controlla   ogni 15 minuti (zetha-aggiorna.timer, attraverso il guardiano zetha-guardia.sh)
#   sh zetha-aggiorna.sh richiesta   quando il carosello scrive /run/zetha/aggiorna-richiesta: "cerca", "scarica gioco:<id>",
#                                    "aggiorna <pezzo>", "disinstalla gioco:<id>" (1.0.2). Risponde in /run/zetha/aggiorna-risposta.
#   sh zetha-aggiorna.sh stato       cosa c'e' sulla console, cosa c'e' nel ramo, ultimo controllo, registro
#   (per il ricambio di se stesso: inventario 1 | prova-ricambio | conferma | versione)
# PEZZI: aggiornatore | motore (generazione 1) | motore:<N> (le altre generazioni) | carosello | gioco:<id>.
#
# GENERAZIONI (generazioni.txt nel ramo: "numero cartella livello stato"; se manca vale "1 motore pawky aperta").
#   Generazione 1: programma <radice>/motore/gm, sorgenti <radice>/sorgenti/comune (com'era). Generazione N: programma
#   <radice>/<cartella>/gm, sorgenti <radice>/sorgenti/comune-g<N> (dentro: <cartella>/, sistema/, giochi/, fatti/).
#   raylib: <radice>/<cartella>/lib e /include se ci sono, se no quella della console (<radice>/lib, <radice>/include).
#   Un gioco e' della generazione scritta nel primo numero di "motore_minimo" (0.x e niente = 1); il suo collegamento
#   giochi/<id>/<avvio> punta a ../../<cartella>/gm. Una generazione si installa quando serve al primo gioco e resta.
# PERMESSI: se <radice>/sistema/macchina ha "permessi=si", un gioco si scarica e si aggiorna solo se il suo id (o "tutti")
#   sta in permessi/<nome>.txt del ramo, che copio in <radice>/aggiorna/permessi.txt (lo stesso file che legge il motore
#   per aprire i giochi). "Scarica" di un gioco non approvato diventa una RICHIESTA (richiesti.txt e, negli esiti,
#   richieste.txt); quando Andrea approva, il gioco arriva da solo al controllo dopo. Senza "permessi=si": tutti.
# SE STESSO: l'aggiornatore nuovo prende il posto solo dopo quattro prove (scrittura, versione, vede la console come me,
#   sa fare il ricambio su una console di cartone); poi e' IN PROVA finche' un controllo non arriva in fondo. Se non
#   parte, il guardiano (zetha-guardia.sh) rimette quello di prima. Codice d'uscita 10 = "mi sono cambiato: rilanciami".
#
# REGOLE di "controlla" (come la 0.2.0): solo un pezzo CAMBIATO NEL RAMO dopo l'ultima volta (visti.txt); solo se la
# versione del ramo e' PIU' ALTA; solo con la voce accesa, la console nativa accesa, il semaforo /run/zetha-occupata
# libero, nessun gioco aperto; il carosello solo se nessuno lo tocca da 10 minuti. Giochi nuovi mai da soli (salvo quelli
# chiesti dalla console e approvati da Andrea). Ordine: aggiornatore, motori, carosello, giochi. Se un pezzo non compila
# o non si apre resta quello di prima e non si riprova finche' nel ramo non cambia. Se col motore nuovo i giochi della
# sua generazione non si aprono: PASSAGGIO D'INTERFACCIA (li ricompila tutti e cambia tutto insieme, o niente).
# SE LA CORRENTE VA VIA A META' di uno scambio (un gioco o un passaggio): resta il segno aggiorna/lavoro-in-corso e il
# controllo dopo rimette a posto prima di fare altro (il gioco si rimette intero; il passaggio torna tutto a prima).
# COSA NON TOCCA MAI: l'avviatore, joystick.conf, raylib, i servizi di sistema, i salvataggi (nemmeno disinstallando).
# (1.0.3: una sola eccezione, una volta sola: il formato dello schermo di testo nella riga di avvio del Raspberry.)
# (1.3.0: e i pacchetti di sistema scritti in aggiorna/pacchetti.txt del ramo, che installa se mancano; non ne toglie mai.)
# (2.4.0: e le due righe della grafica a 700 MHz in config.txt del Raspberry, dopo una prova di una sola accensione.)
# COSA CHIEDE A OGNI MOTORE (il patto, vale per tutte le generazioni): <cartella>/costruisci-motore.sh <include>
#   <libraylib.a> <uscita> [opzioni] -- <librerie>; <cartella>/costruisci-gioco.sh <cartella del gioco> <include>
#   <uscita.so> [opzioni]; "gm --versione" che dice "programma X.Y.Z,"; "gm --controlla <gioco.so>" (0 = si apre).
# Le variabili AGG_ servono solo alle prove al banco (prove/aggiorna/).
BASE=${AGG_BASE:-/opt/zetha-nativa}
A=${AGG_DIR:-$BASE/aggiorna}
REPO=$A/repo
ESITI=$A/esiti
RUN=${AGG_RUN:-/run/zetha}
RICH=$RUN/aggiorna-richiesta
RISP=$RUN/aggiorna-risposta
SEM=${AGG_SEM:-/run/zetha-occupata}
IMP=$BASE/salvataggi/launcher/aggiornamenti.json
MACCHINA=${AGG_MACCHINA:-$BASE/sistema/macchina}
IO=$A/zetha-aggiorna.sh
GUARDIA=$A/zetha-guardia.sh
PROVA=$A/in-prova
RIFIUTATO=$A/aggiornatore-rifiutato
PERMESSI=$A/permessi.txt
RICHIESTI=$A/richiesti.txt
GENQUI=$A/generazioni.txt
INCORSO=$A/lavoro-in-corso
VISTI=$A/visti.txt
ULTIMO=$A/ultimo.txt
RAP=$A/rapporto.txt
LOG=${AGG_LOG:-$BASE/registri/aggiorna.txt}
URL_CODICE=${AGG_URL_CODICE:-git@github-zetha-nativa:astrozullo/zetha_nativa.git}
[ -z "$AGG_URL_CODICE" ] && [ -s "$A/indirizzo-codice" ] && URL_CODICE=$(head -1 "$A/indirizzo-codice" | tr -d '[:space:]')   # 1.1.0
SCAT=$A/scatole                                       # 1.1.0: console.key e numero di una console a scatole
LEGAME=$SCAT/legame                                   # 1.2.0: impronta della Pi a cui e' legata questa SD
URL_ESITI=${AGG_URL_ESITI-git@github-zetha-esiti:astrozullo/zetha_esiti.git}
RAMO=${AGG_RAMO:-console}
QUIETE=${AGG_QUIETE:-600}
DACONF=$A/carosello-da-confermare                     # 1.0.5: carosello installato con un gioco aperto, da guardare dopo
ATTESA_CAR=${AGG_ATTESA_CAROSELLO:-40}                # 1.0.5: secondi che si aspetta un carosello che riparte
OPZ=${AGG_OPZ--DZETHA_DRM}
LIBRERIE=${AGG_LIBRERIE:--lGLESv2 -lEGL -ldrm -lgbm -lpthread -lrt -lm -ldl -latomic}
BANCO=${AGG_BANCO:-}
# 1.0.3, schermo di testo. Al banco senza queste variabili non legge e non tocca niente della macchina.
AVVIO=${AGG_AVVIO-}                                   # file della riga di avvio del kernel; vuoto = lo cerco (Raspberry)
FBT=${AGG_FB-/sys/class/graphics/fb0/virtual_size}    # grandezza dello schermo di testo: "1920,1080"
AVVIO_USO=${AGG_AVVIO_USO-/proc/cmdline}              # la riga di avvio con cui il sistema e' partito
if [ -n "$BANCO" ]; then FBT=${AGG_FB-}; AVVIO_USO=${AGG_AVVIO_USO-}; fi
SCHERMO=$A/schermo.txt
SCHERMO_VIDEO="video=HDMI-A-1:1280x720@50 video=HDMI-A-2:1280x720@50"
SCHERMO_VIDEO_1080="video=HDMI-A-1:1920x1080@50 video=HDMI-A-2:1920x1080@50"   # 2.2.0
SCHERMO_AVVIO=$A/schermo-avvio.txt                    # 2.2.0: com'e' andata l'ultima volta
DRM=${AGG_DRM-/sys/class/drm}                         # 2.2.0: le prese HDMI e i loro formati
[ -n "$BANCO" ] && DRM=${AGG_DRM-}
SERVIZIO=${AGG_SERVIZIO-/etc/systemd/system/zetha-nativa.service}      # 2.5.0: il servizio della console
[ -n "$BANCO" ] && SERVIZIO=${AGG_SERVIZIO-}
CONSOLE_JSON=$BASE/salvataggi/launcher/console.json   # 2.2.0: "schermo":1080 = carosello e giochi a 1080p
# 1.3.0, pacchetti di sistema. Al banco AGG_APT e AGG_DPKGQ fanno da apt-get e dpkg-query; senza, al banco non tocca niente.
APT=${AGG_APT-apt-get}
DPKGQ=${AGG_DPKGQ-dpkg-query}
if [ -n "$BANCO" ]; then APT=${AGG_APT-}; DPKGQ=${AGG_DPKGQ-}; fi
PACSTATO=$A/pacchetti-stato.txt
PACLOG=$A/pacchetti.log
FIRMA_PUB="MIIBojANBgkqhkiG9w0BAQEFAAOCAY8AMIIBigKCAYEAxmIk+qqM8vSTGM+sHH2c9D5eQuV8uX2dtxnlQh+Z1TwsV0Oow8MhzhpKxC61meFaB6jwZDnVZGz6j7CFgAQfINlVLT4rayoi/7I6pNdHA0GW6VG2UfCCw3hVPqwaPXLm6c4+ux6GL9ZC4gYG021yPnmSTX4lSvnW0QTFDJ0zyrxwFVPTPvimE0JAKXgre3yAOfWK7d9DgQ9vkfEJTn5cwo5FicuKGk1jlFB5PFEvKGApbY4x8SjnoEEu0PMpqS4bN1KZV8wPF27eGtQqQbDZuZjXwmOQQYcZ1HxM2LQSqhezdxYK6xEVb+PIglJdz9RPAX4XlrIw8VW09HmEA4eWty8Tx53Kcip1BQS45FaxNUe/dH4/rrzGvLUyTe4Kz4+jtkduA0nvWgSbCfhr+ncZmHIvNSL00tjFSqq7wHBu1+MPj6U0c03VcoL2xTlVXKUgLhtyoSBeC6Q5+OlSHCx2KIfwYbMkNAybmNHVKzjXA0C1/xxcX9MspHeHrFHmESapAgMBAAE="                                         # 2.6.0: la chiave pubblica di ZETHA, UNA RIGA (pubblica.txt del PC). Vuota = firma spenta
FIRMA_MODO=rifiuta                                   # 2.6.3: rifiuta (fino alla 2.6.2: avvisa; vedi in cima)
if [ -n "$BANCO" ]; then FIRMA_PUB=${AGG_FIRMA_PUB-}; FIRMA_MODO=${AGG_FIRMA_MODO-$FIRMA_MODO}; fi   # al banco: spenta se la prova non da' la sua chiave
FIRMA_STATO=$A/firma-stato.txt                       # il commit e l'esito dell'ultimo controllo della firma
FIRMA_NUMERO=$A/firma-numero                         # il numero piu' alto letto in un elenco firmato bene
G7=$A/grafica-700.txt                                # 2.4.0: la grafica a 700 MHz
G7_TENTATIVI=${AGG_G7_TENTATIVI:-2}
export HOME=${HOME:-/root} GIT_TERMINAL_PROMPT=0
export GIT_SSH_COMMAND="ssh -o BatchMode=yes -o ConnectTimeout=20 -o ServerAliveInterval=10 -o ServerAliveCountMax=3"
NOME=$(cat "$A/nome-console" 2>/dev/null | tr -cd 'a-z0-9-' | cut -c1-40)
[ -n "$NOME" ] || NOME=$(hostname 2>/dev/null | tr 'A-Z' 'a-z' | tr -cd 'a-z0-9-' | cut -c1-40)
[ -n "$NOME" ] || NOME=console

# ------------------------------------------------------------------ attrezzi
# (sh non ha variabili locali: le funzioni chiamate senza $( ) usano nomi loro, con _ davanti o in maiuscolo)
ora() { date '+%Y-%m-%d %H:%M:%S'; }
log() { mkdir -p "$(dirname "$LOG")"; echo "$(ora) $*" >> "$LOG"; }
rap() { echo "$*" >> "$RAP"; log "$*"; }
campo() { [ -f "$2" ] && tr -d '\n' < "$2" | sed -n "s/.*\"$1\" *: *\"\([^\"]*\)\".*/\1/p"; }        # campo <chiave> <file json>
numero() { [ -f "$2" ] && tr -d '\n' < "$2" | sed -n "s/.*\"$1\" *: *\([0-9][0-9]*\).*/\1/p"; }
maggiore() { # maggiore <a> <b>: vero se la versione a e' piu' alta della b (numeri separati da punti)
  [ -n "$1" ] || return 1; [ -n "$2" ] || return 0; [ "$1" != "$2" ] || return 1      # 2.6.5: uguali = no, senza lanciare niente
  awk -v a="$1" -v b="$2" 'BEGIN { n = split(a, x, "."); m = split(b, y, "."); k = n > m ? n : m
    for (i = 1; i <= k; i++) { p = x[i] + 0; q = y[i] + 0; if (p > q) exit 0; if (p < q) exit 1 } exit 1 }'
}
impostazioni() {
  SIS=$(numero sistema "$IMP"); [ -n "$SIS" ] || SIS=1
  GIO=$(numero giochi "$IMP"); [ -n "$GIO" ] || GIO=1
}
sino() { [ "$1" = 1 ] && echo si || echo no; }
# livelli di macchina: pawky 1 < zetha 2 < zetha-pro 3; 0 = parola sconosciuta
livello_num() { case "$1" in pawky) echo 1;; zetha) echo 2;; zetha-pro) echo 3;; *) echo 0;; esac; }
livello_nome() { case "$1" in pawky) echo PAWKY;; zetha) echo ZETHA;; zetha-pro) echo "ZETHA PRO";; *) echo "$1";; esac; }
livello_console() { _l=$(sed -n 's/^livello=\([a-z-]*\).*/\1/p' "$MACCHINA" 2>/dev/null | head -1); [ "$(livello_num "$_l")" -gt 0 ] && echo "$_l" || echo pawky; }

# ------------------------------------------------------------------ generazioni del motore
# 2.6.5, la memoria di una lettura: vale solo fra memo_accendi e memo_spegni, dove NIENTE cambia (la risposta a "cerca", l'elenco)
NL='
'
M_GEN=""; M_GM=""; M_LUC=""; M_PI=""
memo_accendi() {
  memo_spegni; _mg=$(gen_tutte); _mv=$NL; _ml=$NL
  for _mn in $(gen_numeri); do _mp=$(gm_di "$_mn"); _mv="$_mv$_mp|$(ver_gm "$_mp")$NL"; done; M_GM=$_mv
  for _mn in $(gen_numeri); do _mp=$(gm_di "$_mn"); _ml="$_ml$_mp|$(lucchetto_di "$_mp")$NL"; done; M_LUC=$_ml
  M_GEN=$_mg; if pi_giusta; then M_PI=0; else M_PI=1; fi; }
memo_spegni() { M_GEN=""; M_GM=""; M_LUC=""; M_PI=""; }
# in_tavola <tavola> <nome>: mette in VAL la riga "nome|valore" della tavola (vuoto se non c'e'), senza lanciare programmi
in_tavola() { VAL=${1#*"$NL$2|"}; if [ "$VAL" = "$1" ]; then VAL=""; return 1; fi; VAL=${VAL%%"$NL"*}; }
tavola() { # tavola <cartella dei giochi> <campo>: "id|valore" di ogni gioco.json, letti tutti da un programma solo; il valore e' quello di campo()
  set -- "$1" "$2" "$1"/*/gioco.json; _tk=$2; [ -f "$3" ] || { echo "$NL"; return 0; }; shift 2
  echo; LC_ALL=C awk -v k="$_tk" '
    function esce(  m, v, n, p) { if (f == "") return; v = ""
      while (match(t, "\"" k "\" *: *\"[^\"]*\"")) { m = substr(t, RSTART, RLENGTH); t = substr(t, RSTART + RLENGTH); sub(/^"[^"]*" *: *"/, "", m); v = substr(m, 1, length(m) - 1) }
      n = split(f, p, "/"); print p[n - 1] "|" v }
    FNR == 1 { esce(); f = FILENAME; t = "" } { t = t $0 } END { esce(); print "" }' "$@"; }
gen_tutte() { # "numero cartella livello stato", una riga per generazione (dal ramo; se il ramo non c'e', dall'ultima copia)
  if [ -n "$M_GEN" ]; then echo "$M_GEN"; return; fi
  { cat "$REPO/generazioni.txt" 2>/dev/null || cat "$GENQUI" 2>/dev/null; } | awk '
    $1 ~ /^[0-9]+$/ && $1 + 0 > 0 && NF >= 4 && $2 ~ /^motore(-[a-z0-9]+)*$/ && !v[$1 + 0] && !c[$2] { v[$1 + 0] = 1; c[$2] = 1; print $1 + 0, $2, $3, $4 }
    END { if (!v[1]) print "1 motore pawky aperta" }'
}
gen_campo() { gen_tutte | awk -v g="$1" -v k="$2" '$1 == g { print $k; exit }'; }
gen_cartella() { gen_campo "$1" 2; }
gen_livello() { gen_campo "$1" 3; }
gen_stato() { gen_campo "$1" 4; }
gen_numeri() { gen_tutte | awk '{ print $1 }' | sort -n; }
gen_di_cartella() { gen_tutte | awk -v c="$1" '$2 == c { print $1; exit }'; }
gen_di_versione() { _v=${1%%.*}; case "$_v" in ""|*[!0-9]*) ;; 0) echo 1;; *) echo "$_v";; esac; }   # 0.x: prima delle generazioni, cioe' la 1
gen_pezzo() { [ "$1" = 1 ] && echo motore || echo "motore:$1"; }
pezzo_gen() { case "$1" in motore) echo 1;; motore:*) echo "${1#motore:}";; esac; }
gm_di() { echo "$BASE/$(gen_cartella "$1")/gm"; }
gen_installata() { _gc=$(gen_cartella "$1"); [ -n "$_gc" ] && [ -x "$BASE/$_gc/gm" ]; }
gen_installate() { for _n in $(gen_numeri); do gen_installata "$_n" && echo "$_n"; done; }
sorgenti() { [ "$1" = 1 ] && echo "$BASE/sorgenti/comune" || echo "$BASE/sorgenti/comune-g$1"; }
raylib_inc() { _c=$(gen_cartella "$1"); [ -f "$BASE/$_c/include/raylib.h" ] && echo "$BASE/$_c/include" || echo "$BASE/include"; }
raylib_lib() { _c=$(gen_cartella "$1"); [ -f "$BASE/$_c/lib/libraylib.a" ] && echo "$BASE/$_c/lib/libraylib.a" || echo "$BASE/lib/libraylib.a"; }

# ------------------------------------------------------------------ versioni: installate e nel ramo
ver_gm() { if [ -n "$M_GM" ] && in_tavola "$M_GM" "$1"; then echo "$VAL"; return; fi
  [ -x "$1" ] && "$1" --versione 2>/dev/null | sed -n 's/.*programma \([0-9][0-9.]*\).*/\1/p' | head -1; }
ver_motore_inst() { ver_gm "$(gm_di "${1:-1}")"; }
ver_motore_repo() { _vc=$(gen_cartella "${1:-1}")     # 2.0.0: se il motore del ramo e' pronto la versione la dice pronto.txt
  if [ -f "$REPO/$_vc/pronto.txt" ]; then pronto_campo versione "$REPO/$_vc/pronto.txt"
  else sed -n 's/^#define GM_PROGRAMMA_VERSIONE "\(.*\)"/\1/p' "$REPO/$_vc/interfaccia.h" 2>/dev/null | head -1; fi; }
# 2.0.0: i pezzi pronti (vedi in cima)
pronto_campo() { sed -n "s/^$1=//p" "$2" 2>/dev/null | head -1 | tr -cd '0-9a-f.'; }
impronta_file() { sha256sum "$1" 2>/dev/null | cut -c1-64; }
repo_pronto() { [ -f "$REPO/pronto.txt" ]; }
motore_pronto() { _pc=$(gen_cartella "$1"); [ -n "$_pc" ] && [ -f "$REPO/$_pc/pronto.txt" ] && [ -f "$REPO/$_pc/gm" ]; }
carosello_pronto() { [ -f "$REPO/launcher/pronto.txt" ] && [ -f "$REPO/launcher/launcher" ]; }
gioco_pronto() { [ -f "$REPO/giochi/$1/pronto.txt" ]; }
minimo_repo() { # <id>: il motore che serve al gioco del ramo: motore_minimo o, se e' pronto ed e' piu' alto, quello con cui e' compilato
  _mm=$(campo motore_minimo "$REPO/giochi/$1/gioco.json"); _mc=$(pronto_campo costruito "$REPO/giochi/$1/pronto.txt")
  if [ -n "$_mc" ] && { [ -z "$_mm" ] || maggiore "$_mc" "$_mm"; }; then echo "$_mc"; else echo "$_mm"; fi; }
ver_agg_file() { sed -n 's/^VERSIONE_AGG=\([0-9][0-9.]*\).*/\1/p' "$1" 2>/dev/null | head -1; }
ver_agg_repo() { ver_agg_file "$REPO/aggiorna/zetha-aggiorna.sh"; }
ver_carosello_file() { # versione scritta dentro un programma del carosello
  [ -f "$1" ] || return 0
  _v=$(grep -a -o 'ZETHA-CAROSELLO-VERSIONE=[0-9][0-9.]*' "$1" | head -1 | cut -d= -f2)
  if [ -n "$_v" ]; then echo "$_v"; elif grep -a -q 'Meno luce e meno blu' "$1"; then echo 0.3.1; else echo 0.3.0; fi
}
ver_carosello_inst() { ver_carosello_file "$BASE/launcher/launcher"; }
ver_carosello_repo() { if [ -f "$REPO/launcher/pronto.txt" ]; then pronto_campo versione "$REPO/launcher/pronto.txt"; else sed -n 's/^#define LAUNCHER_VERSIONE "\(.*\)"/\1/p' "$REPO/launcher/launcher.c" 2>/dev/null; fi; }
ver_gioco_repo() { campo versione "$REPO/giochi/$1/gioco.json"; }
ver_gioco_inst() { campo versione "$BASE/giochi/$1/gioco.json"; }
titolo_gioco() { _t=$(campo titolo "$REPO/giochi/$1/gioco.json"); [ -n "$_t" ] || _t=$(campo titolo "$BASE/giochi/$1/gioco.json"); [ -n "$_t" ] || _t=$1; echo "$_t"; }
installato() { [ -f "$BASE/giochi/$1/gioco.json" ]; }
giochi_repo() { for _d in "$REPO"/giochi/*/; do [ -f "$_d/gioco.json" ] && { [ -f "$_d/costruisci.sh" ] || [ -f "$_d/scatola.bin" ] || [ -f "$_d/gioco.so" ]; } && { _d=${_d%/}; echo "${_d##*/}"; }; done; }
giochi_inst() { for _d in "$BASE"/giochi/*/; do [ -f "$_d/gioco.json" ] && { _d=${_d%/}; echo "${_d##*/}"; }; done; }
gen_gioco_repo() { _g=$(gen_di_versione "$(campo motore_minimo "$REPO/giochi/$1/gioco.json")"); echo "${_g:-1}"; }
gen_gioco_inst() { # la generazione di un gioco installato: la dice il collegamento (e' lui che sceglie il motore), poi il timbro
  _p=$(campo avvio "$BASE/giochi/$1/gioco.json"); _t=$(readlink "$BASE/giochi/$1/$_p" 2>/dev/null); _g=""
  case "$_t" in ../../*/gm) _c=${_t#../../}; _g=$(gen_di_cartella "${_c%/gm}");; esac
  [ -n "$_g" ] || _g=$(grep -a -o 'ZETHA-GIOCO generazione=[0-9]*' "$BASE/giochi/$1/gioco.so" 2>/dev/null | head -1 | sed 's/.*=//')
  echo "${_g:-1}"
}
T_GEN=""; T_AVVIO=""
tavola_gen() { # 2.6.5: T_GEN = "id|generazione" dei giochi installati, come gen_gioco_inst ma coi collegamenti letti tutti insieme
  T_AVVIO=$(tavola "$BASE/giochi" avvio)$NL; _tl="$NL$(find "$BASE/giochi" -mindepth 2 -maxdepth 2 -type l -printf '%P|%l\n' 2>/dev/null)$NL"
  _tc="$NL$(gen_tutte | awk '{ print $2 "|" $1 }')$NL"; _tg=$NL
  for _ti in $(giochi_inst); do
    in_tavola "$T_AVVIO" "$_ti"; _tn=""
    if [ -n "$VAL" ] && in_tavola "$_tl" "$_ti/$VAL"; then case "$VAL" in ../../*/gm) VAL=${VAL#../../}; in_tavola "$_tc" "${VAL%/gm}"; _tn=$VAL;; esac; fi
    [ -n "$_tn" ] || _tn=$(gen_gioco_inst "$_ti")
    _tg="$_tg$_ti|$_tn$NL"
  done; T_GEN=$_tg; }
giochi_modulo() { # <generazione>: i giochi installati come moduli del motore di quella generazione
  for _m in $(giochi_inst); do
    _p=$(campo avvio "$BASE/giochi/$_m/gioco.json")
    [ -n "$_p" ] && [ -L "$BASE/giochi/$_m/$_p" ] && [ -f "$BASE/giochi/$_m/gioco.so" ] && [ "$(gen_gioco_inst "$_m")" = "$1" ] && echo "$_m"
  done
}
# per i filtri di "Cerca nuovi giochi": "categoria" (se il gioco la dice) e "genere" di gioco.json, separati da |
genere() { case "$1" in gioco:*) _j="$REPO/giochi/${1#gioco:}/gioco.json"; echo "$(campo categoria "$_j" | tr '|' ' ' | cut -c1-30)|$(campo genere "$_j" | tr '|' ' ' | cut -c1-30)";; *) echo "|";; esac; }
nome_pezzo() { case "$1" in aggiornatore) echo Aggiornatore;; motore) echo "Motore GAME & MOTIONS";; motore:*) echo "Motore GAME & MOTIONS generazione ${1#motore:}";;
  carosello) echo Carosello;; gioco:*) titolo_gioco "${1#gioco:}";; *) echo "$1";; esac; }
ver_repo() { case "$1" in aggiornatore) ver_agg_repo;; motore|motore:*) ver_motore_repo "$(pezzo_gen "$1")";; carosello) ver_carosello_repo;; gioco:*) ver_gioco_repo "${1#gioco:}";; esac; }
ver_inst() { case "$1" in aggiornatore) echo "$VERSIONE_AGG";; motore|motore:*) ver_motore_inst "$(pezzo_gen "$1")";; carosello) ver_carosello_inst;; gioco:*) ver_gioco_inst "${1#gioco:}";; esac; }

# impronte dei pezzi nel ramo (alberi di git): cambiano quando cambia qualunque file del pezzo
albero() { git -C "$REPO" rev-parse -q --verify "HEAD:$1" 2>/dev/null || echo -; }
impronta() { case "$1" in aggiornatore) albero aggiorna;; motore|motore:*) echo "$(albero "$(gen_cartella "$(pezzo_gen "$1")")"):$(albero sistema)";;
  carosello) echo "$(albero launcher):$(albero sistema)";; gioco:*) albero "giochi/${1#gioco:}";; esac; }
visto() { grep "^$1 " "$VISTI" 2>/dev/null | head -1 | cut -d' ' -f2; }
nota_visto() { grep "^$1 " "$VISTI" 2>/dev/null | head -1 | cut -d' ' -f3; }
segna() { # segna <pezzo> <impronta> [nota]
  grep -v "^$1 " "$VISTI" 2>/dev/null > "$VISTI.nuovo"; echo "$1 $2 $3" >> "$VISTI.nuovo"; mv -f "$VISTI.nuovo" "$VISTI"; }

# ------------------------------------------------------------------ perche' un pezzo non puo' stare su questa console
blocco_livello() { # <parola del livello>: vuoto se questa console basta
  [ -n "$1" ] || return 0
  [ "$(livello_num "$1")" -gt 0 ] || { echo "Livello sconosciuto: $1"; return 0; }
  [ "$(livello_num "$1")" -le "$(livello_num "$(livello_console)")" ] || echo "Serve $(livello_nome "$1")"
}
blocco_gen() { # <generazione>: la tabella delle generazioni comanda; <cartella>/livello-minimo puo' solo alzare
  _c=$(gen_cartella "$1"); [ -n "$_c" ] || { echo "Generazione $1 sconosciuta"; return 0; }
  _b=$(blocco_livello "$(gen_livello "$1")"); [ -n "$_b" ] && { echo "$_b"; return 0; }
  blocco_livello "$(cat "$REPO/$_c/livello-minimo" 2>/dev/null | tr -cd 'a-z-')"
}
blocco() { # blocco <pezzo>: vuoto = si puo'. "Serve il motore X" = quella versione del motore nel ramo non c'e' ancora
  case "$1" in
    motore|motore:*) blocco_gen "$(pezzo_gen "$1")" ;;
    carosello) blocco_livello "$(cat "$REPO/launcher/livello-minimo" 2>/dev/null | tr -cd 'a-z-')" ;;
    aggiornatore) blocco_livello "$(cat "$REPO/aggiorna/livello-minimo" 2>/dev/null | tr -cd 'a-z-')" ;;   # 1.0.1
    gioco:*) _i=${1#gioco:}; _j="$REPO/giochi/$_i/gioco.json"
      _b=$(blocco_livello "$(campo livello_minimo "$_j")"); [ -n "$_b" ] && { echo "$_b"; return 0; }
      _g=$(gen_gioco_repo "$_i"); _b=$(blocco_gen "$_g"); [ -n "$_b" ] && { echo "$_b"; return 0; }
      _m=$(minimo_repo "$_i"); _h=$(ver_motore_repo "$_g"); _q=$(ver_motore_inst "$_g"); maggiore "$_q" "$_h" && _h=$_q
      [ -n "$_m" ] && maggiore "$_m" "$_h" && echo "Serve il motore $_m" ;;
  esac
  return 0
}
motore_da_portare() { # <id di un gioco del ramo>: scrive la generazione se prima del gioco va installato o aggiornato il suo motore
  _g=$(gen_gioco_repo "$1"); _m=$(minimo_repo "$1"); _q=$(ver_motore_inst "$_g")
  if [ -z "$_q" ] || { [ -n "$_m" ] && maggiore "$_m" "$_q"; }; then echo "$_g"; fi
}

# ------------------------------------------------------------------ permessi e richieste
scatole_accese() { [ -f "$SCAT/console.key" ] && [ -f "$SCAT/numero" ]; }                       # 1.1.0
NUMERO=$(cat "$SCAT/numero" 2>/dev/null | tr -cd '0-9' | cut -c1-4)
chiave_gioco() { [ -n "$NUMERO" ] && [ -f "$REPO/scatole/chiavi/$NUMERO/$1.chiave" ]; }              # nel ramo c'e' la chiave per me?
giochi_con_chiave() { for _k in "$REPO/scatole/chiavi/$NUMERO"/*.chiave; do [ -f "$_k" ] && { _k=${_k##*/}; echo "${_k%.chiave}"; }; done; }
impronta_pi() { # 1.2.0: impronta del numero di serie di questa Pi (vuoto se non si legge)
  if [ -n "$AGG_SERIALE" ]; then _s=$AGG_SERIALE; else _s=$(tr -d '\000' < /sys/firmware/devicetree/base/serial-number 2>/dev/null)
    [ -n "$_s" ] || _s=$(sed -n 's/^Serial[[:space:]]*:[[:space:]]*//p' /proc/cpuinfo 2>/dev/null | head -1); fi
  [ -n "$_s" ] && printf 'zetha-pi:%s' "$_s" | openssl dgst -sha256 -r | cut -c1-16; }
pi_giusta() { if [ -n "$M_PI" ]; then return "$M_PI"; fi
  scatole_accese || return 0
  if chiave_chiusa && ! chiave_si_apre; then return 1; fi          # 2.3.0 (lavoro D tappa 2): la chiave e' chiusa per un'altra Pi
  [ -f "$LEGAME" ] || return 0; _ip=$(impronta_pi); [ -n "$_ip" ] && [ "$_ip" = "$(cat "$LEGAME" 2>/dev/null)" ]; }
# 2.3.0, lavoro D tappa 2: la chiave privata della console chiusa per questa Pi (sistema/lucchetto.h, tipo 1)
chiave_chiusa() { [ "$(od -An -tx1 -N8 "$SCAT/console.key" 2>/dev/null | tr -d ' \n')" = 895a4c4b0d0a1a0a ]; }
gm_della_chiave() { # il programma del motore che apre la chiave chiusa (il primo che ha il lucchetto); niente se non c'e'
  for _kn in $(gen_numeri); do _kg=$(gm_di "$_kn"); case "$(lucchetto_di "$_kg")" in si|prova) echo "$_kg"; return 0;; esac; done; return 1; }
CHIAVE_APERTA=""                                                    # una volta per controllo: si | no
chiave_si_apre() {
  if [ -z "$CHIAVE_APERTA" ]; then
    _kg=$(gm_della_chiave) && GM_SENZA_MESSAGGIO=1 "$_kg" --chiave "$SCAT/console.key" 2>/dev/null | openssl pkey -noout 2>/dev/null && CHIAVE_APERTA=si || CHIAVE_APERTA=no
  fi
  [ "$CHIAVE_APERTA" = si ]; }
pubblica_di() { openssl pkey -pubout -outform DER 2>/dev/null | openssl dgst -sha256 -r | cut -c1-64; }   # dalla chiave privata sull'ingresso
chiudi_chiave() { # all'inizio di ogni controllo: la chiave privata in chiaro si chiude per questa Pi, sul posto
  scatole_accese || return 0; chiave_chiusa && return 0
  [ -f "$INCORSO" ] && return 0
  _cg=""; for _n in $(gen_numeri); do if lucchetto_acceso "$(gm_di "$_n")"; then _cg=$(gm_di "$_n"); break; fi; done
  [ -n "$_cg" ] || return 0
  _cp=$(pubblica_di < "$SCAT/console.key"); rm -f "$SCAT/console.key.chiusa"
  if [ ${#_cp} = 64 ] && GM_SENZA_MESSAGGIO=1 "$_cg" --chiudi-chiave "$SCAT/console.key" "$SCAT/console.key.chiusa" > /dev/null 2>&1 \
     && [ "$(GM_SENZA_MESSAGGIO=1 "$_cg" --chiave "$SCAT/console.key.chiusa" 2>/dev/null | pubblica_di)" = "$_cp" ]; then
    chmod 600 "$SCAT/console.key.chiusa"; mv -f "$SCAT/console.key.chiusa" "$SCAT/console.key" && sync
    CHIAVE_APERTA=""; rap "CHIUSA PER QUESTA PI (lucchetto) la chiave della console: da adesso le scatole dei giochi si aprono solo su questa Pi"; EVENTO=1
  else
    rm -f "$SCAT/console.key.chiusa"
    [ -f "$A/lucchetto-chiave-no" ] || { rap "ATTENZIONE lucchetto: non sono riuscito a chiudere la chiave della console (resta in chiaro, tutto funziona come prima)"; EVENTO=1; : > "$A/lucchetto-chiave-no"; }
  fi
  return 0
}
# 2.3.0, lavoro D tappa 3: ISCRIVERE DI NUOVO UNA CONSOLE (Andrea, 18/12/2026: "si puo' scrivere tenendo i salvataggi?").
# La Pi si e' rotta e la SD e' in una Pi nuova: la chiave della console e i giochi sono chiusi per la Pi di prima e qui non
# si aprono. Da sola la console NON puo' rimediare (altrimenti lo farebbe anche chi copia una SD): puo' solo CHIEDERE.
#   - chiedi_iscrizione (inizio di ogni controllo): prepara una chiave NUOVA, chiusa per QUESTA Pi (console.key.nuova; la
#     chiave in chiaro vive qualche secondo in memoria, /dev/shm), e la sua parte pubblica (console.pub.nuova), che
#     "pubblica" mette negli esiti: console/<nome>/iscrizione-nuova.pub e iscrizione-nuova.txt. La chiave di prima NON si
#     tocca: se la SD torna nella sua Pi tutto funziona come prima e la richiesta si ritira da sola.
#   - Andrea, se vuole, la accetta: sh aggiorna/riempi-console.sh cambia <numero> <iscrizione-nuova.pub> "<parola>".
#     Una console ha UNA chiave sola: accettando, la SD nella Pi di prima non riceve piu' giochi nuovi.
#   - accetta_iscrizione (dopo aver scaricato il ramo): se nel repo delle console la chiave pubblica di questa console e'
#     diventata quella nuova, la chiave nuova prende il posto di quella di prima. Da li' la console e' di questa Pi.
#   - i giochi installati, chiusi per la Pi di prima, si RIPRENDONO nello stesso controllo: stessa versione, riscaricati dalle
#     scatole e chiusi per questa Pi (da_riprendere, nel giro dei pezzi); le copie di prima chiuse per l'altra Pi si tolgono.
#   - I SALVATAGGI NON SI TOCCANO MAI (<radice>/salvataggi: utenti, opzioni, partite, trofei).
pub_impronta() { openssl pkey -pubin -in "$1" -pubout -outform DER 2>/dev/null | openssl dgst -sha256 -r | cut -c1-64; }   # di un file con la chiave pubblica
chiedi_iscrizione() {
  scatole_accese && chiave_chiusa || return 0
  [ -f "$INCORSO" ] && return 0
  if chiave_si_apre; then   # e' la sua Pi: una richiesta rimasta da un giro in un'altra Pi si ritira
    if [ -e "$SCAT/console.key.nuova" ] || [ -e "$SCAT/console.pub.nuova" ]; then
      rm -f "$SCAT/console.key.nuova" "$SCAT/console.pub.nuova"; rap "RITIRATA la richiesta di nuova iscrizione: la SD e' di nuovo nella sua Pi"; EVENTO=1
    fi
    return 0
  fi
  _ig=""; for _n in $(gen_numeri); do if lucchetto_acceso "$(gm_di "$_n")"; then _ig=$(gm_di "$_n"); break; fi; done
  [ -n "$_ig" ] || return 0
  if [ -f "$SCAT/console.key.nuova" ] && [ -f "$SCAT/console.pub.nuova" ]; then   # la richiesta fatta su QUESTA Pi c'e' gia'?
    _ih=$(pub_impronta "$SCAT/console.pub.nuova")
    if [ ${#_ih} = 64 ] && [ "$(GM_SENZA_MESSAGGIO=1 "$_ig" --chiave "$SCAT/console.key.nuova" 2>/dev/null | pubblica_di)" = "$_ih" ]; then return 0; fi
  fi
  rm -f "$SCAT/console.key.nuova" "$SCAT/console.pub.nuova"
  _it=$(mktemp -d /dev/shm/zetha-iscrizione.XXXXXX 2>/dev/null) || _it=$(mktemp -d) || return 0
  chmod 700 "$_it"
  if openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:3072 -out "$_it/k" 2>/dev/null && chmod 600 "$_it/k" \
     && openssl pkey -in "$_it/k" -pubout -out "$_it/p" 2>/dev/null && _ih=$(pub_impronta "$_it/p") && [ ${#_ih} = 64 ] \
     && GM_SENZA_MESSAGGIO=1 "$_ig" --chiudi-chiave "$_it/k" "$SCAT/console.key.nuova" > /dev/null 2>&1 \
     && [ "$(GM_SENZA_MESSAGGIO=1 "$_ig" --chiave "$SCAT/console.key.nuova" 2>/dev/null | pubblica_di)" = "$_ih" ] \
     && cp "$_it/p" "$SCAT/console.pub.nuova.tmp" && mv -f "$SCAT/console.pub.nuova.tmp" "$SCAT/console.pub.nuova"; then
    chmod 600 "$SCAT/console.key.nuova"; sync; rm -f "$A/iscrizione-no"
    rap "CHIESTA UNA NUOVA ISCRIZIONE: questa SD (console $NUMERO) e' in una Pi che non e' la sua. Ho preparato una chiave nuova, chiusa per QUESTA Pi; la sua parte pubblica va negli esiti (iscrizione-nuova.pub). Finche' Andrea non la accetta qui non cambia niente: nessun gioco si apre, i salvataggi restano dove sono"; EVENTO=1
  else
    rm -f "$SCAT/console.key.nuova" "$SCAT/console.pub.nuova" "$SCAT/console.pub.nuova.tmp"
    [ -f "$A/iscrizione-no" ] || { rap "ATTENZIONE: questa SD e' in una Pi che non e' la sua e non sono riuscito a preparare la richiesta di nuova iscrizione"; EVENTO=1; : > "$A/iscrizione-no"; }
  fi
  rm -rf "${_it:?}"
  return 0
}
accetta_iscrizione() { # dopo aver scaricato il ramo: Andrea ha messo nel repo delle console la chiave pubblica nuova?
  [ -f "$SCAT/console.key.nuova" ] && [ -f "$SCAT/console.pub.nuova" ] || return 0
  [ -f "$INCORSO" ] && return 0
  _ap="$REPO/scatole/console/$NUMERO.pub"; [ -f "$_ap" ] || return 0
  _ah=$(pub_impronta "$SCAT/console.pub.nuova"); [ ${#_ah} = 64 ] && [ "$(pub_impronta "$_ap")" = "$_ah" ] || return 0
  _ag=$(gm_della_chiave) || return 0
  [ "$(GM_SENZA_MESSAGGIO=1 "$_ag" --chiave "$SCAT/console.key.nuova" 2>/dev/null | pubblica_di)" = "$_ah" ] || return 0   # e si apre QUI
  mv -f "$SCAT/console.key.nuova" "$SCAT/console.key" || return 0
  mv -f "$SCAT/console.pub.nuova" "$SCAT/console.pub"; rm -f "$LEGAME"; sync; CHIAVE_APERTA=""
  rap "ISCRIZIONE NUOVA ACCETTATA da Andrea: da adesso la console $NUMERO e' di questa Pi. I giochi installati erano chiusi per la Pi di prima: li riprendo dalle scatole e li chiudo per questa. I salvataggi non sono stati toccati"; EVENTO=1
}
IMPRONTA_QUI=""                                                     # l'impronta-lucchetto di questa Pi, una volta per controllo ("-" = non si sa)
modulo_di_altra_pi() { # <file>: chiuso col lucchetto per una Pi che non e' questa (l'impronta sta nella testa, byte 40-47)
  modulo_chiuso "$1" || return 1
  if [ -z "$IMPRONTA_QUI" ]; then _mg=$(gm_della_chiave) && IMPRONTA_QUI=$(lucchetto_impronta "$_mg"); [ ${#IMPRONTA_QUI} = 16 ] || IMPRONTA_QUI=-; fi
  [ "$IMPRONTA_QUI" != - ] && [ "$(od -An -tx1 -j40 -N8 "$1" 2>/dev/null | tr -d ' \n')" != "$IMPRONTA_QUI" ]; }
sd_di_questa_pi() { scatole_accese && chiave_chiusa && chiave_si_apre && pi_giusta; }   # la chiave della console e' chiusa per QUESTA Pi
da_riprendere() { # <id>: il gioco installato e' chiuso per la Pi di prima e la console adesso e' di questa: va riscaricato
  sd_di_questa_pi && installato "$1" && modulo_di_altra_pi "$BASE/giochi/$1/gioco.so"; }
pulisci_chiusi_altra_pi() { # le copie di prima chiuse per la Pi di prima: qui non si apriranno mai piu'
  sd_di_questa_pi || return 0; [ -f "$INCORSO" ] && return 0
  _pn=0; find "$BASE/giochi" "$A/prima" -type f \( -name 'gioco.so.prima' -o -path "$A/prima/*/gioco.so" \) 2>/dev/null > "$A/lucchetto-elenco.tmp"
  while read -r _pf; do if modulo_di_altra_pi "$_pf"; then rm -f "$_pf"; _pn=$((_pn + 1)); fi; done < "$A/lucchetto-elenco.tmp"
  rm -f "$A/lucchetto-elenco.tmp"
  if [ "$_pn" -gt 0 ]; then sync; rap "PULITO (lucchetto): tolte $_pn copie di prima dei giochi chiuse per la Pi di prima"; EVENTO=1; fi
  return 0
}
perche_altra_pi() { # 2.3.0: il motivo, per i messaggi
  if chiave_chiusa && ! chiave_si_apre; then echo "la chiave della console e' chiusa col lucchetto per un'altra Pi"
  else echo "impronta $(impronta_pi), legata a $(cat "$LEGAME" 2>/dev/null)"; fi; }
scrivi_permessi_scatole() { # 1.2.0: dalle chiavi del ramo, o vuoto se la SD e' su un'altra Pi
  if pi_giusta; then rm -f "$SCAT/altra-pi"; else impronta_pi > "$SCAT/altra-pi.nuovo"; [ -s "$SCAT/altra-pi.nuovo" ] || echo "illeggibile" > "$SCAT/altra-pi.nuovo"; mv -f "$SCAT/altra-pi.nuovo" "$SCAT/altra-pi"; fi   # per il carosello 0.13.0
  if pi_giusta; then { echo "# aggiorna/permessi.txt - scritto dall'aggiornatore dalle chiavi della console $NUMERO nel ramo (scatole/chiavi/$NUMERO)."; giochi_con_chiave; } > "$PERMESSI.nuovo"
  else echo "# aggiorna/permessi.txt - VUOTO: questa SD (console $NUMERO) e' su una Pi che non e' la sua ($(perche_altra_pi))." > "$PERMESSI.nuovo"; fi
  if cmp -s "$PERMESSI.nuovo" "$PERMESSI"; then rm -f "$PERMESSI.nuovo"; return 1; fi
  mv -f "$PERMESSI.nuovo" "$PERMESSI"; return 0; }
permessi_accesi() { scatole_accese || grep -q '^permessi=si' "$MACCHINA" 2>/dev/null; }
permessi_righe() { [ -f "$PERMESSI" ] && sed 's/^[[:space:]]*//; s/[[:space:]]*$//' "$PERMESSI" | grep -v -e '^#' -e '^$'; }
permesso() { if scatole_accese; then pi_giusta && chiave_gioco "$1"; return; fi; permessi_accesi || return 0; permessi_righe | grep -q -x -F -e tutti -e "$1"; }     # permesso <id>
richiesto() { grep -q "^$1 " "$RICHIESTI" 2>/dev/null; }
chiedi() { richiesto "$1" || echo "$1 $(date +%F)" >> "$RICHIESTI"; }
togli_richiesta() { grep -v "^$1 " "$RICHIESTI" 2>/dev/null > "$RICHIESTI.nuovo"; mv -f "$RICHIESTI.nuovo" "$RICHIESTI"; }
richiesta_fallita() { awk -v i="$1" '$1 == i { print $3; exit }' "$RICHIESTI" 2>/dev/null; }
segna_fallita() { awk -v i="$1" -v m="$2" '$1 == i { print $1, $2, m; next } { print }' "$RICHIESTI" > "$RICHIESTI.nuovo" && mv -f "$RICHIESTI.nuovo" "$RICHIESTI"; }
richieste_aperte() { # "id data": chieste da questa console, non ancora approvate
  [ -f "$RICHIESTI" ] || return 0
  while read -r _ri _rd _rx; do [ -n "$_ri" ] && ! installato "$_ri" && ! permesso "$_ri" && echo "$_ri $_rd"; done < "$RICHIESTI"
  return 0
}

# chi sta usando la console: /run/zetha/stato lo scrive l'avviatore ("cosa=gioco id=eclisse pid=123")
avviatore() { sed -n 's/.*cosa=\([a-z]*\).*/\1/p' "$RUN/stato" 2>/dev/null; }
gioco_aperto() { [ "$(avviatore)" = gioco ] && sed -n 's/.*[[:space:]]id=\([a-z0-9-]*\).*/\1/p' "$RUN/stato" 2>/dev/null; }   # 1.0.2: " id=", non quello dentro "pid="
pid_avviato() { sed -n 's/.*pid=\([0-9]*\).*/\1/p' "$RUN/stato" 2>/dev/null; }
servizio_attivo() { [ -n "$BANCO" ] && { [ -z "$AGG_SERVIZIO_CADUTO" ]; return; }; systemctl is-active -q zetha-nativa; }
servizio_caduto() { [ -n "$BANCO" ] && { [ -n "$AGG_SERVIZIO_CADUTO" ]; return; }; systemctl is-failed -q zetha-nativa; }   # 1.0.5: caduto, non fermato apposta
quieto() { # il carosello e' sullo schermo e nessuno lo tocca da QUIETE secondi
  [ "$(avviatore)" = launcher ] || return 1
  aspetta_tv && return 1                                # 2.5.0
  _a=$(date +%s); _t1=$(stat -c %Y "$RUN/tocco" 2>/dev/null || echo 0); _t2=$(stat -c %Y "$RUN/stato" 2>/dev/null || echo 0)
  [ "$_t1" -gt "$_t2" ] && _t2=$_t1
  [ $((_a - _t2)) -ge "$QUIETE" ]
}
aspetta_tv() { # 2.5.0: il carosello e' acceso ma aspetta che la TV si faccia vedere
  [ -f "$RUN/aspetta-tv" ] || return 1; _tp=$(tr -cd '0-9' < "$RUN/aspetta-tv"); [ -n "$_tp" ] && kill -0 "$_tp" 2>/dev/null
}
ora_giusta() { [ -n "$BANCO" ] && return 0; [ "$(timedatectl show -p NTPSynchronized --value 2>/dev/null)" = yes ]; }

SEMPRESO=""
prendi_sem() { mkdir "$SEM" 2>/dev/null || return 1; echo "aggiornatore della console ($1), dalle $(date '+%H:%M:%S')" > "$SEM/chi"; SEMPRESO=1; }
lascia_sem() { [ -n "$SEMPRESO" ] && rm -rf "$SEM"; SEMPRESO=""; }
chi_sem() { cat "$SEM/chi" 2>/dev/null || echo "qualcun altro"; }

# risposta al carosello: righe chiave=valore, scritte tutte insieme. Il carosello 0.5.1 legge stato, messaggio, ora,
# ricarica, nuovo= e aggiorna= (sette campi separati da |); le altre righe (permessi=, generazione=, chiedi=,
# richiesto=) le salta: sono per il carosello che verra'.
RLISTA=""; RISPONDI=""
aggiungi() { RLISTA="${RLISTA:+$RLISTA
}$1"; }
risposta() { # risposta <stato> <messaggio> [ricarica]: solo quando lavora per il carosello (comando "richiesta")
  [ -n "$RISPONDI" ] && [ -d "$RUN" ] || return 0
  { echo "v=1"; echo "stato=$1"; echo "messaggio=$2"; echo "ora=$(date +%s)"; if [ -n "$R" ]; then echo "richiesta=$R"; fi; if [ -n "$3" ]; then echo "ricarica=1"; fi
    if [ -n "$RLISTA" ]; then printf '%s\n' "$RLISTA"; fi; } > "$RISP.tmp" && mv -f "$RISP.tmp" "$RISP"
}
scrivi_ultimo() { { echo "ora=$(date +%s)"; echo "esito=$1"; } > "$ULTIMO.tmp" && mv -f "$ULTIMO.tmp" "$ULTIMO"; }

# ------------------------------------------------------------------ il ramo
# ------------------------------------------------------------------ 2.6.0: la firma degli aggiornamenti (vedi in cima)
firma_accesa() { [ -n "$FIRMA_PUB" ]; }
firma_buono() { git -C "$REPO" rev-parse -q --verify refs/zetha/firmato 2>/dev/null; }   # l'ultimo commit firmato bene visto qui
firma_stato() { sed -n "s/^$1=//p" "$FIRMA_STATO" 2>/dev/null | head -1; }
# le righe dell'elenco: UGUALE alla funzione "corpo" di aggiorna/firma.sh (la prova controlla che lo restino)
firma_corpo() ( cd "$1" || exit 1
  find . \( -path ./.git -o -path ./FIRMA \) -prune -o -type f -print0 | LC_ALL=C sort -z | xargs -0 -r sha256sum || exit 1
  find . \( -path ./.git -o -path ./FIRMA \) -prune -o -type l -print | LC_ALL=C sort | while IFS= read -r _l; do printf 'L %s  %s\n' "$(readlink "$_l")" "$_l"; done )
firma_controlla() { # <cartella del deposito>: scrive l'esito in una riga; 0 solo se la firma e' buona
  _fd=$1/FIRMA; _ft=$A/.firma-lavoro; rm -rf "$_ft"; mkdir -p "$_ft" || { echo "NON CONTROLLATA: non riesco a scrivere in $A"; return 1; }
  if [ ! -f "$_fd/elenco.txt" ] || [ ! -f "$_fd/elenco.txt.firma" ]; then echo "MANCA: nel deposito non c'e' l'elenco firmato"; rm -rf "$_ft"; return 1; fi
  if ! [ "$(openssl version 2>/dev/null | sed -n 's/^OpenSSL \([0-9]*\)\..*/\1/p')" -ge 3 ] 2>/dev/null; then
    echo "NON CONTROLLABILE: su questa console openssl e' troppo vecchio (serve il 3.0)"; rm -rf "$_ft"; return 1; fi
  printf -- '-----BEGIN PUBLIC KEY-----\n%s\n-----END PUBLIC KEY-----\n' "$(printf '%s' "$FIRMA_PUB" | fold -w 64)" > "$_ft/pub.pem"
  if [ ${#FIRMA_PUB} = 60 ]; then _fo="-rawin"; else _fo="-rawin -digest sha256"; fi                 # 2.6.1: Ed25519 | RSA
  if [ "$(sed -n 1p "$_fd/elenco.txt")" != "zetha-firma 1" ] \
     || ! openssl pkeyutl -verify -pubin -inkey "$_ft/pub.pem" $_fo -in "$_fd/elenco.txt" -sigfile "$_fd/elenco.txt.firma" > /dev/null 2>&1; then
    echo "SBAGLIATA: l'elenco dei file non e' firmato con la chiave di ZETHA"; rm -rf "$_ft"; return 1; fi
  firma_corpo "$1" > "$_ft/corpo" 2>/dev/null; sed '1,/^--$/d' "$_fd/elenco.txt" > "$_ft/elenco"
  if ! cmp -s "$_ft/elenco" "$_ft/corpo"; then
    echo "SBAGLIATA: i file non sono quelli dell'elenco firmato (il primo diverso: $(diff "$_ft/elenco" "$_ft/corpo" | sed -n 's/^[<>] [^ ]* *//p' | head -1 | tr -cd 'A-Za-z0-9._/ -' | cut -c1-120))"; rm -rf "$_ft"; return 1; fi
  _fn=$(sed -n '1,/^--$/s/^numero=\([0-9]*\)$/\1/p' "$_fd/elenco.txt" | head -1); _fv=$(tr -cd '0-9' < "$FIRMA_NUMERO" 2>/dev/null)
  if [ -z "$_fn" ] || { [ -n "$_fv" ] && [ "$_fn" -lt "$_fv" ]; }; then
    echo "VECCHIA: l'elenco e' firmato bene ma e' piu' vecchio di uno gia' visto su questa console"; rm -rf "$_ft"; return 1; fi
  echo "$_fn" > "$FIRMA_NUMERO.nuovo" && mv -f "$FIRMA_NUMERO.nuovo" "$FIRMA_NUMERO"
  echo "buona (elenco del $(sed -n '1,/^--$/s/^data=//p' "$_fd/elenco.txt" | head -1 | tr -cd '0-9/: '))"; rm -rf "$_ft"; return 0; }
firma_ramo() { # il deposito e' a un commit mai controllato. 0 = si va avanti; 1 = (solo "rifiuta") qui non c'e' niente di firmato bene
  firma_accesa || return 0
  _fc=$(git -C "$REPO" rev-parse HEAD 2>/dev/null); FIRMA_FERMA=""
  _fe=$(firma_controlla "$REPO"); _fr=$?
  { echo "commit=$_fc"; echo "esito=$_fe"; } > "$FIRMA_STATO.nuovo" && mv -f "$FIRMA_STATO.nuovo" "$FIRMA_STATO"
  if [ $_fr = 0 ]; then git -C "$REPO" update-ref refs/zetha/firmato "$_fc" 2>> "$A/git-errori.txt"; rap "firma degli aggiornamenti: $_fe"; return 0; fi
  EVENTO=1
  if [ "$FIRMA_MODO" != rifiuta ]; then rap "ATTENZIONE, firma degli aggiornamenti $_fe. Per ora avviso soltanto: quello che c'e' nel deposito si installa lo stesso"; return 0; fi
  if _fb=$(firma_buono) && git -C "$REPO" checkout -q -f --detach "$_fb" 2>> "$A/git-errori.txt"; then
    git -C "$REPO" clean -q -f -d -x
    rap "ATTENZIONE, firma degli aggiornamenti $_fe. NON INSTALLO NIENTE del commit $(echo "$_fc" | cut -c1-7): il deposito sulla console torna all'ultimo commit firmato bene ($(echo "$_fb" | cut -c1-7))"; return 0; fi
  FIRMA_FERMA=1
  rap "ATTENZIONE, firma degli aggiornamenti $_fe. NON INSTALLO NIENTE: su questa console non e' ancora arrivato un commit firmato bene"; return 1; }
firma_testa() { # il deposito e' fermo allo stesso commit. 0 = si va avanti
  firma_accesa || return 0
  _fh=$(git -C "$REPO" rev-parse HEAD 2>/dev/null)
  if [ "$_fh" != "$(firma_stato commit)" ] && [ "$_fh" != "$(firma_buono)" ]; then firma_ramo; return; fi   # mai controllato (la prima volta con la chiave)
  [ "$FIRMA_MODO" != rifiuta ] || [ "$_fh" = "$(firma_buono)" ] || { FIRMA_FERMA=1; return 1; }; }
firma_riga() { # la riga di stato.txt
  if ! firma_accesa; then echo "firma degli aggiornamenti: spenta (questo aggiornatore non ha ancora la chiave di ZETHA)"; return; fi
  _fe=$(firma_stato esito)
  echo "firma degli aggiornamenti: ${_fe:-non ancora controllata}$([ "$FIRMA_MODO" = rifiuta ] && echo '; quello che non e'"'"' firmato bene non si installa' || echo '; per ora avviso soltanto')"; }

ramo_fresco() { _rf=$(tr -cd '0-9' 2>/dev/null < "$RUN/ramo-letto"); [ -n "$_rf" ] || return 1; _rf=$(($(date +%s) - _rf)); [ "$_rf" -ge 0 ] && [ "$_rf" -lt 600 ]; }   # 2.6.5
scarica_repo() { # porta $REPO all'ultimo commit del ramo: 0 fatto, 1 rete o errore (2.6.0: o niente di firmato bene, FIRMA_FERMA)
  [ -d "$REPO/.git" ] || return 1
  FIRMA_FERMA=""
  _r=$(timeout 60 git -C "$REPO" ls-remote origin "refs/heads/$RAMO" 2>> "$A/git-errori.txt" | cut -f1)
  [ -n "$_r" ] || return 1
  if [ -d "$RUN" ]; then date +%s > "$RUN/ramo-letto"; fi                            # 2.6.5: quando GitHub ha risposto l'ultima volta
  if [ "$_r" = "$(git -C "$REPO" rev-parse HEAD 2>/dev/null)" ]; then firma_testa; return; fi
  # 2.6.0: quel commit e' gia' stato scaricato, non era firmato bene e il deposito e' tornato all'ultimo buono: non lo riscarico ogni volta
  if firma_accesa && [ "$FIRMA_MODO" = rifiuta ] && [ "$_r" = "$(firma_stato commit)" ] && [ "$(git -C "$REPO" rev-parse HEAD 2>/dev/null)" = "$(firma_buono)" ]; then return 0; fi
  timeout 1800 git -C "$REPO" fetch -q --depth 1 origin "+refs/heads/$RAMO:refs/remotes/origin/$RAMO" 2>> "$A/git-errori.txt" || return 1
  git -C "$REPO" checkout -q -f --detach "origin/$RAMO" 2>> "$A/git-errori.txt" || return 1
  git -C "$REPO" clean -q -f -d -x
  rap "scaricato il ramo $RAMO: commit $(git -C "$REPO" rev-parse --short HEAD) del $(git -C "$REPO" log -1 --format=%cd --date=format:'%d/%m %H:%M')"
  firma_ramo
}
dopo_il_ramo() { # la tabella delle generazioni e i permessi di questa console, dal ramo alla console
  if [ -f "$REPO/generazioni.txt" ] && ! cmp -s "$REPO/generazioni.txt" "$GENQUI"; then cp "$REPO/generazioni.txt" "$GENQUI.nuovo" && mv -f "$GENQUI.nuovo" "$GENQUI"; fi
  if scatole_accese; then   # 1.1.0: i permessi sono le chiavi che il ramo ha per questa console
    [ -d "$REPO/scatole/chiavi" ] || return 0
    accetta_iscrizione                                                # 2.3.0 (lavoro D tappa 3)
    _ab=$(sed -n "s/^$NUMERO *| *\([0-9a-f]\{16\}\).*/\1/p" "$REPO/scatole/abbinamenti.txt" 2>/dev/null | head -1)   # 1.2.0
    if [ -n "$_ab" ] && [ "$_ab" != "$(cat "$LEGAME" 2>/dev/null)" ]; then
      echo "$_ab" > "$LEGAME.nuovo" && mv -f "$LEGAME.nuovo" "$LEGAME" && { rap "abbinamento della SD cambiato nel repo delle console: ora legata alla Pi $_ab"; EVENTO=1; }
    fi
    if scrivi_permessi_scatole; then
      if pi_giusta; then rap "giochi di questa console (chiavi nel ramo): $(permessi_righe | tr '\n' ' ')"; else rap "ATTENZIONE: questa SD e' su un'altra Pi ($(perche_altra_pi)): nessun gioco si apre"; fi; EVENTO=1; fi
    return 0
  fi
  # se nel ramo il file dei permessi di questa console non c'e', resta quello che c'e' qui (non si toglie per sbaglio)
  if [ -f "$REPO/permessi/$NOME.txt" ] && ! cmp -s "$REPO/permessi/$NOME.txt" "$PERMESSI"; then
    cp "$REPO/permessi/$NOME.txt" "$PERMESSI.nuovo" && mv -f "$PERMESSI.nuovo" "$PERMESSI" && { rap "permessi di questa console cambiati: ora $(permessi_righe | tr '\n' ' ')"; EVENTO=1; }
  fi
  return 0
}

# ------------------------------------------------------------------ 2.3.0: il lucchetto legato alla Pi (vedi in cima)
modulo_chiuso() { [ "$(od -An -tx1 -N8 "$1" 2>/dev/null | tr -d ' \n')" = 895a4c4b0d0a1a0a ]; }   # il segno di sistema/lucchetto.h
moduli_chiusi() { # 2.6.5: fra i file dati scrive quelli chiusi (lo stesso segno di modulo_chiuso: 89 5A 4C 4B 0D 0A | 1A 0A), con un programma solo
  [ $# -gt 0 ] || return 0
  LC_ALL=C awk 'FNR == 1 { p = $0 } FNR == 2 { if (p == "\211ZLK\r" && $0 == "\032") print FILENAME; nextfile }' "$@" 2>/dev/null; }
tutti_chiusi() { # 0 = ogni giochi/*/gioco.so installato e' chiuso. Un file vuoto, strano o che non si legge conta come NON chiuso
  set -- "$BASE"/giochi/*/gioco.so; [ -f "$1" ] || return 1
  [ "$(moduli_chiusi "$@" | wc -l)" = $# ]; }
ha_lucchetto() { _hv=$(ver_gm "$1"); [ -n "$_hv" ] && ! maggiore 2.49.0 "$_hv"; }   # a un motore di prima "--lucchetto" non si chiede nemmeno
lucchetto_di() { # <programma del motore>: si | prova | no; niente se e' un motore di prima del 2.49.0
  if [ -n "$M_LUC" ] && in_tavola "$M_LUC" "$1"; then [ -z "$VAL" ] || echo "$VAL"; return 0; fi
  ha_lucchetto "$1" || return 0
  GM_SENZA_MESSAGGIO=1 "$1" --lucchetto 2>/dev/null | sed -n 's/^lucchetto=//p' | head -1; }
lucchetto_impronta() { ha_lucchetto "$1" || return 0; GM_SENZA_MESSAGGIO=1 "$1" --lucchetto 2>/dev/null | sed -n 's/^impronta=//p' | head -1; }   # di questa Pi, con quel programma
lucchetto_acceso() { # <programma del motore>: 0 = con lui i giochi di questa console si chiudono per questa Pi
  [ -x "$1" ] || return 1
  case "$(lucchetto_di "$1")" in
    si) return 0 ;;
    prova) [ -n "$BANCO" ] && [ -n "$AGG_LUCCHETTO_PROVA" ] ;;      # il segreto di prova vale solo nelle prove al banco
    *) return 1 ;;
  esac; }
chiudi_modulo() { # <programma del motore> <modulo> [senza-prova]: lo chiude SUL POSTO. 0 chiuso (o lo era gia'), 1 resta com'era
  modulo_chiuso "$2" && return 0
  rm -f "$2.chiuso"
  GM_SENZA_MESSAGGIO=1 "$1" --chiudi "$2" "$2.chiuso" > /dev/null 2>&1 && modulo_chiuso "$2.chiuso" || { rm -f "$2.chiuso"; return 1; }
  if [ "$3" != senza-prova ]; then GM_SENZA_MESSAGGIO=1 "$1" --controlla "$2.chiuso" > /dev/null 2>&1 || { rm -f "$2.chiuso"; return 1; }; fi
  chmod --reference="$2" "$2.chiuso" 2>/dev/null; touch -r "$2" "$2.chiuso" 2>/dev/null
  mv -f "$2.chiuso" "$2"; }
modulo_elf() { [ "$(od -An -tx1 -N4 "$1" 2>/dev/null | tr -d ' \n')" = 7f454c46 ]; }   # un programma in chiaro
chiudi_installati() { # all'inizio di ogni controllo: i moduli di gioco in chiaro sulla console si chiudono per questa Pi
  [ -f "$INCORSO" ] && return 0
  _lc=""; _ln=""; _lv=""; _lp=""; _lgm=""; _la=$(gioco_aperto); if tutti_chiusi; then _ltu=1; else _ltu=""; fi   # 2.6.5
  for _n in $(gen_numeri); do
    _lg=$(gm_di "$_n"); lucchetto_acceso "$_lg" || continue
    _lgm=$_lg
    [ -n "$_ltu" ] || for _m in $(giochi_modulo "$_n"); do
      [ "$_m" = "$_la" ] && continue                                   # il gioco aperto adesso: al controllo dopo
      _lf="$BASE/giochi/$_m/gioco.so"
      if ! modulo_chiuso "$_lf"; then if chiudi_modulo "$_lg" "$_lf"; then _lc="$_lc $_m"; else _ln="$_ln $_m"; fi; fi
    done
    if repo_pronto; then for _lf in "$(sorgenti "$_n")"/fatti/*.so; do [ -f "$_lf" ] || continue; rm -f "$_lf"; _lv=$((${_lv:-0} + 1)); done; fi
  done
  # le copie di prima (giochi/<id>/gioco.so.prima, e i giochi messi da parte dall'ultimo passaggio d'interfaccia in
  # aggiorna/prima/): sono di un'altra versione e possono non aprirsi piu' col motore di adesso, quindi si chiudono senza
  # riprovarle (gm --chiudi rilegge dal disco quello che ha scritto e lo confronta col file vero prima di dire "bene")
  if [ -n "$_lgm" ]; then
    find "$BASE/giochi" "$A/prima" -type f \( -name 'gioco.so.prima' -o -path "$A/prima/*/gioco.so" \) 2>/dev/null > "$A/lucchetto-elenco.tmp"
    while read -r _lf; do
      modulo_chiuso "$_lf" && continue; modulo_elf "$_lf" || continue
      [ -n "$_la" ] && [ "$_lf" = "$BASE/giochi/$_la/gioco.so.prima" ] && continue
      if chiudi_modulo "$_lgm" "$_lf" senza-prova; then _lp=$((${_lp:-0} + 1)); else _ln="$_ln ${_lf#$BASE/}"; fi
    done < "$A/lucchetto-elenco.tmp"
    rm -f "$A/lucchetto-elenco.tmp"
  fi
  if [ -n "$_lc" ] || [ -n "$_lv" ] || [ -n "$_lp" ]; then sync; EVENTO=1; fi
  if [ -n "$_lc" ]; then rap "CHIUSI PER QUESTA PI (lucchetto): $(echo $_lc | wc -w) giochi installati adesso stanno chiusi sulla SD e si aprono solo qui:$_lc"; fi
  if [ -n "$_lp" ]; then rap "CHIUSE PER QUESTA PI (lucchetto): $_lp copie di prima dei giochi (gioco.so.prima, aggiorna/prima)"; fi
  if [ -n "$_lv" ]; then rap "PULITO (lucchetto): tolti $_lv moduli in chiaro rimasti fra i sorgenti (sorgenti/comune*/fatti)"; fi
  if [ -n "$_ln" ] && [ "$_ln" != "$(cat "$A/lucchetto-non-chiusi" 2>/dev/null)" ]; then rap "ATTENZIONE lucchetto: non sono riuscito a chiudere (restano in chiaro e si aprono come prima):$_ln"; EVENTO=1; fi
  if [ -n "$_ln" ]; then echo "$_ln" > "$A/lucchetto-non-chiusi"; else rm -f "$A/lucchetto-non-chiusi"; fi
  return 0
}
lucchetto_riga() { # la riga di stato.txt
  _rt=0; _rc=0; _rs=""; _rx="$NL$(moduli_chiusi "$BASE"/giochi/*/gioco.so)$NL"; tavola_gen     # 2.6.5
  for _n in $(gen_numeri); do
    _rg=$(gm_di "$_n"); [ -x "$_rg" ] || continue
    _rl=$(lucchetto_di "$_rg"); _rs="$_rs generazione $_n: ${_rl:-il motore non lo ha};"
    for _m in $(giochi_inst); do
      in_tavola "$T_AVVIO" "$_m"; [ -n "$VAL" ] && [ -L "$BASE/giochi/$_m/$VAL" ] && [ -f "$BASE/giochi/$_m/gioco.so" ] || continue
      in_tavola "$T_GEN" "$_m"; [ "$VAL" = "$_n" ] || continue
      _rt=$((_rt + 1)); case "$_rx" in *"$NL$BASE/giochi/$_m/gioco.so$NL"*) _rc=$((_rc + 1));; esac
    done
  done
  echo "lucchetto legato alla Pi:${_rs:- nessun motore} giochi chiusi per questa Pi: $_rc su $_rt$(if scatole_accese; then if chiave_chiusa; then if chiave_si_apre; then echo '; chiave della console: chiusa per questa Pi'; else echo "; chiave della console: CHIUSA PER UN'ALTRA PI (qui non si apre)$([ -f "$SCAT/console.key.nuova" ] && echo '; NUOVA ISCRIZIONE CHIESTA, aspetta Andrea')"; fi; else echo '; chiave della console: in chiaro'; fi; fi)"
}

# ------------------------------------------------------------------ giochi: compilare e mettere nel carosello
tutti_si_aprono() { # tutti_si_aprono <programma del motore> <generazione>: i moduli installati di quella generazione si aprono con lui?
  _male=""
  for _a in $(giochi_modulo "$2"); do GM_SENZA_MESSAGGIO=1 "$1" --controlla "$BASE/giochi/$_a/gioco.so" > /dev/null 2>&1 || _male="$_male $_a"; done
  [ -z "$_male" ] || { echo "non si aprono:$_male"; return 1; }
}
compila_gioco() { # <radice dei sorgenti> <cartella del motore> <id> <include di raylib> <programma del motore>: esce <radice>/fatti/<id>.so
  mkdir -p "$1/fatti"; rm -f "$1/fatti/$3.so"
  if [ -f "$1/giochi/$3/gioco.so" ] && [ ! -f "$1/giochi/$3/costruisci.sh" ]; then   # 2.0.0: un gioco pronto non si compila
    _cv=$(grep -a -o 'ZETHA-GIOCO generazione=[0-9]* costruito=[0-9][0-9.]*' "$1/giochi/$3/gioco.so" | head -1 | sed 's/.*costruito=//'); _mv=$(ver_gm "$5")
    : > "$1/fatti/compila-$3.txt"
    if [ -f "$REPO/giochi/$3/pronto.txt" ] && [ "$(impronta_file "$1/giochi/$3/gioco.so")" != "$(pronto_campo sha256 "$REPO/giochi/$3/pronto.txt")" ]; then
      echo "ERRORE: il gioco pronto non ha l'impronta scritta nel ramo (giochi/$3/pronto.txt): non lo uso" >> "$1/fatti/compila-$3.txt"; return 1; fi
    if [ -z "$_cv" ] || [ -z "$_mv" ] || maggiore "$_cv" "$_mv"; then
      echo "ERRORE: il gioco pronto e' compilato per il motore ${_cv:-?}, sulla console c'e' il ${_mv:-?}: non lo installo" >> "$1/fatti/compila-$3.txt"; return 1; fi
    cp "$1/giochi/$3/gioco.so" "$1/fatti/$3.so" || return 1
  else
    nice -n 10 sh "$1/$2/costruisci-gioco.sh" "$1/giochi/$3" "$4" "$1/fatti/$3.so" $OPZ > "$1/fatti/compila-$3.txt" 2>&1
  fi
  [ -f "$1/fatti/$3.so" ] || return 1
  GM_SENZA_MESSAGGIO=1 "$5" --controlla "$1/fatti/$3.so" >> "$1/fatti/compila-$3.txt" 2>&1 || { rm -f "$1/fatti/$3.so"; return 1; }
}
metti_gioco() { # <radice dei sorgenti> <cartella del motore> <id> [senza-dati]: mette nel carosello il modulo gia' compilato
  MG="$1/giochi/$3"; MD="$BASE/giochi/$3"; MP=$(campo avvio "$MG/gioco.json")
  [ -n "$MP" ] && [ -f "$1/fatti/$3.so" ] || return 1
  mkdir -p "$MD"
  if [ "$4" != senza-dati ] && [ -d "$MG/dati" ]; then rm -rf "$MD/dati.nuovi"; cp -r "$MG/dati" "$MD/dati.nuovi" || { rm -rf "$MD/dati.nuovi"; return 1; }; fi
  cp "$1/fatti/$3.so" "$MD/gioco.so.nuovo" || { rm -rf "$MD/dati.nuovi"; return 1; }
  # 2.3.0: il modulo nuovo si chiude per questa Pi prima di andare al suo posto; se non riesce resta in chiaro, come prima
  if lucchetto_acceso "$BASE/$2/gm"; then chiudi_modulo "$BASE/$2/gm" "$MD/gioco.so.nuovo" || log "lucchetto: $3 non chiuso (resta in chiaro, lo riprova il controllo dopo)"; fi
  # il programma intero di prima (motore dentro) resta accanto, una volta sola
  if [ -f "$MD/$MP" ] && [ ! -L "$MD/$MP" ] && [ ! -f "$MD/$MP.prima-motore-comune" ]; then cp -p "$MD/$MP" "$MD/$MP.prima-motore-comune" && ver_gioco_inst "$3" > "$MD/$MP.prima-motore-comune.versione"; fi
  if [ -f "$MD/gioco.so" ]; then cp -p "$MD/gioco.so" "$MD/gioco.so.prima"; fi
  mv "$MD/gioco.so.nuovo" "$MD/gioco.so" || return 1
  [ "$AGG_PROVA_MUORI" = dopo-il-modulo ] && exit 99          # solo per la prova al banco: come se andasse via la corrente qui
  if [ -d "$MD/dati.nuovi" ]; then rm -rf "$MD/dati"; mv "$MD/dati.nuovi" "$MD/dati"; fi
  cp "$MG/gioco.json" "$MD/gioco.json.nuovo" && mv "$MD/gioco.json.nuovo" "$MD/gioco.json" || return 1
  rm -f "$MD/$MP.collegamento"; ln -s "../../$2/gm" "$MD/$MP.collegamento" && mv -T "$MD/$MP.collegamento" "$MD/$MP" || return 1
  sync
}
impronta_cartella() { [ -d "$1" ] && (cd "$1" && find . -type f -print0 | sort -z | xargs -0 -r sha256sum) | sha256sum | cut -c1-16; }

# ------------------------------------------------------------------ installazioni: 0 fatto, 1 errore, 2 rimandato
metti_sorgenti_motore() { # <cartella di lavoro con dentro $C e sistema>: diventano i sorgenti della generazione
  mkdir -p "$SG"; rm -rf "$SG/$C.nuovo" "$SG/sistema.nuovo"
  cp -a "$1/$C" "$SG/$C.nuovo" && cp -a "$1/sistema" "$SG/sistema.nuovo" && rm -rf "$SG/$C" "$SG/sistema" && mv "$SG/$C.nuovo" "$SG/$C" && mv "$SG/sistema.nuovo" "$SG/sistema"
}
installa_motore() { # <generazione> <modo: auto | mano>
  GEN=$1; C=$(gen_cartella "$GEN"); nuova=$(ver_motore_repo "$GEN"); vecchia=$(ver_motore_inst "$GEN"); SG=$(sorgenti "$GEN"); INC=$(raylib_inc "$GEN"); LIB=$(raylib_lib "$GEN")
  NM="motore $nuova"; [ "$GEN" = 1 ] || NM="motore $nuova (generazione $GEN)"
  PRONTO=""; COME="compilato in"; if motore_pronto "$GEN"; then PRONTO=1; COME="gia' compilato, installato in"; fi      # 2.0.0
  [ -n "$C" ] && [ -n "$nuova" ] && { [ -n "$PRONTO" ] || [ -f "$REPO/$C/costruisci-motore.sh" ]; } || { rap "ERRORE motore della generazione $GEN: nel ramo $RAMO non c'e'"; return 1; }
  [ -n "$PRONTO" ] || { [ -f "$LIB" ] && [ -f "$INC/raylib.h" ]; } || { rap "ERRORE $NM: sulla console manca raylib ($LIB e $INC/raylib.h)"; return 1; }
  [ "$2" = auto ] && [ -n "$(gioco_aperto)" ] && { rap "RIMANDATO $NM: c'e' un gioco aperto"; return 2; }
  L=$A/lavoro/motore-g$GEN; rm -rf "$L"; mkdir -p "$L"
  T0=$(date +%s)
  if [ -n "$PRONTO" ]; then
    risposta lavoro "Installo il motore $nuova"
    mkdir -p "$L/$C" && cp "$REPO/$C/gm" "$L/gm" && chmod 755 "$L/gm" || { rap "ERRORE $NM: programma pronto non copiato"; return 1; }
    [ "$(impronta_file "$L/gm")" = "$(pronto_campo sha256 "$REPO/$C/pronto.txt")" ] || { rap "ERRORE $NM: il programma pronto del ramo non ha l'impronta scritta accanto ($C/pronto.txt): non lo uso; sulla console non e' cambiato niente"; return 1; }
    if [ -f "$REPO/$C/gioco-modulo.sh" ]; then cp "$REPO/$C/gioco-modulo.sh" "$L/$C/gioco-modulo.sh"; fi
  else
    risposta lavoro "Compilo il motore $nuova (circa mezzo minuto)"
    cp -a "$REPO/$C" "$L/$C" && cp -a "$REPO/sistema" "$L/sistema" || { rap "ERRORE $NM: sorgenti non copiati"; return 1; }
    nice -n 15 sh "$L/$C/costruisci-motore.sh" "$INC" "$LIB" "$L/gm" $OPZ -- $LIBRERIE > "$L/compila.txt" 2>&1
    [ -x "$L/gm" ] || { rap "ERRORE $NM: non compila; sulla console non e' cambiato niente"; grep -E 'error|undefined|multiple' "$L/compila.txt" | tail -6 | sed 's/^/   /' >> "$RAP"; return 1; }
  fi
  "$L/gm" --versione 2>/dev/null | grep -q "programma $nuova," || { rap "ERRORE motore: il programma $([ -n "$PRONTO" ] && echo pronto || echo compilato) non dice la versione $nuova ($("$L/gm" --versione 2>&1 | head -1))"; return 1; }
  # 2.3.0: se il motore di adesso chiude i giochi per questa Pi, quello nuovo deve avere LO STESSO lucchetto (stesso segreto:
  # stessa impronta della Pi). Se no i giochi chiusi non si aprirebbero piu', e il passaggio qui sotto li rimetterebbe in chiaro.
  if [ -n "$vecchia" ] && lucchetto_acceso "$BASE/$C/gm" && [ "$(lucchetto_impronta "$L/gm")" != "$(lucchetto_impronta "$BASE/$C/gm")" ]; then
    rap "ERRORE $NM: il programma nuovo non ha il lucchetto di questa console (dice: $(lucchetto_di "$L/gm" | grep . || echo niente)): non lo installo; sulla console non e' cambiato niente"; return 1
  fi
  if [ -n "$vecchia" ] && ! T=$(tutti_si_aprono "$L/gm" "$GEN"); then
    log "$NM: col motore nuovo i giochi installati $T: passaggio d'interfaccia"
    passaggio "$2"; return $?
  fi
  [ "$2" = auto ] && [ -n "$(gioco_aperto)" ] && { rap "RIMANDATO $NM: si e' aperto un gioco"; return 2; }
  P=$A/prima/$C; rm -rf "$P"; mkdir -p "$P"
  if [ -n "$vecchia" ]; then
    cp -p "$BASE/$C/gm" "$P/gm" || { rap "ERRORE motore: non riesco a mettere da parte quello di adesso"; return 1; }
    if [ -z "$PRONTO" ]; then if [ -d "$SG/$C" ]; then cp -a "$SG/$C" "$P/sorgenti-motore"; fi; if [ -d "$SG/sistema" ]; then cp -a "$SG/sistema" "$P/sorgenti-sistema"; fi; fi
  fi
  echo "${vecchia:-nessuna}" > "$P/versione"
  mkdir -p "$BASE/$C"
  cp "$L/gm" "$BASE/$C/gm.nuovo" && mv -f "$BASE/$C/gm.nuovo" "$BASE/$C/gm" || { rap "ERRORE motore: non copiato; sulla console non e' cambiato niente"; return 1; }
  [ -n "$PRONTO" ] || metti_sorgenti_motore "$L" || { rimetti_motore; rap "ERRORE $NM: sorgenti non copiati. Rimesso il motore di prima."; return 1; }
  if [ -f "$L/$C/gioco-modulo.sh" ]; then cp "$L/$C/gioco-modulo.sh" "$BASE/$C/gioco-modulo.sh.nuovo" && mv -f "$BASE/$C/gioco-modulo.sh.nuovo" "$BASE/$C/gioco-modulo.sh"; fi
  sync
  if ! T=$(tutti_si_aprono "$BASE/$C/gm" "$GEN"); then
    rimetti_motore; rap "ERRORE $NM: dopo l'installazione i giochi $T. Rimesso il motore di prima ($(ver_motore_inst "$GEN"))."; return 1
  fi
  if [ -n "$vecchia" ]; then rap "INSTALLATO motore$([ "$GEN" = 1 ] || echo " della generazione $GEN"): $vecchia -> $nuova ($COME $(( $(date +%s) - T0 )) s); tutti i suoi giochi installati si aprono. Prove con lo schermo non fatte."
  else rap "INSTALLATO motore della generazione $GEN: $nuova, nuovo su questa console, in $BASE/$C ($COME $(( $(date +%s) - T0 )) s)"; fi
  rm -rf "$L"; return 0
}
rimetti_motore() { # usa C e SG di installa_motore
  P=$A/prima/$C; [ -x "$P/gm" ] || return 1
  cp -p "$P/gm" "$BASE/$C/gm.torna" && mv -f "$BASE/$C/gm.torna" "$BASE/$C/gm"
  if [ -d "$P/sorgenti-motore" ]; then rm -rf "$SG/$C"; cp -a "$P/sorgenti-motore" "$SG/$C"; fi
  if [ -d "$P/sorgenti-sistema" ]; then rm -rf "$SG/sistema"; cp -a "$P/sorgenti-sistema" "$SG/sistema"; fi
  sync
}
passaggio() { # <modo>: il motore nuovo della generazione GEN e' gia' compilato in $L/gm; i giochi di quella generazione non si aprono con lui
  S=$A/lavoro/passaggio-g$GEN; rm -rf "$S"; mkdir -p "$S/giochi" "$S/fatti"
  cp -a "$REPO/$C" "$S/$C" && { [ ! -d "$REPO/sistema" ] || cp -a "$REPO/sistema" "$S/sistema"; } || { rap "ERRORE $NM: sorgenti non copiati"; return 1; }
  if [ -n "$PRONTO" ]; then risposta lavoro "Motore $nuova: prendo tutti i giochi gia' pronti per lui"; else risposta lavoro "Motore $nuova: ricompilo tutti i giochi (qualche minuto)"; fi
  DALRAMO=""; QUANTI=0; LISTA=$(giochi_modulo "$GEN")
  for pg in $LISTA; do
    fatto=""
    if [ -z "$PRONTO" ] && [ -d "$SG/giochi/$pg" ]; then      # 2.0.0: col motore pronto i giochi si prendono pronti dal ramo
      cp -a "$SG/giochi/$pg" "$S/giochi/$pg"
      compila_gioco "$S" "$C" "$pg" "$INC" "$L/gm" && fatto=suoi
    fi
    # 2.0.0: col motore pronto, lo stesso gioco nella stessa versione (solo rifatto per il motore nuovo) si prende anche con la voce 'giochi' spenta
    if [ -z "$fatto" ] && { [ "$GIO" = 1 ] || [ "$1" = mano ] || { [ -n "$PRONTO" ] && [ "$(ver_gioco_inst "$pg")" = "$(ver_gioco_repo "$pg")" ]; }; } && [ -f "$REPO/giochi/$pg/gioco.json" ] && [ "$(gen_gioco_repo "$pg")" = "$GEN" ] && [ -z "$(blocco "gioco:$pg")" ] && permesso "$pg" \
       && ! maggiore "$(ver_gioco_inst "$pg")" "$(ver_gioco_repo "$pg")"; then
      [ -f "$S/fatti/compila-$pg.txt" ] && mv -f "$S/fatti/compila-$pg.txt" "$S/fatti/compila-$pg-suoi.txt"
      rm -rf "$S/giochi/$pg"; copia_gioco_ramo "$pg" "$S/giochi/$pg" && \
      compila_gioco "$S" "$C" "$pg" "$INC" "$L/gm" && { fatto=ramo; DALRAMO="$DALRAMO $pg"; }
    fi
    [ -n "$fatto" ] || { rap "FERMATO $NM: e' cambiata l'interfaccia dei giochi e $(titolo_gioco "$pg") non si compila col motore nuovo (ne' con i suoi sorgenti ne' con quelli del ramo, o la voce 'giochi' e' spenta). Sulla console non e' cambiato niente."; tail -n 4 "$S/fatti/compila-$pg.txt" 2>/dev/null | sed 's/^/   /' >> "$RAP"; return 1; }
    QUANTI=$((QUANTI + 1))
  done
  [ "$1" = auto ] && [ -n "$(gioco_aperto)" ] && { rap "RIMANDATO $NM (passaggio d'interfaccia): si e' aperto un gioco"; return 2; }
  # tutto quello che si cambia resta da parte
  P=$A/prima/$C-passaggio; rm -rf "$P"; mkdir -p "$P/giochi"
  cp -p "$BASE/$C/gm" "$P/gm" || { rap "ERRORE motore: non riesco a mettere da parte quello di adesso"; return 1; }
  for pg in $LISTA; do cp -a "$BASE/giochi/$pg" "$P/giochi/$pg" || { rap "ERRORE: non riesco a mettere da parte $pg"; return 1; }; done
  echo "$vecchia" > "$P/versione"
  echo "passaggio $GEN" > "$INCORSO"; sync
  cp "$L/gm" "$BASE/$C/gm.nuovo" && mv -f "$BASE/$C/gm.nuovo" "$BASE/$C/gm" || { rm -f "$INCORSO"; rap "ERRORE motore: non copiato; sulla console non e' cambiato niente"; return 1; }
  for pg in $LISTA; do
    DATI=""; [ "$(impronta_cartella "$S/giochi/$pg/dati")" = "$(impronta_cartella "$BASE/giochi/$pg/dati")" ] && DATI=senza-dati
    metti_gioco "$S" "$C" "$pg" $DATI || { rimetti_passaggio; rap "ERRORE $NM: $(titolo_gioco "$pg") non installato nel passaggio d'interfaccia. Rimessi motore e giochi di prima."; return 1; }
  done
  sync
  if ! T=$(tutti_si_aprono "$BASE/$C/gm" "$GEN"); then rimetti_passaggio; rap "ERRORE $NM: dopo il passaggio d'interfaccia i giochi $T. Rimessi motore e giochi di prima ($(ver_motore_inst "$GEN"))."; return 1; fi
  rm -f "$INCORSO"
  # solo adesso i sorgenti della console diventano quelli nuovi (prima restano da parte quelli vecchi)
  if [ -n "$PRONTO" ]; then for pg in $LISTA; do rm -rf "$SG/giochi/$pg"; done      # 2.0.0: dei pezzi pronti non resta nessuna copia fra i sorgenti
  else
    if [ -d "$SG/$C" ]; then cp -a "$SG/$C" "$P/sorgenti-motore"; fi; if [ -d "$SG/sistema" ]; then cp -a "$SG/sistema" "$P/sorgenti-sistema"; fi
    metti_sorgenti_motore "$S"; mkdir -p "$SG/giochi"
    for pg in $LISTA; do rm -rf "$SG/giochi/$pg"; cp -a "$S/giochi/$pg" "$SG/giochi/$pg"; done
  fi
  if [ -f "$S/$C/gioco-modulo.sh" ]; then cp "$S/$C/gioco-modulo.sh" "$BASE/$C/gioco-modulo.sh"; fi
  for pg in $DALRAMO; do segna "gioco:$pg" "$(impronta "gioco:$pg")" passaggio-interfaccia; done
  rap "INSTALLATO motore$([ "$GEN" = 1 ] || echo " della generazione $GEN"): ${vecchia:-?} -> $nuova con PASSAGGIO D'INTERFACCIA: $QUANTI giochi $([ -n "$PRONTO" ] && echo "rimessi, gia' compilati per il" || echo "ricompilati col") motore nuovo$([ -n "$DALRAMO" ] && echo ", presi dal ramo:$DALRAMO"); tutti si aprono. Prove con lo schermo non fatte."
  rm -rf "$L" "$S"; return 0
}
rimetti_passaggio() {
  P=$A/prima/$C-passaggio; [ -x "$P/gm" ] || return 1
  cp -p "$P/gm" "$BASE/$C/gm.torna" && mv -f "$BASE/$C/gm.torna" "$BASE/$C/gm"
  for pg in $(ls "$P/giochi"); do rm -rf "$BASE/giochi/$pg.torna"; cp -a "$P/giochi/$pg" "$BASE/giochi/$pg.torna" && rm -rf "$BASE/giochi/$pg" && mv "$BASE/giochi/$pg.torna" "$BASE/giochi/$pg"; done
  sync; rm -f "$INCORSO"
}
porta_motore_per() { # <id del gioco> <modo: auto | mano | chiesto>: 0 il motore che serve al gioco c'e'; 1 errore; 2 rimandato; 3 adesso non si puo'
  PG=$(motore_da_portare "$1"); [ -n "$PG" ] || return 0
  PP=$(gen_pezzo "$PG"); PI=$(impronta "$PP"); PM=$2
  if [ "$PM" != mano ]; then
    [ "$PM" = chiesto ] || [ "$SIS" = 1 ] || return 3                                        # da solo il sistema non si tocca
    [ "$(visto "$PP")" = "$PI" ] && [ "$(nota_visto "$PP")" = errore ] && return 3            # gia' provato: non compila
    PM=auto
  fi
  installa_motore "$PG" "$PM"; PE=$?
  case $PE in
    0) segna "$PP" "$PI" installato-per-un-gioco; EVENTO=1; return 0 ;;
    2) return 2 ;;
    *) [ "$PM" = auto ] && segna "$PP" "$PI" errore; EVENTO=1; return 1 ;;
  esac
}

riavvia_carosello() { # chiude il carosello: l'avviatore lo riapre (programma nuovo). 0 = ripartito e acceso da 3 secondi
  if [ -n "$BANCO" ]; then [ -n "$AGG_RIAVVIA" ] && sh -c "$AGG_RIAVVIA"; return $?; fi
  _vecchio=$(pid_avviato)
  [ "$(avviatore)" = launcher ] && [ -n "$_vecchio" ] && kill -TERM "$_vecchio" 2>/dev/null
  _i=0
  while [ $_i -lt "$ATTESA_CAR" ]; do
    sleep 1; _i=$((_i + 1))
    [ "$(avviatore)" = launcher ] || continue
    _nuovo=$(pid_avviato); [ -n "$_nuovo" ] && [ "$_nuovo" != "$_vecchio" ] || continue
    if [ "$(cut -d' ' -f1 "$RUN/pronto" 2>/dev/null)" = "$_nuovo" ]; then sleep 3; kill -0 "$_nuovo" 2>/dev/null && return 0; fi
  done
  return 1
}
# 1.0.5: al banco AGG_RIACCENDI dice alla prova che la console sarebbe stata riaccesa (sulla console chiude anche un gioco aperto)
riaccendi_console() { if [ -n "$BANCO" ]; then if [ -n "$AGG_RIACCENDI" ]; then sh -c "$AGG_RIACCENDI"; fi; return 0; fi
  rm -f "$RUN/pronto"; systemctl reset-failed zetha-nativa 2>/dev/null; systemctl restart zetha-nativa; sleep 12; }
rimetti_carosello() { # 1.0.5 (prima stava dentro installa_carosello): rimette il carosello messo da parte in aggiorna/prima/carosello
  _p=$A/prima/carosello; _l=$BASE/launcher/launcher
  [ -f "$_p/launcher" ] || return 1
  cp -p "$_p/launcher" "$_l.torna" && mv -f "$_l.torna" "$_l" || return 1
  if [ -f "$BASE/launcher/launcher-carosello" ]; then cp -p "$_l" "$BASE/launcher/launcher-carosello"; fi
  if [ -d "$_p/dati" ]; then rm -rf "$BASE/launcher/dati"; cp -a "$_p/dati" "$BASE/launcher/dati"; fi
  sync
}
carosello_vivo() { # 1.0.5: 0 = sullo schermo c'e' il carosello partito davvero (ha scritto "pronto"), o un gioco aperto da lui
  [ "$(avviatore)" = gioco ] && return 0
  [ "$(avviatore)" = launcher ] || return 1
  _cp=$(pid_avviato); [ -n "$_cp" ] && [ "$(cut -d' ' -f1 "$RUN/pronto" 2>/dev/null)" = "$_cp" ] && kill -0 "$_cp" 2>/dev/null
}
da_confermare() { # 1.0.5: <nuova> <vecchia>: il carosello nuovo partira' quando il gioco finisce; lo guarda il controllo dopo
  { echo "nuova=$1"; echo "vecchia=$2"; echo "ora=$(date +%s)"; } > "$DACONF.tmp" && mv -f "$DACONF.tmp" "$DACONF"
}
conferma_carosello() { # 1.0.5: il carosello installato con un gioco aperto e' partito, a gioco finito?
  [ -f "$DACONF" ] || return 0
  _cn=$(sed -n 's/^nuova=//p' "$DACONF" | head -1)
  [ "$(ver_carosello_inst)" = "$_cn" ] || { rm -f "$DACONF"; return 0; }       # nel frattempo e' cambiato: niente da guardare
  [ -n "$(gioco_aperto)" ] && { log "carosello $_cn da confermare: c'e' ancora un gioco aperto"; return 0; }
  aspetta_tv && { log "carosello $_cn da confermare: aspetta la TV"; return 0; }      # 2.5.0
  if servizio_attivo; then
    _i=0
    while :; do
      if carosello_vivo; then rm -f "$DACONF"; rap "carosello $_cn CONFERMATO: e' partito dopo il gioco"; EVENTO=1; return 0; fi
      [ $_i -ge "$ATTESA_CAR" ] && break
      sleep 1; _i=$((_i + 1))
    done
  elif ! servizio_caduto; then log "carosello $_cn da confermare: la console nativa e' ferma (forse una prova dal PC): rimando"; return 0
  fi
  [ -n "$SEMPRESO" ] || prendi_sem "carosello da confermare" || { log "carosello $_cn da confermare: occupata da $(chi_sem)"; return 0; }
  [ -n "$(gioco_aperto)" ] && { log "carosello $_cn da confermare: si e' aperto un gioco"; return 0; }
  if rimetti_carosello; then
    riaccendi_console
    rap "ERRORE carosello $_cn: dopo il gioco non e' partito. Rimesso quello di prima ($(ver_carosello_inst)) e riaccesa la console; adesso sullo schermo: $(avviatore)"
  else rap "ERRORE carosello $_cn: dopo il gioco non e' partito e non riesco a rimettere quello di prima"; fi
  rm -f "$DACONF"; EVENTO=1
}
installa_carosello() { # <modo>
  nuova=$(ver_carosello_repo); vecchia=$(ver_carosello_inst); LCH=$BASE/launcher/launcher
  CPRONTO=""; CCOME="compilato in"; if carosello_pronto; then CPRONTO=1; CCOME="gia' compilato, installato in"; fi      # 2.0.0
  for f in $([ -n "$CPRONTO" ] && echo launcher/launcher || echo "lib/libraylib.a include/raylib.h launcher/launcher"); do [ -e "$BASE/$f" ] || { rap "ERRORE carosello $nuova: sulla console manca $BASE/$f"; return 1; }; done
  servizio_attivo || { rap "RIMANDATO carosello $nuova: la console nativa non e' accesa (forse c'e' una prova dal PC)"; return 2; }
  aspetta_tv && { rap "RIMANDATO carosello $nuova: la console aspetta la TV"; return 2; }      # 2.5.0
  if [ "$1" = auto ]; then quieto || { rap "RIMANDATO carosello $nuova: qualcuno sta usando la console"; return 2; }; fi
  L=$A/lavoro/carosello; rm -rf "$L"; mkdir -p "$L"
  T0=$(date +%s)
  if [ -n "$CPRONTO" ]; then
    risposta lavoro "Installo il carosello $nuova: poi si riaccende da solo"
    cp "$REPO/launcher/launcher" "$L/launcher.nuovo" && chmod 755 "$L/launcher.nuovo" || { rap "ERRORE carosello $nuova: programma pronto non copiato"; return 1; }
    [ "$(impronta_file "$L/launcher.nuovo")" = "$(pronto_campo sha256 "$REPO/launcher/pronto.txt")" ] || { rap "ERRORE carosello $nuova: il programma pronto del ramo non ha l'impronta scritta accanto (launcher/pronto.txt): non lo uso; sulla console non e' cambiato niente"; return 1; }
  else
    risposta lavoro "Compilo il carosello $nuova: poi si riaccende da solo"
    cp -a "$REPO/launcher" "$L/launcher" && cp -a "$REPO/sistema" "$L/sistema" || { rap "ERRORE carosello $nuova: sorgenti non copiati"; return 1; }
    nice -n 15 sh "$L/launcher/costruisci.sh" "$BASE/include" "$BASE/lib/libraylib.a" "$L/launcher.nuovo" $OPZ -- $LIBRERIE > "$L/compila.txt" 2>&1
    [ -x "$L/launcher.nuovo" ] || { rap "ERRORE carosello $nuova: non compila; sulla console non e' cambiato niente"; grep -E 'error|undefined|multiple' "$L/compila.txt" | tail -6 | sed 's/^/   /' >> "$RAP"; return 1; }
  fi
  [ "$(ver_carosello_file "$L/launcher.nuovo")" = "$nuova" ] || { rap "ERRORE carosello: il programma $([ -n "$CPRONTO" ] && echo pronto || echo compilato) non dice la versione $nuova"; return 1; }
  if [ "$1" = auto ]; then quieto || { rap "RIMANDATO carosello $nuova: qualcuno ha preso il joystick"; return 2; }; fi
  P=$A/prima/carosello; rm -rf "$P"; mkdir -p "$P"
  cp -p "$LCH" "$P/launcher" || { rap "ERRORE carosello: non riesco a mettere da parte quello di adesso"; return 1; }
  if [ -d "$BASE/launcher/dati" ]; then cp -a "$BASE/launcher/dati" "$P/dati"; fi; echo "$vecchia" > "$P/versione"
  cp "$L/launcher.nuovo" "$LCH.nuovo" && chmod 755 "$LCH.nuovo" && mv -f "$LCH.nuovo" "$LCH" || { rap "ERRORE carosello: non copiato; sulla console non e' cambiato niente"; return 1; }
  if [ -f "$BASE/launcher/launcher-carosello" ]; then cp -p "$LCH" "$BASE/launcher/launcher-carosello"; fi
  if [ -d "$REPO/launcher/dati" ] && [ "$(impronta_cartella "$REPO/launcher/dati")" != "$(impronta_cartella "$BASE/launcher/dati")" ]; then
    rm -rf "$BASE/launcher/dati.nuovi"; cp -a "$REPO/launcher/dati" "$BASE/launcher/dati.nuovi" && rm -rf "$BASE/launcher/dati" && mv "$BASE/launcher/dati.nuovi" "$BASE/launcher/dati"
  fi
  sync; rm -f "$DACONF"
  # 1.0.5: con un gioco aperto non si chiude niente: il carosello nuovo parte quando il gioco finisce
  if [ -n "$(gioco_aperto)" ]; then
    da_confermare "$nuova" "$vecchia"
    rap "INSTALLATO carosello: ${vecchia:-?} -> $nuova ($CCOME $(( $(date +%s) - T0 )) s); c'e' un gioco aperto ($(gioco_aperto)): non lo chiudo, il carosello nuovo parte quando il gioco finisce (lo guarda il controllo dopo)"
    rm -rf "$L"; return 0
  fi
  risposta riavvio "Carosello $nuova installato: si riaccende"
  if riavvia_carosello; then
    rap "INSTALLATO carosello: ${vecchia:-?} -> $nuova ($CCOME $(( $(date +%s) - T0 )) s); riacceso e partito"; rm -rf "$L"; return 0
  fi
  if [ -n "$(gioco_aperto)" ]; then   # 1.0.5: mentre ripartiva si e' aperto un gioco: non lo chiudo
    da_confermare "$nuova" "$vecchia"
    rap "INSTALLATO carosello: ${vecchia:-?} -> $nuova ($CCOME $(( $(date +%s) - T0 )) s); mentre ripartiva si e' aperto un gioco ($(gioco_aperto)): non lo chiudo, lo guarda il controllo dopo"
    rm -rf "$L"; return 0
  fi
  rimetti_carosello; riaccendi_console
  rap "ERRORE carosello $nuova: il programma nuovo non e' ripartito. Rimesso quello di prima ($(ver_carosello_inst)); adesso sullo schermo: $(avviatore)"
  return 1
}

copia_gioco_ramo() { # <id> <cartella nuova> (1.1.0): i sorgenti del gioco dal ramo; se e' chiuso, apre la scatola. 0 fatto, 3 niente chiave
  cp -a "$REPO/giochi/$1" "$2" || return 1
  [ -f "$2/scatola.bin" ] || return 0
  rm -f "$2/scatola.bin" "$2/scatola.txt"
  apri_scatola "$REPO/giochi/$1" "$2" || { _e=$?; rm -rf "$2"; return $_e; }
  [ -f "$2/costruisci.sh" ] || [ -f "$2/gioco.so" ] || { rm -rf "$2"; rap "ERRORE $1: nella scatola aperta mancano costruisci.sh e gioco.so"; return 1; }
}
apri_scatola() ( # <gioco chiuso> <uscita> (1.1.0): stesso formato di aggiorna/scatole.sh "apri". 0 fatto, 1 errore, 3 niente chiave
  scatole_accese || exit 3
  _T=$(mktemp -d) || exit 1; chmod 700 "$_T"; trap 'rm -rf "$_T"' EXIT
  _O="-pkeyopt rsa_padding_mode:oaep -pkeyopt rsa_oaep_md:sha256 -pkeyopt rsa_mgf1_md:sha256"
  _i=$(sed -n 's/^gioco=//p' "$1/scatola.txt"); [ "$(sed -n 's/^formato=//p' "$1/scatola.txt")" = 1 ] || { rap "ERRORE $_i: scatola di un formato che non conosco"; exit 1; }
  _c="$REPO/scatole/chiavi/$NUMERO/$_i.chiave"; [ -f "$_c" ] || exit 3
  if chiave_chiusa; then   # 2.3.0: la chiave della console e' chiusa per questa Pi: arriva dal motore in un tubo
    _kg=$(gm_della_chiave) || { rap "ERRORE $_i: la chiave della console e' chiusa col lucchetto e su questa console non c'e' un motore che la apre"; exit 3; }
    GM_SENZA_MESSAGGIO=1 "$_kg" --chiave "$SCAT/console.key" 2>/dev/null | openssl pkeyutl -decrypt -inkey /dev/stdin $_O -in "$_c" -out "$_T/k" 2>/dev/null \
      || { if chiave_si_apre; then rap "ERRORE $_i: la chiave nel ramo non e' per questa console"; else rap "ERRORE $_i: la chiave di questa console non si apre su questa Pi (la SD e' di un'altra ZETHA?)"; fi; exit 3; }
  else
    openssl pkeyutl -decrypt -inkey "$SCAT/console.key" $_O -in "$_c" -out "$_T/k" 2>/dev/null || { rap "ERRORE $_i: la chiave nel ramo non e' per questa console"; exit 3; }
  fi
  openssl enc -d -aes-256-ctr -pbkdf2 -pass "file:$_T/k" -in "$1/scatola.bin" -out "$_T/s.tgz" 2>/dev/null || { rap "ERRORE $_i: scatola non aperta"; exit 1; }
  rm -f "$_T/k"
  [ "$(openssl dgst -sha256 -r "$_T/s.tgz" | cut -c1-64)" = "$(sed -n 's/^sha256=//p' "$1/scatola.txt")" ] || { rap "ERRORE $_i: la scatola aperta non e' giusta (rovinata?): non la uso"; exit 1; }
  tar -C "$2" --no-same-owner -xzf "$_T/s.tgz" || { rap "ERRORE $_i: scatola non spacchettata"; exit 1; }
)
ha_dati_chiusi() { # <id> (1.4.0): nei sorgenti del gioco c'e' la tabella dei dati chiusi (la mette solo la scatola)
  for _n in $(gen_numeri); do [ -f "$(sorgenti "$_n")/giochi/$1/chiavi-dati.txt" ] && return 0; done
  cartella_chiusa "$BASE/giochi/$1/dati"      # 2.0.0: coi giochi pronti la tabella non e' piu' sulla console: lo dicono i dati installati
}
cartella_chiusa() { # <cartella> (1.4.0): 0 se dentro c'e' almeno un file chiuso (formato 1, comincia con 89 5A 44 43)
  find "$1" -type f -size +3c 2>/dev/null | while IFS= read -r _f; do
    [ "$(od -An -tx1 -N4 "$_f" 2>/dev/null | tr -d ' \n')" = 895a4443 ] && { echo si; break; }
  done | grep -q si
}
pulisci_copie_in_chiaro() { # (1.4.0, vedi in cima): copie di riserva coi dati in chiaro di un gioco che adesso li ha chiusi
  [ -f "$INCORSO" ] && return 0
  for _p in "$A"/prima/giochi/*/dati "$A"/prima/*-passaggio/giochi/*/dati; do
    [ -d "$_p" ] || continue
    _i=${_p%/dati}; _i=${_i##*/}
    case "$_i" in ""|*[!a-z0-9-]*) continue;; esac
    ha_dati_chiusi "$_i" || continue
    cartella_chiusa "$_p" && continue
    _q=$(find "$_p" -type f | wc -l | tr -d ' ')
    rm -rf "$_p"; sync
    rap "PULITO $(titolo_gioco "$_i"): tolta la copia di riserva dei suoi dati in chiaro ($_q file, ${_p#$BASE/}): adesso i dati del gioco sono chiusi"; EVENTO=1
  done
}
rimetti_sorgenti() { rm -rf "$GS/giochi/$id"; if [ -d "$A/prima/giochi/$id" ]; then mv "$A/prima/giochi/$id" "$GS/giochi/$id"; fi; }
installa_gioco() { # <id> <modo>: il motore della sua generazione deve gia' bastargli (porta_motore_per)
  id=$1; G="$REPO/giochi/$id"; nuova=$(ver_gioco_repo "$id"); vecchia=$(ver_gioco_inst "$id"); titolo=$(titolo_gioco "$id")
  [ -f "$G/gioco.json" ] && { [ -f "$G/costruisci.sh" ] || [ -f "$G/scatola.bin" ] || [ -f "$G/gioco.so" ]; } || { rap "ERRORE $titolo: nel ramo $RAMO mancano gioco.json o costruisci.sh"; return 1; }
  GP=""; gioco_pronto "$id" && GP=1                                   # 2.0.0: gioco gia' compilato
  GG=$(gen_gioco_repo "$id"); GC=$(gen_cartella "$GG"); GS=$(sorgenti "$GG"); GGM=$(gm_di "$GG"); GV=""; installato "$id" && GV=$(gen_gioco_inst "$id")
  [ -n "$GC" ] && [ -x "$GGM" ] && { [ -n "$GP" ] || [ -f "$GS/$GC/costruisci-gioco.sh" ]; } || { rap "ERRORE $titolo $nuova: sulla console manca il motore della generazione $GG"; return 1; }
  ap=$(gioco_aperto); [ "$ap" = "$id" ] && { rap "RIMANDATO $titolo $nuova: e' aperto sulla TV"; return 2; }
  [ "$2" = auto ] && [ -n "$ap" ] && { rap "RIMANDATO $titolo $nuova: c'e' un gioco aperto"; return 2; }
  if [ -n "$GP" ]; then if installato "$id"; then risposta lavoro "Aggiorno $titolo a $nuova"; else risposta lavoro "Scarico $titolo $nuova"; fi
  elif installato "$id"; then risposta lavoro "Aggiorno $titolo a $nuova: lo compilo, ci vuole circa un minuto"; else risposta lavoro "Scarico $titolo $nuova: lo compilo, ci vuole circa un minuto"; fi
  mkdir -p "$GS/giochi" "$A/prima/giochi"
  rm -rf "$GS/giochi/$id.nuovo"
  copia_gioco_ramo "$id" "$GS/giochi/$id.nuovo" || { rm -rf "$GS/giochi/$id.nuovo"; rap "ERRORE $titolo: sorgenti non copiati (o scatola non aperta)"; return 1; }
  rm -rf "$A/prima/giochi/$id"; if [ -d "$GS/giochi/$id" ]; then mv "$GS/giochi/$id" "$A/prima/giochi/$id"; fi
  mv "$GS/giochi/$id.nuovo" "$GS/giochi/$id"
  T0=$(date +%s)
  if ! compila_gioco "$GS" "$GC" "$id" "$(raylib_inc "$GG")" "$GGM"; then
    rap "ERRORE $titolo $nuova: non si compila o non si apre col motore della console; sulla console non e' cambiato niente"
    grep -E 'error|undefined|ERRORE|non ' "$GS/fatti/compila-$id.txt" 2>/dev/null | tail -6 | sed 's/^/   /' >> "$RAP"; rimetti_sorgenti; return 1
  fi
  ap=$(gioco_aperto); if [ "$ap" = "$id" ] || { [ "$2" = auto ] && [ -n "$ap" ]; }; then rimetti_sorgenti; rap "RIMANDATO $titolo $nuova: si e' aperto un gioco"; return 2; fi
  # i dati si ricopiano solo se sono diversi da quelli installati (confronto dei file, non delle versioni)
  DATI=""; installato "$id" && [ "$(impronta_cartella "$G/dati")" = "$(impronta_cartella "$BASE/giochi/$id/dati")" ] && DATI=senza-dati
  echo "gioco $id $GG" > "$INCORSO"; sync
  metti_gioco "$GS" "$GC" "$id" $DATI || { rm -f "$INCORSO"; rimetti_sorgenti; rap "ERRORE $titolo $nuova: non installato"; return 1; }
  rm -f "$INCORSO"
  # se prima era di un'altra generazione, i suoi sorgenti vecchi stavano dall'altra parte
  if [ -n "$GV" ] && [ "$GV" != "$GG" ]; then rm -rf "$(sorgenti "$GV")/giochi/$id"; fi
  rap "INSTALLATO $titolo: ${vecchia:-nuovo} -> $nuova in $(( $(date +%s) - T0 )) s$([ -n "$DATI" ] && echo ' (dati uguali, non ricopiati)')$([ "$GG" = 1 ] || echo " (generazione $GG)")"
  if [ -n "$GP" ]; then rm -rf "$GS/giochi/$id" "$A/prima/giochi/$id"; rm -f "$GS/fatti/$id.so"; sync; fi   # 2.0.0: del gioco pronto restano solo il modulo e i dati installati (2.3.0: neanche il modulo in chiaro fra i sorgenti)
  pulisci_copie_in_chiaro   # 1.4.0
  return 0
}
togli_sorgenti() { # <id>: sorgenti, modulo compilato e copia di prima del gioco, in tutte le generazioni (1.0.2)
  for _n in $(gen_numeri); do _s=$(sorgenti "$_n"); rm -rf "$_s/giochi/$1" "$_s/giochi/$1.nuovo"; rm -f "$_s/fatti/$1.so" "$_s/fatti/compila-$1.txt"; done
  rm -rf "$A/prima/giochi/$1"
}
disinstalla_gioco() { # <id> (1.0.2): toglie il gioco dalla console; i salvataggi restano. 0 fatto, 1 errore, 2 adesso no
  id=$1; titolo=$(titolo_gioco "$id"); vecchia=$(ver_gioco_inst "$id"); VIA="$BASE/giochi/.$id.via"
  installato "$id" || { rap "ERRORE $titolo: non e' installato"; return 1; }
  [ "$(gioco_aperto)" = "$id" ] && { rap "RIMANDATO disinstallazione di $titolo: e' aperto sulla TV"; return 2; }
  risposta lavoro "Disinstallo $titolo"
  rm -rf "$VIA"
  mv "$BASE/giochi/$id" "$VIA" || { rap "ERRORE $titolo: non riesco a toglierlo; sulla console non e' cambiato niente"; return 1; }
  sync
  rm -rf "$VIA"; togli_sorgenti "$id"; togli_richiesta "$id"; sync
  rap "DISINSTALLATO $titolo ${vecchia:-?} (chiesto dal carosello); salvataggi tenuti"
  return 0
}
finisci_disinstallazioni() { # una disinstallazione rimasta a meta' (corrente via): finisce di cancellare (1.0.2)
  for _v in "$BASE"/giochi/.*.via; do
    [ -d "$_v" ] || continue
    _i=${_v##*/}; _i=${_i#.}; _i=${_i%.via}
    rm -rf "$_v"
    case "$_i" in ""|*[!a-z0-9-]*) continue;; esac
    installato "$_i" || togli_sorgenti "$_i"
    rap "RIPARATO: la disinstallazione di $(titolo_gioco "$_i") era rimasta a meta': finita"; EVENTO=1
  done
}

# ------------------------------------------------------------------ l'aggiornatore cambia se stesso
inventario() ( # formato 1, che NON CAMBIA MAI: cosa c'e' sulla console, una riga per cosa. L'aggiornatore nuovo deve
  # scrivere lo stesso inventario di quello che sta per sostituire: vuol dire che vede la console come la vede lui.
  { echo "nome $NOME"; echo "macchina $(livello_console)"; echo "permessi $(permessi_accesi && echo si || echo no)"
    for n in $(gen_installate); do echo "motore:$n $(ver_motore_inst "$n")"; done
    echo "carosello $(ver_carosello_inst)"
    for g in $(giochi_inst); do echo "gioco:$g $(ver_gioco_inst "$g") g$(gen_gioco_inst "$g")"; done; } | sort
)
cambia_aggiornatore() { # <aggiornatore nuovo> <guardiano nuovo o niente> <versione nuova>: lo scambio vero (solo file)
  mkdir -p "$A/prima"
  cp -p "$IO" "$A/prima/zetha-aggiorna.sh" || return 1
  if [ -f "$GUARDIA" ]; then cp -p "$GUARDIA" "$A/prima/zetha-guardia.sh"; fi
  printf 'nuova=%s\nvecchia=%s\ngiri=0\nora=%s\n' "$3" "$VERSIONE_AGG" "$(date +%s)" > "$PROVA.tmp" && mv -f "$PROVA.tmp" "$PROVA" || return 1
  if [ -n "$2" ] && [ -f "$2" ] && ! cmp -s "$2" "$GUARDIA"; then cp "$2" "$GUARDIA.nuovo" && mv -f "$GUARDIA.nuovo" "$GUARDIA" || { rm -f "$PROVA"; return 1; }; fi
  cp "$1" "$IO.nuovo" && mv -f "$IO.nuovo" "$IO" || { rm -f "$PROVA"; return 1; }
  sync
}
prova_ricambio() ( # su una console di cartone: so sostituire me stesso e poi confermarmi? Lo chiede l'aggiornatore di prima.
  T=$(mktemp -d) || exit 1; trap 'rm -rf "$T"' EXIT
  mkdir -p "$T/a" "$T/nuovo"
  cp "$0" "$T/a/zetha-aggiorna.sh" || exit 1
  sed 's/^VERSIONE_AGG=.*/VERSIONE_AGG=999.0.0/' "$0" > "$T/nuovo/zetha-aggiorna.sh"
  if [ -f "$(dirname "$0")/zetha-guardia.sh" ]; then cp "$(dirname "$0")/zetha-guardia.sh" "$T/nuovo/zetha-guardia.sh"; fi
  A=$T/a; IO=$A/zetha-aggiorna.sh; GUARDIA=$A/zetha-guardia.sh; PROVA=$A/in-prova
  cambia_aggiornatore "$T/nuovo/zetha-aggiorna.sh" "$T/nuovo/zetha-guardia.sh" 999.0.0 || { echo "ricambio: lo scambio non riesce"; exit 1; }
  [ "$(ver_agg_file "$IO")" = 999.0.0 ] || { echo "ricambio: dopo lo scambio non c'e' il nuovo"; exit 1; }
  [ "$(ver_agg_file "$A/prima/zetha-aggiorna.sh")" = "$VERSIONE_AGG" ] || { echo "ricambio: quello di prima non e' rimasto da parte"; exit 1; }
  grep -q '^nuova=999.0.0$' "$PROVA" || { echo "ricambio: manca il segno 'in prova'"; exit 1; }
  sh -n "$IO" || { echo "ricambio: il nuovo non si legge"; exit 1; }
  AGG_DIR="$A" AGG_LOG="$T/registro.txt" sh "$IO" conferma > /dev/null 2>&1; [ ! -f "$PROVA" ] || { echo "ricambio: il nuovo non sa confermarsi"; exit 1; }
  echo "ricambio: a posto"
)
conferma() { # sono arrivato in fondo a un controllo: non sono piu' in prova
  [ -f "$PROVA" ] && grep -q "^nuova=$VERSIONE_AGG\$" "$PROVA" || return 0
  _cv=$(sed -n 's/^vecchia=//p' "$PROVA" | head -1); rm -f "$PROVA"
  rap "aggiornatore $VERSIONE_AGG CONFERMATO (prima $_cv): e' arrivato in fondo a un controllo"; EVENTO=1
}
pulisci_sorgenti() { # (2.0.0, vedi in cima): col ramo fatto di pezzi pronti i sorgenti rimasti sulla console non servono piu'
  [ -f "$INCORSO" ] && return 0
  repo_pronto || return 0
  _ps=""; _tutte=1
  for _n in $(gen_numeri); do
    _c=$(gen_cartella "$_n"); _s=$(sorgenti "$_n"); [ -n "$_c" ] || continue
    _vi=$(ver_motore_inst "$_n")
    if [ -d "$REPO/$_c" ] && [ -n "$_vi" ]; then   # la generazione e' nel ramo e il suo motore e' su questa console: prima
      # deve essere installato quello pronto. Una generazione che su questa console non c'e' (per esempio la 1 su una console
      # nata con la 2) non fa aspettare niente: di suo qui non c'e' niente da tenere.
      motore_pronto "$_n" && [ "$_vi" = "$(ver_motore_repo "$_n")" ] || { _tutte=""; continue; }
    fi
    for _d in "$_s/$_c" "$_s/sistema" "$_s/giochi" "$A/prima/$_c/sorgenti-motore" "$A/prima/$_c/sorgenti-sistema" "$A/prima/$_c-passaggio/sorgenti-motore" "$A/prima/$_c-passaggio/sorgenti-sistema" "$A/lavoro/motore-g$_n" "$A/lavoro/passaggio-g$_n"; do
      [ -e "$_d" ] || continue
      rm -rf "$_d"; _ps="$_ps ${_d#$BASE/}"
    done
  done
  if [ -n "$_tutte" ]; then
    # anche quello che ha lasciato chi ha preparato la console: raylib con la modifica della console (sorgenti/sd-nuova, dal
    # preparatore della SD) e la copia intera del repo di una volta (sorgenti/da-zero). raylib compilata (lib/, include/) resta.
    for _d in "$A/prima/giochi" "$A/lavoro/carosello" "$BASE/sorgenti/sd-nuova" "$BASE/sorgenti/da-zero"; do [ -e "$_d" ] || continue; rm -rf "$_d"; _ps="$_ps ${_d#$BASE/}"; done
  fi
  if [ -n "$_ps" ]; then sync; rap "PULITO: tolti dalla console i sorgenti che non servono piu' (adesso arrivano pezzi gia' compilati):$_ps"; EVENTO=1; fi
  if [ -n "$_tutte" ] && { [ -n "$_ps" ] || [ ! -f "$A/git-pulito" ]; }; then   # i file vecchi (sorgenti) rimasti nella copia del ramo
    date '+%Y-%m-%d %H:%M:%S' > "$A/git-pulito"
    # la copia del ramo tiene vivi i file vecchi in tre modi: il ramo locale fatto da "inizia" (fermo al primo commit
    # scaricato: quello che c'e' adesso e' HEAD, staccato, e origin/<ramo>), il registro dei movimenti e gli oggetti sciolti
    if git -C "$REPO" checkout -q -f --detach 2>> "$A/git-errori.txt"; then    # HEAD staccato sul commit di adesso: i rami locali non servono
      for _r in $(git -C "$REPO" for-each-ref --format='%(refname)' refs/heads refs/tags 2>/dev/null); do git -C "$REPO" update-ref -d "$_r" 2>> "$A/git-errori.txt" || true; done
    fi
    rm -f "$REPO/.git/FETCH_HEAD" "$REPO/.git/ORIG_HEAD"
    if nice -n 15 git -C "$REPO" reflog expire --expire=now --all 2>> "$A/git-errori.txt" && timeout 1800 nice -n 15 git -C "$REPO" gc -q --prune=now 2>> "$A/git-errori.txt"; then
      rap "PULITO: tolti dalla copia del ramo i file vecchi che non servono piu' (${REPO#$BASE/}/.git)"; EVENTO=1
    else log "pulizia della copia del ramo non riuscita (git-errori.txt): non e' cambiato niente di quello che e' installato"; fi
  fi
}
ripara() { # il segno "lavoro in corso" e' rimasto: l'ultima volta lo scambio non e' finito (corrente via, console spenta)
  [ -f "$INCORSO" ] || return 0
  read -r RC RA RB < "$INCORSO"
  case "$RC" in
    passaggio) GEN=$RA; C=$(gen_cartella "$GEN"); SG=$(sorgenti "$GEN")
      if [ -n "$C" ] && rimetti_passaggio; then rap "RIPARATO: un passaggio d'interfaccia (generazione $GEN) era rimasto a meta': rimessi il motore e i giochi di prima ($(ver_motore_inst "$GEN")); si rifa' adesso"
      else rap "ERRORE: un passaggio d'interfaccia (generazione $GEN) era rimasto a meta' e non riesco a tornare a prima"; fi ;;
    gioco) case "$RA" in ""|*[!a-z0-9-]*) ;; *)
      GS=$(sorgenti "$RB"); GC=$(gen_cartella "$RB")
      if [ -n "$GC" ] && [ -f "$GS/fatti/$RA.so" ] && metti_gioco "$GS" "$GC" "$RA"; then rap "RIPARATO: l'installazione di $(titolo_gioco "$RA") era rimasta a meta': rimesso intero ($(ver_gioco_inst "$RA"))"
      else rap "ERRORE: l'installazione di $(titolo_gioco "$RA") era rimasta a meta' e non riesco a rimetterlo: va scaricato di nuovo"; fi ;;
      esac ;;
  esac
  rm -f "$INCORSO"; EVENTO=1
}
inizio_giro() { # un segno 'in prova' rimasto a meta' di uno scambio; quello che il guardiano ha da dire; un lavoro rimasto a meta'
  ripara; finisci_disinstallazioni; pulisci_copie_in_chiaro; pulisci_sorgenti; chiudi_installati; chiudi_chiave; chiedi_iscrizione; pulisci_chiusi_altra_pi   # 1.4.0, 2.0.0, 2.3.0
  if [ -f "$PROVA" ] && [ "$(sed -n 's/^nuova=//p' "$PROVA" | head -1)" != "$(ver_agg_file "$IO")" ]; then rm -f "$PROVA"; log "tolto un segno 'in prova' rimasto a meta' di uno scambio"; fi
  if [ -f "$RIFIUTATO" ]; then rap "ERRORE aggiornatore: $(head -n 1 "$RIFIUTATO" | cut -c1-240)"; rm -f "$RIFIUTATO"; EVENTO=1; fi
}
installa_aggiornatore() { # <modo>
  nuova=$(ver_agg_repo); vecchia=$VERSIONE_AGG; F="$REPO/aggiorna/zetha-aggiorna.sh"
  [ -n "$nuova" ] && [ -f "$F" ] || { rap "ERRORE aggiornatore: nel ramo $RAMO non c'e'"; return 1; }
  # sul disco c'e' gia' un altro (lo ha cambiato un altro giro mentre aspettavo): non lo tocco, basta ripartire
  [ "$(ver_agg_file "$IO")" = "$VERSIONE_AGG" ] || { RILANCIA=1; return 0; }
  risposta lavoro "Provo l'aggiornatore $nuova"
  L=$A/lavoro/aggiornatore; rm -rf "$L"; mkdir -p "$L"
  cp "$F" "$L/zetha-aggiorna.sh" || { rap "ERRORE aggiornatore $nuova: non copiato; resta il $vecchia"; return 1; }
  GN=""; if [ -f "$REPO/aggiorna/zetha-guardia.sh" ]; then cp "$REPO/aggiorna/zetha-guardia.sh" "$L/zetha-guardia.sh" && GN="$L/zetha-guardia.sh"; fi
  sh -n "$L/zetha-aggiorna.sh" 2> "$L/prova.txt" || { rap "ERRORE aggiornatore $nuova: ha un errore di scrittura; resta il $vecchia"; tail -n 2 "$L/prova.txt" | sed 's/^/   /' >> "$RAP"; return 1; }
  if [ -n "$GN" ]; then sh -n "$GN" 2>> "$L/prova.txt" || { rap "ERRORE aggiornatore $nuova: il suo guardiano ha un errore di scrittura; resta il $vecchia"; return 1; }; fi
  [ "$(ver_agg_file "$L/zetha-aggiorna.sh")" = "$nuova" ] || { rap "ERRORE aggiornatore: il file del ramo non dice la versione $nuova; resta il $vecchia"; return 1; }
  inventario > "$L/inventario-mio.txt"; sh "$L/zetha-aggiorna.sh" inventario 1 > "$L/inventario-suo.txt" 2>> "$L/prova.txt"
  cmp -s "$L/inventario-mio.txt" "$L/inventario-suo.txt" || { rap "ERRORE aggiornatore $nuova: non vede la console come la vedo io (inventario diverso); resta il $vecchia"; return 1; }
  sh "$L/zetha-aggiorna.sh" prova-ricambio >> "$L/prova.txt" 2>&1 || { rap "ERRORE aggiornatore $nuova: non sa cambiare se stesso (prova del ricambio: $(tail -n 1 "$L/prova.txt" | cut -c1-120)); resta il $vecchia"; return 1; }
  cambia_aggiornatore "$L/zetha-aggiorna.sh" "$GN" "$nuova" || { rap "ERRORE aggiornatore $nuova: non copiato; resta il $vecchia"; return 1; }
  rap "INSTALLATO aggiornatore: $vecchia -> $nuova, IN PROVA: si conferma al primo controllo che arriva in fondo; se non parte, il guardiano rimette il $vecchia"
  RILANCIA=1; rm -rf "$L"; return 0
}
installa() { # installa <pezzo> <modo>
  case "$1" in aggiornatore) installa_aggiornatore "$2";; motore|motore:*) installa_motore "$(pezzo_gen "$1")" "$2";; carosello) installa_carosello "$2";;
    gioco:*) installa_gioco "${1#gioco:}" "$2";; *) rap "ERRORE: pezzo sconosciuto $1"; return 1;; esac
}
pezzi_installati() { # i pezzi che possono avere un aggiornamento, nell'ordine in cui si installano
  echo aggiornatore; for _n in $(gen_installate); do gen_pezzo "$_n"; done; echo carosello
  for _g in $(giochi_inst); do [ -f "$REPO/giochi/$_g/gioco.json" ] && echo "gioco:$_g"; done
}

# ------------------------------------------------------------------ 1.0.3: lo schermo di testo come i giochi
avvio_file() { # il file della riga di avvio del kernel, se questa macchina ne ha uno che conosco (Raspberry)
  if [ -n "$AVVIO" ]; then [ -f "$AVVIO" ] && echo "$AVVIO"; return 0; fi
  [ -n "$BANCO" ] && return 0
  grep -qa 'Raspberry Pi' /proc/device-tree/model 2>/dev/null || return 0          # solo sul Raspberry
  for _af in /boot/firmware/cmdline.txt /boot/cmdline.txt; do [ -f "$_af" ] && { echo "$_af"; return 0; }; done
  return 0
}
schermo_testo() { [ -n "$FBT" ] && [ -r "$FBT" ] && tr ',' 'x' < "$FBT" 2>/dev/null | tr -cd '0-9x' | cut -c1-12; }     # "1920x1080"; vuoto = non letto
schermo_riga() { # la riga di stato.txt
  _ss=$(schermo_testo); _sf=$(avvio_file); _su=""
  [ -n "$AVVIO_USO" ] && [ -r "$AVVIO_USO" ] && _su=$(tr ' ' '\n' < "$AVVIO_USO" 2>/dev/null | grep '^video=' | tr '\n' ' ' | sed 's/ $//' | cut -c1-120)
  if [ -z "$_sf" ]; then _sa="la riga di avvio di questa macchina non la tocco"
  elif grep -q 'video=HDMI-A-[12]:1280x720@50' "$_sf" 2>/dev/null; then
    _sa="nella riga di avvio 1280x720 a 50 Hz"; [ "$_ss" = 1280x720 ] || _sa="$_sa (vale dalla prossima accensione)"
  elif grep -q 'video=HDMI-A-[12]:1920x1080@50' "$_sf" 2>/dev/null; then   # 2.2.0
    _sa="nella riga di avvio 1920x1080 a 50 Hz"; [ "$_ss" = 1920x1080 ] || _sa="$_sa (vale dalla prossima accensione)"
  elif grep -q 'video=' "$_sf" 2>/dev/null; then _sa="nella riga di avvio c'e' un altro video= (non lo tocco)"
  else _sa="nella riga di avvio nessun video= (sceglie la TV)"; fi
  _sg=1280x720; [ "$(numero schermo "$CONSOLE_JSON")" = 1080 ] && _sg="1920x1080 se la TV lo ha"   # 2.2.0
  echo "schermo di testo: ${_ss:-non letto} (carosello e giochi: $_sg a 50 Hz); $_sa${_su:+; partita con: $_su}"
}
schermo_come_giochi() { # una volta sola per console: vedi in cima, 1.0.3
  [ -f "$SCHERMO" ] && return 0
  [ "$SIS" = 1 ] || return 0
  _cf=$(avvio_file); [ -n "$_cf" ] || return 0
  _cs=$(schermo_testo); [ -n "$_cs" ] || return 0
  if [ "$_cs" = 1280x720 ]; then
    echo "gia' uguale: lo schermo di testo e' 1280x720 ($(ora))" > "$SCHERMO"
    rap "SCHERMO DI TESTO: e' gia' 1280x720 come i giochi: riga di avvio non toccata"; EVENTO=1; return 0
  fi
  if grep -q 'video=' "$_cf" 2>/dev/null; then
    echo "non toccato: nella riga di avvio c'e' gia' un video= ($(ora))" > "$SCHERMO"
    rap "SCHERMO DI TESTO: e' $_cs ma in $_cf c'e' gia' un video=: non toccato (decide Andrea)"; EVENTO=1; return 0
  fi
  if [ "$(grep -c . "$_cf" 2>/dev/null)" != 1 ]; then
    echo "non toccato: la riga di avvio non e' di una riga sola ($(ora))" > "$SCHERMO"
    rap "SCHERMO DI TESTO: e' $_cs ma $_cf non e' di una riga sola: non toccato"; EVENTO=1; return 0
  fi
  _cp=$(tr -d '\r\n' < "$_cf" | sed 's/[[:space:]]*$//')
  [ -f "$_cf.prima-zetha" ] || cp "$_cf" "$_cf.prima-zetha" 2>/dev/null
  if [ -n "$_cp" ] && cmp -s "$_cf" "$_cf.prima-zetha" && printf '%s %s\n' "$_cp" "$SCHERMO_VIDEO" > "$_cf.nuovo" 2>/dev/null \
     && [ "$(grep -c . "$_cf.nuovo")" = 1 ] && [ "$(cat "$_cf.nuovo")" = "$_cp $SCHERMO_VIDEO" ] && mv -f "$_cf.nuovo" "$_cf" 2>/dev/null; then
    sync
    echo "fatto: era $_cs; aggiunto a $_cf: $SCHERMO_VIDEO; copia di prima: $_cf.prima-zetha ($(ora))" > "$SCHERMO"
    rap "SCHERMO DI TESTO: era $_cs, carosello e giochi aprono 1280x720 a 50 Hz. Aggiunto alla riga di avvio ($_cf): $SCHERMO_VIDEO. Copia di prima: $_cf.prima-zetha. VALE DALLA PROSSIMA ACCENSIONE della console (non riavvio io)"
  else
    rm -f "$_cf.nuovo"
    echo "errore: riga di avvio non cambiata ($(ora))" > "$SCHERMO"
    rap "ERRORE schermo di testo: e' $_cs ma non sono riuscito a cambiare $_cf: resta com'era"
  fi
  EVENTO=1
}

# ------------------------------------------------------------------ 2.5.0: la console non aspetta la rete
avvio_senza_rete() {
  [ "$SIS" = 1 ] || return 0
  [ -n "$SERVIZIO" ] && [ -f "$SERVIZIO" ] && [ ! -L "$SERVIZIO" ] || return 0
  _rv='After=systemd-user-sessions.service sound.target'
  [ "$(grep -c '^After=' "$SERVIZIO")" = 1 ] && grep -qx "$_rv" "$SERVIZIO" || return 0      # gia' fatto, o scritto a mano
  _rc=$(ver_carosello_inst); [ -n "$_rc" ] && ! maggiore 1.6.0 "$_rc" || return 0
  cp -p "$SERVIZIO" "$A/zetha-nativa.service.prima" 2>/dev/null || return 0
  if cp -p "$SERVIZIO" "$SERVIZIO.nuovo" && sed "s/^$_rv\$/After=sound.target/" "$A/zetha-nativa.service.prima" > "$SERVIZIO.nuovo" \
     && [ "$(grep -c . "$SERVIZIO.nuovo")" = "$(grep -c . "$SERVIZIO")" ] && grep -qx 'After=sound.target' "$SERVIZIO.nuovo" && grep -q '^ExecStart=' "$SERVIZIO.nuovo" \
     && sync && mv -f "$SERVIZIO.nuovo" "$SERVIZIO"; then
    sync; [ -n "$BANCO" ] || systemctl daemon-reload 2>/dev/null
    rap "ACCENSIONE: la console non aspetta piu' la rete per partire ($SERVIZIO; copia di prima in aggiorna/zetha-nativa.service.prima). VALE DALLA PROSSIMA ACCENSIONE (non riavvio io)"
  else rm -f "$SERVIZIO.nuovo"; rap "ERRORE accensione: $SERVIZIO non cambiato: resta com'era"; fi
  EVENTO=1
}
# ------------------------------------------------------------------ 2.2.0: lo schermo di avvio segue l'impostazione
tv_ha_1080() { # vero se una presa HDMI collegata dice di avere 1920x1080 (il refresh qui non si legge: il regista lo ricontrolla)
  [ -n "$DRM" ] && [ -d "$DRM" ] || return 1
  for _p in "$DRM"/*HDMI-A-*; do
    [ -f "$_p/status" ] && [ "$(cat "$_p/status" 2>/dev/null)" = connected ] || continue
    grep -qx '1920x1080' "$_p/modes" 2>/dev/null && return 0
  done
  return 1
}
schermo_segue_impostazione() {
  [ "$SIS" = 1 ] || return 0
  _cf=$(avvio_file); [ -n "$_cf" ] || return 0
  [ "$(grep -c . "$_cf" 2>/dev/null)" = 1 ] || return 0
  _cp=$(tr -d '\r\n' < "$_cf" | sed 's/[[:space:]]*$//')
  case " $_cp " in
    *" $SCHERMO_VIDEO "*) _ora=$SCHERMO_VIDEO; _orn=1280x720 ;;
    *" $SCHERMO_VIDEO_1080 "*) _ora=$SCHERMO_VIDEO_1080; _orn=1920x1080 ;;
    *) return 0 ;;                                   # niente video= della console (o uno scritto a mano): non tocco
  esac
  _vu=$SCHERMO_VIDEO; _vn=1280x720
  if [ "$(numero schermo "$CONSOLE_JSON")" = 1080 ]; then
    if tv_ha_1080; then _vu=$SCHERMO_VIDEO_1080; _vn=1920x1080
    else
      _m="1080p chiesto ma la TV collegata non dice di avere 1920x1080: riga di avvio lasciata a $_orn"
      [ "$(sed -n 1p "$SCHERMO_AVVIO" 2>/dev/null)" = "$_m" ] || { printf '%s\n%s\n' "$_m" "$(ora)" > "$SCHERMO_AVVIO"; rap "SCHERMO DI AVVIO: $_m"; EVENTO=1; }
      return 0
    fi
  fi
  if [ "$_ora" = "$_vu" ]; then
    _m="uguale all'impostazione: $_vn a 50 Hz"
    [ "$(sed -n 1p "$SCHERMO_AVVIO" 2>/dev/null)" = "$_m" ] || printf '%s\n%s\n' "$_m" "$(ora)" > "$SCHERMO_AVVIO"
    return 0
  fi
  _nv=$(printf '%s\n' "$_cp" | awk -v a="$_ora" -v b="$_vu" '{ i = index($0, a); if (i) $0 = substr($0, 1, i - 1) b substr($0, i + length(a)); print }')
  [ -f "$_cf.prima-zetha" ] || cp "$_cf" "$_cf.prima-zetha" 2>/dev/null
  if [ -n "$_nv" ] && [ "$_nv" != "$_cp" ] && printf '%s\n' "$_nv" > "$_cf.nuovo" 2>/dev/null \
     && [ "$(grep -c . "$_cf.nuovo")" = 1 ] && [ "$(cat "$_cf.nuovo")" = "$_nv" ] && mv -f "$_cf.nuovo" "$_cf" 2>/dev/null; then
    sync
    printf '%s\n%s\n' "cambiata: $_orn -> $_vn a 50 Hz (vale dalla prossima accensione)" "$(ora)" > "$SCHERMO_AVVIO"
    rap "SCHERMO DI AVVIO: da $_orn a $_vn a 50 Hz come l'impostazione della console, cosi' aprendo un gioco la TV non cambia formato. Riga di avvio $_cf: $_vu. VALE DALLA PROSSIMA ACCENSIONE (non riavvio io)"
  else
    rm -f "$_cf.nuovo"
    printf '%s\n%s\n' "errore: riga di avvio non cambiata, resta $_orn" "$(ora)" > "$SCHERMO_AVVIO"
    rap "ERRORE schermo di avvio: volevo $_vn ma non sono riuscito a cambiare $_cf: resta $_orn"
  fi
  EVENTO=1
}

# ------------------------------------------------------------------ pacchetti di sistema (1.3.0, vedi in cima)
pacchetti_lista() { # i nomi dell'elenco; una riga con anche una sola parola strana si scarta tutta
  [ -f "$REPO/aggiorna/pacchetti.txt" ] || return 0
  sed 's/#.*//' "$REPO/aggiorna/pacchetti.txt" | awk '{ ok = 1; for (i = 1; i <= NF; i++) if ($i !~ /^[a-z0-9][a-z0-9+.-]*$/ || length($i) > 60) ok = 0; if (ok) for (i = 1; i <= NF; i++) print $i }' | sort -u
}
pacchetto_presente() { "$DPKGQ" -W -f='${Status}' "$1" 2>/dev/null | grep -q 'install ok installed'; }
pacchetti_mancanti() { for _pp in $(pacchetti_lista); do pacchetto_presente "$_pp" || echo "$_pp"; done; }
pacchetti_attrezzi() { [ -n "$APT" ] && [ -n "$DPKGQ" ] && command -v "$APT" > /dev/null 2>&1 && command -v "$DPKGQ" > /dev/null 2>&1; }
pacchetti_riga() { # la riga di stato.txt (solo se nel ramo c'e' l'elenco)
  _pl=$(pacchetti_lista | tr '\n' ' ' | sed 's/ $//'); [ -n "$_pl" ] || return 0
  if ! pacchetti_attrezzi; then echo "pacchetti di sistema: $_pl (su questa macchina non li controllo: niente apt)"; return 0; fi
  _pr=""; for _pp in $_pl; do if pacchetto_presente "$_pp"; then _pr="$_pr, $_pp c'e'"; else _pr="$_pr, $_pp MANCA"; fi; done
  echo "pacchetti di sistema: ${_pr#, }"
}
pacchetti_sistema() { # installa quelli dell'elenco che mancano: vedi in cima, 1.3.0
  [ "$SIS" = 1 ] || return 0
  pacchetti_attrezzi || return 0
  _pm=$(pacchetti_mancanti | tr '\n' ' ' | sed 's/ $//'); [ -n "$_pm" ] || return 0
  _pi=$(echo "$_pm" | cksum | cut -d' ' -f1); _ad=$(date +%s)
  if [ -f "$PACSTATO" ]; then                                   # lo stesso elenco non riuscito da meno di un giorno: aspetto
    read -r _pv _pt _pe _px < "$PACSTATO"
    case "$_pt" in ""|*[!0-9]*) _pt=0;; esac
    [ "$_pv" = "$_pi" ] && [ "$_pe" = errore ] && [ $((_ad - _pt)) -lt 86400 ] && return 0
  fi
  servizio_attivo || return 0
  [ "$(avviatore)" = gioco ] && return 0
  prendi_sem pacchetti || return 0
  log "pacchetti di sistema: mancano $_pm, li installo"
  { echo "== $(ora) aggiornatore $VERSIONE_AGG: mancano $_pm"
    DEBIAN_FRONTEND=noninteractive timeout 900 "$APT" update; echo "codice update $?"
    DEBIAN_FRONTEND=noninteractive timeout 1800 "$APT" install -y --no-install-recommends $_pm; echo "codice install $?"; } >> "$PACLOG" 2>&1
  lascia_sem
  _pr=$(pacchetti_mancanti | tr '\n' ' ' | sed 's/ $//')
  if [ -z "$_pr" ]; then
    echo "$_pi $(date +%s) fatto $_pm" > "$PACSTATO"
    rap "PACCHETTI DI SISTEMA: installati $_pm (in $(( $(date +%s) - _ad )) s; registro di apt in aggiorna/pacchetti.log)"
  else
    echo "$_pi $(date +%s) errore $_pr" > "$PACSTATO"
    rap "ERRORE pacchetti di sistema: non installati $_pr ($(grep -E '^E:' "$PACLOG" 2>/dev/null | tail -1 | cut -c1-120)). Riprovo fra un giorno o se cambia l'elenco"
  fi
  EVENTO=1
}

# ------------------------------------------------------------------ 2.4.0: la grafica a 700 MHz, con una prova di una sola accensione
# Vedi in cima. Stato in $G7 (prima riga: prova <n> | fatto | gia | no | tolto | non-adatta; seconda riga: perche'; terza: ora).
g7_scrivi() { printf '%s\n%s\n%s\n' "$1" "$2" "$(ora)" > "$G7.nuovo" && mv -f "$G7.nuovo" "$G7"; }
g7_stato() { sed -n 1p "$G7" 2>/dev/null; }
g7_config() { # il file config.txt del firmware (solo sul Raspberry Pi 4 Model B)
  if [ -n "$G7_BOOT" ]; then [ -f "$G7_BOOT/config.txt" ] && echo "$G7_BOOT/config.txt"; return 0; fi
  [ -n "$BANCO" ] && return 0
  grep -qa 'Raspberry Pi 4 Model B' /proc/device-tree/model 2>/dev/null || return 0
  for _gf in /boot/firmware/config.txt /boot/config.txt; do [ -f "$_gf" ] && { echo "$_gf"; return 0; }; done
  return 0
}
g7_vc() { [ -n "$G7_VC" ] && { "$G7_VC" "$@"; return; }; [ -n "$BANCO" ] && return 1; vcgencmd "$@" 2>/dev/null; }
g7_tryboot() { # 1 = questa accensione e' quella di prova; 0 = normale; vuoto = il firmware non lo dice (tryboot non c'e')
  if [ -n "$G7_TRY" ]; then [ -f "$G7_TRY" ] && od -An -tx1 "$G7_TRY" | tr -d ' \n' | sed 's/^0*//; s/^$/0/'; return 0; fi
  [ -n "$BANCO" ] && return 0
  [ -f /proc/device-tree/chosen/bootloader/tryboot ] && od -An -tx1 /proc/device-tree/chosen/bootloader/tryboot | tr -d ' \n' | sed 's/^0*//; s/^$/0/'
}
g7_v3d() { g7_vc get_config v3d_freq | cut -d= -f2 | tr -cd '0-9'; }
g7_throttled() { _gt=$(g7_vc get_throttled | cut -d= -f2 | tr -cd '0-9a-fx'); echo "${_gt:-?}"; }
g7_gradi() { [ -n "$G7_TEMP" ] && { cat "$G7_TEMP"; return; }; [ -n "$BANCO" ] && return 0; awk '{printf "%d", $1/1000}' /sys/class/thermal/thermal_zone0/temp 2>/dev/null; }
g7_errori_scheda() { [ -n "$G7_KLOG" ] && { cat "$G7_KLOG"; return; }; [ -n "$BANCO" ] && return 0
  journalctl -k -b 0 --no-pager 2>/dev/null | grep -iE 'v3d.*(hang|timeout|reset|error|fault)|gpu hang' | head -3; }
g7_mano() { # righe di frequenza/tensione scritte da altri (non dal blocco di ZETHA): vuoto = nessuna
  awk '/^# ZETHA overclock fisso/{s=1} !s{print} /^# FINE ZETHA overclock fisso/{s=0}' "$1" | grep -iE '^[[:space:]]*(v3d_freq|gpu_freq|core_freq|arm_freq|over_voltage|force_turbo|temp_limit)' | head -3
}
g7_blocco() { grep -q '^# ZETHA overclock fisso' "$1" && grep -q '^# FINE ZETHA overclock fisso' "$1"; }
g7_riavvia() { # <tryboot|normale>
  [ -n "$G7_RIAVVIO" ] && { echo "$1" >> "$G7_RIAVVIO"; return 0; }; [ -n "$BANCO" ] && return 0
  if [ "$1" = tryboot ]; then systemd-run --on-active=15 --unit=zetha-grafica-700-prova /bin/sh -c "sync; /sbin/reboot '0 tryboot'" > /dev/null 2>&1
  else systemd-run --on-active=15 --unit=zetha-grafica-700-indietro /bin/sh -c "sync; /sbin/reboot" > /dev/null 2>&1; fi
}
grafica700_riga() { # la riga di stato.txt
  _gc=$(g7_config); [ -n "$_gc" ] || return 0
  case "$(g7_stato)" in
    fatto) _gs="700 MHz fissi (provata da sola)";; gia) _gs="700 MHz fissi (c'erano gia')";; prova*) _gs="in prova ($(sed -n 2p "$G7"))";;
    no) _gs="resta a 500 MHz: $(sed -n 2p "$G7")";; tolto) _gs="resta a 500 MHz: righe tolte a mano, non le rimetto";;
    non-adatta) _gs="resta a 500 MHz: $(sed -n 2p "$G7")";; *) _gs="non ancora provata";; esac
  echo "grafica: $_gs; adesso v3d_freq $(g7_v3d || echo '?'), rallentamenti $(g7_throttled)"
}
grafica700_esito() { # all'inizio di ogni controllo, anche senza rete: com'e' andata l'accensione di prova
  _gc=$(g7_config); [ -n "$_gc" ] || return 0
  _gt=$(g7_tryboot); _gbt=$(dirname "$_gc")/tryboot.txt
  case "$(g7_stato)" in
    prova*) ;;
    fatto|gia) if ! g7_blocco "$_gc"; then g7_scrivi tolto "righe tolte a mano da config.txt"; rap "GRAFICA: le righe dei 700 MHz sono state tolte a mano da $_gc: resta a 500 e non le rimetto"; EVENTO=1; fi; return 0 ;;
    *) return 0 ;;
  esac
  _gn=$(sed -n 1p "$G7" | cut -d' ' -f2 | tr -cd '0-9'); _gn=${_gn:-1}
  if [ "$_gt" = 1 ]; then                               # siamo nell'accensione di prova: e' partita
    aspetta_tv && { log "grafica: prova in corso, ma la console aspetta la TV: decido quando c'e'"; return 0; }      # 2.5.0
    _gv=$(g7_v3d); _gth=$(g7_throttled); _gg=$(g7_gradi); _ge=$(g7_errori_scheda)
    _gm=""
    [ "$_gv" = 700 ] || _gm="la grafica non e' a 700 (v3d_freq ${_gv:-?})"
    case "$_gth" in 0x0|0) ;; *) _gm="${_gm:+$_gm; }il firmware segnala rallentamenti o alimentazione debole ($_gth)";; esac
    [ -n "$_gg" ] && [ "$_gg" -ge 80 ] && _gm="${_gm:+$_gm; }troppo calda ($_gg gradi)"
    [ -n "$_ge" ] && _gm="${_gm:+$_gm; }errori della scheda grafica: $(echo "$_ge" | head -1 | cut -c1-80)"
    servizio_attivo || _gm="${_gm:+$_gm; }il carosello non e' acceso"
    if [ -z "$_gm" ]; then
      [ -f "$(dirname "$_gc")/config.txt.prima-overclock" ] || cp -p "$_gc" "$(dirname "$_gc")/config.txt.prima-overclock" 2>/dev/null
      cp -p "$_gc" "$_gc.nuovo" 2>/dev/null && printf '\n[all]\n# ZETHA overclock fisso (aggiornatore %s, %s, provato con una accensione): grafica 500 -> 700 MHz, tensione +50 mV sopra la regolazione automatica.\n# Per tornare indietro: cancellare da questa riga fino a FINE (anche dal PC, aprendo la SD), oppure rimettere config.txt.prima-overclock.\nv3d_freq=700\nover_voltage_delta=50000\n# FINE ZETHA overclock fisso\n' "$VERSIONE_AGG" "$(date +%d/%m/%Y)" >> "$_gc.nuovo" \
        && cmp -s "$_gc" "$(head -n "$(wc -l < "$_gc")" "$_gc.nuovo" > "$_gc.testa"; echo "$_gc.testa")" && mv -f "$_gc.nuovo" "$_gc"
      _gok=$?; rm -f "$_gc.nuovo" "$_gc.testa" "$_gbt"; sync
      if [ $_gok = 0 ] && g7_blocco "$_gc"; then
        g7_scrivi fatto "partita a 700 alla prova $_gn, $_gth, ${_gg:-?} gradi"
        rap "GRAFICA A 700 MHz: l'accensione di prova e' andata bene (grafica 700, rallentamenti $_gth, ${_gg:-?} gradi, carosello acceso). Righe scritte in fondo a $_gc, copia di prima in config.txt.prima-overclock: da ora la console va sempre a 700"
      else g7_scrivi no "errore scrivendo config.txt"; rap "ERRORE grafica: non sono riuscito a scrivere $_gc: resta a 500"; fi
    else
      rm -f "$_gbt"; sync
      g7_scrivi no "prova $_gn: $_gm"
      rap "GRAFICA: l'accensione di prova a 700 MHz e' partita ma non va bene ($_gm): resta a 500 MHz, non riprovo"
      [ -z "$(gioco_aperto)" ] && g7_riavvia normale && rap "GRAFICA: riavvio normale fra 15 secondi (torna a 500)"
    fi
    EVENTO=1; return 0
  fi
  if [ -z "$_gt" ]; then rm -f "$_gbt"; sync; g7_scrivi non-adatta "il firmware di questa Pi non fa l'accensione di prova (tryboot)"; rap "GRAFICA: il firmware di questa Pi non fa l'accensione di prova: resta a 500 MHz"; EVENTO=1; return 0; fi
  # accensione normale con una prova in corso: la prova non e' arrivata fin qui (non partita, o spenta prima del controllo)
  rm -f "$_gbt"; sync
  if [ "$_gn" -ge "$G7_TENTATIVI" ]; then
    g7_scrivi no "$_gn accensioni di prova non arrivate al controllo"
    rap "GRAFICA: anche la prova $_gn a 700 MHz non e' arrivata al controllo (non partita, o spenta prima): questa Pi resta a 500 MHz, non riprovo"
  else
    g7_scrivi "fallita $_gn" "prova $_gn non arrivata al controllo"
    rap "GRAFICA: la prova $_gn a 700 MHz non e' arrivata al controllo (non partita, o spenta prima): ci riprovo una volta, a console ferma"
  fi
  EVENTO=1
}
grafica700_prova() { # in fondo a un controllo: se e' il momento, scrive tryboot.txt e riavvia per la prova
  [ "$SIS" = 1 ] || return 0
  _gc=$(g7_config); [ -n "$_gc" ] || return 0
  _gs=$(g7_stato)
  case "$_gs" in ""|"fallita "*) ;; *) return 0;; esac
  if g7_blocco "$_gc"; then g7_scrivi gia "le righe ZETHA c'erano gia' in config.txt"; rap "GRAFICA: config.txt ha gia' le righe dei 700 MHz: niente da fare"; EVENTO=1; return 0; fi
  _gmn=$(g7_mano "$_gc")
  if [ -n "$_gmn" ]; then g7_scrivi non-adatta "in config.txt ci sono frequenze scritte a mano ($(echo "$_gmn" | tr '\n' ' ' | cut -c1-60))"; rap "GRAFICA: in $_gc ci sono frequenze o tensioni scritte a mano: non tocco niente, resta com'e'"; EVENTO=1; return 0; fi
  _gbt=$(dirname "$_gc")/tryboot.txt
  [ -f "$_gbt" ] && { log "grafica: c'e' gia' un tryboot.txt non mio: non provo"; return 0; }
  [ "$(g7_tryboot)" = 0 ] || return 0                   # solo da un'accensione normale, e se il firmware sa fare la prova
  [ "$(g7_v3d)" = 500 ] || return 0                     # solo se adesso e' di serie
  case "$(g7_throttled)" in 0x0|0) ;; *) return 0;; esac  # alimentazione debole o calda: non provo (riprova al controllo dopo)
  _gup=$(cut -d. -f1 "${G7_UPTIME:-/proc/uptime}" 2>/dev/null); [ "${_gup:-0}" -ge 900 ] || return 0
  servizio_attivo || return 0
  quieto || return 0                                    # solo col carosello fermo da 10 minuti, nessun gioco aperto
  [ -d "$SEM" ] && return 0
  _gn=$(echo "$_gs" | cut -d' ' -f2 | tr -cd '0-9'); _gn=$(( ${_gn:-0} + 1 ))
  { awk '/^# ZETHA overclock fisso/{s=1} !s{print} /^# FINE ZETHA overclock fisso/{s=0}' "$_gc"
    printf '\n[all]\n# ZETHA prova grafica a 700 MHz (aggiornatore %s): vale solo con reboot "0 tryboot", una accensione.\nv3d_freq=700\nover_voltage_delta=50000\n' "$VERSIONE_AGG"; } > "$_gbt.nuovo" \
    && mv -f "$_gbt.nuovo" "$_gbt" && sync || { rm -f "$_gbt.nuovo"; log "grafica: tryboot.txt non scritto"; return 0; }
  g7_scrivi "prova $_gn" "accensione di prova $_gn partita"
  rap "GRAFICA: provo la grafica a 700 MHz (tensione +50 mV) per una sola accensione: la console si riavvia fra 15 secondi (prova $_gn di $G7_TENTATIVI). Se non riparte, staccare e riattaccare la corrente: torna a 500 da sola"
  EVENTO=1; g7_riavvia tryboot
}

# ------------------------------------------------------------------ elenco (stato.txt negli esiti: niente orari, cosi' si vede se cambia)
elenco() (
  memo_accendi; TI=$(tavola "$BASE/giochi" versione)$NL; TR=$(tavola "$REPO/giochi" versione)$NL                    # 2.6.5 (qui e' un sottoprogramma: la memoria finisce con lui)
  impostazioni
  echo "aggiornatore $VERSIONE_AGG$([ -f "$PROVA" ] && echo ' (in prova)'); ramo $RAMO al commit $(git -C "$REPO" rev-parse --short HEAD 2>/dev/null || echo '?')"
  echo "macchina: $(livello_nome "$(livello_console)")$([ -f "$MACCHINA" ] || echo ' (manca il file della macchina: vale PAWKY)')"
  echo "impostazioni: aggiorna da solo il sistema: $(sino "$SIS"); aggiorna da solo i giochi: $(sino "$GIO")"
  schermo_riga
  pacchetti_riga
  grafica700_riga
  echo "motore: $(ver_motore_inst 1) (nel ramo $(ver_motore_repo 1))"
  for n in $(gen_numeri); do
    [ "$n" = 1 ] && continue
    b=$(blocco_gen "$n"); v=$(ver_motore_inst "$n")
    echo "motore della generazione $n: ${v:-non installato} (nel ramo $(ver_motore_repo "$n"))${b:+; su questa console no: $b}"
  done
  echo "carosello: $(ver_carosello_inst) (nel ramo $(ver_carosello_repo))"
  lucchetto_riga
  firma_riga
  if scatole_accese; then echo "scatole: console $NUMERO, repo $(echo "$URL_CODICE" | sed 's/.*://'); giochi con la chiave: $(permessi_righe | tr '\n' ' ')"
    if [ -f "$LEGAME" ]; then if pi_giusta; then echo "legata alla sua Pi ($(cat "$LEGAME"))"; else echo "ATTENZIONE: SD SU UN'ALTRA PI: impronta di questa Pi $(impronta_pi), la SD e' legata a $(cat "$LEGAME"); nessun gioco si apre"; fi; fi
  elif permessi_accesi; then echo "permessi: accesi; giochi approvati: $(permessi_righe | tr '\n' ' ')"; else echo "permessi: spenti (questa console apre tutti i giochi)"; fi
  r=$(richieste_aperte | cut -d' ' -f1 | tr '\n' ' '); if [ -n "$r" ]; then echo "richieste in attesa del permesso di Andrea: $r"; fi
  echo "giochi installati:"
  for g in $(giochi_inst); do
    in_tavola "$TR" "$g"; r=$VAL; in_tavola "$T_GEN" "$g"; x=$VAL; in_tavola "$TI" "$g"; v=$VAL
    echo "  $g $v (nel ramo ${r:-assente})$([ "$x" = 1 ] || echo ", generazione $x")$(permesso "$g" || echo ', NON APPROVATO: il motore non lo apre')"
  done
  for g in $(giochi_repo); do installato "$g" || { in_tavola "$TR" "$g"; echo "  $g NON scaricato (nel ramo $VAL)"; }; done
)
pubblica() { # pubblica <motivo>: scrive negli esiti (repo zetha_esiti) se qualcosa e' cambiato, o una volta al giorno
  [ -n "$URL_ESITI" ] || return 0
  if [ ! -d "$ESITI/.git" ]; then
    rm -rf "$ESITI"; timeout 300 git clone -q --depth 1 "$URL_ESITI" "$ESITI" 2>> "$A/git-errori.txt" || { log "esiti: non riesco a scaricare il repo degli esiti"; return 1; }
  fi
  D="$ESITI/console/$NOME"; mkdir -p "$D/registro"
  elenco > "$A/stato-adesso.txt"
  if [ -z "$EVENTO" ] && [ ! -f "$A/da-inviare" ] && cmp -s "$A/stato-adesso.txt" "$A/stato-pubblicato.txt" 2>/dev/null && [ "$(date +%F)" = "$(cat "$A/giorno-pubblicato" 2>/dev/null)" ]; then return 0; fi
  { echo "CONSOLE $NOME - $(ora)"; echo; cat "$A/stato-adesso.txt"; } > "$D/stato.txt"
  { echo "CONSOLE $NOME - $1 - $(ora)"; echo; cat "$RAP" 2>/dev/null; } > "$D/ultimo.txt"
  { echo "CONSOLE $NOME - giochi chiesti da questa console che aspettano il permesso di Andrea"; echo
    _pr=$(richieste_aperte)
    if [ -n "$_pr" ]; then
      echo "$_pr" | while read -r _pi _pd; do echo "gioco:$_pi  $(titolo_gioco "$_pi") $(ver_gioco_repo "$_pi")  chiesto il $_pd"; done
      echo; echo "Per approvare, con la parola di Andrea: sh aggiorna/approva.sh $NOME <id> \"<parola di Andrea>\""
    else echo "nessuno"; fi; } > "$D/richieste.txt"
  # 2.3.0 (lavoro D tappa 3): la richiesta di nuova iscrizione, se c'e' (solo la chiave PUBBLICA, che non e' un segreto)
  if [ -f "$SCAT/console.key.nuova" ] && [ -f "$SCAT/console.pub.nuova" ]; then
    cp "$SCAT/console.pub.nuova" "$D/iscrizione-nuova.pub"
    { echo "CONSOLE $NOME (numero $NUMERO) - CHIEDE UNA NUOVA ISCRIZIONE"; echo
      echo "La sua SD e' in una Pi che non e' quella a cui era legata (Pi rotta e cambiata, oppure SD copiata)."
      echo "Qui non si apre nessun gioco finche' Andrea non accetta. I salvataggi sono sulla SD e non vengono toccati."
      echo "Impronta-lucchetto della Pi di adesso: $(_pg=$(gm_della_chiave) && lucchetto_impronta "$_pg")"
      echo "Chiave pubblica nuova: iscrizione-nuova.pub, qui accanto (impronta $(pub_impronta "$SCAT/console.pub.nuova"))."
      echo; echo "Per accettare, con la parola di Andrea: sh aggiorna/riempi-console.sh cambia $NUMERO <iscrizione-nuova.pub> \"<parola di Andrea>\""
      echo "ATTENZIONE: una console ha UNA chiave sola. Accettando, la SD nella Pi di prima non riceve piu' giochi nuovi."; } > "$D/iscrizione-nuova.txt"
  else rm -f "$D/iscrizione-nuova.pub" "$D/iscrizione-nuova.txt"; fi
  if [ -n "$EVENTO" ]; then cp "$D/ultimo.txt" "$D/registro/$(date +%Y-%m-%d_%H%M%S).txt"; fi
  git -C "$ESITI" add -A
  git -C "$ESITI" -c user.name="console $NOME" -c user.email="console-$NOME@zetha.invalid" commit -q -m "$NOME: $1" > /dev/null 2>&1
  if timeout 180 git -C "$ESITI" push -q origin HEAD:refs/heads/main 2>> "$A/git-errori.txt" \
     || { timeout 180 git -C "$ESITI" fetch -q --depth 50 origin main 2>> "$A/git-errori.txt" && git -C "$ESITI" rebase -q FETCH_HEAD > /dev/null 2>&1 \
          && timeout 180 git -C "$ESITI" push -q origin HEAD:refs/heads/main 2>> "$A/git-errori.txt"; }; then
    cp "$A/stato-adesso.txt" "$A/stato-pubblicato.txt"; date +%F > "$A/giorno-pubblicato"; rm -f "$A/da-inviare"
  else
    touch "$A/da-inviare"; log "esiti: invio non riuscito, riprovo al prossimo giro"
  fi
}

# ------------------------------------------------------------------ comandi
mkdir -p "$A"
COMANDO=$1
case "$COMANDO" in
stato)
  echo "console $NOME, ora $(ora)"; elenco
  echo "ultimo controllo: $(sed -n 's/^esito=//p' "$ULTIMO" 2>/dev/null) ($(date -d "@$(sed -n 's/^ora=//p' "$ULTIMO" 2>/dev/null || echo 0)" '+%d/%m %H:%M' 2>/dev/null))"
  echo "generazioni del motore (numero, cartella, da che macchina, stato):"; gen_tutte | sed 's/^/  /'
  echo "pezzi cambiati nel ramo e non ancora installati:"
  for c in $(pezzi_installati); do [ "$(impronta "$c")" = "$(visto "$c")" ] || echo "  $c: installata $(ver_inst "$c"), nel ramo $(ver_repo "$c")"; done
  echo "-- registro"; tail -n 25 "$LOG" 2>/dev/null
  exit 0 ;;
versione) echo "$VERSIONE_AGG"; exit 0 ;;
legame) # 1.2.0: prima di ogni accensione della console (ExecStartPre), anche senza rete: SD sulla Pi sbagliata = permessi vuoti
  scatole_accese && [ -f "$LEGAME" ] || exit 0
  if scrivi_permessi_scatole; then log "legame: $(pi_giusta && echo "SD sulla sua Pi: permessi rimessi dalle chiavi" || echo "SD SU UN'ALTRA PI ($(impronta_pi)): permessi vuoti")"; fi
  exit 0 ;;
impronta-pi) impronta_pi; exit $? ;;
inventario) [ "${2:-1}" = 1 ] || { echo "formato dell'inventario sconosciuto: $2"; exit 2; }; inventario; exit 0 ;;
prova-ricambio) prova_ricambio; exit $? ;;
conferma) : > "$RAP"; conferma; exit 0 ;;
inizia|controlla|richiesta) ;;
*) echo "uso: sh zetha-aggiorna.sh inizia | controlla | richiesta | stato"; exit 2 ;;
esac

exec 9> "$A/.lucchetto"
trap 'lascia_sem; rm -f "$RISP.tmp" "$ULTIMO.tmp" "$VISTI.nuovo" "$RICHIESTI.nuovo" "$PROVA.tmp" "$DACONF.tmp"' EXIT
trap 'exit 1' HUP INT TERM
[ -f "$LOG" ] && [ "$(wc -c < "$LOG")" -gt 1000000 ] && mv -f "$LOG" "$LOG.1"
EVENTO=""; RILANCIA=""

if [ "$COMANDO" = inizia ]; then
  flock -w 600 9 || { echo "un altro aggiornamento e' in corso: riprova"; exit 1; }
  : > "$RAP"
  if [ ! -d "$REPO/.git" ]; then
    rm -rf "$REPO"; echo "scarico il ramo $RAMO (la prima volta puo' volerci qualche minuto)..."
    timeout 3600 git clone -q --depth 1 --branch "$RAMO" "$URL_CODICE" "$REPO" 2>> "$A/git-errori.txt" || { echo "ERRORE: non riesco a scaricare il ramo $RAMO:"; tail -3 "$A/git-errori.txt"; exit 1; }
    firma_ramo || { echo "ERRORE: il ramo $RAMO scaricato non e' firmato bene: non installo niente"; exit 1; }   # 2.6.0
  else scarica_repo || { echo "ERRORE: non riesco ad aggiornare il ramo $RAMO$([ -z "$FIRMA_FERMA" ] || echo ": non e' firmato bene")"; exit 1; }; fi
  dopo_il_ramo
  : > "$VISTI"
  for c in aggiornatore $(for x in $(gen_numeri); do gen_pezzo "$x"; done) carosello $(for g in $(giochi_repo); do echo "gioco:$g"; done); do segna "$c" "$(impronta "$c")" base; done
  rap "aggiornatore $VERSIONE_AGG acceso sulla console $NOME: ramo $RAMO al commit $(git -C "$REPO" rev-parse --short HEAD); tutto quello che c'e' nel ramo oggi e' segnato come gia' visto: non viene installato da solo"
  scrivi_ultimo "acceso, nessun aggiornamento fatto"
  EVENTO=1; pubblica "aggiornatore acceso"
  elenco; exit 0
fi

if [ "$COMANDO" = controlla ]; then
  flock -n 9 || exit 0
  : > "$RAP"
  [ -d "$REPO/.git" ] || { log "manca $REPO: va lanciato 'inizia'"; exit 1; }
  inizio_giro; conferma_carosello; impostazioni          # 1.0.5: un carosello installato con un gioco aperto
  grafica700_esito                                      # 2.4.0: com'e' andata l'accensione di prova a 700 MHz
  ora_giusta || { log "ora non ancora sincronizzata: rimando"; conferma; exit 0; }
  scarica_repo || {
    if [ -n "$FIRMA_FERMA" ]; then scrivi_ultimo "aggiornamenti non firmati bene: non installati"; log "ramo $RAMO non firmato bene: niente da installare"; pubblica "firma degli aggiornamenti"   # 2.6.0
    else scrivi_ultimo "nessuna risposta da GitHub: controlla la rete"; log "ramo $RAMO non raggiungibile"; fi
    conferma; exit 0; }
  dopo_il_ramo
  FATTI=""; ERRORI=""; RIMANDATI=""; SPENTI=""; ATTESA=""; NONAPP=""
  for c in $(pezzi_installati); do
    imp=$(impronta "$c")
    RIPRENDI=""; case "$c" in gioco:*) if da_riprendere "${c#gioco:}"; then RIPRENDI=1; fi;; esac   # 2.3.0: chiuso per la Pi di prima (iscrizione nuova)
    if [ "$imp" = "$(visto "$c")" ] && [ -z "$RIPRENDI" ]; then   # 1.0.4: un pezzo "bloccato" si riguarda: se adesso si puo', avanti
      [ "$(nota_visto "$c")" = bloccato ] && [ -z "$(blocco "$c")" ] || continue
    fi
    vr=$(ver_repo "$c"); vi=$(ver_inst "$c"); n=$(nome_pezzo "$c")
    [ -n "$vr" ] || continue
    if [ -z "$RIPRENDI" ] && ! maggiore "$vr" "$vi"; then segna "$c" "$imp" non-piu-nuovo; rap "cambiato nel ramo ma non piu' nuovo, non installato: $n (ramo $vr, console $vi)"; continue; fi
    b=$(blocco "$c")
    if [ -n "$b" ]; then
      case "$b" in "Serve il motore"*) ATTESA="$ATTESA, $n $vr ($b)";;   # si riprova quando arriva il motore
        *) segna "$c" "$imp" bloccato; rap "non per questa console ($(livello_nome "$(livello_console)")): $n $vr: $b";; esac
      continue
    fi
    case "$c" in gioco:*) voce=$GIO; permesso "${c#gioco:}" || { NONAPP="$NONAPP, $n"; continue; };; *) voce=$SIS;; esac
    [ -z "$RIPRENDI" ] || voce=1                                      # un gioco da riprendere non e' una novita': si riprende comunque
    [ "$voce" = 1 ] || { SPENTI="$SPENTI, $n $vr"; continue; }
    servizio_attivo || { RIMANDATI="$RIMANDATI, $n"; log "rimandato $n: console nativa spenta"; continue; }
    if [ -z "$SEMPRESO" ]; then prendi_sem controlla || { RIMANDATI="$RIMANDATI, $n"; log "rimandato $n: occupata da $(chi_sem)"; continue; }; fi
    case "$c" in gioco:*)   # prima il motore che gli serve, se manca o e' piu' vecchio
      porta_motore_per "${c#gioco:}" auto; e=$?
      case $e in
        3) ATTESA="$ATTESA, $n $vr (Serve il motore $(minimo_repo "${c#gioco:}"))"; continue ;;
        2) RIMANDATI="$RIMANDATI, $n"; continue ;;
        1) ERRORI="$ERRORI, $n $vr (il suo motore non si e' installato)"; continue ;;
      esac ;;
    esac
    [ -z "$RIPRENDI" ] || rap "RIPRENDO $n $vr: sulla SD e' chiuso per la Pi di prima, lo riscarico e lo chiudo per questa"
    installa "$c" auto; e=$?
    case $e in
      0) segna "$c" "$imp" installato; FATTI="$FATTI, $n $vr"; EVENTO=1 ;;
      2) RIMANDATI="$RIMANDATI, $n" ;;
      *) segna "$c" "$imp" errore; ERRORI="$ERRORI, $n $vr"; EVENTO=1 ;;
    esac
    [ -n "$RILANCIA" ] && break          # l'aggiornatore e' cambiato: il resto lo fa quello nuovo
  done
  # i giochi che questa console ha chiesto e che Andrea ha approvato: arrivano da soli
  if [ -z "$RILANCIA" ]; then
    for rq in $(cut -d' ' -f1 "$RICHIESTI" 2>/dev/null); do
      case "$rq" in ""|*[!a-z0-9-]*) continue;; esac
      if installato "$rq"; then togli_richiesta "$rq"; continue; fi
      permesso "$rq" || continue
      [ -f "$REPO/giochi/$rq/gioco.json" ] || continue
      [ -z "$(blocco "gioco:$rq")" ] || continue
      imp=$(impronta "gioco:$rq"); [ "$(richiesta_fallita "$rq")" = "$imp" ] && continue
      n=$(titolo_gioco "$rq"); vr=$(ver_gioco_repo "$rq")
      servizio_attivo || { RIMANDATI="$RIMANDATI, $n"; continue; }
      if [ -z "$SEMPRESO" ]; then prendi_sem controlla || { RIMANDATI="$RIMANDATI, $n"; continue; }; fi
      porta_motore_per "$rq" chiesto; e=$?
      if [ $e = 0 ]; then installa_gioco "$rq" auto; e=$?; fi
      case $e in
        0) togli_richiesta "$rq"; segna "gioco:$rq" "$imp" installato-approvato; FATTI="$FATTI, $n $vr (approvato da Andrea)"; EVENTO=1 ;;
        2) RIMANDATI="$RIMANDATI, $n" ;;
        3) ATTESA="$ATTESA, $n $vr" ;;
        *) segna_fallita "$rq" "$imp"; ERRORI="$ERRORI, $n $vr"; EVENTO=1 ;;
      esac
    done
  fi
  lascia_sem
  [ -n "$RILANCIA" ] || schermo_come_giochi          # 1.0.3: una volta sola per console
  [ -n "$RILANCIA" ] || schermo_segue_impostazione   # 2.2.0: a ogni controllo, 720 o 1080 come il carosello
  [ -n "$RILANCIA" ] || avvio_senza_rete             # 2.5.0: una volta sola per console
  [ -n "$RILANCIA" ] || pacchetti_sistema            # 1.3.0: i pacchetti di sistema dell'elenco nel ramo, se mancano
  [ -n "$RILANCIA" ] || grafica700_prova             # 2.4.0: la grafica a 700 MHz, provata con una sola accensione
  E=""; [ -n "$FATTI" ] && E="installati: ${FATTI#, }"; [ -n "$ERRORI" ] && E="$E${E:+; }errori: ${ERRORI#, }"
  [ -n "$RIMANDATI" ] && E="$E${E:+; }rimandati: ${RIMANDATI#, }"; [ -n "$SPENTI" ] && E="$E${E:+; }da installare a mano: ${SPENTI#, }"
  [ -n "$ATTESA" ] && E="$E${E:+; }in attesa del motore: ${ATTESA#, }"; [ -n "$NONAPP" ] && E="$E${E:+; }non approvati: ${NONAPP#, }"
  [ -z "$E" ] && [ "$SIS" != 1 ] && [ "$GIO" != 1 ] && E="aggiornamento automatico spento"
  [ -n "$RILANCIA" ] || conferma
  scrivi_ultimo "${E:-nessuna novita'}"
  pubblica "controllo${E:+: }$E"
  [ -n "$RILANCIA" ] && exit 10
  exit 0
fi

# ---- richiesta dal carosello
RISPONDI=1
if ! flock -n 9; then
  risposta attesa "Aspetto che finisca un aggiornamento in corso"
  flock -w 3600 9 || { risposta errore "Un altro aggiornamento non finisce: riprova piu' tardi"; exit 1; }
fi
# 2.6.5: "cerca" legge soltanto: le pulizie di inizio_giro le fa il controllo ogni quarto d'ora. Prima di installare o togliere si fanno
# sempre, e anche prima di "cerca" se un lavoro e' rimasto a meta' o il guardiano ha qualcosa da dire.
R=""; INIZIATO=""; FATTI=""; RACCOLTA=$A/resoconti.txt; RACCOLTI=""; rm -f "$RACCOLTA"
inizia_se_serve() { [ -z "$INIZIATO" ] || return 0; if [ "$1" = cerca ] && [ ! -f "$INCORSO" ] && [ ! -f "$PROVA" ] && [ ! -f "$RIFIUTATO" ]; then return 0; fi; INIZIATO=1; inizio_giro; }
# il resoconto per gli esiti: si mette da parte, e parte (una volta) quando il carosello non chiede altro da 2 secondi
resoconto() { FATTI=1; [ -n "$URL_ESITI" ] || return 0; { echo "- $1 - $(ora)"; cat "$RAP"; } >> "$RACCOLTA"; RACCOLTI="${RACCOLTI:+$RACCOLTI, }${1#richiesta dal carosello: }"; touch "$A/da-inviare"; }
manda_resoconti() { [ -n "$RACCOLTI" ] || return 0; cp "$RACCOLTA" "$RAP"; EVENTO=1; pubblica "richiesta dal carosello: $(echo "$RACCOLTI" | cut -c1-200)"; rm -f "$RACCOLTA"; RACCOLTI=""; }
altra_richiesta() { # 0 = ce n'e' un'altra. Dopo un lavoro aspetta 2 secondi (il carosello legge la risposta ogni mezzo secondo)
  [ -z "$RILANCIA" ] || return 1; [ ! -f "$RICH" ] || return 0; [ -n "$RACCOLTI" ] || return 1
  for _aw in 1 2 3 4 5 6 7 8; do sleep 0.25; [ ! -f "$RICH" ] || return 0; done
  manda_resoconti; [ -f "$RICH" ]; }
while altra_richiesta; do
  mv -f "$RICH" "$RICH.presa" 2>/dev/null || continue     # 2.6.5: presa in un colpo: una richiesta scritta in questo istante non si perde
  R=$(head -n 1 "$RICH.presa" | tr -cd 'a-z0-9 :-' | cut -c1-80); rm -f "$RICH.presa"; : > "$RAP"; inizia_se_serve "$R"
  : > "$RAP"; RLISTA=""; EVENTO=""; impostazioni
  case "$R" in
  cerca)
    risposta cerco "Cerco su internet..."
    # 2.6.5: la "cerca" che il carosello manda da solo subito dopo un'installazione: GitHub e' stato sentito da poco, non lo richiedo
    if [ -n "$FATTI" ] && ramo_fresco && firma_testa; then :
    elif ! scarica_repo; then
      if [ -n "$FIRMA_FERMA" ]; then risposta errore "Gli aggiornamenti arrivati non sono firmati da ZETHA: non li installo"; scrivi_ultimo "aggiornamenti non firmati bene: non installati"   # 2.6.0
      else risposta errore "Nessuna risposta da internet: controlla la rete della console"; scrivi_ultimo "nessuna risposta da GitHub: controlla la rete"; fi
      continue; fi
    dopo_il_ramo
    nn=0; na=0; nb=0; nc=0; memo_accendi
    aggiungi "permessi=$(permessi_accesi && echo si || echo no)"
    for x in $(gen_numeri); do aggiungi "generazione=$x|$(gen_cartella "$x")|$(ver_motore_inst "$x")|$(ver_motore_repo "$x")|$(blocco_gen "$x")|$(gen_stato "$x")"; done
    # prima quello che si puo' installare, poi quello bloccato (col perche': "Serve ZETHA PRO", "Serve il motore 2.0.0").
    # 2.6.5: un giro solo, con le righe messe da parte; un gioco gia' alla versione del ramo non lancia nessun programma
    TI=$(tavola "$BASE/giochi" versione)$NL; TR=$(tavola "$REPO/giochi" versione)$NL; QL=""; QB=""
    for g in $(giochi_repo); do
      installato "$g" && continue
      b=$(blocco "gioco:$g"); pm=""
      if [ -z "$b" ] && ! permesso "$g"; then if richiesto "$g"; then b="Richiesta inviata ad Andrea"; pm=richiesto; else pm=chiedi; fi; fi
      d=$(campo descrizione "$REPO/giochi/$g/gioco.json" | tr '|' ' ' | cut -c1-150); in_tavola "$TR" "$g"
      q="nuovo=gioco:$g|$(titolo_gioco "$g" | tr '|' ' ')|$VAL|$d|$b|$(genere "gioco:$g")$NL"; if [ -n "$pm" ]; then q="$q$pm=gioco:$g$NL"; fi
      if [ -n "$b" ]; then nb=$((nb + 1)); QB=$QB$q; else nn=$((nn + 1)); QL=$QL$q; fi; if [ "$pm" = chiedi ]; then nc=$((nc + 1)); fi
    done
    QA=""; QC=""
    for c in $(pezzi_installati); do
      case "$c" in gioco:*) in_tavola "$TR" "${c#gioco:}"; vr=$VAL; in_tavola "$TI" "${c#gioco:}"; vi=$VAL;; *) vr=$(ver_repo "$c"); vi=$(ver_inst "$c");; esac
      maggiore "$vr" "$vi" || continue
      b=$(blocco "$c"); case "$c" in gioco:*) [ -z "$b" ] && ! permesso "${c#gioco:}" && b="Non approvato per questa console";; esac
      q="aggiorna=$c|$(nome_pezzo "$c" | tr '|' ' ')|$vi|$vr|$b|$(genere "$c")$NL"
      if [ -n "$b" ]; then nb=$((nb + 1)); QC=$QC$q; else na=$((na + 1)); QA=$QA$q; fi
    done
    memo_spegni; q=$QL$QA$QB$QC; if [ -n "$q" ]; then aggiungi "${q%"$NL"}"; fi
    if [ $nn = 0 ] && [ $na = 0 ] && [ $nb = 0 ]; then M="Nessun gioco nuovo e nessun aggiornamento: e' tutto a posto"
    else M="Giochi nuovi: $nn. Aggiornamenti: $na.$([ $nb -gt 0 ] && echo " Per altre console: $nb.")$([ $nc -gt 0 ] && echo " Da chiedere ad Andrea: $nc.")"; fi
    risposta pronto "$M"; log "cerca: $M"
    [ -n "$EVENTO" ] && resoconto "permessi cambiati"
    ;;
  "scarica gioco:"*|"aggiorna "*)
    c=${R#* }
    case "$c" in aggiornatore|motore|carosello) ;;
      motore:*) case "${c#motore:}" in ""|*[!0-9]*) risposta errore "Richiesta non valida"; continue;; esac ;;
      gioco:*) id=${c#gioco:}; case "$id" in ""|*[!a-z0-9-]*) risposta errore "Richiesta non valida"; continue;; esac ;;
      *) risposta errore "Richiesta non valida"; continue;; esac
    dopo_il_ramo
    n=$(nome_pezzo "$c"); vr=$(ver_repo "$c"); vi=$(ver_inst "$c")
    [ -n "$vr" ] || { risposta errore "$n non c'e' nel ramo $RAMO"; continue; }
    maggiore "$vr" "$vi" || { risposta errore "$n: sulla console c'e' gia' la $vi"; continue; }
    b=$(blocco "$c"); [ -z "$b" ] || { risposta errore "$n $vr: $b"; continue; }
    case "$c" in gioco:*)
      if ! permesso "$id"; then
        if installato "$id"; then risposta errore "$n: non e' approvato per questa console"; continue; fi
        # gioco nuovo non approvato: la richiesta va ad Andrea (negli esiti); quando approva arriva da solo
        chiedi "$id"; EVENTO=1; rap "RICHIESTA: la console $NOME chiede $n $vr (gioco:$id) e aspetta il permesso di Andrea"
        risposta fatto "Richiesta inviata ad Andrea per $n. Quando la approva, il gioco si scarica da solo."
        scrivi_ultimo "richiesta inviata ad Andrea: $n"; resoconto "richiesta di un gioco: $id"; continue
      fi ;;
    esac
    servizio_attivo || { risposta errore "La console nativa non e' accesa"; continue; }
    prendi_sem "richiesta dal carosello" || { risposta errore "La console e' occupata ($(chi_sem)): riprova piu' tardi"; continue; }
    e=0; case "$c" in gioco:*) porta_motore_per "$id" mano; e=$?;; esac
    if [ $e = 0 ]; then installa "$c" mano; e=$?; fi
    lascia_sem; EVENTO=1
    if [ $e = 0 ]; then
      segna "$c" "$(impronta "$c")" installato-a-mano; risposta fatto "Fatto: $n $vr installato" ricarica; scrivi_ultimo "installato a mano: $n $vr"
    else
      risposta errore "$n $vr non installato: $(tail -n 1 "$RAP" | cut -c1-160)"; scrivi_ultimo "errore installando a mano $n $vr"
    fi
    resoconto "richiesta dal carosello: $R"
    ;;
  "disinstalla gioco:"*)   # 1.0.2: si puo' sempre, anche bloccato o senza permesso; i salvataggi restano
    id=${R#disinstalla gioco:}; case "$id" in ""|*[!a-z0-9-]*) risposta errore "Richiesta non valida"; continue;; esac
    n=$(titolo_gioco "$id")
    installato "$id" || { risposta errore "$n non e' installato su questa console"; continue; }
    prendi_sem "richiesta dal carosello" || { risposta errore "La console e' occupata ($(chi_sem)): riprova piu' tardi"; continue; }
    disinstalla_gioco "$id"; e=$?
    lascia_sem; EVENTO=1
    if [ $e = 0 ]; then
      segna "gioco:$id" "$(impronta "gioco:$id")" disinstallato
      risposta fatto "Fatto: $n disinstallato. I salvataggi restano nel Memory Disk." ricarica; scrivi_ultimo "disinstallato a mano: $n"
    else
      risposta errore "$n non disinstallato: $(tail -n 1 "$RAP" | cut -c1-160)"; scrivi_ultimo "errore disinstallando $n"
    fi
    resoconto "richiesta dal carosello: $R"
    ;;
  *) risposta errore "Richiesta non valida" ;;
  esac
done
manda_resoconti
[ -n "$RILANCIA" ] && exit 10
exit 0
