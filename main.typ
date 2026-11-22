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
    outline(title: [Abbildungsverzeichnis], target: figure.where(kind: image)),
    outline(title: [Tabellenverzeichnis], target: figure.where(kind: table)),
  ),
  bibliography: bibliography("refs.bib", title: "Literaturverzeichnis", style: "ieee"),
  toc: outline(),
  // pruefer: "",
  // ausbildungsstelle: "",
  // abgabedatum: "01.02.2077",
  // studienrichtung: "",
)



= Einleitung
Am Anfang Ihres Berichtes geben Sie einen kurzen Überblick über die Eckdaten Ihres Praxissemesters. Das Einführungskapitel sollte zwischen eineinhalb und 3 Seiten umfassen. Beantworten Sie in diesem ersten Abschnitt folgende Fragen:

- Name der Firma, Anschrift, Branche, Abteilung
- Berichtszeitraum
- Kurze Beschreibung Ihrer Hauptaufgaben
- Galt es eine konkrete Fragestellung zu lösen?
- Kurze Beschreibung Ihres Hauptprojektes
- Welchen Beitrag haben Sie zur Lösung der Probleme geleistet?

#pagebreak()

== Motivation
Im Rahmen des siebten Fachsemesters des Studiengangs Technische Informatik an der Technischen Hochschule Augsburg wurde das Pflichtpraktikum bei der TUXEDO Computers GmbH im Zeitraum vom 01.10.2026 bis voraussichtlich März 2026 absolviert. TUXEDO Computers mit Sitz in Augsburg ist auf die Entwicklung und Fertigung maßgeschneiderter, Linux-optimierter Notebooks und Desktop-PCs spezialisiert. Der Praxiseinsatz erfolgte in der Abteilung Quality Assurance & Installations (QA/I) mit Schwerpunkt auf der Softwareentwicklung. 

Die zentrale Aufgabe der QA/I-Abteilung besteht darin, das zuverlässige Zusammenspiel von Hardware, Firmware und dem hauseigenen Betriebssystem TUXEDO OS sicherzustellen sowie Fertigungs- und Installationsprozesse abzusichern. Angesichts steigender Anforderungen an Qualität, Skalierbarkeit und Effizienz kommt der Automatisierung von Prüf- und Installationsprozessen eine besondere Bedeutung zu. Automatisierte Verfahren reduzieren Fehlerquellen, erhöhen die Reproduzierbarkeit von Testergebnissen und ermöglichen eine effiziente Qualitätssicherung in modernen Hardware-Manufakturen. 

Darüber hinaus gewinnen hardwarenahe Softwareentwicklung, Linux-basierte Systeme sowie Technologien wie das Unified Extensible Firmware Interface (UEFI), das Basic Input/Output System (BIOS) und Firmware zunehmend an Bedeutung. Sie bilden die Grundlage für die Kommunikation zwischen Hardware und Betriebssystem und spielen eine wesentliche Rolle für Stabilität, Sicherheit und Leistungsfähigkeit moderner Computersysteme. Die Entwicklung von Automatisierungslösungen in diesem Umfeld verbindet Kenntnisse aus den Bereichen Softwareentwicklung, Betriebssysteme und Rechnerarchitektur und stellt damit ein besonders relevantes Anwendungsfeld der Technischen Informatik dar.  

Vor diesem Hintergrund lag der Schwerpunkt des Praktikums auf der Konzeption und Entwicklung robuster Automatisierungsskripte für Installations-, Konfigurations- und Prüfprozesse. Die Tätigkeiten ermöglichten Einblicke in professionelle Entwicklungsabläufe sowie in den praktischen Umgang mit UEFI-Umgebungen, Debugging-Verfahren und internen Entwicklungswerkzeugen.
#pagebreak()
  
== Projektziele und/oder Aufgabenbereiche
Hier können Sie gerne variieren. Motivation der Firma. Welche Motivation hat die Firma diese Fragestellung zu bearbeiten? Warum ist es wichtig diese Probleme zu lösen oder entsprechende Software zu entwickeln?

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
#pagebreak()
Mögliche Fragestellungen sind:
HIER DIE FRAGEN
- Welche Größe hat das Unternehmen?
- Wie ist die Unternehmensstruktur?
- Wo hat das Unternehmen Niederlassungen?
- Seit wann gibt es das Unternehmen?
- Welche Geschäftsfelder gibt es?

== Abteilungs-/Teamdaten
Während meines Praxissemesters war ich in der Abteilung „Quality Assurance & Installations“ (QA/I) am Standort Augsburg tätig. Die Abteilung übernimmt eine wichtige Rolle innerhalb des Unternehmens, da sie als Schnittstelle zwischen Hardwarefertigung, Softwareentwicklung und Qualitätssicherung fungiert. 


Wie ist Ihre Abteilung in die Unternehmensstruktur integriert? Beschreiben Sie die Abteilung, in der Sie arbeiten, genauer. Teamgröße, Hierarchie, ...


= Projekt -- Projektname
Um was geht es im Projekt? Beschreiben Sie das Projekt allEine detaillierte Beschreibung soll in den nachfolgenden Abschnitten folgen. Der Gesamtumfang des Kapitels sollte zwischen 8 und 12 Seiten betragen. Falls Sie an mehreren Projekten beteiligt sind, können Sie ein Projekt genauer beschreiben und die anderen nur kurz erwähnen.gemein in ungefähr zehn Sätzen. 

== Projektbeschreibung
Mögliche Punkte:

- Rahmendaten (Zeitraum, Mitarbeiter, Zuarbeiten, Meilensteine)
- Welche Fragenstellungen gibt es?
- Wie viele Personen/Teams sind beteiligt?
- Was ist die Motivation das Problem zu lösen?
- Wo soll die Lösung eingesetzt werden?

== Grundlagen
Stellen Sie in diesem Abschnitt notwendige Grundlagen vor, sofern diese für Ihre Arbeit von Relevanz sind.

== Arbeitsablauf
Mögliche Punkte:
- Welche Arbeitsschritte gibt es?
- Wie sind die Arbeitsschritte organisiert?
- An welchen Arbeitsschritten haben Sie mitgewirkt?
Der Überblick kann in einer Tabelle/Matrix erfolgen.

== Eigene Arbeitspakete/Tätigkeiten
Dies sollte den Schwerpunkt des Berichts bilden. Beispielsweise kann hier enthalten sein:

- Beschreibung der konkreten Problem-/Fragestellung
- Vorgehensweise
- Entwurf/Architektur
- Screenshots
- Angewandte Verfahren
- Grafiken
- Eventuell prägnante, kurze Codebeispiele

== Ergebnisse
Sofern es nicht bereits aus dem vorigen Abschnitt hervorgeht, schildern Sie hier die Ergebnisse Ihrer Arbeit.
```Markdown
Codebeispiele können so eingebettet werden.
```
Auch Misserfolge können genannt werden, wenn sie Erfahrungen gebracht haben.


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