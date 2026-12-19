# Transcriberen

Windows-programma dat gesprekken (bijvoorbeeld opnames uit 3CX) **lokaal op je eigen pc** omzet naar tekst en daar een korte samenvatting van maakt. Er gaat niets naar internet of een betaalde dienst: de spraakherkenning ([OpenAI Whisper](https://github.com/openai/whisper)) draait volledig op je eigen computer.

- **Opnemen** van microfoon en systeemgeluid (bijvoorbeeld een Teams-gesprek), direct vanuit de app
- **Transcriberen** van `.wav`, `.mp3`, `.m4a`, `.mp4`, `.mkv` en meer, ook meerdere bestanden achter elkaar
- **Tijdstempels** in de transcriptie, zodat je een fragment snel terugvindt in de opname
- **Verslag** maken: lokaal met AI via Ollama, of met je eigen ChatGPT- of Claude-abonnement
- Eigen lijst met **vaktermen**, zodat die beter herkend worden
- Voortgang in procenten en een knop om te **annuleren**
- **Video**: TeamViewer-opnames (`.tvs`) en andere video's omzetten naar MP4, en een apart opgenomen telefoongesprek onder een video zetten

Gemaakt door **[JvO ICT](https://jvoict.nl/)**. Probeer Transcriberen 14 dagen gratis; daarna heb je een [licentie](#proefversie-en-licentie) nodig.

---

## Installatiehandleiding

### Wat heb je nodig?

| | |
|---|---|
| Besturingssysteem | Windows 10 of 11 |
| Schijfruimte | ongeveer 3 GB vrij |
| Internet | alleen tijdens de installatie |
| Rechten | een gewoon gebruikersaccount is genoeg, beheerdersrechten zijn niet nodig |

Python en ffmpeg hoef je niet zelf te installeren. De installer regelt dat automatisch via `winget`, dat standaard in Windows 10 en 11 zit.

### Optie A: installeren met één opdracht (aanbevolen)

1. Druk op **Start**, typ `PowerShell` en open **Windows PowerShell**.
2. Plak deze regel en druk op **Enter**:

   ```powershell
   irm https://raw.githubusercontent.com/JanesvO/transcriberen-download/main/get.ps1 | iex
   ```

3. Wacht tot je **"Transcriberen … is geinstalleerd"** ziet. De eerste keer kan dat 10 tot 30 minuten duren, omdat de spraakmodellen (ongeveer 2 GB) gedownload worden.

Wil je ook verslagen laten maken door lokale AI? Gebruik dan deze regel. Daarmee worden ook Ollama en een AI-model van ongeveer 3 GB geïnstalleerd:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/JanesvO/transcriberen-download/main/get.ps1))) -WithOllama
```

### Optie B: installeren via een ZIP-bestand

1. Ga naar [**Releases**](https://github.com/JanesvO/transcriberen-download/releases/latest) en download **Transcriberen.zip**.
2. Klik met de rechtermuisknop op het gedownloade ZIP-bestand en kies **Alles uitpakken…**.
3. Open de uitgepakte map en dubbelklik op **`Install.cmd`**.
   - Verschijnt er een blauw venster "Windows heeft uw pc beveiligd"? Klik dan op **Meer informatie** en daarna op **Toch uitvoeren**.
4. Wacht tot het venster **"Transcriberen … is geinstalleerd"** meldt en druk op een toets om het te sluiten.

Na de installatie mag je de ZIP en de uitgepakte map verwijderen.

### Wat doet de installer precies?

1. Hij zoekt Python 3.12 en installeert die als hij er niet is.
2. Hij installeert ffmpeg als dat ontbreekt (nodig om audio in te lezen).
3. Hij maakt een eigen, afgeschermde Python-omgeving voor Transcriberen en installeert Whisper daarin.
4. Hij zet het programma op één vaste plek en downloadt de Whisper-modellen `small` en `turbo`.
5. Hij maakt snelkoppelingen in het **Startmenu** en op het **bureaublad**.

Je kunt de installer altijd opnieuw draaien. Er ontstaat dan geen tweede kopie: de bestaande installatie wordt bijgewerkt.

---

## Gebruik

### Een bestaand bestand transcriberen

1. Start **Transcriberen** via het Startmenu of het bureaublad.
2. Klik **Bestanden toevoegen** en kies een of meer opnames, of sleep bestanden (of een map) vanuit Verkenner naar het venster. De app onthoudt de laatst gebruikte map.
3. Controleer de **Outputmap** (standaard `Documenten\Transcriberen`). Bij één bestand kun je ook de **Outputnaam** aanpassen.
4. Kies een **Whisper-model**:
   - `turbo` (aanbevolen): snel én nauwkeurig
   - `small`: het snelst, iets minder nauwkeurig
   - `medium`: nauwkeurig, maar het traagst
5. Klik **Start transcriptie**. Je ziet de voortgang in procenten en kunt met **Annuleren** stoppen.
6. Bekijk het resultaat met **Open transcriptie** of **Open outputmap**. Selecteer een bestand in de lijst om juist die transcriptie te openen, ook als je die eerder hebt gemaakt.

Het verwerken duurt ongeveer even lang als het gesprek zelf, en op oudere pc's langer. De eerste keer dat je een model gebruikt, wordt het eenmalig gedownload.

### Zelf opnemen

1. Vink **Ook systeemgeluid opnemen** aan als je ook de andere kant van een gesprek wilt opnemen, bijvoorbeeld bij Teams, Zoom of een softphone.
2. Klik **● Opname starten** en voer het gesprek.
3. Klik **■ Opname stoppen**. De opname komt in `Documenten\Transcriberen\Opnames` en wordt direct getranscribeerd (zet **Na stoppen direct transcriberen** uit als je dat niet wilt).

> Laat de andere deelnemers weten dat je het gesprek opneemt.

### Een verslag laten maken

Een transcriptie is letterlijke spreektaal. Voor een net verslag (met aanleiding, inzichten, actiepunten en een afvinkbare actielijst) heb je AI nodig. Er zijn twee manieren:

**A. Met je eigen ChatGPT- of Claude-abonnement** (ook het gratis abonnement werkt)

1. Transcribeer eerst een bestand, of kies **Andere transcriptie kiezen...** voor een eerdere transcriptie.
2. Klik **ChatGPT** of **Claude**. De opdracht en de transcriptie worden naar het klembord gekopieerd en de website opent.
3. Klik in het tekstvak, druk op **Ctrl+V** en verstuur.

Let op: bij deze manier gaat de transcriptie naar OpenAI of Anthropic.

**B. Lokaal met Ollama** (gratis, niets verlaat je pc)

1. Kies **Hulpmiddelen > Ollama installeren** (eenmalig).
2. Kies **Hulpmiddelen > AI-model downloaden voor verslagen** (eenmalig, ongeveer 3 GB voor het standaardmodel `gemma3:4b`).
3. Zet **Verslag maken** op **Lokale AI (Ollama)**. Na elke transcriptie verschijnt er dan ook een `…-verslag.md` in de outputmap.

Lokale AI vraagt veel van je pc: reken op minimaal 16 GB werkgeheugen en een paar minuten per verslag. Heb je al grotere modellen in Ollama staan, dan kun je die kiezen onder **AI-model (Ollama)**.

### Video omzetten en geluid toevoegen

Op het tabblad **Video** staan drie functies. De nieuwe MP4 komt steeds naast het originele bestand te staan. Met **Map van laatste video openen** vind je hem terug.

**TeamViewer-opname (.tvs) omzetten naar MP4**

Een `.tvs`-bestand kan alleen TeamViewer zelf omzetten. Daarom moet TeamViewer op de pc staan. Transcriberen heeft een eigen encoder voor TeamViewer, **Transcriberen MP4 (snel)**. Die maakt meteen een compacte MP4, zonder het tussenbestand van honderden GB dat TeamViewer zelf zou maken. De encoder wordt bij het eerste omzetten vanzelf geinstalleerd, alleen voor jouw Windows-account en zonder beheerrechten.

1. Kies bij **Opname** het `.tvs`-bestand en klik **Omzetten naar MP4**.
2. De TeamViewer-speler opent. Laat muis en toetsenbord ongeveer 10 seconden met rust. De app klikt zelf op **Converteren** en vult het venster in.
3. Daarna zie je de voortgang in de app. Een opname van een uur duurt ongeveer 20 minuten. Na afloop sluit de speler en staat er een MP4 naast de opname.

Lukt de klik op Converteren niet, bijvoorbeeld na een update van TeamViewer, dan vraagt de app je om er zelf op te klikken. Je vindt de knop rechts van de afspeelknoppen; hij heeft een pijl naar beneden. Daarna gaat alles weer vanzelf.

Zorg dat het scherm niet vergrendeld is tot het omzetten begonnen is. Werk je via Extern bureaublad, minimaliseer dat venster dan niet in die eerste seconden.

**Zelf omzetten in TeamViewer**

1. Open in TeamViewer **Extra > Opgenomen sessie afspelen of converteren** en kies de opname.
2. Klik in de speler op **Converteren**, de knop met de pijl naar beneden rechts van de afspeelknoppen.
3. Kies bij **Codec** voor **Transcriberen MP4 (snel)**, laat **Inclusief audio** aan en klik **Converteren**.
4. Naast de AVI verschijnt een bestand dat eindigt op `.beeld.mp4`. Daarin staat het beeld; het geluid zit in de AVI. Zet ze samen met **Geluid onder een video zetten**: kies de `.beeld.mp4` als video, de AVI als geluid, verschuiving 0 en **Vervangen**.

Zie je **Transcriberen MP4 (snel)** niet in de lijst, sluit TeamViewer dan helemaal af en start het opnieuw. Helpt dat niet, kies dan **Hulpmiddelen > Encoder voor TeamViewer opnieuw installeren**.

**Video omzetten naar MP4** en verwijder de AVI.

**Video omzetten naar MP4**

Kies een video (bijvoorbeeld `.mkv`, `.avi`, `.mov` of `.wmv`) en klik **Omzetten naar MP4**. Een MP4 speelt af op elke pc en telefoon.

**Geluid onder een video zetten**

Handig als je een telefoongesprek apart hebt opgenomen naast een schermopname.

1. Kies de **Video** en het **Geluid**, bijvoorbeeld een `.wav` of `.mp3` uit je telefooncentrale.
2. Vul bij **Geluid begint op** in na hoeveel tijd vanaf het begin van de video het gesprek begint. Dat mag in seconden (`90`) of in minuten:seconden (`1:30`). Begon de geluidsopname eerder dan de video? Vul dan een negatief getal in. Dan wordt het begin van het geluid overgeslagen.
3. Kies **Mengen** (je hoort beide) of **Vervangen** (alleen het telefoongesprek) en klik **Samenvoegen**.

Je kunt de nieuwe video daarna ook transcriberen op het tabblad Transcriberen.

> Schermopnames bevatten vaak persoonsgegevens. Deel ze alleen met wie ze mag zien, bij voorkeur via een deellink (bijvoorbeeld OneDrive) in plaats van als e-mailbijlage.

### Vaktermen toevoegen

Kies **Hulpmiddelen > Vaktermen bewerken**. Er opent een tekstbestand. Zet daar één term per regel in (productnamen, afkortingen, klantnamen) en sla het op. Bij de volgende transcriptie gebruikt Whisper deze termen om ze beter te herkennen.

### Hulpmiddelen

| Menu | Wat het doet |
|---|---|
| Hulpmiddelen > Windows Geluidsrecorder openen | Opent de standaard recorder van Windows (of de Microsoft Store als die ontbreekt) |
| Hulpmiddelen > OBS Studio openen / installeren | Opent OBS, of installeert het als het nog niet op de pc staat |
| Hulpmiddelen > Encoder voor TeamViewer opnieuw installeren | Zet de encoder Transcriberen MP4 (snel) opnieuw klaar voor TeamViewer (zie Video) |
| Help > Bijwerken naar nieuwste versie | Downloadt en installeert de nieuwste versie; instellingen blijven bewaard |
| Help > Handleiding | Opent deze pagina |

---

## Proefversie en licentie

Na de installatie kun je Transcriberen **14 dagen gratis** gebruiken, met alle functies. Hoeveel dagen je nog hebt, zie je linksonder in het scherm.

Daarna heb je een licentiecode nodig om te transcriberen, op te nemen en verslagen te maken.

1. Vraag een licentie aan via **Help > Licentie aanvragen** of via [jvoict.nl](https://jvoict.nl/).
2. Je ontvangt per e-mail een licentiecode die begint met `TRB1-`.
3. Kies in Transcriberen **Help > Licentie invoeren**, plak de volledige code en klik **Activeren**.

De licentie blijft geldig als je de app bijwerkt of opnieuw installeert. Voor de voorwaarden, zie [LICENTIE.md](LICENTIE.md).

## Bijwerken

Kies in de app **Help > Bijwerken naar nieuwste versie**, of voer optie A of B opnieuw uit. Je instellingen, vaktermen en transcripties blijven behouden.

## Overstappen vanaf de oude versie (v1)

De oude versie bewaarde instellingen en transcripties in de programmamap zelf. Je neemt ze mee door de installer te starten met de map waarin `Transcriberen.exe` staat:

```powershell
.\Install.cmd -ImportFrom "C:\pad\naar\oude\Transcriberen"
```

- Model, taal en vaktermen worden overgenomen.
- Transcripties worden **gekopieerd** naar `Documenten\Transcriberen`. De originelen blijven staan.
- Oude snelkoppelingen naar `Transcriberen.exe` of `Start-Transcriberen.cmd` worden opgeruimd.

Werkt alles? Dan kun je de oude map daarna zelf verwijderen.

## Verwijderen

Ga naar **Instellingen > Apps > Geïnstalleerde apps**, zoek **Transcriberen** en kies **Verwijderen**.

Je transcripties in `Documenten\Transcriberen` blijven altijd bewaard. Wil je ook de instellingen en de gedownloade spraakmodellen (ongeveer 2 GB) weghalen, voer dan in PowerShell uit:

```powershell
& "$env:LOCALAPPDATA\Programs\Transcriberen\uninstall.ps1" -RemoveSettings -RemoveModels
```

---

## Waar staat wat?

| Onderdeel | Locatie |
|---|---|
| Programma | `%LOCALAPPDATA%\Programs\Transcriberen` |
| Instellingen, vaktermen, logbestand | `%APPDATA%\Transcriberen` |
| Transcripties (standaard) | `Documenten\Transcriberen` |
| Whisper-modellen | `%USERPROFILE%\.cache\whisper` |
| Installatielog | `%LOCALAPPDATA%\Programs\Transcriberen\install.log` |

Je opent zo'n map door de locatie in de adresbalk van de Verkenner te plakken.

## Problemen oplossen

| Probleem | Oplossing |
|---|---|
| "Installatie mislukt" | Open `install.log` (zie de tabel hierboven) voor de precieze foutmelding. Draai de installer daarna opnieuw. |
| "ffmpeg is niet gevonden" bij het transcriberen | Start de pc opnieuw op of draai de installer nog een keer. |
| "winget ontbreekt" | Installeer **App Installer** uit de Microsoft Store en draai de installer opnieuw. |
| De app start niet of de installatie lijkt kapot | Draai de installer opnieuw met `-Clean` om de Python-omgeving volledig opnieuw op te bouwen: `.\Install.cmd -Clean` |
| De app start niet en je ziet geen melding | Kijk in `%APPDATA%\Transcriberen\transcriberen.log`. |
| De transcriptie is traag | Kies het model `small` of `turbo`. |
| "Opnemen mislukt" | Controleer of er een microfoon is aangesloten en of Windows de app toegang geeft tot de microfoon (Instellingen > Privacy en beveiliging > Microfoon). |
| Opname bevat de andere kant van het gesprek niet | Vink **Ook systeemgeluid opnemen** aan. Het geluid moet via het standaard afspeelapparaat van Windows lopen. |
| "De licentiecode is ongeldig" | Kopieer de code opnieuw uit de e-mail, van `TRB1-` tot en met het laatste teken. Spaties en regeleinden maken niet uit. |
| "De knop Converteren kon niet automatisch worden aangeklikt" | Klik in de TeamViewer-speler zelf op de knop met de pijl naar beneden. De app gaat daarna vanzelf verder. |
| TeamViewer toont **Transcriberen MP4 (snel)** niet | Sluit TeamViewer helemaal af (rechtsklik op het pictogram bij de klok > TeamViewer afsluiten) en start het opnieuw. Helpt dat niet, kies dan **Hulpmiddelen > Encoder voor TeamViewer opnieuw installeren**. |
| "De encoder heeft geen beeld gemaakt" | Kijk in `%APPDATA%\Transcriberen\encoder.log` en `encoder.log.ffmpeg`. Meestal is ffmpeg niet gevonden: draai de installer opnieuw. |
| "Er is te weinig schijfruimte" | Zet de opname op een schijf met meer vrije ruimte en kies hem daar. |
| "Verslag niet gemaakt" | Controleer of Ollama draait en of het gekozen AI-model is gedownload (Hulpmiddelen > AI-model downloaden). De transcriptie zelf is wel bewaard. |

### Extra opties voor de installer

Je geeft deze opties mee aan `Install.cmd`, bijvoorbeeld `.\Install.cmd -NoDesktopShortcut`.

| Optie | Effect |
|---|---|
| `-ImportFrom <map>` | Instellingen en transcripties overnemen uit een oude installatie |
| `-Models small turbo` | Welke Whisper-modellen klaargezet worden (`tiny`, `base`, `small`, `medium`, `turbo`, `large-v3`) |
| `-WithOllama` | Ook Ollama en een AI-model voor verslagen installeren |
| `-OllamaModel <naam>` | Ander Ollama-model, bijvoorbeeld `gemma3:12b` (standaard `gemma3:4b`) |
| `-SkipModels` | Modellen niet vooraf downloaden (dat gebeurt dan bij het eerste gebruik) |
| `-NoDesktopShortcut` | Alleen een snelkoppeling in het Startmenu |
| `-PythonPath <pad>` | Een specifieke `python.exe` (versie 3.12) gebruiken |
| `-Clean` | De Python-omgeving volledig opnieuw opbouwen |

---

## Contact

Vragen, een licentie aanvragen of hulp nodig? Neem contact op via [jvoict.nl](https://jvoict.nl/).

---

Gemaakt door [JvO ICT](https://jvoict.nl/) · Spraakherkenning: [OpenAI Whisper](https://github.com/openai/whisper) · Lokale AI: [Ollama](https://ollama.com/)
