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
      name: "Tristan Kundrat",
      email: "tristan.kundrat@tha.de",
      matrikelnr: "Matrikelnummer: 12312312313",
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

== Motivation
Warum haben Sie sich für dieses Projekt bzw. diese Firma entschieden?

== Projektziele und/oder Aufgabenbereiche
Hier können Sie gerne variieren. Motivation der Firma. Welche Motivation hat die Firma diese Fragestellung zu bearbeiten? Warum ist es wichtig diese Probleme zu lösen oder entsprechende Software zu entwickeln?

== Inhaltsangabe
Schreiben zu jedem Kapitel mindestens zwei Sätze, um dem Leser einen schnellen Überblick zu verschaffen.


= Unternehmen
Geben Sie einen (kurzen) Überblick in #emph[eigenen] Worten über das Unternehmen. Auch wenn es sicher jede Menge an Informationen zum Unternehmen gibt, sollten Sie diese knapp zusammenfassen und eher auf entsprechende Quellen verweisen. Die Gestaltung der Abschnitte bleibt Ihnen überlassen. Vermeiden Sie jedoch große Organigramme oder Landkarten da sich deren Informationsgehalt in Grenzen hält. Der Umfang des Kapitels sollte insgesamt zwischen eineinhalb und zwei Seiten betragen.

== Unternehmensdaten
Mögliche Fragestellungen sind:

- Welche Größe hat das Unternehmen?
- Wie ist die Unternehmensstruktur?
- Wo hat das Unternehmen Niederlassungen?
- Seit wann gibt es das Unternehmen?
- Welche Geschäftsfelder gibt es?

== Abteilungs-/Teamdaten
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

Agile Ansätze in der Softwareentwicklung gehen zurück auf das Toyota Production System von Taiichi Ohno @ohnoToyota2009. Ein weit verbreitetes agiles Rahmenwerk ist Scrum. Der Scrum-Miterfinder Jeff Sutherland hat dazu ein Handbuch online veröffentlicht @sutherlandScrum2013.