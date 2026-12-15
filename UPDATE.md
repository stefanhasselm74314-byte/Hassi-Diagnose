# Hassi Diagnose für Android
Version 1.6.1 · Build 8 · Android ab API 26

[Downloads](https://github.com/stefanhasselm74314-byte/Hassi-Diagnose/releases/latest)

In Hassi Diagnose ab 1.6 unter Updates die Suche starten. Die freiwillige Tagesprüfung läuft beim Öffnen, ohne Hintergrunddienst. Beim Abruf erhält GitHub Verbindungsdaten. Die Installation erfolgt manuell. Bei einer Schutzwarnung abbrechen.

Der Workflow prüft die signierte Versionsdatei und die SHA-256-Summe. Er veröffentlicht bei einem neuen Tag beide Dateien und vergleicht die öffentlichen Downloads byteweise. Für weitere Releases beide Base64-Dateien zusammen aktualisieren. Nur höhere, lokal mit demselben Schlüssel signierte Builds freigeben. Keine Schlüssel oder Geräteberichte hochladen.
