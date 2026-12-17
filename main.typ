// (C) Tristan Johannes Kundrat, 2026
//
// This template is based on hannes-thesis, available under:
//   https://codeberg.org/joknoll/hannes-thesis
//
// This template is licensed under the MIT License:
//
// Permission is hereby granted, free of charge, to any
// person obtaining a copy of this software and associated
// documentation files (the “Software”), to deal in the
// Software without restriction, including without
// limitation the rights to use, copy, modify, merge,
// publish, distribute, sublicense, and/or sell copies of
// the Software, and to permit persons to whom the Software
// is furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice
// shall be included in all copies or substantial portions of
// the Software.
//
// THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY
// KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE
// WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR
// PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS
// OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR
// OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR
// OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
// SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE. 
//
// /!\ This notice must NOT be removed.

// report library
#import "lib.typ" : report
// code block library
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *
#show: codly-init.with()
#codly(languages: codly-languages)

#let color-THAred = rgb(255, 3, 80)

#show link: set text(fill: color-THAred)
#show ref: set text(fill: color-THAred)

#image("assets/Deckblatt-fuer-den-Praxisbericht-template.pdf", width: 100%, height: 100%, fit:"cover")

#show: report.with(
  title: "Praxisseminar",
  subtitle: "Praxisbericht",
  lang: "de",
  authors: (
    (
      name: "Muhammet Keser",
      email: "muhammet.keser@tha.de",
      matrikelnr: "Matrikelnummer: 2180937",
    ),
  ),
  logo: image("assets/Technische_Hochschule_Augsburg_2025_logo.svg"),
  outlines: (
    //outline(title: [Abbildungsverzeichnis], target: figure.where(kind: image)),
    //outline(title: [Tabellenverzeichnis], target: figure.where(kind: table)),
  ),
  bibliography: bibliography("refs.bib", title: "Literaturverzeichnis", style: "ieee"),
  toc: outline(),
  // pruefer: "",
  // ausbildungsstelle: "",
  // abgabedatum: "01.02.2077",
  // studienrichtung: "",
)



= Einleitung


== Motivation
Im Rahmen des siebten Fachsemesters des Studiengangs Technische Informatik an der Technischen Hochschule Augsburg wurde das Pflichtpraktikum bei der TUXEDO Computers GmbH im Zeitraum vom 01.10.2026 bis voraussichtlich März 2026 absolviert. TUXEDO Computers mit Sitz in Augsburg ist auf die Entwicklung und Fertigung maßgeschneiderter, Linux-optimierter Notebooks und Desktop-PCs spezialisiert. Der Praxiseinsatz erfolgte in der Abteilung Quality Assurance & Installations (QA/I) mit Schwerpunkt auf der Softwareentwicklung. 

Die zentrale Aufgabe der QA/I-Abteilung besteht darin, das zuverlässige Zusammenspiel von Hardware, Firmware und dem hauseigenen Betriebssystem TUXEDO OS sicherzustellen sowie Fertigungs- und Installationsprozesse abzusichern. Angesichts steigender Anforderungen an Qualität, Skalierbarkeit und Effizienz kommt der Automatisierung von Prüf- und Installationsprozessen eine besondere Bedeutung zu. Automatisierte Tests reduzieren Fehlerquellen, erhöhen die Reproduzierbarkeit von Testergebnissen und ermöglichen eine effiziente Qualitätssicherung in modernen Hardware-Manufakturen. 

Darüber hinaus gewinnen hardwarenahe Softwareentwicklung und Linux-basierte Systeme zunehmend an Bedeutung. Da sich identische Software auf verschiedenen Hardwarekonfigurationen, etwa bei Grafikkarten oder Speichermedien, unterschiedlich verhalten kann, ist systematisches Testen auf realen Geräten unverzichtbar. Die Entwicklung von Testautomatisierung in diesem Umfeld verbindet Kenntnisse aus den Bereichen Softwareentwicklung, Betriebssysteme und Rechnerarchitektur und stellt damit ein besonders relevantes Anwendungsfeld der Technischen Informatik dar.

