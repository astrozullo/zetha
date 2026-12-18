# ZETHA

ZETHA è una console di giochi per Raspberry Pi 4. Scarichi un file, lo copi su una scheda vuota e la console fa il resto: nessun programma da installare, niente da scrivere.

## Cosa serve

- un Raspberry Pi 4 con alimentatore, una TV con HDMI, un pad USB;
- una scheda microSD da 8 a 32 GB, vuota (quello che c'è sopra viene cancellato);
- un cavo di rete verso il router: serve per la prima accensione. Dopo, se vuoi, la console va anche in Wi-Fi (dal carosello: Impostazioni, Wi-Fi);
- un computer con un lettore di schede, solo per copiare i file.

## Come si fa

1. **Scarica** [ZETHA.zip](https://github.com/astrozullo/zetha/releases/latest/download/ZETHA.zip) (circa 270 MB).
2. **Copia sulla scheda** tutto quello che c'è dentro ZETHA.zip, così com'è. In Windows: tasto destro su ZETHA.zip, *Estrai tutto*, e come destinazione scegli la scheda. I file devono stare direttamente sulla scheda, non dentro una cartella: `LEGGIMI.txt` e `config.txt` si devono vedere appena la apri.
3. **Accendi.** Scheda nel Raspberry, cavo di rete, TV, e per ultima la corrente. La console scrive il suo sistema sulla scheda, si riavvia un paio di volte e scarica ZETHA: sulla TV dice a che punto è. Non spegnere. Alla fine parte ZETHA: i primi giochi arrivano da soli, gli altri si scaricano dal negozio della console.

## Da sapere

- La scheda è legata al Raspberry su cui è stata accesa la prima volta. Su un altro Raspberry i giochi non si aprono: va preparata di nuovo.
- I giochi con l'etichetta **IN PROVA** si possono già giocare ma possono ancora cambiare.
- Se lo schermo resta nero: i file sono finiti dentro una cartella, oppure la scheda non è formattata FAT32. Le schede fino a 32 GB lo sono già quando si comprano; quelle più grandi no.
- Si può sempre ricominciare: formatta la scheda nel computer e copia di nuovo i file.
- Questo deposito lo scrive un programma: le cartelle dei giochi non si modificano a mano.
- Dentro ZETHA ci sono anche programmi, codice e caratteri fatti da altri, con le loro licenze: vedi `LICENZE-SISTEMA.txt` qui e la cartella `LICENZE` del ramo `console` di questo deposito.
