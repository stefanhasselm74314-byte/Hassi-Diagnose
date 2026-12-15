# Hassi Diagnose für Android
Version 3.0 · Build 18 · Android ab API 26

[Downloads](https://github.com/stefanhasselm74314-byte/Hassi-Diagnose/releases/latest)

In Hassi Diagnose ab 1.6 unter Updates die Suche starten. Die freiwillige Tagesprüfung läuft beim Öffnen, ohne Hintergrunddienst. Beim Abruf erhält GitHub Verbindungsdaten. Die Installation erfolgt manuell. Bei einer Schutzwarnung abbrechen.

Der Workflow prüft die signierte Versionsdatei und die SHA-256-Summe. Er veröffentlicht bei einem neuen Tag beide Dateien und vergleicht die öffentlichen Downloads byteweise. Für weitere Releases beide Base64-Dateien zusammen aktualisieren. Nur höhere, lokal mit demselben Schlüssel signierte Builds freigeben. Keine Schlüssel oder Geräteberichte hochladen.

## Erste Schritte in 2.2
Unter Status die Live-Messung öffnen. Die Kurve zeigt bis zu 180 Werte auf einer Zeitachse ab dem ältesten sichtbaren Wert. Der Zeitabstand ist je nach Sensor unterschiedlich. Zum Ablesen über die Kurve streichen. Beim Verlassen pausiert die Erfassung. Für eine dauerhafte Kopie die Reihe ins Protokoll übernehmen und exportieren. Die Anzeige ist für Diagnosezwecke gedacht und nicht kalibriert.

Unter USB & Gerät lassen sich Sensorliste, USB-Hostgeräte, Netzwerkstatus und Selbsttest abrufen. Eine leere Geräteliste beweist keinen Kabelfehler. Die Netzwerkprüfung nutzt lokal den Android-Netzwerkstatus (ACCESS_NETWORK_STATE). Bei Fehlerberichten werden ausgewählte native Signale und Zeitstempel im passenden Format erkannt. Ohne passenden Bericht bleibt die Ursache offen.

Unter Fehler den geführten Starttest wählen. Zur Diagnose zurückkehren und eine Beobachtung auswählen. Die beiden Gerätemessungen sind Momentaufnahmen. Für eine Absturzursache kann ein separater Systembericht erforderlich sein.

Live → CSV für Excel speichert den aktuellen Ausschnitt mit UTF-8-BOM, Semikolon und Dezimalkomma. Zeitabstände beruhen auf der monotonen Geräteuhr. Pausen trennen Messabschnitte. Bei Vektorsensoren enthält der Export die ausgewählte Komponente oder den Betrag.

## Messlabor
Unter Sensoren Messgröße und gegebenenfalls Achse auswählen. Die Auswahl startet eine neue Reihe. Der Zeitzoom zeigt den jüngsten Teil, die Statistik umfasst den letzten zusammenhängenden Abschnitt im Speicher. Export als CSV oder JSON enthält bis zu 180 Messwerte. Für Sensoren gelten die Zeitstempel der Android-Ereignisse auf Millisekunden gerundet, für Systemwerte die Empfangszeit. Die relative Höhe nimmt den ersten Druck als Bezug und eine Standardatmosphäre an.

Der Standardfehler s/√n setzt unabhängige Werte voraus. Bei zeitlich korrelierten Daten kann er die Unsicherheit deutlich unterschätzen. Die FFT nutzt die letzten 32, 64 oder 128 Punkte mit Mittelwertabzug und Hann-Fenster. Bei mehr als 25 % Abweichung eines Intervalls vom Mittelwert entfällt sie. Die stärkste Frequenz ist ein Hinweis. Abtastung und Aliasing können sie verfälschen.

## Akustik
Nach Freigabe nochmals Mikrofon starten. Mono, 16 kHz, 2048 Werte pro Fenster. Kein Audioexport oder Upload. Beim Wechsel in einen anderen Bereich oder in den Hintergrund stoppt die Messung. Die Tonhöhe wird per Autokorrelation geschätzt. Eine Saite einzeln anschlagen. Für den Doppler-Versuch erst den Ruheton erfassen und dann die Quelle bewegen. Frequenzänderungen sind kein eindeutiger Geschwindigkeitsnachweis.

## Bibliotheken
Unter Fehler die sichtbaren Paketdateien lesen. Die lokale Referenz enthält Namen und ABI. Der nächste vollständige Scan zählt neu hinzugekommene und entfernte Einträge. Binäre Änderungen unter demselben Namen bleiben unerkannt. Das Löschen der Referenz entfernt keine Protokolleinträge.

## Höhenlabor in 2.3

Unter Status das Höhenlabor öffnen. Die relative Höhe zeigt die Änderung seit dem Nullpunkt. Bei bekannter Höhe kann man das Barometer vor Ort manuell kalibrieren. Dafür ist kein Standortzugriff nötig.

Für die Satellitenmessung im Freien GNSS starten, genauen Standort erlauben und bei Bedarf erneut starten. Die WGS84-Höhe bezieht sich auf ein Ellipsoid. Die Meereshöhe (MSL) wird separat angezeigt, wenn verfügbar. Für die Kalibrierung auf MSL das Gerät 60 Sekunden ruhig auf derselben Höhe halten. Bei unzureichenden Messdaten bleibt die bisherige Referenz erhalten. Beim Verlassen der Ansicht stoppt GNSS.

Der optionale Wetterabruf übermittelt nach Bestätigung die auf 0,01° gerundete Position und die IP-Adresse an [Open-Meteo](https://open-meteo.com/) (Wetterdaten unter [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)). Der modellierte Meeresspiegeldruck kann als Referenz übernommen werden. Wetterwechsel können die Höhenanzeige verschieben. Die Schätzung ersetzt keine amtliche NHN-Vermessung. Kurven vor Sitzungsende exportieren.

## Präzisionslabor in 2.4

Unter Status → Höhenlabor nach unten scrollen. Das Diagramm zeigt die letzten 180 Stichproben. Mit „Diagramm wechseln“ zwischen relativer Höhe, Druck, Meereshöhe mit GNSS und Druckdifferenz wechseln. „Alle Messspalten“ exportiert die Messreihe mit 20 Spalten. Leere Felder oder null bedeuten fehlende Daten. Das Protokoll enthält bei Kalibrierung den Referenzdruck, keine Koordinaten.

Für den Stillstandstest das Gerät ruhig ablegen und 30 Sekunden messen. Der Drucktrend wird linear geschätzt. Die Streuung nach Abzug dieses Trends ist keine absolute Höhengenauigkeit. Der Kalman-Filter nutzt lineare Beschleunigung zur Wahl der Prozessvarianz. Die Schwelle von 0,35 m/s² und die Filterparameter sind Modellannahmen. Gleichmäßige Fahrt und wetterbedingte Druckänderungen lassen sich damit nicht sicher unterscheiden. Neigung relativ zur Displaylage (0° flach nach oben) und Akkutemperatur sind Kontrollgrößen. Eine Temperaturkorrektur benötigt gerätespezifische Vergleichsdaten. Die fünf optionalen lokalen Referenzen vor Ort auf Aktualität prüfen.

Seit 2.3.2 werden eigene Android-Abstürze und unbehandelte Java-Ausnahmen lokal erfasst. Der GNSS-Anzeigefehler aus 2.3 ist behoben. Die App merkt sich die letzte Auswahl.

## 2.5 · Eigene Fehler
Unter Fehler → Absturzverlauf & Erklärungen stehen die lokalen Berichte nach Stunden und Quelle gruppiert. Jeder Balken bezieht sich auf den höchsten Stundenwert seiner Quelle. Java und Android können denselben Vorfall melden. Gleichlautende Berichte innerhalb einer Sekunde können zusammenfallen. Der Verlauf basiert auf den Überschriften im begrenzten Textprotokoll, ist unvollständig und kann auch eingefügten Text erfassen. Android ab 11 liefert beim Start bis zu 32 Prozessenden zur Auswahl. Bei eigenen unbehandelten Java-Fehlern werden nach Möglichkeit bis zu acht vorherige Hauptaktionen samt Uhrzeit lokal gesichert und beim nächsten Start übernommen. Keine rückwirkende Rekonstruktion oder Ursachengarantie. Protokoll vor Weitergabe überprüfen.

Ab 2.5 merkt sich die App bei erfolgreicher Prüfung den höchsten bestätigten Build ab der installierten Version und dessen SHA-256. Ältere Angebote oder geänderte Prüfsummen für denselben gespeicherten Build werden abgewiesen. Der Vergleich mit der installierten Einzel-APK erfolgt bei gleicher Buildnummer. Die Prüfung bleibt freiwillig.

## 3.0 · Sensorlabor
Unter Status → Sensorlabor die Messung starten. Zuerst 10 Sekunden ruhig liegen lassen, anschließend etwa 50 cm anheben, kurz halten und wieder ablegen. Danach stoppen und „Drucksprünge untersuchen“ öffnen. Eine typische halbe Meterstufe liegt unter der Suchschwelle. Die Suche ist für auffällige Spitzen gedacht. Kleine Unterschiede direkt mit A und B vergleichen.

Die Sensorabfrage fordert etwa 20 Hz an, die tatsächlichen Raten variieren. Die App akzeptiert je Kanal maximal 6000 gültige, zeitlich aufsteigende Ereignisse und stoppt nach 60 Sekunden oder beim Verlassen. Bei einer Bildschirmdrehung endet die Aufnahme. Daten vor dem Schließen sichern. Android-Sensorwerte können bereits vom Gerät verarbeitet sein. Im Export stehen die Ereignisse nach Messzeit sortiert, ohne Interpolation. elapsed_ns ist der Abstand zum gemeinsamen Start in Nanosekunden. start_unix_ms ist die Systemzeit beim Start. Bei Vektoren enthält value den Betrag und x, y, z die Achsen in Gerätekoordinaten. accuracy ist der Android-Status oder −1 für die Akkuabfrage. Der Magnetkurs wird aus Magnetfeld und Schwerkraft bzw. Beschleunigung berechnet. Der Akkukanal ist eine Zustandsabfrage etwa alle zwei Sekunden, keine Messung der Lufttemperatur.

Die Suchregel vergleicht Paare im Zeitfenster bis 0,25 s. Ab 0,12 hPa werden Treffer mit höchstens 0,6 s Abstand gruppiert. Die Liste zeigt das stärkste Paar pro Gruppe und Maxima der linearen Beschleunigung und Drehrate um den zweiten Punkt (±0,35 s). Fehlende Werte erscheinen als Strich. Treffer markieren beide Punkte in der Kurve. Keine Ursachenzuordnung. Die Sensoransicht entfernt keine Spitzen. Die gefilterte Höhenmessung bleibt unter Höhe verfügbar.

Akustik und Optik werden separat gestartet. Die FFT hat bei 16 kHz Abtastrate eine obere Darstellungsgrenze von 8 kHz. Optik benötigt optionalen Kamerazugriff. Das RGB-Profil bildet Bildspalten ab. Ein Spektrum setzt einen externen optischen Aufbau voraus. Die Zweipunkt-Kalibrierung ist eine lineare Näherung für denselben Bildausschnitt und wird beim Stoppen verworfen.