Vor diesem Hintergrund lag der Schwerpunkt des Praktikums auf der Entwicklung und Erweiterung automatisierter Tests in der Test Automation Suite (TAS) der Abteilung. In der TAS werden Prüfungen in Python umgesetzt, manuell gestartet und die Ergebnisse direkt ausgewertet. Die TAS soll anschließend in openQA integriert werden, sodass künftig immer weniger manuell getestet werden muss. Neben der Entwicklung neuer Tests, z.B. zur Paketkontrolle und zum Vergleich von Festplattenlayouts, gehörten die Analyse und Reproduktion von Fehlern auf verschiedenen Testgeräten zu den Aufgaben. Zu Beginn des Praktikums stand außerdem die Einarbeitung in openQA, das zur automatisierten allseitigen Betriebssystemprüfung eingesetzt wird. Nachdem angefangen wurde die openQA-Umgebung von einem anderen Praktikanten auf dem Firmenserver aufgebaut zu werden, verlagerte sich mein Schwerpunkt auf die TAS. Die Tätigkeiten ermöglichten Einblicke in professionelle Entwicklungsabläufe sowie in den praktischen Umgang mit Git, Ticketsystemen und internen Entwicklungswerkzeugen.
#pagebreak()

== Projektziele und/oder Aufgabenbereiche
Ziel des Praktikums war es, die Testautomatisierung der Abteilung QA/I zu unterstützen und dabei die Arbeitsweise der Qualitätssicherung in der Praxis kennenzulernen. Im Mittelpunkt steht die Test Automation Suite (TAS), in der neue Prüfungen entwickelt, manuell gestartet und ihre Ergebnisse ausgewertet werden. Die TAS soll mittelfristig in openQA integriert werden, damit weniger manuell getestet werden muss.

Die Aufgabenbereiche lassen sich in fünf Punkte gliedern:

Einarbeitung in openQA: Zu Beginn standen die Einrichtung einer eigenen openQA-Umgebung, die Einarbeitung in die Teststruktur (inklusive Grundlagen in Perl) und die Dokumentation. Nachdem ein anderer Praktikant anfing die Umgebung auf dem Firmenserver aufzubauen, verlagerte sich der Schwerpunkt auf die TAS.

Entwicklung von Tests in der TAS: Ein Test für SD-Karten wurde in Python entwickelt und zu einem allgemeinen Test für Speichermedien erweitert. Er wurde auf mehreren Geräten geprüft und dokumentiert. Zusätzlich wurden Paketprüfungen für unterschiedliche Versionen auf einem Gerät mit dem Motorcomm-Netzwerkchip durchgeführt. HIER VLLT NOCH WEITERE IN ZUKUNFT

Analyse und Reproduktion von Fehlern: Dazu gehörten die falsche Auswahl der Grafikkarte bei Benchmarks und Hänger am Ende von Nvidia-Tests. Die Probleme wurden auf verschiedenen Testgeräten, falls möglich nachgestellt, Ursachen eingegrenzt, Lösungsansätze getestet und die Ergebnisse in Tickets dokumentiert. Auf Basis der Erkenntnisse entstand außerdem ein Test, der die Reihenfolge der Grafikkarten prüft.

Kernel-Tests (SecKernel Testing): Neue Kernel-Versionen werden auf mehreren Testgeräten installiert und mithilfe der TAS halb manuell darauf geprüft, ob alle Funktionen weiterhin zuverlässig arbeiten.

Planung neuer Prüfungen: Für neue Tests, etwa zur Kontrolle benötigter Pakete, zur Integrität des Paketsystems und zum Vergleich von Festplattenlayouts, wurden zuerst Anforderungen und Konzepte erarbeitet. Diese wurden von Kollegen geprüft, bevor die Umsetzung begann.

