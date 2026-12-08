# PHOSPHOR

Ein kleiner Chat im Terminal. Nachrichten gehen verschlüsselt direkt von Rechner zu Rechner, ohne Server dazwischen.

Hier gibt es nur das fertige Programm.

## Installieren

### Mac und Linux

Das Programm „Terminal“ öffnen, diese Zeile einfügen und Enter drücken:

```bash
curl -fsSL https://raw.githubusercontent.com/98gtsfyr6n-cloud/phosphor-download/main/install.sh | sh
```

Danach ein neues Terminal-Fenster öffnen und `phosphor` eingeben.

### Windows

PowerShell öffnen (Windows-Taste, „PowerShell“ tippen, Enter), diese Zeile einfügen und Enter drücken:

```powershell
irm https://raw.githubusercontent.com/98gtsfyr6n-cloud/phosphor-download/main/install.ps1 | iex
```

Danach `phosphor` eingeben.

Ohne Befehl geht es auch: [phosphor.exe herunterladen](https://github.com/98gtsfyr6n-cloud/phosphor-download/releases/latest/download/phosphor.exe) und doppelklicken. Warnt Windows („Der Computer wurde durch Windows geschützt“), auf „Weitere Informationen“ und dann „Trotzdem ausführen“.

### Beim ersten Start

Fragt der Mac oder Windows, ob PHOSPHOR Verbindungen annehmen darf: erlauben.

## Updates

PHOSPHOR sieht beim Start nach. Gibt es etwas Neues, steht es über der Suche. Mit `u` installieren, dann mit `q` beenden und neu starten. Konten und Chats bleiben.

## Wieder entfernen

- Mac und Linux: `rm ~/.local/bin/phosphor`
- Windows: den Ordner `%LOCALAPPDATA%\Programs\phosphor` löschen

Konten und Nachrichten liegen getrennt davon und bleiben, bis man ihren Ordner löscht: `~/Library/Application Support/phosphor` (Mac), `%AppData%\phosphor` (Windows), `~/.config/phosphor` (Linux).

## Gut zu wissen

- Beim Nachsehen nach Updates fragt PHOSPHOR bei GitHub an; GitHub sieht dabei deine IP-Adresse.
- Wer deine ID kennt, kann deine IP-Adresse finden und sehen, ob du online bist.
- Die Lizenzen der verwendeten Bibliotheken liegen jedem Release als `LICENSES.txt` bei.
