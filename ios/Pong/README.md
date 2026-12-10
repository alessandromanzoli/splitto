# Pong come app per iPad (Swift)

Il gioco è la pagina `pong/index.html`. Questa cartella contiene i due file Swift
che la impacchettano in una vera app iPad (SwiftUI + WKWebView). Il gioco gira
offline, a tutto schermo, con la stessa identica grafica della versione web.

## Creare il progetto in Xcode (una volta sola)

1. Su Mac apri Xcode › File › New › Project… › iOS › **App**.
   Product Name: `Pong`, Interface: **SwiftUI**, Language: **Swift**. Salvalo dove vuoi.
2. Nel progetto sostituisci il contenuto di `PongApp.swift` e `ContentView.swift`
   con i file di questa cartella (o cancella quelli generati e trascina dentro questi).
3. Trascina la cartella `pong` del repository nel navigatore di Xcode.
   Nella finestra scegli **Create folder references** (la cartella diventa blu)
   e spunta il target `Pong`. Così `index.html` resta un file solo: ogni modifica
   al gioco vale sia per il sito sia per l'app.
4. Seleziona il target `Pong` › General:
   - Supported Destinations: iPad (e iPhone se vuoi).
   - Device Orientation: tutte (il gioco funziona in orizzontale e verticale).
   - Se vuoi, spunta "Requires full screen".
5. Signing & Capabilities: scegli il tuo Team (lo stesso di Splitto).

## Provarla sull'iPad

Collega l'iPad (cavo o Wi-Fi), selezionalo in alto come destinazione e premi **Run**.
La prima volta, sull'iPad: Impostazioni › Generali › VPN e gestione dispositivi ›
autorizza il tuo profilo sviluppatore.

- Con un account sviluppatore a pagamento l'app resta installata un anno.
- Con un Apple ID gratuito va reinstallata ogni 7 giorni.

## Distribuirla

Product › **Archive** › Distribute App › App Store Connect: da lì puoi mandarla
in **TestFlight** (link di prova da condividere) o pubblicarla sull'App Store.
Serve un'icona: in `Assets.xcassets › AppIcon` trascina un PNG 1024×1024
(puoi partire da `pong/icon.png`).

## Senza Mac

Non serve Xcode per averla come "app" sull'iPad: apri la pagina in Safari,
tocca Condividi › **Aggiungi alla schermata Home**. Si apre a tutto schermo con
la sua icona, come un'app vera. Funziona con la pagina pubblicata sul sito
(`…/pong/`) una volta fatto il push.