Zusätzlich erfolgte die Teilnahme an Teammeetings und Workshops sowie die Beschäftigung mit internen Qualitätsstandards.
//Hier können Sie gerne variieren. Motivation der Firma. Welche Motivation hat die Firma diese Fragestellung zu bearbeiten? Warum ist es wichtig diese Probleme zu lösen oder entsprechende Software zu entwickeln?

#pagebreak()
== Inhaltsangabe
Schreiben zu jedem Kapitel mindestens zwei Sätze, um dem Leser einen schnellen Überblick zu verschaffen.

#pagebreak()
= Unternehmen
Dieses Kapitel gibt einen Überblick über die TUXEDO Computers GmbH als Unternehmen sowie deren organisatorische Struktur. Zunächst werden die allgemeinen Unternehmensdaten, die Historie und die Kernkompetenzen beleuchtet. Im Anschluss erfolgt eine detaillierte Betrachtung der Abteilung Quality Assurance & Installations (QA/I), in der das Praktikum absolviert wurde, sowie deren Einordnung in die Gesamtprozesse des Unternehmens. 

== Unternehmensdaten

Die TUXEDO Computers GmbH ist ein deutsches IT-Unternehmen, das sich auf die Entwicklung, Fertigung und den Vertrieb von Linux-optimierter Hardware spezialisiert hat. Das Unternehmen wurde am 1. Februar 2004 von Herbert Feiler in Bayreuth gegründet. Nach einem späteren Standort in Königsbrunn befindet sich der Hauptsitz des Unternehmens seit 2019 in Augsburg. Von dort aus werden unter anderem die Softwareentwicklung, organisatorische Prozesse sowie ein Großteil des internationalen Vertriebs koordiniert @tuxwiki

Die Entwicklung des Unternehmens ist eng mit der Open-Source-Community verbunden. Ursprünglich entstand TUXEDO Computers aus einem kleinen Onlineshop und Blog, der sich zunächst auf Linux-bezogene Softwareprodukte und Merchandise konzentrierte. Im Laufe der Zeit entwickelte sich daraus ein europaweit tätiger Anbieter von Linux-optimierter Hardware @tuxwiki @tuxart1. Der Firmenname leitet sich vom offiziellen Linux-Maskottchen „Tux“ ab, dessen Erscheinungsbild an einen Smoking (englisch: tuxedo) erinnert. 

Das zentrale Geschäftsfeld des Unternehmens umfasst die Entwicklung und den Vertrieb von Notebooks, Desktop-PCs und Workstations, die speziell für den Einsatz mit Linux-Betriebssystemen konzipiert sind. Im Gegensatz zu vielen konventionellen Hardwareherstellern wird Linux nicht lediglich als alternative Installationsmöglichkeit betrachtet, sondern bereits während der Entwicklung der Systeme berücksichtigt. Hierbei werden sowohl Hardwarekomponenten als auch Firmware- und Softwarelösungen gezielt aufeinander abgestimmt, um eine möglichst hohe Systemstabilität und Kompatibilität zu gewährleisten. 

Neben der Hardwareentwicklung stellt die Softwareentwicklung einen weiteren wichtigen Bestandteil des Unternehmens dar. Dazu zählen unter anderem das hauseigene Betriebssystem „TUXEDO OS“, welches auf Ubuntu beziehungsweise Debian basiert, sowie verschiedene systemnahe Werkzeuge und Konfigurationsprogramme, beispielsweise das „TUXEDO Control Center“ @tuxwiki. Die Fertigung und Konfiguration der Geräte erfolgt überwiegend am Produktionsstandort in Leipzig. 

// Geben Sie einen (kurzen) Überblick in #emph[eigenen] Worten über das Unternehmen. Auch wenn es sicher jede Menge an Informationen zum Unternehmen gibt, sollten Sie diese knapp zusammenfassen und eher auf entsprechende Quellen verweisen. Die Gestaltung der Abschnitte bleibt Ihnen überlassen. Vermeiden Sie jedoch große Organigramme oder Landkarten da sich deren Informationsgehalt in Grenzen hält. Der Umfang des Kapitels sollte insgesamt zwischen eineinhalb und zwei Seiten betragen.

