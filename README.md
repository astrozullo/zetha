# ZETHA

**Una console di giochi gratuita per Raspberry Pi 4.** Copi i file su una microSD, accendi e giochi sulla TV: diciassette giochi, tutti gratis.

[**Scarica ZETHA (647 MB)**](https://github.com/astrozullo/zetha/archive/refs/heads/scheda-completa.zip) · [**Manuale (PDF)**](https://github.com/astrozullo/zetha/raw/main/ZETHA-manuale-console.pdf)

## Cosa serve

- **Raspberry Pi 4** col suo alimentatore. Provata sul modello da 1 GB; il Pi 5 e i modelli più vecchi non vanno. Se non ce l'hai, un kit completo è [su Amazon](https://amzn.eu/d/08wHYeMN) (i pad sono a parte).
- **Dissipatori**, meglio un case con ventola: ZETHA fa lavorare la grafica più veloce del normale. Provati: [questa ventola](https://amzn.eu/d/0cpYa9aR) e [questo kit non ufficiale](https://amzn.eu/d/085dRaeU) con case, ventola, dissipatori e alimentatore con interruttore (il Raspberry Pi è a parte).
- **microSD da 8 a 32 GB.** Viene cancellata.
- **TV** con cavo HDMI.
- **Un pad.** Provati: [GameSir Nova Lite](https://gamesir.com/products/gamesir-nova-lite) (analogico) e la coppia economica [Twin](https://www.aliexpress.com/item/1005012469450369.html). Va anche una tastiera USB, novità ancora poco provata. SOTTOSCALA vuole il pad analogico.

## Come si installa

1. **Scarica** lo zip e aprilo.
2. **Copia** nella microSD vuota tutto quello che c'è dentro la cartella `zetha-scheda-completa`, non la cartella stessa. Aprendo la scheda devi vedere subito `config.txt`.
3. **Accendi:** scheda nel Raspberry Pi, TV accesa, per ultima la corrente.

Nelle nostre prove dopo un quarto d'ora si giocava. Nel frattempo la console si riavvia più volte e può sembrare ferma: **non staccare la corrente**.

<details>
<summary>Cosa vedi sulla TV mentre si installa</summary>

| | |
|:---:|:---:|
| ![La console scrive il sistema sulla scheda](immagini/tv-1-scrive.jpg)<br>Scrive la scheda: all'inizio va piano. | ![Un quadrato colorato tra uno spegnimento e l'altro](immagini/tv-2-colori.jpg)<br>Si spegne e si riaccende più volte. |
| ![Sullo schermo compare la parola login](immagini/tv-3-login.jpg)<br>Compare "login": non scrivere niente. | ![Benvenuto su ZETHA](immagini/tv-4-benvenuto.jpg)<br>Scrivi il tuo nome. I giochi arrivano dopo un minuto. |

</details>

**Vuoi scaricare meno?** C'è la [scheda leggera (249 MB)](https://github.com/astrozullo/zetha/archive/refs/heads/scheda.zip), che però vuole il cavo di rete collegato al modem prima di accendere.

## I giochi

I primi sei sono già nella scheda, nella versione del 23 dicembre 2026; gli altri si scaricano gratis dalla console. Con internet si aggiorna tutto da solo.

| | | |
|:---:|:---:|:---:|
| ![BIRDIE](immagini/gioco-golf.jpg)<br>**BIRDIE**<br>Golf | ![DOSSO](immagini/gioco-dosso.jpg)<br>**DOSSO**<br>Motocross, anche in due | ![ECLISSE](immagini/gioco-eclisse.jpg)<br>**ECLISSE**<br>Picchiaduro, anche in due |
| ![POLVERE RALLY](immagini/gioco-polvere.jpg)<br>**POLVERE RALLY**<br>Rally, anche in due | ![SOTTOSCALA](immagini/gioco-sottoscala.jpg)<br>**SOTTOSCALA**<br>Horror, vietato ai minori di 18 anni | ![STECCA](immagini/gioco-biliardo.jpg)<br>**STECCA**<br>Biliardo, anche in due |
| ![FAGLIA](immagini/gioco-faglia.jpg)<br>**FAGLIA**<br>Rompicapo a blocchi | ![INVERTIGO](immagini/gioco-invertigo.jpg)<br>**INVERTIGO**<br>Rompicapo sui muri, anche in due | ![SUPER MAURO](immagini/gioco-supermauro.jpg)<br>**SUPER MAURO**<br>Platform 2D |
| ![BIELLA WORKS](immagini/gioco-biella.jpg)<br>**BIELLA WORKS** *(in prova)*<br>Una ditta di motori dal 1901 | ![JARL](immagini/gioco-jarl.jpg)<br>**JARL**<br>Saga vichinga in 25 capitoli | ![LULÙ](immagini/gioco-lulu.jpg)<br>**LULÙ** *(in prova)*<br>Un bassotto in giardino |
| ![SCINTILLA](immagini/gioco-scintilla.jpg)<br>**SCINTILLA**<br>Rompi i mattoni, anche in due | ![STRATI](immagini/gioco-strati.jpg)<br>**STRATI** *(in prova)*<br>Mahjong solitario | ![TIE-BREAK](immagini/gioco-tennis.jpg)<br>**TIE-BREAK** *(in prova)*<br>Tennis, anche in due |
| ![CARTA CANTA](immagini/gioco-carte.jpg)<br>**CARTA CANTA** *(in prova)*<br>Briscola, scopa e tressette | ![GAMBE!](immagini/gioco-gambe.jpg)<br>**GAMBE!** *(in prova)*<br>Si gioca col corpo davanti alla TV, o col pad | |

*In prova* vuol dire che si gioca già, ma può ancora cambiare.

## Altro

<details>
<summary>Se qualcosa non va</summary>

- **Schermo nero dall'inizio:** i file sono finiti dentro una cartella, oppure la scheda non è in FAT32. Formattala in FAT32 e copia di nuovo.
- **Schermo nero dopo un riavvio, nei primi giorni:** stacca e riattacca la corrente. È la prova della grafica a 700 MHz, spiegata qui sotto.
- **"ZETHA NON E' STATA INSTALLATA":** segui lo schermo; di solito basta copiare di nuovo i file.
- **"Aspetto la rete":** collega il cavo di rete.
- **Ricominciare da capo:** formatta la scheda e copia di nuovo i file. Se il computer la vede da mezzo GB, per la scheda completa va prima riportata intera con un programma per formattare le schede.

</details>

<details>
<summary>La grafica a 700 MHz</summary>

ZETHA porta la grafica del Raspberry Pi 4 da 500 a 700 MHz (overclock, con 0,05 V in più), perché i giochi sono misurati così. Nei primi giorni, quando è ferma sul menu, la console si riavvia una volta per provarla: se va tutto bene la tiene. Se lo schermo resta nero, stacca e riattacca la corrente: riparte a 500, e ci riprova al massimo un'altra volta.

Per tornare a 500, apri `config.txt` sulla scheda e cancella le righe da `# ZETHA overclock fisso` a `# FINE ZETHA overclock fisso`. ZETHA non usa `force_turbo`, l'opzione che, insieme a una tensione aumentata, [segna il chip in modo permanente](https://www.raspberrypi.com/documentation/computers/config_txt.html).

</details>

<details>
<summary>Scheda, dati e licenze</summary>

- La scheda funziona solo sul Raspberry Pi in cui è stata accesa la prima volta. Togliendola, il Raspberry Pi torna quello di prima; solo il suo programma di avvio, se è più vecchio di maggio 2025, viene aggiornato a quello ufficiale.
- La console non chiede account e non manda i tuoi dati a nessuno.
- Programmi, immagini, suoni e caratteri di altri autori hanno le loro licenze: sulla console in *Impostazioni > Informazioni > Licenze e ringraziamenti*, qui in `LICENZE-SISTEMA.txt` e nella cartella `LICENZE` del ramo `console`.

</details>

Pad, tastiera, Wi-Fi e tutto il resto sono nel [manuale](https://github.com/astrozullo/zetha/raw/main/ZETHA-manuale-console.pdf).
