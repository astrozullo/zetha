# ZETHA

**Una console di giochi per Raspberry Pi 4. Gratis. Si prepara da sola.**

Scarichi un file, lo copi su una scheda vuota, accendi. Niente programmi da installare, nessun conto da creare.

Come si usa, dal pad agli aggiornamenti: [**Manuale della console (PDF, 17 pagine)**](https://github.com/astrozullo/zetha/raw/main/ZETHA-manuale-console.pdf)

## Due scelte

| | |
|:---|:---|
| **La scheda completa**<br>Non serve internet. Dentro ci sono già il sistema, ZETHA e sei giochi.<br><br>[**Scarica la scheda completa (630 MB)**](https://github.com/astrozullo/zetha/archive/refs/heads/scheda-completa.zip) | **La scheda leggera**<br>Serve il cavo di rete. Scarichi meno: ZETHA e i giochi li prende la console da internet, già alle versioni di oggi.<br><br>[**Scarica la scheda leggera (249 MB)**](https://github.com/astrozullo/zetha/archive/refs/heads/scheda.zip) |

## Tre mosse

1. **Scarica** una delle due.
2. **Copia.** Apri lo zip: dentro c'è una cartella (`zetha-scheda-completa` oppure `zetha-scheda`). Entra, seleziona tutto (Ctrl+A), copia, e incolla nella scheda microSD vuota. Aprendo la scheda devi vedere subito `config.txt`.
3. **Accendi.** Scheda nel Raspberry Pi 4, TV accesa, per ultima la corrente. Con la scheda completa niente cavo di rete; con la leggera il cavo di rete verso il modem va messo prima della corrente.

Fine: il resto lo fa la console. Nelle nostre prove, con la completa un quarto d'ora dopo si giocava; con la leggera e una linea di casa veloce, dopo 8 minuti la console chiedeva il nome.

## Mentre lavora, lasciala fare

In quattro momenti sembra ferma o rotta. Non lo è: non toccare niente e non staccare la corrente.

| | |
|:---:|:---:|
| ![La console scrive il sistema sulla scheda](immagini/tv-1-scrive.jpg)<br>**All'inizio va piano** e sembra bloccata. Sta scrivendo la scheda. | ![Un quadrato colorato tra uno spegnimento e l'altro](immagini/tv-2-colori.jpg)<br>**Si spegne e si riaccende più volte**, con questo quadrato colorato. È previsto. |
| ![Sullo schermo compare la parola login](immagini/tv-3-login.jpg)<br>**Compare la scritta "login".** Non scrivere niente: sta lavorando, va avanti da sola. | ![Benvenuto su ZETHA](immagini/tv-4-benvenuto.jpg)<br>**Scrivi il tuo nome col pad.** Subito dopo la console sembra vuota: aspetta un minuto, i giochi arrivano. |

## Da sapere prima

Con la scheda completa:

- **I giochi sono sei su quindici:** BIRDIE, DOSSO, ECLISSE, POLVERE RALLY, SOTTOSCALA e STECCA. Gli altri nove si scaricano gratis dalla Ludoteca della console, che funziona solo con internet.
- **I giochi possono avere piccoli problemi.** Sono fermi al giorno in cui il file è stato fatto: le correzioni uscite dopo non ci sono.
- **Per aggiornare serve internet.** Anche dopo, quando vuoi: colleghi il cavo di rete oppure scegli il Wi-Fi dal menu (*Impostazioni, Wi-Fi*). Da lì la console si aggiorna da sola.

Con tutte e due:

- **La scheda diventa una ZETHA** e non si può usare per altro. Il Raspberry Pi invece resta libero: togli la scheda e torna quello di prima.
- **La grafica va a 700 MHz.** ZETHA porta la grafica del Raspberry Pi 4 da 500 a 700 MHz (overclock), perché i giochi sono fatti e misurati così. Prima prova: una volta sola, nei primi giorni e solo quando la console è ferma sul menu, si riavvia da sola a 700. Se riparte bene li tiene; se lo schermo resta nero, stacca e riattacca la corrente: torna a 500, e ci riprova al massimo un'altra volta. Per questo **servono i dissipatori**, meglio un case con ventola. Dettagli più sotto, in *La grafica a 700 MHz*.

## Cosa serve

- **Un Raspberry Pi 4** col suo alimentatore. Provata sul modello da 1 GB; Raspberry Pi 5 e modelli più vecchi no.
- **I dissipatori sul Raspberry Pi**, meglio ancora un case con ventola: la grafica lavora a 700 MHz. Con un case con ventola, nelle nostre prove, la Pi è rimasta sotto i 50 °C.
- **Una scheda microSD da 8 a 32 GB, vuota** (viene cancellata). Provata con una da 16 GB.
- Una TV col cavo HDMI e **un pad** (joypad).
- Solo con la scheda leggera: un cavo di rete verso il modem di casa.
- Un computer col lettore di schede, solo per copiare i file.

## Per saperne di più

<details>
<summary><b>I pad e la tastiera</b></summary>

La console è pensata per il pad ed è provata con questi due modelli. Tutti e due arrivano con una chiavetta USB senza fili da mettere nel Raspberry Pi.

- **La coppia "Twin", economica.** Due pad con una sola chiavetta. Direzioni "tutto o niente", non vibrano. Dove si comprano: [AliExpress](https://www.aliexpress.com/item/1005012469450369.html)
- **GameSir Nova Lite, analogico.** Una chiavetta per ogni pad. Levette analogiche: è il pad giusto per le corse, gli aerei e i giochi in cui si guarda intorno. Vibra, ma solo in "modalità Xbox": tieni premuti insieme View e Menu per 3 secondi, una volta, poi dalla console *Impostazioni, Joystick, Prova la vibrazione*. Dove si compra: [pagina ufficiale GameSir](https://gamesir.com/products/gamesir-nova-lite), [Amazon](https://www.amazon.it/dp/B0DGZK6FWB), [AliExpress](https://www.aliexpress.com/item/1005006667923301.html)

I link portano ai negozi dove li abbiamo comprati noi: prezzi e disponibilità cambiano, e un negozio può togliere l'articolo.

**E la tastiera?** Una tastiera USB vale come un pad senza levette, e va in 14 giochi su 15. Come nei giochi per PC: W A S D (o le frecce) per muoversi e, a destra, K, L, J e I per A, B, X e Y; anche SPAZIO vale A. Q ed E per L1 e R1, U e O per L2 e R2, INVIO per START, BACKSPACE per SELECT. Sullo schermo leggi le lettere del pad: al primo tasto una legenda ti dice quale premere. Si usa anche per scrivere il nome e la password del Wi-Fi. È una novità ancora da provare su una console vera. Il mouse non si usa.

**Quale gioco vuole cosa.** La console lo scrive su ogni gioco, con un'etichetta:

- **Serve il pad analogico** (come il GameSir): SOTTOSCALA.
- **Meglio col pad analogico:** DOSSO, POLVERE RALLY, SCINTILLA, TIE-BREAK. Si giocano anche col Twin o con la tastiera.
- **Tastiera o qualsiasi pad:** tutti gli altri.

</details>

<details>
<summary><b>I quindici giochi</b></summary>

Tutti gratis. I primi sei arrivano da soli, uno alla volta, nei minuti dopo la prima accensione. Gli altri nove si scaricano dalla Ludoteca della console, con internet. Con internet la console si aggiorna da sola quando arrivano versioni nuove.

| | | |
|:---:|:---:|:---:|
| ![BIRDIE](immagini/gioco-golf.jpg)<br>**BIRDIE**<br>Golf 3D, sette percorsi, tre tornei | ![DOSSO](immagini/gioco-dosso.jpg)<br>**DOSSO**<br>Motocross con i salti, anche in due | ![POLVERE RALLY](immagini/gioco-polvere.jpg)<br>**POLVERE RALLY**<br>Rally contro 9 avversari, anche in due |
| ![STECCA](immagini/gioco-biliardo.jpg)<br>**STECCA**<br>Biliardo, sei tornei, anche in due | ![INVERTIGO](immagini/gioco-invertigo.jpg)<br>**INVERTIGO**<br>Rompicapo: rotola sui muri, 18 livelli | ![ECLISSE](immagini/gioco-eclisse.jpg)<br>**ECLISSE**<br>Picchiaduro 3D, 16 combattenti, anche in due |
| ![SOTTOSCALA](immagini/gioco-sottoscala.jpg)<br>**SOTTOSCALA**<br>Horror in una villa. Vietato ai minori di 18 anni | ![FAGLIA](immagini/gioco-faglia.jpg)<br>**FAGLIA**<br>Rompicapo a blocchi, con il terremoto | ![STRATI](immagini/gioco-strati.jpg)<br>**STRATI** (in prova)<br>Mahjong solitario |
| ![SCINTILLA](immagini/gioco-scintilla.jpg)<br>**SCINTILLA** (in prova)<br>Rompi i mattoni e scopri 90 foto | ![SUPER MAURO](immagini/gioco-supermauro.jpg)<br>**SUPER MAURO**<br>Platform in 2D, sette livelli | ![BIELLA WORKS](immagini/gioco-biella.jpg)<br>**BIELLA WORKS** (in prova)<br>Una ditta di motori dal 1901 al 2000 |
| ![JARL](immagini/gioco-jarl.jpg)<br>**JARL** (in prova)<br>Una saga vichinga in 10 livelli | ![LULÙ](immagini/gioco-lulu.jpg)<br>**LULÙ** (in prova)<br>Un giorno da bassotto in giardino | ![TIE-BREAK](immagini/gioco-tennis.jpg)<br>**TIE-BREAK** (in prova)<br>Tennis con punteggio vero, contro sei campioni del passato |

I giochi "in prova" si possono già giocare, ma possono ancora cambiare.

</details>

<details>
<summary><b>La grafica a 700 MHz</b></summary>

Il Raspberry Pi 4 esce di fabbrica con la grafica a 500 MHz. ZETHA la porta a 700 MHz, con 0,05 V di tensione in più sopra la regolazione automatica del chip, che resta accesa. Il processore non si tocca. Tutti i giochi sono provati e misurati così.

- **Prima prova.** Una volta sola, quando la console è accesa da almeno un quarto d'ora ed è ferma sul menu da dieci minuti, si riavvia da sola a 700 MHz per una sola accensione. Se riparte e va tutto bene (grafica a 700, alimentazione che regge, temperatura sotto gli 80 °C, nessun errore della grafica), da lì resta a 700.
- **Se dopo quel riavvio lo schermo resta nero,** stacca e riattacca la corrente: riparte a 500 come prima. La console ci riprova una seconda volta più avanti; se anche quella non va, quel Raspberry resta a 500 per sempre.
- **Non prova** se l'alimentatore è debole o la Pi è troppo calda, se hai scritto a mano altre frequenze nel file `config.txt` della scheda, o se hai spento *Impostazioni, Aggiornamenti, Aggiorna da solo il sistema*.
- **La garanzia resta.** Secondo la [documentazione ufficiale di Raspberry Pi](https://www.raspberrypi.com/documentation/computers/config_txt.html), il segno permanente dell'overclock nel chip scatta solo con l'opzione `force_turbo` insieme a una tensione aumentata. ZETHA `force_turbo` non lo usa.
- **Si protegge da sola.** Sopra gli 85 °C, o se l'alimentatore non basta, il chip torna da solo alle frequenze di fabbrica.
- **Per tornare a 500:** apri la scheda nel computer, file `config.txt`, e cancella le righe da `# ZETHA overclock fisso` a `# FINE ZETHA overclock fisso`. La console non le rimette.

Servono almeno i dissipatori; meglio un case con ventola.

</details>

<details>
<summary><b>Se qualcosa non va</b></summary>

- **Lo schermo resta nero dall'inizio.** I file sono finiti dentro una cartella invece che direttamente sulla scheda, oppure la scheda non è formattata FAT32. Le schede fino a 32 GB lo sono già quando si comprano. Nel computer: tasto destro sulla scheda, Formatta, FAT32.
- **Compare "ZETHA NON E' STATA INSTALLATA".** Fai quello che dice lo schermo: di solito basta copiare di nuovo i file.
- **Dopo un riavvio fatto da sola, lo schermo resta nero.** È la prova della grafica a 700 MHz andata male: stacca e riattacca la corrente, riparte a 500.
- **Resta ferma su "Aspetto la rete".** Collega il cavo di rete verso il modem: va avanti da sola.
- **Si può sempre ricominciare:** formatta la scheda nel computer e copia di nuovo i file. Una scheda che è già stata una ZETHA nel computer sembra piccolissima (mezzo GB): per la scheda leggera basta così; per la scheda completa va prima riportata intera con un programma per formattare le schede.

</details>

<details>
<summary><b>Altre cose da sapere</b></summary>

- **La scheda viene riscritta tutta:** foto, file o un altro sistema non ci stanno più. Per riaverla com'era va formattata intera con un programma per formattare le schede.
- **Sul Raspberry Pi può restare una sola cosa:** se il suo programma di avvio è più vecchio di maggio 2025, il sistema lo aggiorna a quello ufficiale di Raspberry Pi, come fa Raspberry Pi OS. Non gli impedisce niente.
- La scheda è legata al Raspberry su cui è stata accesa la prima volta. Su un altro Raspberry i giochi non si aprono: va preparata di nuovo.
- Sui Raspberry Pi 4 con più di 1 GB di memoria dovrebbe funzionare uguale; verrà ottimizzata apposta più avanti. Il computer della prova era Windows.
- La console non chiede conti e non manda i tuoi dati a nessuno: scarica soltanto.
- Questo deposito lo scrive un programma: i file non si modificano a mano.
- Dentro ZETHA ci sono anche programmi, codice e caratteri fatti da altri, con le loro licenze: vedi `LICENZE-SISTEMA.txt` qui e la cartella `LICENZE` del ramo `console`.

</details>