/*Mögliche Fragestellungen sind:
HIER DIE FRAGEN
- Welche Größe hat das Unternehmen?
- Wie ist die Unternehmensstruktur?
- Wo hat das Unternehmen Niederlassungen?
- Seit wann gibt es das Unternehmen?
- Welche Geschäftsfelder gibt es?*/
#pagebreak()
== Abteilungs-/Teamdaten
Während meines Praxissemesters war ich in der Abteilung „Quality Assurance & Installations“ (QA/I) am Standort Augsburg tätig. Die Abteilung übernimmt eine wichtige Rolle innerhalb des Unternehmens, da sie als Schnittstelle zwischen Hardwarefertigung, Softwareentwicklung und Qualitätssicherung fungiert. 

Zu den Hauptaufgaben der Abteilung gehört die Überprüfung der Stabilität und Kompatibilität verschiedener Hardware- und Softwarekomponenten innerhalb des Linux-Ökosystems. Bevor neue Notebook- oder Desktopmodelle für die Serienfertigung oder den Kundeneinsatz freigegeben werden, müssen diese umfangreich getestet und validiert werden. Dabei wird insbesondere geprüft, ob Komponenten wie BIOS-/UEFI-Firmware, Mainboards, Eingabegeräte oder weitere Peripherie fehlerfrei mit den vorgesehenen Linux-Systemen zusammenarbeiten. 

Die Arbeitsweise innerhalb der Abteilung ist durch eine vergleichsweise flache Hierarchie sowie eine enge Zusammenarbeit zwischen den verschiedenen technischen Bereichen geprägt. Regelmäßige Abstimmungen und ein direkter Austausch zwischen Testern, Entwicklern und weiteren Fachbereichen ermöglichen eine effiziente Bearbeitung technischer Probleme. Bei komplexeren Fragestellungen erfolgt die Zusammenarbeit häufig abteilungsübergreifend. 

Im Rahmen meines Praktikums arbeitete ich eng mit Mitarbeitern aus den Bereichen Qualitätssicherung und Softwareentwicklung zusammen. Dabei war ich unter anderem an der Entwicklung und Evaluierung verschiedener Automatisierungslösungen beteiligt. Hierzu zählten beispielsweise Python-basierte Tests für Hardwarekomponenten wie Speichermedien und Grafikkarten innerhalb der Test Automation Suite sowie Kernel-Tests auf verschiedenen Testgeräten. Die Abstimmung im Team erfolgte entweder durch direktes Fragen, über ein Ticketsystem, sowie in regelmäßigen Meetings. Planungen für neue Prüfungen wurden vor der Umsetzung von Kollegen geprüft.

Durch die direkte Einbindung in die Arbeitsabläufe der QA/I-Abteilung erhielt ich Einblicke in professionelle Entwicklungs- und Testprozesse im Bereich Linux- und Firmwareintegration. Gleichzeitig konnte ich eigene technische Lösungen entwickeln und diese gemeinsam mit den beteiligten Fachkollegen analysieren, verbessern und in bestehende Arbeitsabläufe integrieren. 
//Wie ist Ihre Abteilung in die Unternehmensstruktur integriert? Beschreiben Sie die Abteilung, in der Sie arbeiten, genauer. Teamgröße, Hierarchie, ...
#pagebreak()

= Projekt -- Testautomatisierung mit openQA
== Projektbeschreibung
openQA ist ein Werkzeug zur automatisierten Prüfung des gesamten Installationsprozesses eines Betriebssystems. openQA ermöglicht es, den kompletten Installationsvorgang zu testen. Bei TUXEDO Computers soll openQA langfristig eingesetzt werden, um Installation und Einrichtung von TUXEDO OS automatisiert zu prüfen. Auch die Test Automation Suite (TAS) soll später darin integriert werden.

