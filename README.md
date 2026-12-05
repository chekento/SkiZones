<div align="center">

<img src="assets/branding/icon_512.png" width="128" alt="SkiZones – winterliches PMDD-App-Icon mit SZ-Monogramm">

# SkiZones

**Dein Berg. Dein Resort. Dein nächster Winter.**

Ein eigenständiger 3D Ski Resort Tycoon für Android · **Deutsch / English**. Plane Abfahrten, erschließe neue Hänge und entwickle dein Skigebiet über mehrere Wintersaisons.

## ⬇️ Neueste öffentliche Android-APK

<!-- APK-DOWNLOAD:START -->
[![Download APK · neueste veröffentlichte Android-Preview](docs/images/download-apk.svg)](https://github.com/chekento/SkiZones/releases/download/v0.43.0/SkiZones-0.43.0-android-arm64.apk)

**Aktueller Download: v0.43.0 · Android ARM64 · Preview**

[Release & Installation](https://github.com/chekento/SkiZones/releases/tag/v0.43.0) · [Alle Versionen](https://github.com/chekento/SkiZones/releases) · [Download-Statistik](docs/downloads.json)

![APK-Downloads über alle öffentlichen Releases](docs/images/apk-downloads.svg)

*Nur APK-Dateien werden gezählt, einschließlich Previews. Prüfsummen und Metadaten sind ausgeschlossen. Downloads sind keine eindeutigen Installationen. Der Download-Link wird nach dem Build und zusätzlich stündlich aktualisiert; GitHub-Bildcaches können verzögern.*
<!-- APK-DOWNLOAD:END -->

> **Wichtig:** Das Banner führt immer direkt zur zuletzt *tatsächlich veröffentlichten* GitHub-APK, nicht zu einem nur geplanten oder laufenden Build. Installiere Updates über die vorhandene App, ohne sie zu deinstallieren. Sichere wichtige Spielstände vorher.

### Aktuell: SkiZones 0.42.4 – Speicher- und Backup-Hotfix

**Neu in 0.42.4:** Das Spiel vergleicht die überprüften Haupt- und Backup-Spielstände, bevor es lädt oder speichert. Ist die Sicherungsdatei bereits auf **Tag 9**, während die Hauptdatei nur **Tag 7** enthält, wird der neuere Stand bevorzugt und gegebenenfalls repariert. Ein älterer Spieltag darf die neuere Sicherung weder stillschweigend zurücksetzen noch beim Speichern überschreiben. Auch der Rückladevorgang und alte Karrierestände werden automatisch geprüft.

**Bereits seit 0.42.3:** Spielstände werden vor dem Ersetzen testweise wiederhergestellt und bei Fortschritt ungefähr alle 90 Real-Sekunden automatisch gesichert. Die Mitarbeiter nutzen reale Fuß-, Ski- und Liftwege, Köche und Servicekräfte bestimmen getrennt die Kapazität, Bergrettungsteams werden schneller eingesetzt und leere Resorts ab 19 Uhr sicher beschleunigt.

**Wichtiger Hinweis für bestehende Spielstände:** [**Aktuelle v0.42.4-APK**](https://github.com/chekento/SkiZones/releases/download/v0.42.4/SkiZones-0.42.4-android-arm64.apk) **als Update über die vorhandene App installieren. Nicht deinstallieren und keine App-Daten löschen.** Ein bereits verlorener Tag-9-Stand lässt sich nur wiederherstellen, wenn eine ausreichend intakte Original-, Backup- oder Wiederherstellungsdatei auf dem Gerät erhalten ist. Der erfolgreiche Android-30/36-CI-Lauf ersetzt keine Prüfung des konkreten Spielstands auf dem Smartphone.

[**Änderungen 0.42.4**](docs/releases/0.42.4.md) · [**Geprüftes Android-Release**](https://github.com/chekento/SkiZones/releases/tag/v0.42.4)

### Neu in SkiZones 0.42.0 – mehr Leben, mehr Gestaltung, mehr Spieltiefe

- **Pistenwerkstatt:** Touch-Bearbeitung mit Rückgängig und Wiederholen für Punkte, Glätten und Routenänderungen.
- **Lebendige Gäste:** Individuelle Pausen, Pistenstopps und genauerer Schneekontakt für Ski, Boards und Snowpark-Nutzung.
- **Zwanzig Snowpark-Module:** Frei platzieren, drehen und skalieren; mit Können, Verschleiß und Wartung verknüpft.
- **Zehn Grafikstile:** Erkennbare Gebäudefunktionen, detailliertere Fassaden und PMDD-Tiefenebenen.
- **Rettung und Betrieb:** Zwei Retter, Rücktransport mit Trage und Behandlung; passende Fachkräfte und geprüfte echte Wege.
- **Ziele und Akademie:** Erste Wirtschaftsziele ab Tag eins, dauerhafter Fortschritt, 28 Praxisfälle und Bergpaare.
- **Geprüfter Download:** Android API 30/36, historische Spielstände, Signaturkontinuität und anschließender Nutzer-Gerätetest.

[**Alle Änderungen in 0.42.0**](docs/releases/0.42.0.md) · [**APK herunterladen**](https://github.com/chekento/SkiZones/releases/download/v0.42.0/SkiZones-0.42.0-android-arm64.apk)




<details>
<summary>❄️ SkiZones 0.19: neues App-Icon und PMDD-Ladebildschirm</summary>

<img src="assets/branding/splash_1920.png" width="960" alt="PMDD 4.0 gestalteter SkiZones-Ladebildschirm mit Wintersportlern, Gondeln und Schneemann">

*Seit Version 0.19 als vollflächiger Android-Ladebildschirm integriert. Die PMDD-Tiefenwirkung ist bildgestalterisch; die statische Grafik verwendet keine Geräte-Sensorparallaxe.*

</details>



### Versionsarchiv und APK-Prüfstatus

**Öffentlich installierbare APK:** Der Downloadblock oben nennt die neueste tatsächlich veröffentlichte ARM64-APK.

**Früherer Spielstand-Hotfix 0.38.2 · Android-VersionCode 50:** [Spielstand-Reparatur als ARM64-APK](https://github.com/chekento/SkiZones/releases/tag/v0.38.2) · **[APK direkt herunterladen](https://github.com/chekento/SkiZones/releases/download/v0.38.2/SkiZones-0.38.2-android-arm64.apk)**. Verbesserte Prüfung und Reparatur alter Speicherstände, deutlich lesbareres Lade-/Speichermenü sowie 45 erfolgreich getestete historische Release-Spielstände. Die [vollständige Android-/Emulator-Prüfung einschließlich Signaturkontinuität](https://github.com/chekento/SkiZones/actions/runs/42372211243) und die [gesonderte Freigabeprüfung der installierbaren APK](https://github.com/chekento/SkiZones/actions/runs/42384836193) sind erfolgreich. **Wichtig: Als Update installieren, vorher nicht deinstallieren oder App-Daten löschen.** Drei gemeldete individuelle Problemspielstände konnten ohne Originaldateien noch nicht getestet werden. [Versionshinweise](docs/releases/0.38.2.md).

**Ältere Version 0.38.1 · Android-VersionCode 49:** [Veröffentlichte ARM64-Preview](https://github.com/chekento/SkiZones/releases/tag/v0.38.1). Der automatische öffentliche WC-Service respektiert Personalabwesenheit; Hygienealterung bleibt aktiv, Kosten entstehen nur bei tatsächlicher Wartung. Enthält den vollständigen 0.38.0-Stand mit Hotelbetrieb, eigenständigem WC-Manager, Speicherverwaltung, Alpenwelt und Touch-Radio. [Vollständige Freigabe einschließlich Android API 30/36, Altspielständen, Signaturkontinuität und In-place-Updates](https://github.com/chekento/SkiZones/actions/runs/42360334472) bestanden. [Änderungen und Prüfgrenzen](docs/releases/0.38.1.md).

| Entwicklungsstufe | Schwerpunkt | Status |
| --- | --- | --- |
| [0.23.0–0.27.0](https://github.com/chekento/SkiZones/releases) | Pistenmodule, Hotelwelten, Winterfeste, Szenarien, Kamera und Offline-Radio | Veröffentlicht |
| [0.30.0](docs/releases/0.30.0.md) | Alte Karrieren, erweiterte Radiosender, Hotellobby, Künstlerkanäle und mobile Bedienung | Veröffentlicht · Android 11/16 bestanden |
| [0.31.0](docs/releases/0.31.0.md) | Gesamthotfix einschließlich Zeitung, Radiowerbung, drei neuen Kunststilen und November-Plakaten | **Veröffentlicht · Android 11/16 bestanden** |
| [0.32.0](docs/releases/0.32.0.md) | Fünf Startbudgets, Bewerbermarkt, Missionshilfen, Original-Wortmarke, zehn Grafikstile und interaktiver Pistenplan | Veröffentlicht · Android 11/16 bestanden |
| [0.33.0](docs/releases/0.33.0.md) | Sofort gespeichertes Radio, laufende Sender, Bauabschluss-Inspektor, Wetter, Nächte, Spielecke und Rathausplan | Veröffentlicht · siehe Versionsarchiv |
| [0.36.0](docs/releases/0.36.0.md) | Feste Hotelbuchungen, reale Zimmerreinigung und mobiler Etagenplan; vollständiger 0.35.1-Hotfix enthalten | Veröffentlicht · Android API 30/36 bestanden |
| [0.37.0](docs/releases/0.37.0.md) | Feste Live-Pistenplanung, frei gezeichnete Wege mit vier gespeicherten Belägen und durchgehende Schneespuren | Veröffentlicht · Android API 30/36 bestanden |
| [0.38.0](docs/releases/0.38.0.md) | Hotelbetrieb, eigenständige öffentliche WCs mit Familien-Warteschlangen, Speicherverwaltung, Alpenwelt und Touch-Radio | Veröffentlicht · Android API 30/36 bestanden |
| [0.38.1](docs/releases/0.38.1.md) | Öffentlicher WC-Service berücksichtigt Personalabwesenheit und berechnet nur tatsächliche Wartung | Veröffentlicht · Android API 30/36 bestanden |
| [0.38.2](docs/releases/0.38.2.md) | Reparatur echter historischer Karrieren, lesbares Lademenü und geprüfte Android-Updatefähigkeit | Veröffentlicht · Android API 30/36 bestanden |

Versionsnummern im Quellcode und Release-Notizen allein bedeuten keine veröffentlichte APK. Der Download wird erst nach einem erfolgreichen Release aktualisiert.


<!-- PLAY-PROTECT:START -->
> **Google Play Protect:** Für 0.17.0 wurde „Schädliche App blockiert“ gemeldet. Version 0.18 entfernt den eigenen APK-Installer und die Installationsberechtigung; sie benötigt nur Internetzugriff. Ursache und Aufhebung der Google-Einstufung sind weiterhin **nicht bestätigt**. **[Status, Prüfnachweis und offizielle Prüfmöglichkeiten](docs/PLAY_PROTECT.md).**
<!-- PLAY-PROTECT:END -->

[![Build und Tests](https://github.com/chekento/SkiZones/actions/workflows/validate-and-build.yml/badge.svg)](https://github.com/chekento/SkiZones/actions/workflows/validate-and-build.yml)

</div>

## 0.33.0 · Laufendes Radio und ein lebendigerer Resortbetrieb

- **Radio sofort einstellen:** Sender, Ein/Aus und Lautstärken gelten direkt und bleiben gespeichert. Die Offline-Sender laufen rechnerisch nach Uhrzeit weiter; beim Wechsel beginnt die Wiedergabe an der aktuellen Stelle des laufenden Songs.
- **Nach dem Bauen direkt verwalten:** Fertige Gebäude, Pisten, Lifte und Wege öffnen ihren Anlageninspektor. Die untere Bauleiste verschwindet; eine neue Planung zeigt die Werkzeuge wieder.
- **Abend und Morgen:** Sicherer Zeitraffer für echte Fußwege zum Hotel, Abendangebot oder Ausgang, begrenzte vorgemerkte Nachfrage und tatsächliche Ankünfte nach freier Kapazität zwischen 08 und 10 Uhr.
- **Wetter mit mehr Abwechslung:** Seltenere Stürme ohne direkt aufeinanderfolgende Sturmtage, fünf deutlichere Wetteratmosphären und unveränderte Lift-Windgrenzen.
- **Freiwillige Spielecke:** Echtes Touch-Tic-Tac-Toe mit Computergegner in passenden Gebäuden. Weitere Koch-, Bar-, Hotel- und Billardspiele bleiben im Ausbauplan.
- **Rathaus und Orientierung:** Aktualisierte veröffentlichte Chronik und Zwei-Monats-Fahrplan bis Januar, auf Deutsch und Englisch. Die fünf Startbudgets, zehn Grafikstile und gesicherten Altkarrieren aus 0.32 bleiben erhalten.

[Alle Änderungen und Prüfgrenzen 0.33.0](docs/releases/0.33.0.md) · [Detaillierter Zwei-Monats-Plan](docs/ROADMAP_2026_11_2027_01.md).

## 0.31.0 · Gesamthotfix mit Radio, Zeitung und neun Kunststilen

Die veröffentlichte Preview verbindet die Spielstand-Reparaturen und die erweiterte Klangwelt mit den neuesten Winter- und Zeitungserweiterungen. Acht normale Berge, vier Karriereplätze und vier optionale reale Szenarien bleiben erhalten.

- **Alte Karrieren:** Wiederherstellung über gültige Slotdateien, Backups und erhaltene Originaldateien; echte 0.19- und 0.27-Saves gehören zur verpflichtenden Freigabe.
- **Radio:** erweiterte Offline-Programme mit Titel-/Künstler-Credits, Crossfades und gespeicherten Lautstärken. Hotel Lobby FM begleitet ausschließlich die Hotelverwaltung. Das schrille synthetische FX-Fiepen bleibt abgeschaltet.
- **Eigene Künstlerkanäle:** ERG0SPHERE Journey und KoSch Milton – Ska'radise Lost öffnen SoundCloud ausschließlich nach Klick. Die Album-Masters sind nicht offline in der APK eingebettet. Suno ist weiterhin nicht angebunden.
- **Zeitung und Kunst:** individuelles Alpen-ExtraBlatt mit echten Resortzahlen, Erfolgen und täglich wechselnder Werbung für sämtliche registrierten Radiosender. Neon Noir, Aurora Ink und Bauhaus ergänzen die bisherigen sechs speicherbaren Stile.
- **Winterdorf:** Rathaus mit Chronik für neue Orte und zusätzliche Dekoration an vorhandenen Wegen. Bestehende Saves können das Rathaus im Baukatalog für 18.000 € ergänzen. Anklickbare Plakate erscheinen vom 1. bis 30. November; am 1. Dezember beginnt der Adventskalender. Für das bisher nicht als Spielasset verifizierte Originalplakat ist eine prozedurale Ersatzgrafik enthalten.
- **Bedienung:** größere mobile Sicherheitsabstände, freie Kamera bei geschlossenen Fenstern und klare Pause-/Zurück-Regeln für Plakate und Innenräume.

[Gesamte Änderungen 0.31.0](docs/releases/0.31.0.md) · [0.30-Hotfix](docs/releases/0.30.0.md). Physische Handy-Hörtests, authentische Genre-Nachkuratierung und eine vollständige Fahrtprüfung aller importierten Szenarioabschnitte bleiben zusätzliche Arbeit.

<details>
<summary>SkiZones 0.31.0: echte Spielansichten der Zeitung und drei neuen Kunststile</summary>

Diese Aufnahmen stammen aus gerenderten Godot-Testresorts. Sie zeigen die tatsächliche Oberfläche und Grafik der veröffentlichten 0.31.0; der Downloadblock oben nennt weiterhin ausschließlich veröffentlichte APKs.

![Alpen-ExtraBlatt mit echten Resortzahlen und zwei redaktionellen Spalten](docs/screenshots/newspaper-031.webp)

![Neon Noir: Cyberalpen mit violettem Licht und eigener Baumgeometrie](docs/screenshots/neon-noir-031.webp)

![Aurora Ink: türkisfarbene Winterlandschaft und malerische Baumkronen](docs/screenshots/aurora-ink-031.webp)

![Bauhaus: geometrische Bäume und plakative Relief-Farbflächen](docs/screenshots/bauhaus-031.webp)

![Novemberankündigung mit funktionierender Rückkehr zur Piste](docs/screenshots/winter-poster-031.webp)

</details>

## Rückblick: 0.23.0 · Mehr Landschaft, eigene Pistenmodule und freiere Dorfplanung

**Den Berg leichter lesen und liebevoller ausbauen:** dauerhaft einblendbare Höhenlinien, klarere Geländeschattierung, drei Baumarten und mehr Wald. Kleine Felsen, Steine, Sträucher, Stämme, Schneeverwehungen und erste Rehe, Füchse und Schneehasen beleben freie Flächen. Wege und Plätze erhalten gemeinsame, abgerundete Ränder mit kleinen Schneeböschungen.

- **Pistenwerkstatt:** eine gebaute Piste antippen → **Pistenmodule · Rampen & Rails**. Rampen, Rails und Schneewellen können abschnittsweise platziert, seitlich versetzt und einzeln geändert werden. Anfänger fahren vorbei, geübte Gäste nutzen Module auf ihrer tatsächlichen Linie.
- **Übersichtlicher Dorfkatalog:** Vollbild mit Gebäudevorschauen, Kategorien, Suche, Preisen und Betriebskosten. Titelzeile ziehen, unten rechts die Größe ändern oder als kleines Fenster beim Bauen offen lassen. Auch Minispiele und Hotelverwaltung bekommen bewegliche Fenster.
- **Realistischere Details:** eingezogene, locker hängende Schleppliftgehänge; bei echten Fahrgästen ausgezogene und geneigte Seile. Zusätzlich klarere Lichtflächen und mehr Fassaden- und Körperdetails.
- **Kürzere Tage, gemütlicher Abend:** drei Tageslängen; standardmäßig rund 44 Prozent kürzere Skitage. Von 17 bis 22 Uhr bleibt mehr Ruhe zum Planen. Ruhige Nächte laufen viel schneller zum Morgen vor, auch wenn Gäste im Hotel schlafen.
- **Weiterhin enthalten:** eigene Drei-Pizza-Karte, Aktivitäten in allen 26 Gebäudetypen, sechs Unterkunftsarten, Hotelketten, Wochenkarten mit Kostenuntergrenze, verbesserte Serviceerlöse, 1.000 Achievements und fünf Grafikstile.

[Bedienung und vollständige Änderungen 0.23.0](docs/releases/0.23.0.md). Der Download oben wird nach den vollständigen Spielstand-, Grafik-, Signatur- und Android-Prüfungen auf die veröffentlichte APK umgestellt.

## Rückblick: 0.22.0 · Gebäude-Minispiele, eigene Pizzakarte und Hotelketten

**Gebäude antippen → Gebäude betreten · Spielen & Verwalten.** Alle 26 Gebäudetypen besitzen eine freiwillige Aktivität. Die Pizzeria bietet genau drei selbst benannte Pizzen mit eigenen Belägen; Skischule, Restaurant, Bar, Snackstände und Kaiserschmarrn haben passende kurze Spiele. Drei belohnte Schichten pro Gebäude und Tag bringen Prämien und begrenzte Serviceboni.

- **Sechs Unterkunftsarten:** Ferienhütte, Ferienapartments, Alpenchalet, Alpenpension, Berghotel und Grandhotel. Mehrtägige Feriengäste nutzen echte Zimmerkapazität und erreichbare Wege auch im Normalmodus.
- **Hotelverwaltung:** eigene Nachtpreise, Personal, Familien-/Premiumanteile, Frühstück, Reinigung, Komfortstufen, Bewertungen, Belegung und frei benannte Hotelketten innerhalb des Resorts.
- **Wochenkarten und bessere Einnahmen:** optionale Wochenrabatte mit Kostenuntergrenze, einmalige Vorauszahlung und korrekte tägliche Ticketabrechnung für übrige Urlaubsgäste. Sieben Gastronomie-/Servicegebäude erhalten höhere Grundumsätze.
- **Fortschritt und Gestaltung:** 1.000 Achievements, 500 Meisterschaftsränge, Sponsoring und fünf Grafikstile. Karriere, freier Aufbau und die acht Fantasiekarten bleiben die Hauptmodi; Szenarien bleiben deaktiviert.

**Freigegeben nach automatisierten Spiel-, Grafik-, Spielstand-, Signatur- und Android-30/36-Prüfungen.** [Vollständige Änderungen 0.22.0](docs/releases/0.22.0.md) · [APK und Release](https://github.com/chekento/SkiZones/releases/tag/v0.22.0).

## Rückblick: 0.21.0 · Fünf Grafikstile, neuer Baukatalog und mehr Platz für den Berg

Die neue 0.21-Preview führt **Alpin, Comic, Pastell, Filmisch und Winterklar** als fünf unabhängig von der Qualitätsstufe speicherbare Grafikstile ein. Schnee, Felsen, Wald, Himmel und Licht besitzen separate Paletten, ohne Pisten, Geländephysik oder gespeicherte Anlagen zu verändern. Das Hauptmenü ist nach Hauptspiel, Resort, Darstellung und Community neu gegliedert; reale Szenarien bleiben deaktiviert.

Beim Bauen helfen größere Finger-Ziele, automatische Zeilenumbrüche, ein ausblendbarer Resort-Kompass, **Rückgängig/Wiederholen für Pisten-, Lift- und Wegpunkte** sowie eine präzisere Fingerbedienung. Die vollständigen automatisierten Tests inklusive alter Karrieren und Android 30/36 sind die Release-Voraussetzung. Weitere NPC-, Wirtschafts- und Landschaftsverbesserungen bleiben auf der [offenen Roadmap](https://github.com/chekento/SkiZones/issues/15). [Ausführliche Änderungen zu 0.21.0](docs/releases/0.21.0.md).

## Rückblick: 0.20.2 · Fokus auf den normalen Spielmodus

Version 0.20.2 deaktiviert die Szenarien im Spielmenü und konzentriert sich auf Karriere, freien Aufbau und die acht Fantasiegebiete. Historische Szenariodateien bleiben erhalten. Die Veröffentlichung vom 2. November 2026 repariert die Wiederherstellung alter 0.19-Karrieren und verbessert die Ladefortschrittsanzeige sowie Android-Appwechsel und die Sicherheit der vier Karriere-Slots.

[Release 0.20.2](https://github.com/chekento/SkiZones/releases/tag/v0.20.2) · [Änderungen 0.20.2](docs/releases/0.20.2.md).

## Rückblick: Neu in 0.20.0 · Kompakte Skiorte und mehrtägiger Hotelurlaub

Braunlage, Filzmoos, Kitzbühel und Seiser Alm erhalten kleine spielbare Ortskerne mit Hotels, Restaurant, Snackstand, Skischule und Abendangebot. Zusätzliche stilisierte Häuser nutzen belegte OSM-Standorte und generische Namen.

- **Mehrere Urlaubstage:** belegbare Hotelzimmer, tatsächlicher Rückweg, Schlafen und Fortsetzung am Morgen; dieselben Personen bleiben über Mitternacht und Save/Load erhalten.
- **Familien im Hotel:** unabhängige Eltern und Kinder übernachten gemeinsam. Fünf Personen buchen und bezahlen drei Zimmer; Kinder verlassen das Hotel mit ihrer Betreuung.
- **Geschäftsergebnisse:** Tagesumsatz, Personalkosten, Standortkosten und Gewinn/Verlust pro eigenem Betrieb.
- **Pistenverkehr:** freie Überholspuren mit seitlichem Sicherheitsabstand statt durchgehender Anhalteketten.
- **PMDD-Laden:** Prozentfortschritt beim Start und Szenariowechsel; nur das ausgewählte reale Gebiet wird vorbereitet.

Auf belegten Straßen fährt ein sichtbarer fiktiver **Hotel-Gondel-Spielbus**. Er hat in dieser Version **noch keine modellierte Fahrgastbeförderung**. Die pistennahe OSM-Abdeckung ist weiterhin partiell.

**Freigabe:** 1.558 Modell-/Grafikprüfungen, 22 Offline-Quellentests und 53 Android-Emulatorfälle bestanden. [Detaillierte Release-Notizen](docs/releases/0.20.0.md) · [Prüfnachweis und Benchmark](docs/VALIDATION.md).

## Community & Feedback

**SkiZones auf KoSchpendium** ist unser Treffpunkt für Spieler, Ideen, Fragen und Screenshots. Für reproduzierbare Fehler und konkrete Verbesserungen gibt es strukturierte GitHub-Issues.

| Community & Hilfe | Direkter Einstieg |
|---|---|
| 💬 **Community-Forum auf Discord** | **[KoSchpendium – SkiZones beitreten](https://discord.gg/AFXtwWvm)** |
| 🐛 **Fehler melden** | [Bugreport-Formular öffnen](https://github.com/chekento/SkiZones/issues/new?template=bug_report.yml) |
| 💡 **Funktion wünschen** | [Feature-Vorschlag einreichen](https://github.com/chekento/SkiZones/issues/new?template=feature_request.yml) |
| 📋 **Offene Meldungen verfolgen** | [Issues und Entwicklungswünsche](https://github.com/chekento/SkiZones/issues) |
| 📖 **Regeln, Hilfe & Feedback** | [Community-Leitfaden](docs/COMMUNITY.md) · [Support](SUPPORT.md) |

GitHub Discussions ist zusätzlich vorbereitet und kann nach Aktivierung unter **Repository Settings → Features → Discussions** als GitHub-Forum genutzt werden. Bis dahin ist **Discord das aktive Community-Forum**.

## Versionshistorie und APK-Archiv

<!-- VERSION-ARCHIVE:START -->
Für **59 veröffentlichte Android-Preview-Versionen** sind APK-Dateien vorhanden. Jede Version kann separat heruntergeladen werden.

**[Vollständiges, detailliertes Changelog](CHANGELOG.md)** · [GitHub-Releases](https://github.com/chekento/SkiZones/releases)

| Version | Datum (UTC) | Schwerpunkt | APK | Detaillierte Notizen |
|---|---|---|---|---|
| **[v0.43.0](https://github.com/chekento/SkiZones/releases/tag/v0.43.0)** | 05.12.2026 | Weihnachtsversion mit neuem Adventskalender | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.43.0/SkiZones-0.43.0-android-arm64.apk) | [Details](docs/releases/0.43.0.md) |
| **[v0.42.6](https://github.com/chekento/SkiZones/releases/tag/v0.42.6)** | 04.12.2026 | Weihnachtswelt & Dezember-Update | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.42.6/SkiZones-0.42.6-android-arm64.apk) | [Details](docs/releases/0.42.6.md) |
| **[v0.42.4](https://github.com/chekento/SkiZones/releases/tag/v0.42.4)** | 21.11.2026 | Spielstandsicherheit: neuestes Backup gewinnt | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.42.4/SkiZones-0.42.4-android-arm64.apk) | [Details](docs/releases/0.42.4.md) |
| **[v0.42.3](https://github.com/chekento/SkiZones/releases/tag/v0.42.3)** | 21.11.2026 | P0-Spielstandsicherheit, Personalwege, Rettung und schnelle Nächte | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.42.3/SkiZones-0.42.3-android-arm64.apk) | [Details](docs/releases/0.42.3.md) |
| **[v0.42.2](https://github.com/chekento/SkiZones/releases/tag/v0.42.2)** | 19.11.2026 | Personal, Bergwacht und beschleunigte Nächte | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.42.2/SkiZones-0.42.2-android-arm64.apk) | [Details](docs/releases/0.42.2.md) |

<details>
<summary>Ältere APK-Versionen anzeigen (54)</summary>

| Version | Datum (UTC) | Schwerpunkt | APK | Detaillierte Notizen |
|---|---|---|---|---|
| **[v0.42.1](https://github.com/chekento/SkiZones/releases/tag/v0.42.1)** | 19.11.2026 | Hotfix für Liftbewegung und Pistenrettung | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.42.1/SkiZones-0.42.1-android-arm64.apk) | [Details](docs/releases/0.42.1.md) |
| **[v0.42.0](https://github.com/chekento/SkiZones/releases/tag/v0.42.0)** | 16.11.2026 | Alpenwelt, NPCs und Pistenwerkstatt | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.42.0/SkiZones-0.42.0-android-arm64.apk) | [Details](docs/releases/0.42.0.md) |
| **[v0.41.1](https://github.com/chekento/SkiZones/releases/tag/v0.41.1)** | 11.11.2026 | Android Preview · Rettungs- und Personal-Hotfix | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.41.1/SkiZones-0.41.1-android-arm64.apk) | [Details](docs/releases/0.41.1.md) |
| **[v0.40.1](https://github.com/chekento/SkiZones/releases/tag/v0.40.1)** | 10.11.2026 | Karriere-Rettung und Saisontermine | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.40.1/SkiZones-0.40.1-android-arm64.apk) | [Details](docs/releases/0.40.1.md) |
| **[v0.40.0](https://github.com/chekento/SkiZones/releases/tag/v0.40.0)** | 09.11.2026 | Alpine Renaissance, sichere Spielstände und Skischulkurse | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.40.0/SkiZones-0.40.0-android-arm64.apk) | [Details](https://github.com/chekento/SkiZones/releases/tag/v0.40.0) |
| **[v0.39.1](https://github.com/chekento/SkiZones/releases/tag/v0.39.1)** | 08.11.2026 | Stabilisierungs-Hotfix für bestehende Resorts | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.39.1/SkiZones-0.39.1-android-arm64.apk) | [Details](docs/releases/0.39.1.md) |
| **[v0.39.0](https://github.com/chekento/SkiZones/releases/tag/v0.39.0)** | 07.11.2026 | Spielstände, sichere Reparatur und Vollbildverwaltung | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.39.0/SkiZones-0.39.0-android-arm64.apk) | [Details](docs/releases/0.39.0.md) |
| **[v0.38.2](https://github.com/chekento/SkiZones/releases/tag/v0.38.2)** | 07.11.2026 | Lesbare Spielstände und wirksame Reparatur | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.38.2/SkiZones-0.38.2-android-arm64.apk) | [Details](docs/releases/0.38.2.md) |
| **[v0.38.1](https://github.com/chekento/SkiZones/releases/tag/v0.38.1)** | 07.11.2026 | WC-Service respektiert Personalabwesenheit | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.38.1/SkiZones-0.38.1-android-arm64.apk) | [Details](docs/releases/0.38.1.md) |
| **[v0.38.0](https://github.com/chekento/SkiZones/releases/tag/v0.38.0)** | 07.11.2026 | Alpenwelt und übersichtlichere Resortverwaltung | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.38.0/SkiZones-0.38.0-android-arm64.apk) | [Details](docs/releases/0.38.0.md) |
| **[v0.37.0](https://github.com/chekento/SkiZones/releases/tag/v0.37.0)** | 06.11.2026 | feste Pistenplanung und sichtbare Wege | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.37.0/SkiZones-0.37.0-android-arm64.apk) | [Details](docs/releases/0.37.0.md) |
| **[v0.36.0](https://github.com/chekento/SkiZones/releases/tag/v0.36.0)** | 06.11.2026 | Hotelzimmer und Etagenplan | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.36.0/SkiZones-0.36.0-android-arm64.apk) | [Details](docs/releases/0.36.0.md) |
| **[v0.35.1](https://github.com/chekento/SkiZones/releases/tag/v0.35.1)** | 06.11.2026 | Stabilitäts-Hotfix | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.35.1/SkiZones-0.35.1-android-arm64.apk) | [Details](docs/releases/0.35.1.md) |
| **[v0.35.0](https://github.com/chekento/SkiZones/releases/tag/v0.35.0)** | 05.11.2026 | Radio, echte Verkäufe und beständige Schneewege | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.35.0/SkiZones-0.35.0-android-arm64.apk) | [Details](docs/releases/0.35.0.md) |
| **[v0.34.1](https://github.com/chekento/SkiZones/releases/tag/v0.34.1)** | 05.11.2026 | Hotfix: echte Tagesgäste und gestaffelte Hotelaufbrüche | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.34.1/SkiZones-0.34.1-android-arm64.apk) | [Details](docs/releases/0.34.1.md) |
| **[v0.34.0](https://github.com/chekento/SkiZones/releases/tag/v0.34.0)** | 05.11.2026 | Lebendige Alpenwelt, CC0-Radio und intuitive Bauansicht | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.34.0/SkiZones-0.34.0-android-arm64.apk) | [Details](docs/releases/0.34.0.md) |
| **[v0.33.2](https://github.com/chekento/SkiZones/releases/tag/v0.33.2)** | 05.11.2026 | SkiZones v0.33.2 — Rettung alter Spielstände und Freier Aufbau | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.33.2/SkiZones-0.33.2-android-arm64.apk) | [Details](docs/releases/0.33.2.md) |
| **[v0.33.1](https://github.com/chekento/SkiZones/releases/tag/v0.33.1)** | 05.11.2026 | Alpine Arcade Contrast Hotfix | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.33.1/SkiZones-0.33.1-android-arm64.apk) | [Details](docs/releases/0.33.1.md) |
| **[v0.33.0](https://github.com/chekento/SkiZones/releases/tag/v0.33.0)** | 04.11.2026 | Alpine Weather & Playable Resort Activities | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.33.0/SkiZones-0.33.0-android-arm64.apk) | [Details](docs/releases/0.33.0.md) |
| **[v0.32.0](https://github.com/chekento/SkiZones/releases/tag/v0.32.0)** | 04.11.2026 | Winter Operations & Curated Radio | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.32.0/SkiZones-0.32.0-android-arm64.apk) | [Details](docs/releases/0.32.0.md) |
| **[v0.31.0](https://github.com/chekento/SkiZones/releases/tag/v0.31.0)** | 04.11.2026 | Gesamthotfix: Radio, alte Karrieren und künstlerischer Winter | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.31.0/SkiZones-0.31.0-android-arm64.apk) | [Details](docs/releases/0.31.0.md) |
| **[v0.30.0](https://github.com/chekento/SkiZones/releases/tag/v0.30.0)** | 04.11.2026 | Hotfix: alte Karrieren, Radio und mobile Bedienung | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.30.0/SkiZones-0.30.0-android-arm64.apk) | [Details](docs/releases/0.30.0.md) |
| **[v0.27.0](https://github.com/chekento/SkiZones/releases/tag/v0.27.0)** | 04.11.2026 | Nahtlose Alpine-Radio-Klangwelt (erste Iteration) | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.27.0/SkiZones-0.27.0-android-arm64.apk) | [Details](docs/releases/0.27.0.md) |
| **[v0.26.0](https://github.com/chekento/SkiZones/releases/tag/v0.26.0)** | 03.11.2026 | Alpine Radio, Crewleben und illustrierter Pistenatlas | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.26.0/SkiZones-0.26.0-android-arm64.apk) | [Details](docs/releases/0.26.0.md) |
| **[v0.25.0](https://github.com/chekento/SkiZones/releases/tag/v0.25.0)** | 03.11.2026 | Lineare Hotelmodule und wiederkehrende Winterfeste | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.25.0/SkiZones-0.25.0-android-arm64.apk) | [Details](docs/releases/0.25.0.md) |
| **[v0.24.0](https://github.com/chekento/SkiZones/releases/tag/v0.24.0)** | 03.11.2026 | Hotel-Mikrowelten und sechs neue Landschaftsdetails | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.24.0/SkiZones-0.24.0-android-arm64.apk) | [Details](docs/releases/0.24.0.md) |
| **[v0.23.0](https://github.com/chekento/SkiZones/releases/tag/v0.23.0)** | 03.11.2026 | Landschaft, Pistenwerkstatt und freiere Dorfplanung | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.23.0/SkiZones-0.23.0-android-arm64.apk) | [Details](docs/releases/0.23.0.md) |
| **[v0.22.0](https://github.com/chekento/SkiZones/releases/tag/v0.22.0)** | 03.11.2026 | Lebendige Pisten, kreative Bergwelten und 1.000 Erfolge | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.22.0/SkiZones-0.22.0-android-arm64.apk) | [Details](docs/releases/0.22.0.md) |
| **[v0.21.0](https://github.com/chekento/SkiZones/releases/tag/v0.21.0)** | 02.11.2026 | Bergwelt, Spielgefühl und fünf Bildstile | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.21.0/SkiZones-0.21.0-android-arm64.apk) | [Details](docs/releases/0.21.0.md) |
| **[v0.20.2](https://github.com/chekento/SkiZones/releases/tag/v0.20.2)** | 02.11.2026 | Hauptspiel vor Szenarien | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.20.2/SkiZones-0.20.2-android-arm64.apk) | [Details](docs/releases/0.20.2.md) |
| **[v0.20.0](https://github.com/chekento/SkiZones/releases/tag/v0.20.0)** | 01.11.2026 | kompakte Skiorte, mehrtägige Hotelgäste und fließender Pistenverkehr | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.20.0/SkiZones-0.20.0-android-arm64.apk) | [Details](docs/releases/0.20.0.md) |
| **[v0.19.0](https://github.com/chekento/SkiZones/releases/tag/v0.19.0)** | 01.11.2026 | PMDD-Winterbranding und vollflächiger Ladebildschirm | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.19.0/SkiZones-0.19.0-android-arm64.apk) | [Details](docs/releases/0.19.0.md) |
| **[v0.18.0](https://github.com/chekento/SkiZones/releases/tag/v0.18.0)** | 31.10.2026 | Anlagen direkt verwalten und leichter anschließen | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.18.0/SkiZones-0.18.0-android-arm64.apk) | [Details](docs/releases/0.18.0.md) |
| **[v0.17.0](https://github.com/chekento/SkiZones/releases/tag/v0.17.0)** | 31.10.2026 | Vier Karrieren, Updates und eigene Wege | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.17.0/SkiZones-0.17.0-android-arm64.apk) | [Details](docs/releases/0.17.0.md) |
| **[v0.16.0](https://github.com/chekento/SkiZones/releases/tag/v0.16.0)** | 30.10.2026 | Gäste mit eigenen Urlaubswünschen | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.16.0/SkiZones-0.16.0-android-arm64.apk) | [Details](docs/releases/0.16.0.md) |
| **[v0.15.0](https://github.com/chekento/SkiZones/releases/tag/v0.15.0)** | 30.10.2026 | Stabile Karte, klare Missionen und direkte Liftteams | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.15.0/SkiZones-0.15.0-android-arm64.apk) | [Details](docs/releases/0.15.0.md) |
| **[v0.14.3](https://github.com/chekento/SkiZones/releases/tag/v0.14.3)** | 30.10.2026 | Pistenpunkte und echte Anschlüsse | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.14.3/SkiZones-0.14.3-android-arm64.apk) | [Details](docs/releases/0.14.3.md) |
| **[v0.14.2](https://github.com/chekento/SkiZones/releases/tag/v0.14.2)** | 30.10.2026 | Pistenpunkte und echte Anschlüsse | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.14.2/SkiZones-0.14.2-android-arm64.apk) | [Details](docs/releases/0.14.2.md) |
| **[v0.14.1](https://github.com/chekento/SkiZones/releases/tag/v0.14.1)** | 30.10.2026 | Real Resorts & 24h Operations | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.14.1/SkiZones-0.14.1-android-arm64.apk) | [Details](docs/releases/0.14.1.md) |
| **[v0.14.0](https://github.com/chekento/SkiZones/releases/tag/v0.14.0)** | 30.10.2026 | Real Resorts & 24h Operations | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.14.0/SkiZones-0.14.0-android-arm64.apk) | [Details](docs/releases/0.14.0.md) |
| **[v0.13.0](https://github.com/chekento/SkiZones/releases/tag/v0.13.0)** | 29.10.2026 | Alpine Villages & Eight Resorts | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.13.0/SkiZones-0.13.0-android-arm64.apk) | [Details](docs/releases/0.13.0.md) |
| **[v0.12.0](https://github.com/chekento/SkiZones/releases/tag/v0.12.0)** | 29.10.2026 | Präzise klicken, Breite wählen, Kurven glätten | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.12.0/SkiZones-0.12.0-android-arm64.apk) | [Details](docs/releases/0.12.0.md) |
| **[v0.11.0](https://github.com/chekento/SkiZones/releases/tag/v0.11.0)** | 29.10.2026 | Besser planen, echte Bedürfnisse, Deutsch und Englisch | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.11.0/SkiZones-0.11.0-android-arm64.apk) | [Details](docs/releases/0.11.0.md) |
| **[v0.10.0](https://github.com/chekento/SkiZones/releases/tag/v0.10.0)** | 28.10.2026 | Eine kleine Winterwelt und verlässlich weiterspielen | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.10.0/SkiZones-0.10.0-android-arm64.apk) | [Details](docs/releases/0.10.0.md) |
| **[v0.9.0](https://github.com/chekento/SkiZones/releases/tag/v0.9.0)** | 28.10.2026 | Wege, Schwung und Gegenanstiege | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.9.0/SkiZones-0.9.0-android-arm64.apk) | [Details](docs/releases/0.9.0.md) |
| **[v0.8.0](https://github.com/chekento/SkiZones/releases/tag/v0.8.0)** | 28.10.2026 | Ein Skitag geht wirklich zu Ende | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.8.0/SkiZones-0.8.0-android-arm64.apk) | [Details](docs/releases/0.8.0.md) |
| **[v0.7.0](https://github.com/chekento/SkiZones/releases/tag/v0.7.0)** | 28.10.2026 | Flüssiger Betrieb und dein eigener Resortstil | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.7.0/SkiZones-0.7.0-android-arm64.apk) | [Details](docs/releases/0.7.0.md) |
| **[v0.6.0](https://github.com/chekento/SkiZones/releases/tag/v0.6.0)** | 27.10.2026 | Bauen und Bergleben | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.6.0/SkiZones-0.6.0-android-arm64.apk) | [Details](docs/releases/0.6.0.md) |
| **[v0.5.0](https://github.com/chekento/SkiZones/releases/tag/v0.5.0)** | 27.10.2026 | Lifte und Stationsplätze | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.5.0/SkiZones-0.5.0-android-arm64.apk) | [Details](docs/releases/0.5.0.md) |
| **[v0.4.0](https://github.com/chekento/SkiZones/releases/tag/v0.4.0)** | 27.10.2026 | Dein Verlauf entscheidet | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.4.0/SkiZones-0.4.0-android-arm64.apk) | [Details](docs/releases/0.4.0.md) |
| **[v0.3.0](https://github.com/chekento/SkiZones/releases/tag/v0.3.0)** | 27.10.2026 | Spuren im Schnee | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.3.0/SkiZones-0.3.0-android-arm64.apk) | [Details](docs/releases/0.3.0.md) |
| **[v0.2.0](https://github.com/chekento/SkiZones/releases/tag/v0.2.0)** | 27.10.2026 | Alpen und Karriere | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.2.0/SkiZones-0.2.0-android-arm64.apk) | [Details](docs/releases/0.2.0.md) |
| **[v0.1.1](https://github.com/chekento/SkiZones/releases/tag/v0.1.1)** | 27.10.2026 | Android Preview | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.1.1/SkiZones-0.1.1-android-arm64.apk) | [Details](docs/releases/0.1.1.md) |
| **[v0.42.0-test.1](https://github.com/chekento/SkiZones/releases/tag/v0.42.0-test.1)** | 15.11.2026 | Test 1 für Android ARM64 | [APK ARM64](https://github.com/chekento/SkiZones/releases/download/v0.42.0-test.1/SkiZones-0.42.0-test1-android-arm64.apk) | [Details](https://github.com/chekento/SkiZones/releases/tag/v0.42.0-test.1) |

</details>

Alle APKs sind Android-ARM64-Previews. Prüfsummen, Versionshinweise, Einschränkungen und Tests sind in den jeweiligen Release-Notizen dokumentiert. Die Tabelle wird nach Veröffentlichungen und beim stündlichen Release-Abgleich erneuert.
<!-- VERSION-ARCHIVE:END -->

## Neu in 0.18.0 · Anlagen direkt verwalten und leichter anschließen

**Betrieb, Personal und Gestaltung gehören zur ausgewählten Anlage.** Ein gemeinsames Anlagenfenster bündelt die zugehörigen Aktionen; Tal-, Mittel- und Bergstation bleiben als ganzer Liftverbund sichtbar.

| Änderung | Verhalten im Spiel |
| --- | --- |
| **Liftanschlüsse** | Sichere markierte Standorte neben bestehenden Stationen, automatische Zuordnung von Tal und Berg, flache Verbindungslifte und tatsächliche Längenhinweise. Neue Anlagen erhalten echte Fußwege; Gipfelerweiterungen können am erreichbaren Stationsplatz anschließen. |
| **Liftbetrieb** | Alle Stationsteams zusammen oder einzeln besetzen, Schichten und Reserve direkt verwalten, Abschnitte schalten, Störungen reparieren und Ersatzteile bestellen. Gemeinsame Mittelstationen berechnen ein Team. |
| **Gebäudemenüs** | Eigene Mitarbeiter, Öffnung, Ausbau, Gestaltung und bestätigter Abbau. Werkstätten verwalten ihre Reparaturen, Garagen Fahrzeuge und Präparierung, Bergwachtstationen ihre Einsätze. |
| **Warme Dorfangebote** | Kakaoladen, Kaiserschmarrn-Laden und Pizzeria mit echten Gästen, Kapazitäten, Personalbedarf und Besuchserlösen. Der Baukatalog beginnt mit günstigen Angeboten und nennt deren Zweck. |
| **GitHub im Browser** | Die Versionsprüfung bleibt im Spiel; vor dem Öffnen der Veröffentlichung wird gespeichert. Browser und Android übernehmen Download und Aktualisierung. Die eigene Installationsberechtigung und der APK-Installer sind entfernt. |

**Die vorhandene App installiert lassen:** Die neue APK als Aktualisierung über die bisherige App installieren. Die vier Karrieren und anderen Spielstände bleiben bei der gleich signierten Aktualisierung erhalten. Eine unabhängige Aufhebung der gemeldeten Play-Protect-Einstufung ist nicht bestätigt.

**1.428 Modell-/Grafikprüfungen in 45 Suiten und 53 Android-Fälle bestanden.** Die gleich signierte Aktualisierung erhält alle vier Karrieren.

[Änderungen in 0.18.0](docs/releases/0.18.0.md) · [Play-Protect-Status](docs/PLAY_PROTECT.md) · [Spielstände und Updates](docs/UPDATES_UND_SPIELSTAENDE.md) · [Prüfnachweis](docs/VALIDATION.md)

| Alle Stationen eines Liftverbunds | Reparaturen direkt in der Werkstatt |
| --- | --- |
| ![Tal-, Mittel- und Bergstation gemeinsam mit realer Dienstbesetzung](docs/screenshots/three-stations-0180.webp) | ![Direkte Werkstattverwaltung mit Mitarbeitern, Reparatur und Ersatzteilen](docs/screenshots/asset-operations-0180.webp) |

| Liftplanung mit automatischer Stationszuordnung | Eigene warme Gastronomie mit Betrieb und Team |
| --- | --- |
| ![Liftplanung im vollen Kartenfenster mit tatsächlichem Stationszugang](docs/screenshots/lift-docking-0180.webp) | ![Pizzeria mit eigenen Betriebs- und Personalaktionen](docs/screenshots/village-food-0180.webp) |

Tatsächliche PC-Spielaufnahmen aus den reproduzierbaren Prüfszenen mit vorbereiteten Speicherständen.

## Neu in 0.17.0 · Vier Karrieren und Updates mit erhaltenen Spielständen

**Vier eigene Karrieren, einzeln bewegte Familien und mehr Zeit am Berg.** Im Hauptmenü wählst du einen der vier Speicherplätze. Freier Aufbau und Szenarien behalten zusätzliche Speicherstände.

| Änderung | Verhalten im Spiel |
| --- | --- |
| **GitHub-Updates** | Automatische und manuelle Prüfung, geprüfter Download und Android-Update über die vorhandene App. Vorher wird gespeichert; die Karrieren bleiben erhalten. |
| **Eigene Wege in der Gruppe** | Erwachsene dürfen getrennte Runden fahren. Kinder werden begleitet; Treffen zum Essen und zu gemeinsamen Abfahrten führen die Gruppe wieder zusammen. |
| **Längere Tage und Nächte** | Sechsfach längere Tage; Bewegung bei 1× wie bisher bei 4×, dazu weiterhin 4× Vorspulen. Nachtgäste können bis zum Morgengrauen bleiben; leere Nächte laufen automatisch schneller. |
| **Ankunft und Liftwege** | Gäste betreten und verlassen alle zwölf Karten am Rand. Neue Lifte bekommen einen tatsächlichen, mitberechneten Fußweg zum vorhandenen Netz. |

**Die vorhandene App installiert lassen:** Für den Wechsel von 0.16 auf 0.17 die neue APK als Aktualisierung installieren. Danach stehen integrierte Updates für folgende Versionen bereit.

**1.343 Modell-/Grafikprüfungen und 57 Android-Emulatorfälle bestanden.** Alle vier Karrieren bleiben beim geprüften Android-Update erhalten.

[Änderungen in 0.17.0](docs/releases/0.17.0.md) · [Spielstände und Updates](docs/UPDATES_UND_SPIELSTAENDE.md) · [Gäste verstehen](docs/GAESTE_UND_URLAUB.md) · [Prüfnachweis](docs/VALIDATION.md)

| Vier unabhängige Karriereplätze | Einzelne Personen mit gemeinsamen Treffpunkten |
| --- | --- |
| ![Vier eigene Karrieren mit getrennten Resorts und Fortsetzen-Aktionen](docs/screenshots/career-slots-0170.webp) | ![Individuelles Familienmitglied und sein nächster Gruppentreffpunkt](docs/screenshots/individual-families-0170.webp) |

Tatsächliche PC-Spielaufnahmen aus den reproduzierbaren Prüfszenen mit vorbereiteten Speicherständen und einer fünfköpfigen Familie.

## Neu in 0.16.0 · Gäste mit eigenen Urlaubswünschen

**Familien fahren zusammen; jeder Gast sucht einen passenden Skitag.** Sechs Besuchergruppen wählen ihre tatsächlichen Routen nach Komfort und Urlaubswünschen. Essen, Snacks, Wärme und Pausen verändern einzelne Bedürfnisse und die spätere Zufriedenheit.

| Änderung | Verhalten im Spiel |
| --- | --- |
| **Familien mit Kindern** | Zwei bis fünf einzelne Personen bleiben auf einer gemeinsamen Route. Kleine Liftsessel werden nacheinander genutzt; oben sammelt sich die Familie. |
| **Persönliche Pistenwünsche** | Blaufahrer bleiben auf Blau, gemischte Gäste suchen Blau und Rot, sportliche Besucher schwarze Pisten und Snowpark. |
| **Urlaubssammler** | Vollständig gefahrene Pisten und wirklich benutzte Lifte zählen. Im durchgehenden Betrieb können echte Hotelübernachtungen einen mehrtägigen Urlaub ermöglichen. |
| **Versorgung und Wirtschaft** | Dringende Bedürfnisse führen zu erreichbaren, geöffneten Angeboten mit genügend Plätzen. Erlebnisse und Versorgung bestimmen Bewertungen, Ruf und Nachfrage. |
| **Gäste & Wünsche** | Die neue Übersicht verbindet Besuchergruppen, passende Angebote, tatsächliche Rückmeldungen, Erlöse und optionale Werbeausrichtung mit ausgewiesenen Kosten. |

**1.165 Modell-/Grafikprüfungen und 43 Android-Emulatorfälle bestanden.**

[Alle Änderungen in 0.16.0](docs/releases/0.16.0.md) · [Gäste verstehen](docs/GAESTE_UND_URLAUB.md) · [Prüfnachweis](docs/VALIDATION.md)

| Eine Familie auf derselben Abfahrt | Publikum und passende Angebote |
| --- | --- |
| ![Fünf einzelne Familienmitglieder auf einer gemeinsamen blauen Abfahrt](docs/screenshots/family-group-0160.webp) | ![Gästeübersicht mit Wünschen, Rückmeldungen, Erlösen und ausgewiesenen Werbekosten](docs/screenshots/audience-0160.webp) |

Die Aufnahmen zeigen die tatsächliche PC-Spielszene mit einer vorbereiteten fünfköpfigen Testfamilie. Die neue Übersicht ist auf Deutsch und Englisch verfügbar.

## Neu in 0.15.0 · Stabile Karte, klare Missionen und direkte Liftteams

Das **Hauptspiel** steht im Menü zuerst: Fortsetzen, Karriere und freier Aufbau.
Die vier realen Szenarien sind unter **Extras** erreichbar und behalten ihre
eigenen Speicherstände. Ihr Fortschritt und die nächste Mission stehen direkt
auf der Karte, auch während einer Bauplanung.

Die Kartenansicht behält bei allen Grafikstufen ihre volle Bildschirmgröße.
Schneeflächen in **Braunlage, Filzmoos, Kitzbühel und auf der Seiser Alm** folgen
den tatsächlich sichtbaren Geländedreiecken; der Boden verdeckt dadurch keine
anders berechneten Pistenstücke mehr.

**Lift antippen → Personal & Liftbesetzung** zeigt Tal-, Berg- und gemeinsame
Mittelstation mit Namen, Dienststatus und Schichten. Fehlende Kräfte direkt an
der Station einstellen oder vorhandene Reserve zuweisen. Im Resort-Büro helfen
beschriftete Einstellschritte, Filter und Seiten für größere Teams.

![Direkte Liftbesetzung mit Tal- und gemeinsamer Mittelstation](docs/screenshots/lift-team-stations-0150.webp)

**Geprüft:** 1.075 Modell-/Grafikprüfungen und 43 Android-11-/Android-16-Emulatorfälle.

[Alle Änderungen in 0.15.0](docs/releases/0.15.0.md) · [Bedienung](docs/SZENARIEN_UND_BETRIEB.md) · [Prüfnachweis](docs/VALIDATION.md)

Der Download-Banner oben zeigt die neueste **bereits veröffentlichte** APK.
Neue APKs werden nach erfolgreichen Modell-, Grafik- und Android-Prüfungen
bereitgestellt und im detaillierten Versionsarchiv ergänzt.

## Neu in 0.14.3 · Pisten präzise bauen und verbinden

Punktgriffe sitzen auch auf Handys mit Kameraausschnitt an der angeklickten Stelle.
**Pistenpunkte bearbeiten** öffnet vorhandene Pisten direkt; **Punkt wählen**
zentriert jeden einzelnen Griff. Ziehen ändert zuerst die Vorschau, **Übernehmen**
bestätigt den Umbau. Dichte Kurven behalten alle bearbeitbaren Punkte.

Neue Punkte rasten auch mitten auf bestehenden Pistenlinien ein. Bauen erzeugt
wirkliche Verbindungen für Gästerouten. Gemeinsame Anschlüsse ziehen ihre
Nachbarpisten mit. Angrenzende Schneeflächen teilen ihre Anschlusshöhe und
überdecken sich nicht mehr mit doppelten Dreiecken.

![Pistenpunkte direkt auf der verbundenen Abfahrt bearbeiten](docs/screenshots/piste-editor-0143.webp)

[Änderungen in 0.14.3](docs/releases/0.14.3.md) · [Prüfnachweis](docs/VALIDATION.md)

**Geprüft:** 1.021 Modell-/Grafikprüfungen und 43 Android-Emulatorfälle unter Android 11 und 16.

## Neu in 0.14 · Echte Berge, Betrieb rund um die Uhr

**Braunlage / Wurmberg, Filzmoos, Kitzbühel und Seiser Alm** ergänzen die acht
bisherigen Resorts – mit offenen Kartendaten, echten Höhen und erfundenen
Managementproblemen in vier Schwierigkeitsstufen.

Stationspersonal und Schichten, Gondel-Mittelstationen und Talfahrten,
Reparaturzentrale und Ersatzteile, kaufbare Pistenraupen, Pistenrettung,
Übernachtungen, Disco und ein Außenpool mit sichtbaren Schwimmern greifen
ineinander. Um Mitternacht wird automatisch abgerechnet; der Betrieb läuft weiter.
Im Hauptmenü stehen jetzt **Szenarien**, **Einstellungen · Sprache & Grafik** und
**Impressum & Datenquellen** bereit.

[Szenarien und Bedienung](docs/SZENARIEN_UND_BETRIEB.md) ·
[Alle Änderungen in 0.14](docs/releases/0.14.0.md) ·
[Geodaten und Lizenzen](assets/geodata/README.md)

![Vier reale Szenarien mit Schwierigkeitsstufen](docs/screenshots/real-scenarios-0140.webp)

![Betriebsbüro mit Personal, Technik, Rettung und Kostenstellen](docs/screenshots/operations-office-0140.webp)

![Tatsächliche Abendgäste im beheizten Außenpool](docs/screenshots/en-evening-pool-0140.webp)

*Aufnahmen aus dem gerenderten Spiel mit sichtbarer Oberfläche. Die Geodaten
sind offline enthalten; es werden keine offiziellen Pistenplan-Grafiken verwendet.*


![SkiZones 0.13.0: Winterdorf mit Promenade, kurzen Gebäudezugängen und echten Gästen](docs/screenshots/village-promenade-0130.webp)

*Direkt aus dem Spiel: ein Testresort mit erzeugter Auslastung. Die Gäste nutzen die tatsächlichen Wege und Lifte. Große Stationsplätze und eine zusätzlich gebaute Gehfläche verbinden die Gebäude. Die Karriere startet mit einem kleineren Resort.*

## In-Game Screenshots

Die Bilder zeigen die tatsächlich gerenderte Spieloberfläche auf dem PC. Das Android-Spiel verwendet dieselben Szenen und Spielsysteme. Die Aufnahmen stammen aus vorbereiteten Testresorts mit erzeugten Gästen; ein physisches Android-Gerät wurde dafür nicht aufgenommen. Auch das neue Menüpanorama zeigt eine Aufnahme derselben 3D-Spielwelt.

| Dorfpromenade und Chalets · 0.13.0 | Acht Resorts im englischen Bergpass · 0.13.0 |
|---|---|
| [![Dorf mit gemeinsamem Hauptweg, Laternen und nutzbaren Gebäudezugängen](docs/screenshots/village-promenade-0130.webp)](docs/screenshots/village-promenade-0130.webp) | [![Bergpass mit unterschiedlichen Landschaften, Startliften und Freischaltungen](docs/screenshots/resort-pass-en-0130.webp)](docs/screenshots/resort-pass-en-0130.webp) |

| Glacier Royale · 19,8 km² · 0.13.0 | Starlight Valhalla · 37,2 km² · 0.13.0 |
|---|---|
| [![Hochalpine Gletscherlandschaft mit eigener Topografie](docs/screenshots/resort-gletscherwelt-0130.webp)](docs/screenshots/resort-gletscherwelt-0130.webp) | [![Gipfelketten und breite Hochtäler im größten Resort](docs/screenshots/resort-sternengrat-0130.webp)](docs/screenshots/resort-sternengrat-0130.webp) |

| Breite und geglättete Kurven · Deutsch · 0.12.0 | Gebauter freier Pistenkorridor · English · 0.12.0 |
|---|---|
| [![Wählbare 36-m-Piste mit geglättetem Verlauf und präzisen Griffen](docs/screenshots/de-width-curves-0120.webp)](docs/screenshots/de-width-curves-0120.webp) | [![Gebauter geglätteter Pistenkorridor ohne Bänke, Lampen oder Bäume auf der Abfahrt](docs/screenshots/en-graded-piste-0120.webp)](docs/screenshots/en-graded-piste-0120.webp) |

| Planung mit Anschlussprüfung · Deutsch · 0.11.0 | Bedürfnis und Einkehr · English · 0.11.0 |
|---|---|
| [![Deutsche Streckenplanung mit Verbesserungshelfer, Höhenprofil und Anschlussprüfung](docs/screenshots/de-route-planning-0110.webp)](docs/screenshots/de-route-planning-0110.webp) | [![Englisches Gastprofil nach einem tatsächlichen Restaurantbesuch](docs/screenshots/en-guest-services-0110.webp)](docs/screenshots/en-guest-services-0110.webp) |

| Vollständiges englisches Menü · 0.11.0 | Forschung auf Englisch · 0.11.0 |
|---|---|
| [![Englisches Hauptmenü mit neutralem tatsächlichem Spielpanorama](docs/screenshots/en-menu-0110.webp)](docs/screenshots/en-menu-0110.webp) | [![Englische Forschungsseite mit Voraussetzungen und laufendem Projekt](docs/screenshots/en-research-0110.webp)](docs/screenshots/en-research-0110.webp) |

| Gemütliches Winterdorf · 0.10.0 | Kleine Resortwelt · 0.10.0 |
|---|---|
| [![Chalets, Schneemänner und reale Gäste im Winterdorf](docs/screenshots/cute-village-0100.webp)](docs/screenshots/cute-village-0100.webp) | [![Pisten, Wald und Lifte im neuen Winterstil](docs/screenshots/cute-resort-0100.webp)](docs/screenshots/cute-resort-0100.webp) |

| Drei Sportarten · 0.10.0 | Liftzugang ohne die parallelen Seile · 0.10.0 |
|---|---|
| [![Snowboarder, Snowblader und Skifahrer mit persönlichem Profil](docs/screenshots/winter-sports-0100.webp)](docs/screenshots/winter-sports-0100.webp) | [![Tatsächliche Warteschlange und geräumter Stationsplatz ohne die früheren Seile](docs/screenshots/station-without-rails-0100.webp)](docs/screenshots/station-without-rails-0100.webp) |

| Fußwege planen · 0.9.0 | Gegenanstieg überwinden · 0.9.0 |
|---|---|
| [![Mehrpunkt-Fußweg mit verbundenen Enden, verschiebbaren Griffen und Baupreis](docs/screenshots/footpath-preview-090.webp)](docs/screenshots/footpath-preview-090.webp) | [![Stapfender Gast auf dem Sonnenhang mit passender Aktivität und Erklärung im Profil](docs/screenshots/hiking-090.webp)](docs/screenshots/hiking-090.webp) |

<details>
<summary>Den scrollbaren Tagesabschluss ansehen · 0.9.0</summary>

![Tagesbericht mit Finanzzahlen, Scrollbereich und sichtbarer Schaltfläche für den nächsten Morgen](docs/screenshots/day-report-090.webp)

</details>

| Persönliche Gäste · 0.7.0 | Anlagen gestalten · 0.7.0 |
|---|---|
| [![Antippbarer Skifahrer mit persönlichem Porträt und Stimmung](docs/screenshots/guest-070.webp)](docs/screenshots/guest-070.webp) | [![Name, Akzentfarben und Gebäuderichtung bearbeiten](docs/screenshots/editor-070.webp)](docs/screenshots/editor-070.webp) |
| Vorhandene Pisten umplanen · 0.7.0 | Grafik und Komfort · 0.7.0 |
| [![Bestehende Piste mit verschiebbaren Wegpunkten und Umbaupreis](docs/screenshots/remodel-070.webp)](docs/screenshots/remodel-070.webp) | [![Grafikqualität, Bildratenziel und Kamerakomfort](docs/screenshots/display-070.webp)](docs/screenshots/display-070.webp) |

Alle Bilder lassen sich für die volle Ansicht anklicken.

## Jetzt anspielen

1. Oben die **APK herunterladen** und auf deinem Android-Gerät öffnen.
2. Bei Bedarf die Installation aus dieser Quelle erlauben.
3. **Gebiete entdecken** und **Velvet Peaks** wählen: Ein blauer Rundweg mit Lift, Hütte und Skiverleih ist bereits in Betrieb.
4. Im **Resort-Büro** einen Auftrag annehmen und die erste Forschung wählen. Während der Planung pausiert der Betrieb.

| Plattform | Voraussetzung |
|---|---|
| Android | Android 7.0 oder neuer · ARM64 · Querformat |
| Verbindung | Offline spielbar · kein Account erforderlich |
| Version | Siehe aktuellen Download-Banner · Preview mit einem Testschlüssel |
| Computer | Godot 4.5.2 Standard · `project.godot` importieren · F5 |

Die APK, ihre Prüfsumme und Build-Metadaten liegen dauerhaft im GitHub-Release. Hinweise zu Updates und älteren Spielständen stehen in den jeweiligen [Release-Notizen](https://github.com/chekento/SkiZones/releases).

## Neu in 0.13.0: Acht Resorts und ein richtiges Winterdorf

**Ein klarer Hauptweg, kurze Gebäudezugänge und acht unterschiedliche Starts.** Die neuen Resorts heißen **Velvet Peaks**, **Whisperpine Lodge**, **Glacier Royale**, **Crownline Summit**, **Aurora Drift**, **Moonblade Sanctuary**, **Cloudcrest Reserve** und **Starlight Valhalla**. Jedes Gebiet hat eigene Berge, Kessel, Waldmengen und eine andere Startliftart; die Bauflächen reichen bis **37,2 km²**.

- Geschwungene zwölf Meter breite Dorfpromenade mit tatsächlichen, gemeinsam genutzten Wegknoten.
- Stichwege zu neuen Bauplätzen; Abzweige und Gebäudeanschlüsse auch mitten am bestehenden Weg.
- Automatische Eingangsrichtung, manuell drehbare Vorschau, sichtbarer Grundriss und Eingangspfeil.
- Neue Chaletdetails, verschneite Pflanzkübel und Laternen außerhalb der Pisten.
- Ausrüstungsspezifische Reibung und Kurveneigenschaften, versetzte Fußspuren und Abstand beim Abfahren.
- Breiter nutzbarer Geländehelfer: sanfte Querungen zuerst, sportlichere Linien bei Bedarf.
- Alte Spielstände behalten ihre ursprüngliche Landschaft; neue Resortstarts verwenden Gelände-Generation 2.

[Alle Änderungen, Speicherkompatibilität und Einordnung der Physik](docs/releases/0.13.0.md). **816 Modell-/Grafikprüfungen und 31 Android-Emulatorfälle bestanden.** [Prüfnachweis](docs/VALIDATION.md).

## Neu in 0.12.0: Präzise Wegpunkte und schönere Pisten

**Plane direkt auf der sichtbaren Oberfläche und wähle die Breite schon vor dem Bau.** Kamera, Klicktest und Wegpunktgriffe verwenden dieselben gezeichneten Gelände- und Schneeflächen.

| Änderung | Im Spiel |
|---|---|
| **Präzise bei jeder Perspektive** | Griffe liegen direkt auf der Oberfläche. Kanten werden robust getroffen; Anschlüsse springen höchstens 18 Bildschirm-Pixel. |
| **14–36 m Pistenbreite** | Direkt in der Bauleiste wählbar. Vorschau, Baupreis, gespeicherte Piste und Abstände berücksichtigen dieselbe Breite. Auch im großen Kartenmodus bedienbar. |
| **Kurven glätten** | Sanftere geprüfte Bögen mit erhaltenen eigenen Wegpunkten. Vorschau vor Bestätigung; unsichere Vorschläge ändern weder Plan noch Geld. |
| **Sanft angepasster Untergrund** | Neue und umgeplante Pisten erhalten eine seitliche Geländeangleichung bis 1,2 m mit weichen Schultern. Mittellinie und Zugänge bleiben erhalten. |
| **Freie Abfahrten** | Ganze Bänke, Lampen und Platztafeln stehen außerhalb der Korridore. Gebäude, Beschneiung, Umbauten und Verbreiterungen halten auch die Pistenränder frei. |
| **Ruhigere Darstellung** | Griffe mit Abstand, weniger dichte Beschilderung, niedrigere Schneedecke und örtlich feineres Gelände entlang der neuen Pisten. |

**748 Modell- und Grafikprüfungen** plus **31 Android-Fälle** sind der Freigabeumfang. Der neue Android-Test setzt echte Bildschirm-Taps in allen vier Perspektiven. Deutsch und Englisch einschließlich aller neuen Bedienelemente bleiben vollständig verfügbar.

[Release-Notizen 0.12.0](docs/releases/0.12.0.md) · [Bauanleitung](docs/BAUEN_UND_BEDIENUNG.md) · [Prüfstand](docs/VALIDATION.md)

## Neu in 0.11.0: Strecken planen, Gäste versorgen, Deutsch und Englisch

**Plane mit Anschlussprüfung und sieh deinen Gästen bei einer echten Einkehr zu.** Der neue Helfer sucht einen sanfteren Verlauf zwischen deinen Punkten. Bedürfnisse bestimmen, welche erreichbaren Gebäude Gäste als Nächstes besuchen. Das ganze Spiel folgt auf Deutsch oder Englisch der Systemsprache; eine feste Auswahl ist ebenfalls möglich.

| Änderung | Im Spiel |
|---|---|
| **Verlauf verbessern** | Optionaler Geländevorschlag mit erhaltenem Start, Ziel und eigenen Zwischenpunkten. Hindernisse, Höhenprofil und automatische Pistenfarbe werden berücksichtigt. Erst Bauen bestätigt den Plan. |
| **Anschlüsse vorher sehen** | Die Vorschau zeigt erreichbaren Einstieg und Rückweg ins Tal für das benötigte Können. Fehlende Anschlüsse bleiben als Ausbauhinweis sichtbar. |
| **Persönliche Bedürfnisse** | Hunger, Wärme, Energie, Erlebnis und Ausrüstung führen zu geeigneten Gebäuden. Gäste berücksichtigen freie Plätze, geöffnete Wege und die verbleibende Zeit. |
| **Tatsächliche Besuche** | Ein Gast geht zum Eingang und bleibt für die Besuchsdauer. Erst danach verbessern sich passende Bedürfnisse und entstehen gegebenenfalls Erlöse. Weitere Einkehr bleibt bei neuem Bedarf möglich. |
| **Vollständig Deutsch / English** | Menüs, Untermenüs, Baukatalog, Hilfe, Profile, Forschung, Aufträge, Finanzen, Tagesbericht und 3D-Beschriftungen. Systemsprache oder manuelle Auswahl unter Darstellung & Komfort. |
| **Im laufenden Resort umschalten** | Gäste, Budget, Bauplan, Tempo und Kamera bleiben erhalten; eigene Namen werden nicht übersetzt. |

**697 automatisierte Modell- und Grafikprüfungen** einschließlich 40 neuer Planungs-/Besuchsprüfungen und 19 Prüfungen der vollständigen Oberfläche in beiden Sprachen. Android-11- und Android-16-Emulatorläufe bleiben Voraussetzung der Veröffentlichung.

[Release-Notizen 0.11.0](docs/releases/0.11.0.md) · [Bedürfnisse und Sprache](docs/BEDUERFNISSE_UND_SPRACHE.md) · [Prüfstand](docs/VALIDATION.md)

## Neu in 0.10.0: eine gemütliche Winterwelt, drei Sportarten und zuverlässig zurück ins Spiel

**Skifahrer, Snowboarder und Snowblader beleben denselben Berg.** Eigene Ausrüstung, Fahrhaltungen, persönliche Kurven und passende Spuren machen sie unterscheidbar. Ein App-Wechsel erhält den laufenden Betrieb und die Kamera; nach einem Prozessneustart hilft ein zusätzlicher gesicherter Sitzungspunkt beim Fortsetzen.

| Änderung | Im Spiel |
|---|---|
| **Drei Sportarten** | Lange Ski mit Stöcken, seitliche Boardhaltung und kurze Snowblades. Ausrüstung auch beim Gehen und Liftfahren; Sportart und Fahrstil im Gastprofil. |
| **Freier Liftzugang** | Die vier parallelen Absperrseile sind entfernt. Gäste stellen sich weiterhin in tatsächlicher Ankunftsreihenfolge an. |
| **Drehen mit zwei Fingern** | Entgegengesetzt um einen Punkt bewegen, um die Perspektive zu drehen. Gleichzeitig verschieben und zoomen; der berührte Bergpunkt bleibt verankert. |
| **Nach dem App-Wechsel fortsetzen** | Kamera und Darstellung werden wieder aktiviert. Zuvor laufende Betriebszeit wird in begrenzten Schritten nachgeholt; Pause und offene Bauplanung bleiben respektiert. |
| **Sitzung wiederherstellen** | Nach Prozessneustart zum gespeicherten Resort mit Kamera, Tempo und Sportarten zurückkehren. Der Resort-Spielstand bleibt eigenständig abgesichert. |
| **Eine kleine Winterwelt** | Verschneite Chalets mit weichen Dachkanten, warmen Fenstern, Girlanden und Schneemännern. Weichere Tannen, pastellige Gäste mit runden Helmen, Wangen und Schals, freundlichere Liftmodelle und feinere Schneefarben. |
| **Helle Bedienoberfläche** | Cremefarbene Karten, salbeigrüne Schaltflächen, klare dunkle Schrift und dezente Schatten. Auch Büro, Baukatalog, Gestaltungsdialoge und das echte 3D-Menüpanorama passen dazu. |

**638 automatisierte Modell- und Grafikprüfungen.** Zusätzlich prüfen Android-11- und Android-16-Emulatoren wiederholte App-Wechsel, Bildschirm aus/an und einen Prozessneustart mit tatsächlichen Spielbildern. Ein physischer Smartphone-Test steht weiterhin aus.

[Release-Notizen 0.10.0](docs/releases/0.10.0.md) · [Prüfstand](docs/VALIDATION.md)

## Neu in 0.9.0: Wege und Gegenanstiege

**Plane die Abfahrt nach dem Berg, mit kurzen Gegenanstiegen.** Statt einer pauschalen 1,5-m-Grenze entscheidet die verfügbare Bewegungsenergie. Reicht der Schwung nicht, stapfen Gäste einen gehbaren Abschnitt langsamer hinauf. Bauvorschau, Bewegung, persönliche Anzeige und Schneespuren stimmen dabei überein.

| Änderung | Im Spiel |
|---|---|
| **Fußwege mit Start und Ziel** | Unter **Wege → Fußweg planen** Liftzugänge, Pistenenden, Türen und Plätze verbinden. Zwischenpunkte ziehen, Kosten prüfen, bestätigen oder abbrechen. Gebaute Wege auswählen und umplanen. |
| **Direkte Zugänge** | Die sichtbaren Wege reichen bis zu den tatsächlichen Lift-Ein- und Ausstiegen und zu den Pisten. Direkte Pistenanschlüsse bleiben erhalten; unnötige automatische Querverbindungen entfallen. |
| **Schwung berechnen** | Kinetische und potenzielle Energie, Gleitreibung, Luftwiderstand, Kurvenbremsung, persönlicher Fahrstil und Schneezustand bestimmen die Fahrt. |
| **Stapfen statt Abbruch** | Gehbare Gegenanstiege werden mit langsamerer Bewegung, passender Haltung, Aktivitätsanzeige und Schrittspuren überwunden. Unpassierbare Steigungen werden konkret erklärt. |
| **Hangabhängige Gehzeit** | Ein Anstieg dauert zu Fuß länger. Die Routenwahl berücksichtigt diese Zeit bis zur persönlichen Abreise und bis Feierabend. |
| **Rückweg trotz manueller Liftsperre** | Gibt es aus einer Zwischenstation keinen anderen Weg ins Tal, bedient der geschlossene Lift nur die notwendigen Rückfahrten. Der **Rückholbetrieb** ist sichtbar, nimmt keine neuen Freizeitrunden an und hält die Sturmgrenze ein. |

**596 automatisierte Prüfungen**, einschließlich eines tatsächlichen Sonnenhang-Gegenanstiegs, Fortsetzung mitten im Stapfen, Fußweg-Editor mit echter Grafikausgabe und Migration eines belebten 0.8-Spielstands. Ein zusätzlicher Rückholfall prüft einen gesperrten Zwischenlift, Sturmhalt, Speicherfortsetzung und den erfolgreichen Tagesabschluss. Bestehende Fahrten behalten beim Versionswechsel ihren gespeicherten Verlauf.

[Release-Notizen 0.9.0](docs/releases/0.9.0.md) · [Prüfstand](docs/VALIDATION.md)

## Neu in 0.8.0: ein Skitag geht wirklich zu Ende

**Um 18 Uhr endet der Einlass, nicht die Fahrt mitten auf der Piste.** Laufende Gäste fahren und gehen chronologisch zurück. Erst wenn das Resort leer ist, erscheinen der vollständige Tagesabschluss und der Start des nächsten Morgens. Auch nach 18 Uhr lassen sich Positionen und laufende Fahrten speichern und fortsetzen.

| Änderung | Im Spiel |
|---|---|
| **Lesbarer Tagesbericht** | Direkt in der Spieloberfläche, per Finger oder Stift scrollbar. Einnahmen, Kosten und Ergebnis bleiben lesbar; die Schaltfläche für den nächsten Tag bleibt sichtbar. |
| **Nachvollziehbare Liftpausen** | Der Zweiersessel stoppt bei 58 km/h wegen seiner 47-km/h-Grenze. Wind, Grenze und automatische Wiederaufnahme werden ausdrücklich angezeigt. Fahrzeugtakt und Sitzzuordnungen bleiben erhalten; alte Belegungswerte werden morgens gelöscht. |
| **Bessere Entscheidungen** | Gäste planen ab ihrem tatsächlichen Pistenende weiter. Können, Abwechslung, Aufenthaltsdauer und Feierabend zählen; lange Warteschlangen können auch die gewählte Liftzufahrt ändern. Der Faktor zwischen Spielzeit und echter Förderleistung ist korrigiert. |
| **Mehr Fahrgefühl** | Hangbeschleunigung, Reibung, Luftwiderstand, fahrerabhängige Tempogrenzen und Bremsen vor engen Kurven. Bewegung und Spuren verwenden denselben zeitlichen Verlauf. |

**526 automatisierte Prüfungen**, darunter die tatsächliche Fortsetzung eines 0.7-Spielstands vor 18 Uhr und ein scrollbarer Bericht in drei Querformatgrößen. Spielphysik bleibt vereinfacht; eine vollständige Kollisionssimulation und ein physischer Android-/Stifttest stehen aus.

[Release-Notizen 0.8.0](docs/releases/0.8.0.md) · [Prüfstand](docs/VALIDATION.md)

## Neu in 0.7.0: flüssiger Betrieb und dein eigener Stil

**Die meiste Arbeit steckt in der Performance.** Schneegeometrie bleibt bestehen, Spuren verwenden gespeicherte Fahrpunkte und ein begrenztes Arbeitsbudget. Skifahrer bewegen sich zwischen vorbereiteten Positionen stetig weiter; nahe beobachtete Gäste folgen ihrer exakten Fahrlinie. Wälder und Liftflotten werden in einzeln sichtbaren Gruppen dargestellt.

| Neu | Im Spiel |
|---|---|
| **Bestand verschieben** | Gebäude, Gehflächen, Liftstationen und Pistenverläufe über ihre nummerierten Planungspunkte ändern. Original und Budget bleiben bis **Übernehmen** erhalten. |
| **Eigener Resortstil** | Namen, sechs Akzentfarben, Gebäudedrehungen und 14–36 m Grundbreite für Pisten. Eingänge und Fußwege drehen mit. Verbundene Pistenpunkte ziehen Nachbarpisten mit. |
| **Persönliche Gäste** | Antippbare Profile mit Porträt/Mimik, Alter, Herkunft, Motiv, Fahrstil, Abfahrten, Wartezeit, Bedürfnissen und erfassten Ausgaben. Stimmungen reagieren auf den tatsächlichen Skitag. |
| **Grafik nach Wunsch** | Automatisch, sparsam, ausgewogen oder detailreich. 30/60-Bilder-Ziel, schaltbarer Schneefall und sanfte Verfolgungskamera. |
| **Mehr Schneefeinheiten** | Präparierungslinien, Beleuchtung der lokalen Unebenheiten, transparente Bauvorschau und zurückhaltendere Ortsbeschriftungen. |
| **Weniger UI-Arbeit** | Vorschauen werden je Bild zusammengefasst. Baukatalog, Minikarte und Planungshilfen verwenden unveränderte Darstellung weiter. |

Die Grafikstufe entfernt keine Gäste und ändert keine Liftkapazitäten. Der reproduzierbare Belastungstest umfasst **360 Gäste und 24 Lifte bei 1× und 4×**. CPU-Messwerte, Rohdaten und Grenzen stehen in [Performance](docs/PERFORMANCE.md); ein physischer Android-Test steht noch aus.

**467 automatisierte Prüfungen** einschließlich Migration eines tatsächlich mit 0.6 gespeicherten Resorts. Format 7 ergänzt die Gestaltungseigenschaften und persönlichen Ausgaben. Die vorhandenen Karten, Forschungen, Aufträge und langfristige Entwicklung bleiben Bestandteil des Spiels.

[Gestalten und Gäste kennenlernen](docs/GESTALTUNG_UND_GAESTE.md) · [Release-Notizen 0.7.0](docs/releases/0.7.0.md)

## Seit 0.6.0: besser bauen, sicherer gehen

**Die Rückmeldungen aus dem Android-Spielbetrieb sind eingearbeitet.** Enge Kehren erhalten eine geschlossene, abgerundete Schneefläche. Die Stationsplätze wachsen deutlich, und Fußgänger umgehen auch die Lifttechnik und die gesamte Schlepplifttrasse.

![Geschlossene Schneeflächen an den Kehren mit tatsächlichen Fahrspuren](docs/screenshots/curves-060.webp)

| Änderung | Im Spiel |
|---|---|
| **Saubere Kehren** | Eine ausgeschnittene Geländerasterfläche ersetzt sich überschlagende Pistenstreifen. Runde Außenkanten, dezente Schneeränder und ruhigere persönliche Fahrlinien an engen Knicken. |
| **Mehr Platz** | Je nach Lift bis zu rund 182 m breite automatische Stationsplätze. Unter **Wege** lassen sich zusätzlich Gehflächen mit 52, 96 oder 140 m Durchmesser bauen, verbinden und wieder abbauen. |
| **Freie Lifttechnik** | Fußwege suchen tatsächliche Umwege um Stationen, Gebäude und die gesamte Zugspur. Die Warteschlange beginnt vor der Maschine; beim Nachrücken werden Hindernisse ebenfalls umgangen. |
| **Ein Plan zur Zeit** | Sobald der erste Punkt gesetzt ist, bleiben andere Bauwerkzeuge gesperrt. **Bauen** bestätigt, **Abbrechen** beendet die Planung. Android-Zurück und Escape funktionieren ebenfalls. |
| **In Ruhe planen** | Ein begonnener Plan pausiert die Spielzeit automatisch. Die persönliche Pauseneinstellung bleibt erhalten. Ohne offenen Plan kann wieder ein anderes Werkzeug gewählt werden. |
| **Finger und Stift** | Baukarten lassen sich über ihre gesamte Fläche ziehen und scrollen. Der Loslassmoment löst dabei keinen Bauauftrag aus. Zwei Finger verschieben die Kamera am Gelände; Pinch-Zoom bleibt am Mittelpunkt der Geste verankert. |
| **Wirtschaft** | Geringere Grundkosten für kleine Resorts, Pflegekosten für zusätzliche Gehflächen, längere Gästeaufenthalte und weniger Neuzulauf bei überfüllten Liften. Zufriedenheit berücksichtigt tatsächlich abgeschlossene Abfahrten. |
| **Mehr Atmosphäre** | Feinere Tannen, Schneekappen und Fensterdetails, Bänke mit Laternen und Orientierungstafeln an Plätzen. Zurückhaltendere Pistenfarben und lesbareres Schneelicht. |

![Bauplanung mit gesperrtem Werkzeugwechsel und sichtbarem Abbruch](docs/screenshots/build-flow-060.webp)

![Separat platzierbare Gehflächen im neuen Wege-Katalog](docs/screenshots/walking-tool-060.webp)

**Alte Resorts bleiben spielbar.** Versionen bis 0.5 werden auf die sicheren Fußwege übertragen; Geld, gebaute Anlagen, Forschung, Schnee und Rekorde bleiben erhalten. Laufende Gäste erhalten beim Versionswechsel angepasste Wege. Format 6 speichert die zusätzlich gebauten Gehflächen.

[Bedienung und Bauablauf](docs/BAUEN_UND_BEDIENUNG.md) · [Release-Notizen](docs/releases/0.6.0.md)

<details>
<summary>Frühere Updates: Lifte, Pisten und Bergleben</summary>

## Seit 0.5.0: richtige Lifte, lebendige Stationsplätze

**Schlepplift, Sessel und Gondel sind jetzt klar unterschiedliche Anlagen.** Jeder mitfahrende Gast hat ein konkretes Fahrzeug und einen festen Platz. Die Darstellung verwendet dieselbe Zuordnung wie die Simulation: keine nachträgliche Suche nach dem nächstgelegenen Sessel und keine Doppelbelegung.

![Vier Gäste sitzen in ihrem tatsächlichen Vierersessel](docs/screenshots/chair-four.webp)

| Änderung | Im Spiel |
|---|---|
| **Teller-Schlepplift** | Offene Antriebsstation mit Umlenkscheibe, Zugseil und einzelnen Tellern. Die Gäste bleiben mit ihren Ski auf dem Boden. Grundtempo 1,5 m/s, maximal 700 m. |
| **Einer, Zweier und Vierer** | Eigene schmale beziehungsweise breitere Sessel, einzelne Polster und passende Sitzplätze. Unterschiedliche Geschwindigkeiten, Kosten und Streckenlängen. |
| **Größere Anlagen freischalten** | Der Sechser braucht Fördertechnik, der Achter die Alpine Meisterklasse. Gondeltechnik öffnet die Achtergondeln. Im freien Aufbau sind alle Typen direkt verfügbar. |
| **Sichtbare Warteschlangen** | Die Gäste stehen in Ankunftsreihenfolge am jeweiligen Lift an und rücken nach. Die tatsächliche Fahrzeugbelegung, Wartezeit und Zahl der Mitfahrenden sind ablesbar. |
| **Begehbare Stationsplätze** | Tal- und Bergstation besitzen eigene geräumte Bereiche. Die Pisten beginnen und enden auf diesen Plätzen mit Abstand zur Lifttechnik. |
| **Gebäude erweitern das Gebiet** | Neue Gebäude docken mit Vorplätzen und Fußwegen an. Auch über weitere angeschlossene Gebäude kann der Fußgängerbereich wachsen. |
| **Umsteigen und einkehren** | Gäste gehen zu benachbarten Liften und zu Gebäudeeingängen. Besuche dauern tatsächlich eine Weile; Serviceerlöse entstehen nach dem Besuch. Wege führen um Gebäudewände herum. |
| **Durchgängige Darstellung** | Ruhigerer Schlepplift, variable Seillängen an den Tellern, getrennte Antriebsmodelle, geräumte Liftkorridore und sanftere Übergänge vom Schnee in den Stationsplatz. |

![Acht tatsächliche Plätze im freischaltbaren Panoramasessel](docs/screenshots/chair-eight.webp)

**Pisten schließen am Platz an.** Die kleinen Anschlusskreise zeigen die möglichen Andockpunkte. Die Strecke fährt nicht in die Liftmaschine hinein. Direkte Verbindungen zwischen Pisten bleiben möglich, auch als schwierigere Zwischenstücke einer leichteren Route.

[Alle Liftwerte und Stationsplätze erklärt](docs/LIFTE_UND_PLAETZE.md) · [Pisten planen und verbinden](docs/PISTENPLANUNG.md)

<details>
<summary>Schlepplift, Baukatalog und Gondeln ansehen</summary>

![Unterschiedliche Liftkarten mit Tempo und Längenbegrenzung sowie tatsächlicher Auslastung](docs/screenshots/drag-lift.webp)

![Achtergondeln mit zugeordneten Gästen im Kabineninneren](docs/screenshots/gondola-riders.webp)

</details>

## Seit 0.4.0: dein Verlauf entscheidet

**Plane ein Pistennetz mit echten Abzweigungen.** Eine lange Querung kann blau sein, während die direkte Abkürzung am selben Berg schwarz wird. Gäste wählen passende Rundwege für ihr Können und fahren nur die benötigten Teilstücke der verbundenen Pisten.

| Änderung | Im Spiel |
|---|---|
| **Wegpunkte bearbeiten** | Nummerierte Planungspunkte mit Finger oder Maus verschieben, einzeln löschen und den Verlauf vor dem Bau korrigieren. Preis, Höhenprofil und Farbe aktualisieren sich sofort. |
| **An Pisten andocken** | Kleine Kreise zeigen alle Wegpunkte bestehender Pisten. Neue Verbindungen rasten dort ein, auch mitten in einer Abfahrt. |
| **Wege nach Können** | Anfänger bleiben auf Blau, Geübte können Rot und Profis zusätzlich Schwarz fahren. Die Gäste nutzen gemeinsame Anfahrten und Ausfahrten; die Liftkapazität bleibt gemeinsam. |
| **Automatische Schwierigkeit** | Ein Werkzeug für alle Pisten. Das steilste Teilstück entlang der tatsächlichen Route bestimmt Blau, Rot oder Schwarz. Ein niedriger Durchschnitt verdeckt keine steilen Passagen. |
| **Runde Pistenschilder** | Farbe und eigene Pistennummer entstehen beim Bauen. Die Schilder stehen an Wegpunkten und entlang der Ränder und sind auf beiden Seiten beschriftet. |
| **Vier Kameraperspektiven** | Resort, Panorama, schräge Bauansicht und senkrechte Draufsicht. Dazu ein einstellbarer Blickwinkel; **C** wechselt die Perspektive. |
| **Berg und Tal erkennen** | Geländehilfe mit Höhenlinien im 20-m-Abstand, beschrifteten 100-m-Linien und Pfeilen bergab. Das Bauprofil zeigt Höhe, Höhenverlust, Durchschnitt und steilstes Gefälle. |

![Verschiebbare Planungspunkte und live berechnetes Höhenprofil](docs/screenshots/planning.webp)

**So baust du eine Abkürzung:** Öffne **Pisten → Abfahrt planen**, starte an einem kleinen Anschlusskreis der vorhandenen Piste und ende an einem weiter unten gelegenen Anschluss. Ziehe die nummerierten Punkte für einen anderen Verlauf. **Bauen** bestätigt die automatisch eingestufte Verbindung.

![Runde nummerierte Pistenschilder und individuelle Skispuren](docs/screenshots/signs.webp)

Die Schilder orientieren sich an runden alpinen Pistenmarkierungen. Die Gefällegrenzen bleiben die bisherigen **Spielwerte**: Blau ≤30 %, Rot ≤55 %, Schwarz ≤110 %. Die Einstufung nutzt das Längsgefälle deiner Route; reale Regelwerke berücksichtigen weitere Eigenschaften. Mehr dazu und zur Bedienung: [Pisten planen und verbinden](docs/PISTENPLANUNG.md).

<details>
<summary>Kamera und Geländehilfe ansehen</summary>

![Vier Perspektiven und ein einstellbarer Kamerawinkel](docs/screenshots/camera.webp)

![Höhenlinien, beschriftete Höhen und Pfeile bergab](docs/screenshots/relief.webp)

</details>

## Seit 0.3.0: mehr Berg, mehr Leben, mehr Ruhe

**Beobachte deine Gäste beim Skifahren.** Jeder Gast hat einen Namen, einen eigenen Fahrstil und ein persönliches Tempo. Die Skifahrer ziehen unterschiedliche Schwünge statt derselben geraden Linie zu folgen. Tippe einen Gast an, wähle **Diesem Gast folgen** und zoome bis in die Nahansicht.

![Individuelle Skifahrer und sichtbare Spuren im Schnee](docs/screenshots/skiers.png)

| Änderung | Was sich im Spiel verändert |
|---|---|
| **Ruhigeres Tempo** | Ein Betriebstag dauert bei 1× etwa 20 Minuten. Mit 4× kannst du Entwicklung und Bau beschleunigen. |
| **Nachvollziehbare Liftfahrten** | Die Fahrzeit folgt Länge und Liftart. Der erste Schlepplift benötigt bei 1× über zwei Minuten; Fahrzeuge und Förderkapazität passen dazu. Stützen und Seile folgen dem Gelände. |
| **Schnee mit Geschichte** | Ski ziehen Doppelspuren, verdichten Rinnen und schieben Schnee zu kleinen Buckeln auf. Die lokalen Unebenheiten beeinflussen spätere Fahrten und werden gespeichert. |
| **Präparierung** | Nachts werden Spuren und Unebenheiten geglättet. Mit Forschung und Garage kannst du tagsüber eine Pistenraupe einsetzen; die Piste ist währenddessen für neue Routen geschlossen. |
| **Größere Gebiete** | Vier unterschiedliche Landschaften mit 7,8 bis 29,1 km² Baufläche. Schon Sonnenhang bietet mehr als die vierzehnfache frühere Baufläche. |
| **Gebiete freischalten** | Sterne, Gäste und Aufträge öffnen neue Karten im Bergpass. Jedes Resort behält seinen eigenen Spielstand. |
| **Neuer Baukatalog** | Pisten, Lifte und Dorfangebote als übersichtliche Karten mit Preisen und Voraussetzungen. Gesperrte und zu teure Anlagen sind nicht auswählbar. |
| **Mehr bauen** | Fünf Liftarten und 14 Gebäudetypen; neu sind Zauberteppich, 6er-Panoramasessel, Punschstand, Terrasse, Wärmeunterstand, Snowpark, Spa und Skibus-Terminal. |
| **Bessere Übersicht** | Reliefkarte zum Navigieren, Gebietsübersicht, nähere Kamera, Beobachten einzelner Gäste, ausblendende Gebäude bei verdeckter Gastkamera und scrollbare Hilfe. |

![Der Bergpass mit vier Gebieten und ihren Freischaltzielen](docs/screenshots/regions.png)

| Gebiet | Baufläche | Freischaltung im Bergpass |
|---|---:|---|
| Sonnenhang | 7,8 km² | Von Anfang an |
| Fichtenkamm | 12,2 km² | 2 Sterne · 800 Gäste · 2 Aufträge |
| Gletscherwelt | 19,8 km² | 3 Sterne · 2.000 Gäste · 5 Aufträge |
| Drei Gipfel | 29,1 km² | 4 Sterne · 4.000 Gäste · 10 Aufträge |

Der höchste erreichte Resort-Rang sowie die Besucher- und Auftragsrekorde deiner Gebiete zählen für den Bergpass. Ein Gebietswechsel speichert das aktuelle Resort und lädt den Stand des nächsten Gebiets.

Die Karriere aus 0.2 bleibt dabei erhalten: **fünf Resort-Sterne, neun Forschungen, drei Ausbaustufen, wechselnde Aufträge und wiederkehrende Winter mit 28 Betriebstagen**. Das Resort-Büro pausiert den Betrieb für deine Planung.

![Neuer Baukatalog mit Punschstand, Panoramaterrasse und Wärmeunterstand](docs/screenshots/catalogue.png)

**Karriere** schaltet fortgeschrittene Technik durch Forschung frei. **Freier Aufbau** stellt die Anlagentypen und Ausbaustufen direkt bereit; neue Gebiete werden weiterhin über den Bergpass freigeschaltet. Ältere Spielstände behalten ihre bisherigen Baumöglichkeiten.

</details>

## Baue dein Skigebiet

| System | Bereits spielbar |
|---|---|
| Pisten | Direkt bearbeitbare Punkte · Segmentanschlüsse und gemeinsame Knoten · geglättete Schneeflächen · automatische Farben und Schilder · Höhenprofil · Ausbau |
| Lifte | Acht Typen: Zauberteppich, Tellerlift, Einer-, Zweier-, Vierer-, Sechser-, Achtersessel und Achtergondel · feste Fahrzeugplätze · gemeinsame Förderkapazität · Windgrenzen · Ausbau |
| Gebäude | 17 Typen einschließlich Werkstatt, Disco und Außenpool · echte Grundrisse, freie Eingänge und Bauplatzhilfe |
| Gäste | Können, Rundwege, geordnete Warteschlangen, konkrete Sitzplätze, Fußwege, Gebäudebesuche, Skirunden, Ausgaben und Zufriedenheit |
| Betrieb | Schichten und Stationsbesetzung · Reparaturen und Ersatzteile · eigene Pistenraupen und Fahrer · Rettung und Evakuierung |
| Wirtschaft | Tageskarten, Übernachtungen, Personal- und Betriebskosten, Kostenstellen, Forschung, Kredit und Tagesberichte um Mitternacht |
| Berg und Wetter | Schnee, Tauwetter, Windschließungen, Verschleiß, Präparierung und Forschungsprognose |
| Spielstände | Acht Originalregionen und vier reale Szenarien · separate Speicherstände · volle Gästerouten · Spuren und Schneerelief · Format 14 mit Migration älterer Versionen |

Gebäude besitzen angeschlossene Vorplätze, tatsächliche Besuche und Serviceerlöse. Nachfrage- und Komforteffekte bleiben teilweise über Kennzahlen abgebildet. Die lokale Schneeschicht verändert sich durch Skifahrer; das darunterliegende Berggelände lässt sich noch nicht frei bearbeiten. Hotels verwalten tatsächliche Übernachtungen. Personal, Reparaturen, Maschinen, Rettung und 24-Stunden-Betrieb sind in den vier realen Szenarien aktiv. Die langfristige Feinabstimmung der Wirtschaft bleibt im [Ausbauplan](docs/ROADMAP.md).

<details>
<summary>Gefälleansicht und Hauptmenü ansehen</summary>

![Gefälleansicht mit eingeblendeter Legende](docs/screenshots/slopes.png)

Die Farben zeigen die stärkste lokale Hangneigung. Die Schwierigkeit einer Abfahrt wird entlang ihrer tatsächlichen Route geprüft; Serpentinen können eine mildere Abfahrt ermöglichen.

![Hauptmenü mit dem freigegebenen Alpenpanorama](docs/screenshots/menu.png)

Das Panorama ist das Titelmotiv im Hauptmenü. Die anderen Bilder zeigen die tatsächliche 3D-Spielansicht.

</details>

## Deine erste Erweiterung

Im Baukatalog **Abfahrt planen** wählen, oben am Hang beginnen und weitere Wegpunkte bergab setzen. Nummerierte Punkte lassen sich ziehen und einzeln löschen; die Schwierigkeit entsteht automatisch. **Bauen** bestätigt die Route. Beim Lift zuerst die Talstation und dann die Bergstation setzen. Gäste benötigen einen vollständigen Rundweg vom Talzugang und zurück.

Pisten docken an bestehende Mittellinien, gemeinsame Wegpunkte sowie begehbare Stations-, Gebäude- und Wegeanschlüsse an. Sichtbare Wege verbinden die vorbereiteten Bereiche; die Bauvorschau zeigt neue Gebäudeanschlüsse. **Blau ≤30 %, Rot ≤55 %, Schwarz ≤110 %** sind die Gefällegrenzen des Spiels.

| Aktion | Touch | Maus / Tastatur |
|---|---|---|
| Punkt setzen oder Anlage auswählen | Antippen | Linksklick |
| Karte bewegen | Ziehen | Ziehen mit linker/mittlerer Maustaste |
| Zoomen | Zwei Finger oder −/+ | Mausrad oder −/+ |
| Perspektive / Blickwinkel | Kamera | Kamera / C |
| Drehen | Kamera → Drehen | Q / E |
| Planungspunkt verschieben | Nummerierten Punkt ziehen | Nummerierten Punkt ziehen |
| Planungspunkt löschen | Punkt wählen → Punkt löschen | Punkt wählen → Entf |
| Pisten verbinden | Bestehende Pistenlinie antippen, Einrastring prüfen | Bestehende Pistenlinie anklicken, Einrastring prüfen |
| Größere Karte | Mehr Karte / Werkzeuge | Tab |
| Resort-Büro | Resort-Büro | M |
| Gäste beobachten | Gast antippen → folgen | Gast anklicken → folgen |
| Gebiet navigieren | Reliefkarte / Übersicht | Reliefkarte / Übersicht |
| Pause | Pause / Weiter | Leertaste |
| Speichern | Speichern | Strg+S |

## Entwicklung und Qualität

Das Projekt verwendet **Godot 4.5.2**, GDScript und den Compatibility-Renderer. Code, Oberfläche und prozedurale Modelle wurden für SkiZones erstellt. Das Hauptmenü nutzt das freigegebene Alpenpanorama. API-Schlüssel und kostenpflichtige Assets sind nicht erforderlich.

**Die automatisierten Modell-, Grafik- und Android-Prüfungen** decken Simulation, Spielstände, Karriere, Verbindungen, Liftkapazität, Oberfläche und Touch-Bedienung ab. Neue Prüfungen vergleichen direkte und querende Abfahrten am selben Hang, Verzweigungen nach Können, laufende Teilrouten nach dem Speichern, verschiebbare Punkte, vier Kameraperspektiven sowie Höhenlinien und tatsächliche Gefällepfeile. Ein Karrieretest spielt **56 vollständige Betriebstage** mit echten Gästen, Wetter, Forschung, Aufträgen und Speicherfortsetzungen durch. Zusätzliche Prüfungen decken enge Kehren, gesperrte Lifttrassen, manuell gebaute Gehflächen, Planabbruch, konkurrierende Werkzeugklicks, Zwei-Finger-Verschieben, Finger-/Stift-Scrollen und eine vollständige Starterwoche ab. Die Tests prüfen auch echte Gebietswechsel mit getrennten Spielständen, feste Sitzplätze, Warteschlangen, Besuche und alte 0.4-Spielstände. Gerenderte Prüfungen lesen die tatsächlichen Fahrzeug- und Passagiertransformationen im Compatibility-Renderer aus. GitHub Actions prüft Projekt, APK-Signatur und Archiv vor der Veröffentlichung. Eine Prüfung auf einem physischen Android-Gerät steht noch aus.

```bash
godot --headless --editor --import --quit
godot --headless --script tests/run.gd
godot --headless --script tests/progression.gd
godot --headless --script tests/mountain_life.gd
godot --headless --script tests/piste_planning.gd
godot --headless --script tests/junctions.gd
godot --headless --script tests/lifts_and_plazas.gd
godot --headless --script tests/build_comfort.gd
godot --headless --script tests/day_cycle.gd
godot --headless --script tests/paths_and_momentum.gd
godot --script tests/scene.gd
godot --script tests/planning_scene.gd
godot --script tests/lift_scene.gd
godot --script tests/build_input_scene.gd
godot --script tests/day_report_scene.gd
godot --script tests/paths_scene.gd
godot --headless -- --smoke-test
```

[Android-Build](docs/ANDROID.md) · [Architektur und Spielsysteme](docs/DESIGN.md) · [Prüfstand](docs/VALIDATION.md) · [Roadmap](docs/ROADMAP.md)

## Rechte

Eine eigenständige Spielwelt von **KoSch**. Fremde Spielgrafiken, Marken oder Sounds werden nicht mitgeliefert. [Godot und seine Bestandteile](https://godotengine.org/license/) sowie die Android-Werkzeuge bleiben unter den Lizenzen ihrer Anbieter. Für dieses Repository ist bislang keine zusätzliche Open-Source-Lizenz erteilt.

