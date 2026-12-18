# ZETHA

**Una console di giochi per Raspberry Pi 4. Gratis. Si prepara da sola.**

## Facilissimo: 2 minuti tuoi, meno di 10 di attesa

Scarichi un file, lo copi su una scheda vuota, accendi. Niente programmi da installare, niente da scrivere, nessun conto da creare.

### [Scarica ZETHA (249 MB)](https://github.com/astrozullo/zetha/archive/refs/heads/scheda.zip)

## Le tre mosse

**1. Scarica** il file [zetha-scheda.zip](https://github.com/astrozullo/zetha/archive/refs/heads/scheda.zip).

**2. Copia sulla scheda.** Apri lo zip: dentro c'è una cartella `zetha-scheda`. Entra nella cartella, seleziona tutto (Ctrl+A), copia, e incolla nella scheda microSD vuota. Aprendo la scheda devi vedere subito `config.txt`.

**3. Accendi.** Scheda nel Raspberry, cavo di rete, TV, e per ultima la corrente.

Fine. Il resto lo fa la console.

## Cosa vedi sulla TV

Tempi veri della nostra prova, contati da quando la console comincia a scrivere la scheda: Raspberry Pi 4 da 1 GB, scheda da 16 GB, linea di casa veloce. Con una linea lenta ci vuole di più.

| | |
|---|---|
| ![La console scrive il sistema sulla scheda](immagini/tv-1-installa.jpg) | **Poco dopo l'accensione.** "ZETHA - preparo la console". La console scrive il suo sistema sulla scheda: due minuti e mezzo. Non spegnere. |
| ![FATTO, la console si riavvia](immagini/tv-2-fatto.jpg) | **Dopo 2 minuti e mezzo.** "FATTO". Si riavvia da sola, due volte. Per un minuto lo schermo può restare scuro o blu: è normale. |
| ![La console si prepara da sola](immagini/tv-3-si-prepara.jpg) | **Dopo 3 minuti e mezzo.** "LA CONSOLE SI PREPARA DA SOLA". Scarica ZETHA e i primi giochi, in sei passi. |
| ![Benvenuto su ZETHA](immagini/tv-4-benvenuto.jpg) | **Dopo 8 minuti.** "Benvenuto su ZETHA. Come ti chiami?" Scrivi il tuo nome col joypad e giochi. |

## Cosa serve

- **Un Raspberry Pi 4.** Sul modello da 1 GB funziona al 100%: è quello della prova. Sui modelli con più memoria dovrebbe funzionare uguale; verrà ottimizzata apposta più avanti. Raspberry Pi 5 e modelli più vecchi: no.
- Il suo alimentatore e una TV con il cavo HDMI.
- **Una scheda microSD da 8 a 32 GB, vuota.** Quello che c'è sopra viene cancellato. Provata con una scheda da 16 GB.
- **Un cavo di rete** verso il modem di casa, per la prima accensione. Dopo, se vuoi, la console va anche in Wi-Fi (dal menu: Impostazioni, Wi-Fi).
- Un joypad USB.
- Un computer con il lettore di schede, solo per copiare i file. Provato con Windows.

## I giochi

Quindici giochi, tutti gratis. I primi sei arrivano da soli alla prima accensione, gli altri si scaricano dal negozio della console. La console si aggiorna da sola quando arrivano versioni nuove.

| | | |
|:---:|:---:|:---:|
| ![BIRDIE](immagini/gioco-golf.jpg)<br>**BIRDIE**<br>Golf 3D, sette percorsi, tre tornei | ![DOSSO](immagini/gioco-dosso.jpg)<br>**DOSSO**<br>Motocross con i salti, anche in due | ![POLVERE RALLY](immagini/gioco-polvere.jpg)<br>**POLVERE RALLY**<br>Rally contro 9 avversari, anche in due |
| ![STECCA](immagini/gioco-biliardo.jpg)<br>**STECCA**<br>Biliardo, sei tornei, anche in due | ![INVERTIGO](immagini/gioco-invertigo.jpg)<br>**INVERTIGO**<br>Rompicapo: rotola sui muri, 18 livelli | ![ECLISSE](immagini/gioco-eclisse.jpg)<br>**ECLISSE**<br>Picchiaduro 3D, 16 combattenti, anche in due |
| ![SOTTOSCALA](immagini/gioco-sottoscala.jpg)<br>**SOTTOSCALA**<br>Horror in una villa. Vietato ai minori di 18 anni | ![FAGLIA](immagini/gioco-faglia.jpg)<br>**FAGLIA** (in prova)<br>Rompicapo a blocchi | ![STRATI](immagini/gioco-strati.jpg)<br>**STRATI** (in prova)<br>Mahjong solitario |
| ![SCINTILLA](immagini/gioco-scintilla.jpg)<br>**SCINTILLA** (in prova)<br>Rompi i mattoni e scopri 90 foto | ![SUPER MAURO](immagini/gioco-supermauro.jpg)<br>**SUPER MAURO** (in prova)<br>Platform in 2D, sette livelli | ![BIELLA WORKS](immagini/gioco-biella.jpg)<br>**BIELLA WORKS** (in prova)<br>Una ditta di motori dal 1901 al 2000 |
| ![JARL](immagini/gioco-jarl.jpg)<br>**JARL** (in prova)<br>Una saga vichinga in 10 livelli | ![LULÙ](immagini/gioco-lulu.jpg)<br>**LULÙ** (in prova)<br>Un giorno da bassotto in giardino | ![TIE-BREAK](immagini/gioco-tennis.jpg)<br>**TIE-BREAK** (in prova)<br>Tennis con punteggio vero e carriera |

I giochi "in prova" si possono già giocare, ma possono ancora cambiare.

## Se qualcosa non va

- **Lo schermo resta nero dall'inizio.** I file sono finiti dentro una cartella invece che direttamente sulla scheda, oppure la scheda non è formattata FAT32. Le schede fino a 32 GB lo sono già quando si comprano. Nel computer: tasto destro sulla scheda, Formatta, FAT32.
- **Compare "ZETHA NON E' STATA INSTALLATA".** Fai quello che dice lo schermo: di solito basta copiare di nuovo i file.
- **Resta ferma su "Aspetto la rete".** Controlla il cavo di rete.
- **Si può sempre ricominciare:** formatta la scheda nel computer e copia di nuovo i file.

## Da sapere

- La scheda è legata al Raspberry su cui è stata accesa la prima volta. Su un altro Raspberry i giochi non si aprono: va preparata di nuovo.
- La console non chiede conti e non manda i tuoi dati a nessuno: scarica soltanto.
- Questo deposito lo scrive un programma: i file non si modificano a mano.
- Dentro ZETHA ci sono anche programmi, codice e caratteri fatti da altri, con le loro licenze: vedi `LICENZE-SISTEMA.txt` qui e la cartella `LICENZE` del ramo `console`.