Die Aufgabe im Praktikum bestand darin, sich in openQA einzuarbeiten, eine eigene Testumgebung aufzusetzen und erste Tests durchzuführen. Ein weiteres Ziel war, nach der Installation an einem Checkpoint weitere Tests ausführen zu können, ohne die Installation jedes Mal erneut durchlaufen zu müssen. Das Projekt wurde gemeinsam mit einem weiteren Praktikanten bearbeitet.

== Grundlagen
Die folgende Beschreibung stützt sich auf die offizielle openQA-Dokumentation. @openQAdoc

*Architektur:* Worker holen die benötigten Daten und Eingabedateien von openQA und führen damit os-autoinst aus, das die eigentlichen Tests ausführt. Die Webanwendung/Server verteilt die Testaufträge auf die Worker. Ein Host kann mehrere Worker betreiben. Die Tests selbst werden in Perl geschrieben. Zusätzlich gibt es Unterstützung für Python über das Perl-Modul Inline::Python. Ob im Unternehmen künftig Perl oder Python als Testsprache verwendet wird, ist noch nicht entschieden. [ERGÄNZUNG]

*Needles:* Ein zentraler Mechanismus ist die Prüfung des "Bildschirms" der virtuellen Maschine. Dabei wird der Bildschirminhalt per unscharfem prozentualem Bildvergleich mit sogenannten Needles abgeglichen. Eine Needle beschreibt, welche Elemente gesucht werden, und trägt Tags, anhand derer entschieden wird, welche Needles gerade verwendet werden. So erkennt openQA zum Beispiel, ob ein bestimmter Installationsdialog angezeigt wird und kann mit konkreten Positionsangaben klicken oder auf einem bestimmten Feld schreiben.

*Testergebnisse:* Ein Test kann erfolgreich sein, fehlschlagen oder mit einem bekannten, unkritischen Problem als "softfailed" enden. Soft-Fehler entstehen zum Beispiel, wenn Workaround-Needles verwendet oder Probleme explizit als bekannt markiert wurden.
//Stellen Sie in diesem Abschnitt notwendige Grundlagen vor, sofern diese für Ihre Arbeit von Relevanz sind.
#pagebreak()
== Arbeitsablauf
Die Arbeit an openQA verlief in folgenden Schritten:

1. *Einarbeitung:* Zuerst wurde erklärt, wie die openQA-Umgebung grundsätzlich funktioniert, und anderen Praktikanten bei der Arbeit zugeschaut.
2. *Einrichtung:* Die eigene openQA-Umgebung wurde aufgesetzt. Dabei traten zunächst Probleme auf, die Einrichtung konnte anschließend aber erfolgreich abgeschlossen werden. Der openQA-Server selbst lief auf einer virtuellen Maschine eines anderen Praktikanten.
3. *Erster Test:* Mit der eingerichteten Umgebung wurde ein erster vollständiger, jedoch abbkopierter, Test  durchgeführt.
4. *Teststruktur:* Nach einer kurzen Einarbeitung in Perl wurden die main-Datei und die Testdateien analysiert.
5. *Checkpoint-Aufgabe:* Es wurde untersucht, wie Tests ab einem Checkpoint, nach der Installation gestartet werden können. Dazu wurden Disk-Images und Snapshots verwendet.
6. *Recherche:* Zusätzlich wurde untersucht, welche anderen Projekte openQA einsetzen.

Die Dokumentation wurde laufend etwas ergänzt.
//Mögliche Punkte:
//- Welche Arbeitsschritte gibt es?
//- Wie sind die Arbeitsschritte organisiert?
//- An welchen Arbeitsschritten haben Sie mitgewirkt?
//Der Überblick kann in einer Tabelle/Matrix erfolgen.

