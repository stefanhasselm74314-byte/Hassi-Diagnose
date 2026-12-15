# Hassi Diagnose für Android
Version 2.0 · Build 10 · Android ab API 26

[Downloads](https://github.com/stefanhasselm74314-byte/Hassi-Diagnose/releases/latest)

In Hassi Diagnose ab 1.6 unter Updates die Suche starten. Die freiwillige Tagesprüfung läuft beim Öffnen, ohne Hintergrunddienst. Beim Abruf erhält GitHub Verbindungsdaten. Die Installation erfolgt manuell. Bei einer Schutzwarnung abbrechen.

Der Workflow prüft die signierte Versionsdatei und die SHA-256-Summe. Er veröffentlicht bei einem neuen Tag beide Dateien und vergleicht die öffentlichen Downloads byteweise. Für weitere Releases beide Base64-Dateien zusammen aktualisieren. Nur höhere, lokal mit demselben Schlüssel signierte Builds freigeben. Keine Schlüssel oder Geräteberichte hochladen.

## Erste Schritte in 2.0
Unter Status die Live-Messung öffnen. Die Kurve zeigt bis zu 180 Werte in Messreihenfolge. Der Zeitabstand ist je nach Sensor unterschiedlich. Zum Ablesen über die Kurve streichen. Beim Verlassen pausiert die Erfassung. Für eine dauerhafte Kopie die Reihe ins Protokoll übernehmen und exportieren. Die Anzeige ist für Diagnosezwecke gedacht und nicht kalibriert.

Unter USB & Gerät lassen sich Sensorliste, USB-Hostgeräte, Netzwerkstatus und Selbsttest abrufen. Eine leere Geräteliste beweist keinen Kabelfehler. Die Netzwerkprüfung nutzt lokal den Android-Netzwerkstatus (ACCESS_NETWORK_STATE). Bei Fehlerberichten werden ausgewählte native Signale und Zeitstempel im passenden Format erkannt. Ohne passenden Bericht bleibt die Ursache offen.