== Eigene Arbeitspakete/Tätigkeiten
- *Einrichtung der Umgebung:* Aufsetzen einer openQA-Umgebung, zunächst mit einem Server von anderen Praktikanten.
- *Kurze Einarbeitung in Perl:* Grundlagen, um die Teststruktur und die main-Datei zu verstehen.
- *Erster Test:* Durchführen eines vollständigen Tests.
- *Checkpoint-Tests:* Versuche, Tests ab einem Checkpoint nach der Installation zu starten, mithilfe von Snapshots. Dabei zeigte sich, dass sich das System nicht wie in der Dokumentation beschrieben verhielt.
- *Dokumentation:* Ergänzung der internen Dokumentation um Disk-Images und Snapshots sowie um die Struktur anderer openQA-Systeme.
- *Recherche:* Untersuchung, welche Projekte openQA nutzen und wie diese es betreiben. Die Seite von openSUSE fasste dies gut zusammen.

Nachdem ein anderer Praktikant anfing die Umgebung auf dem Firmenserver aufzubauen, statt auf einer nicht allzu vertrauenswürdigen Virtuellen Maschine, verlagerte sich der Schwerpunkt des Praktikum  auf die "TAS" (siehe Kapitel "Projekt -- Test Automation Suite").
#pagebreak()
== Ergebnisse
- Eine lauffähige openQA-Umgebung wurde eingerichtet und ein erster Test erfolgreich ausgeführt.
- Die Struktur der openQA-Tests wurde verstanden und weiter dokumentiert.
- Die Checkpoint-Aufgabe konnte mit dem Snapshot-Ansatz nicht wie vorgesehen umgesetzt werden, da sich das System anders verhielt als in der Dokumentation beschrieben. Über einen Parameter kann festgelegt werden, dass bestimmte Inhalte nach einem Testlauf nicht gelöscht werden, wodurch das Verzeichnis mit den Snapshots erhalten blieb. Anhand der darin enthaltenen Daten stufte openQA den Test jedoch als bereits durchgeführt ein, sodass er nicht erneut ab diesem Punkt gestartet werden konnte.
- Die Dokumentation zu bestehenden openQA-Systemen wurde angesetzt.
#pagebreak()


= Projekt -- Test Automation Suite (TAS)
== Projektbeschreibung
Die Test Automation Suite (TAS) ist das interne Testframework der Abteilung QA/I. Mit ihr werden Hardware- und Systemprüfungen auf Testgeräten automatisiert ausgeführt, etwa für Speichermedien, Grafikkarten, installierte Pakete oder generelle Funktionstests nach einem Kernelupdate. Die Tests werden in der TAS manuell gestartet, die Ergebnisse können anschließend direkt ausgewertet werden. Mittelfristig soll die TAS in openQA integriert werden, damit immer weniger manuell getestet werden muss.

Da der Aufbau von openQA auf dem Firmenserver von einem anderen Praktikanten übernommen wurde und noch andauert, bildete die Arbeit an der TAS den Schwerpunkt des Praktikums.

== Grundlagen
Das System basiert auf folgenden Grundlagen:

- *Testprozeduren (Procedures):* Bildet mehrstufigen Testablauf ab, wo üblicherweise mehrere Checks und Benchmarks hintereinander ausgeführt werden und am Schluss ein Testreport erstellt wird.
- *Checks:* Prüfen eines bestimmten Funktions des Geräts und geben dabei Testergebnisse aus.
- *Collects:* Sammeln spezifische Informationen über Zustände oder Bauteile eines Systems ab. Diese sollten immer erfolgreich sein und können getrennt von allem immer aufgerufen werden.
- *Benchmarks:* Diese sammeln Leistungsdaten einer Hardwarekomponente. Benchmarks sollten immer erfolgreich sein, solange die zu testende Hardware vorhanden ist und die nötigen Treiber installiert sind. Daher werden Benchmarks immer erst nach den Checks durchgeführt.
- *Dependencies:* Einige Checks und Benchmarks setzen zusätzliche Software, Tools oder Pakete voraus.

Dabei liefert jeder Test ein Ergebnis mit Erfolg (StepResult) oder Misserfolg. Ebenso können Messdaten (harvest_data) mitgegeben werden. Viele Tests führen Kommandobefehle mittels z.B. der run_cmd_t() Funktion aus, um mit den Ausgaben dieser dann weiterarbeiten zu können.
#pagebreak()
== Arbeitsablauf
Die Arbeit an einer Aufgabe folgte gewöhnlich dem Verlauf:

(Falls es noch nicht existiert, wird erst das Implementierungsticket basierend auf dem Konzeptticket erstellt. Falls dies nicht der Fall ist, wird ab Punkt 4. angefangen)

+ *Konzeptticket:* Es wurde vorher vom Vorgesetzten ein Konzept eines bestimmten Test erstellt mit der Beschreibung der grundlegenden Funktionen des Tests.

+ *Recherche:* Basierend auf dem Konzeptticket wird darüber recherchiert, was genutzt werden könnte, um diesen Test auszuführen. Dabei stellt man sich die Fragen:

  - Welche Terminal Commands (Bash) wären passend für den Ablauf des Tests und wie sollen diese ungefähr benutzt werden?
  - Welche eventuell nutzbaren extra Tools könnte man zur Verfügung stellen und wie sollen diese ungefähr benutzt werden?
  - Stellt die aktuelle Version der TAS schon bestimmte Funktionen bereit, die bei diesem Test genutzt werden könnten, und wie?
  - Decken sich die letzten Punkte eventuell in ihren Funktion schon ab?

+ *Implementierungsticket erstellen*: Dies kann während des letzten Punktes schon begonnen sein. Das Ticket wird nach diesem Template gründlich beschrieben:

  + *Beschreibung des Tests:*
    - Was ist das Problem, das mit der neuen Funktion gelöst werden soll?
    - In welchem Kontext soll die Funktion genutzt werden?
  + *Zustandsanalyse:*
    - Wie wird manuell getestet?
    - Was gibt es an bestehenden Skripten?
  + *Anforderungsanalyse:*
    - Was muss die TAS / die Funktion bereitstellen?
    - Was kann die TAS nicht bereitstellen und warum? ("Einschränkungen")
  + *Implementierungsplanung:*
    - Wie sollte die Implementierung der Funktion grob aussehen?
    - Welche externen Abhängigkeiten sind relevant?
  + *Integrationsplanung:*
    - Welche neuen CheckX, BenchmarkX oder TestX werden benötigt?
    - Falls mehrere Steps, wie sehen diese aus?
    - Wie sieht die Ausgabe (StepResult) aus?
    - Bei CheckX und BenchmarkX: Teil von welchen TestX?
    - Bei TestX: Welche CheckX und BenchmarkX und welche existieren, welche noch nicht?
  + *Testplanung:*
    - Was kann mit Unit-Tests abgedeckt werden?
    - Welche möglichen Problemfälle müssen getestet werden?
    - Welche Hardware wird zum Testen benötigt?
  + *Dokumentationsplanung:*
    - Was muss im Nutzerhandbuch dokumentiert werden?
    - Notwendige Vorbereitung seitens Testergebnisse
    - Ablauf des Tests
    - Einschränkungen des Tests
  + *Definition of Done*:
    - Punkte bestimmen, die im Implementierungsticket abgehackt werden können
  Eine andere befugte Person genehmigt dem merge-request dieses Plantickets nach dem Review und Ergänzungen/Korrekturen vom Bearbeiter.

+ *Umsetzung:*  Hierbei wird das Implementierungsticket komplett durchgearbeitet / programmiert:
  - Dafür wird ein neuer Umsetzungs-Branch angelegt.
  - Nach der Umsetzung wird es wie im Ticket beschrieben auf einem oder verschiedenen Geräten mit einem oder verschiedenen Anfangsbedingungen getestet.
  - Nach erfolgreichem Testen und Reviewing von einer oder mehrerer befugten Personen wird die Dokumentation zur TAS mit dem Textsatzsystem _Typst_ erweitert.
  - Schlussendlich wird der Test in die main-Branch gemerged.

== Eigene Arbeitspakete und Tätigkeiten

=== SD-Karten-Testing Ticket
- *Test für SD-Karten:* Ein Python-Test, bei dem die Funktionalität vom Mounten, Lesen und Schreiben bei SD-Karten geprüft wird auf unseren Testgeräten. Dafür muss erst die Gerätedatei per _run_cmd_ mit den entsprechenden Befehlen gefunden und damit gemountet werden. Danach muss zur SD-Karten-Directory gewechselt und ein Schreibe- und Lesetest ausgeführt werden. Vor und nach diesem Schritt muss der Speicher geleert werden.

- *Allgemeiner Speichermedien-Test:* Beim Testen dieses Skripts ist aufgefallen, dass die Gerätedatei bei bestimmten Laptops,
  nicht als typische SD-Karten-Gerätedatei angezeigt wurde, sondern als typische Gerätedatei für USB-Sticks.
  Der Grund war hierfür, dass das Lesegäret beim Laptop ein Adapter war, der SD-Karten dem Laptop als USB-Stick anzeigen lässt.
  Dadurch entwickelte sich der Test zu einem allgemeinen Test für Speichermedien. Um spezifische Medien mounten und testen zu können,
  soll bei den Metadaten der Speichermedien Label gesetzt werden. Dieser Check wurde danach ebenfalls auf mehreren Geräten getestet und dokumentiert.

#pagebreak()
=== Analyse und Reproduktion von Fehlern
- Es wurde berichtet, dass bei der Ausführung von Benchmarks in der TAS die iGPU (schwache energieeffiziente integrierte GPU in der CPU), statt der dGPU (starke dedizierte GPU) ausgewählt wurde und daher die Benchmarks nicht wie vorgesehen liefen. Das Problem wurde eingegrenzt, indem man ca. 8 Geräte getestet und herausgefunden hat, dass Geräte mit AMD GPUs nur dieses Problem vorweisen. Es gab schon im Code, des auszuführenden Tests, eine Environment Variable, die dafür sorgt, dass die richtige GPU ausgewählt wird. Trotzdem war die Schlussfolgerung, dass vulkan die Reihenfolge der GPUs (dGPU und iGPU) trotzdem umvertauscht und daher die falsche gewählt wird. Als das erkannt wurde, wurden die erreichten Kenntnisse dokumentiert und weiter an die Dev-Abteilung weitergeleitet, da dieses Problem ein generelles Geräteproblem darstellt und daher von der anderen Abteilung behoben werden muss.
- 

=== Planung neuer Prüfungen

===

=== Security Kernel Testing

== Ergebnisse

= Persönliche Stellungnahme
Der Gesamtumfang des Kapitels sollte zwischen ein bis zwei Seiten betragen.

- Wie sieht Ihr Arbeitsalltag aus?
- Was hat Ihnen gefallen?
- Haben Sie Verbesserungsvorschläge?
- Was haben Sie fachlich gelernt?
- Wo haben Sie sich persönlich weiterentwickelt?


= Zitieren
Beachten Sie, dass auch in einem Praxisbericht alle verwendeten Quellen eindeutig gekennzeichnet sein müssen. Insbesondere müssen Sie auch Bildquellen angeben (sofern Sie die Bilder nicht selbst aufgenommen/erstellt haben). Ebenso muss die Verwendung von Inhalten aus Firmenpräsentationen angegeben werden. Der Bezug der Textstelle zur Quelle muss eindeutig sein. Bei der Verwendung von Webseiten als Quellen achten Sie beim Zitieren auf eine Angabe der URL mit Abrufdatum und ergänzen Sie die Quelle falls möglich mit Autor und Titel.

*Beispiel:*

Agile Ansätze in der Softwareentwicklung gehen zurück auf das Toyota Production System von Taiichi Ohno @tuxwiki. Ein weit verbreitetes agiles Rahmenwerk ist Scrum. Der Scrum-Miterfinder Jeff Sutherland hat dazu ein Handbuch online veröffentlicht @eh.