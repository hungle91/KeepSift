# Datenschutzerklärung von KeepSift

[English](en.md) · [Tiếng Việt](vi.md) · [简体中文](zh.md) · [繁體中文](zh_Hant_TW.md) · [日本語](ja.md) · [한국어](ko.md) · [Español](es.md) · [Français](fr.md) · **Deutsch** · [Português](pt.md) · [Русский](ru.md) · [العربية](ar.md) · [हिन्दी](hi.md) · [Bahasa Indonesia](id.md) · [ไทย](th.md) · [Bahasa Melayu](ms.md) · [Italiano](it.md) · [Türkçe](tr.md) · [Polski](pl.md) · [Nederlands](nl.md)

Zuletzt aktualisiert: 9. Dezember 2026

KeepSift ist eine Android-App, die zeigt, was den Speicher deines Handys füllt, Duplikate und ähnliche Fotos findet und dir hilft, Speicherplatz freizugeben. Diese Erklärung beschreibt, welche Daten die App verarbeitet, was dein Handy verlässt und welche Wahlmöglichkeiten du hast. Dies ist eine Übersetzung der [englischen Fassung](en.md). Bei Abweichungen gilt die englische Fassung.

## Kurzfassung

- Deine Fotos, Videos, Audiodateien und ihre Hashes werden auf deinem Handy analysiert und nie hochgeladen.
- Es gibt kein Konto und keine Anmeldung. Wir betreiben keine eigenen Server.
- Daten verlassen dein Handy nur über Google-Dienste: Werbung in der kostenlosen Version, Käufe über Google Play und, nur wenn du „Anonyme Daten senden“ einschaltest, Nutzungsstatistiken und Absturzberichte.
- Du kannst „Anonyme Daten senden“ jederzeit in den Einstellungen ausschalten und deine Entscheidungen zur Werbung unter Einstellungen › „Datenschutzoptionen für Werbung“ ändern, sofern dieser Punkt angezeigt wird.

## 1. Wer wir sind

KeepSift wird von Xocami Studio veröffentlicht, dem Geschäftsnamen von Lê Viết Hùng, einem Einzelentwickler mit Sitz in Vietnam. Lê Viết Hùng ist der Verantwortliche für die in dieser Erklärung beschriebenen personenbezogenen Daten („wir“, „uns“).

Kontakt: [support@xocami.com](mailto:support@xocami.com)

## 2. Daten, die auf deinem Handy bleiben

### 2.1 Berechtigungen

- **Fotos und Videos.** Nötig, um den Speicherplatz zu messen, den sie belegen, Videos nach Größe aufzulisten und Duplikate und ähnliche Fotos zu finden. Ab Android 14 kannst du nur ausgewählte Fotos erlauben; die App arbeitet dann nur mit diesen. Unter Android 11 und 12 fragt die App stattdessen nach Speicherzugriff, den sie nur für Mediendateien nutzt.
- **Audio.** Wird nur angefragt, wenn du die Kategorie Audio öffnest.
- **Benachrichtigungen.** Wird nur angefragt, wenn du auf dem Scan-Bildschirm auf die Schaltfläche tippst, um den Scan-Fortschritt anzuzeigen.
- **Fotostandort.** Wird nur angefragt, wenn du den Bildschirm zur Fotokomprimierung öffnest. Die App nutzt ihn nur, um den Ort, an dem ein Foto aufgenommen wurde, vom Originalfoto in die komprimierte Kopie zu übernehmen. Der Standort bleibt auf deinem Handy und wird nirgendwohin gesendet. Er ist optional: Lehnst du ab, haben die komprimierten Kopien keinen Standort und die Komprimierung funktioniert trotzdem.

Die App liest Dateien nur über die Medienbibliothek von Android (MediaStore). Sie fragt nicht nach Zugriff auf alle Dateien, den Standort deines Geräts, deine Kontakte oder deine Konten.

### 2.2 Was die App auf deinem Handy speichert

- Ein Index deiner Medien: die ID in der Medienbibliothek, Typ, Größe, Breite und Höhe, Datumsangaben, Album- und Ordnername sowie ob ein Element ein Favorit oder ein Screenshot ist.
- Hashes von Fotos (SHA-1-Prüfsummen und perzeptuelle Hashes) mit Werten für Schärfe und Helligkeit, um Duplikate und ähnliche Fotos zu finden.
- Gruppen von Duplikaten, das zum Behalten vorgeschlagene Foto und der Grund für den Vorschlag.
- Bereinigungsverlauf: Datum, Aktion, Anzahl der Elemente und Größe.
- Komprimierungseinträge: aus welchem Originalfoto jede komprimierte Kopie stammt, damit die App ein Originalfoto und seine Kopie nicht als Duplikate vorschlägt und anbieten kann, die Originale in den Papierkorb zu verschieben. Die komprimierten Kopien sind normale Fotos, die in `Pictures/KeepSift/` gespeichert werden; das Deinstallieren der App löscht sie nicht.
- Einstellungen: ob du den Willkommensbildschirm gesehen hast, der Schalter „Anonyme Daten senden“, ob KeepSift Pro freigeschaltet ist, deine Sprachwahl und die Einwilligungsentscheidungen, die das Einwilligungsformular von Google speichert.

Nichts davon wird an uns oder an andere gesendet. Index, Hashes, Gruppen und Bereinigungsverlauf sind von der Android-Sicherung ausgeschlossen. Wenn die Sicherung auf deinem Gerät eingeschaltet ist, kann Android die Einstellungen gemäß den Bedingungen von Google in deinem Google-Konto sichern.

### 2.3 Dateien löschen

„In den Papierkorb“ verschiebt Dateien in den Systempapierkorb von Android, der sie bis zu 30 Tage aufbewahrt; dort belegen sie weiterhin Speicherplatz. „Endgültig löschen“ löscht Dateien dauerhaft. Beide Aktionen brauchen deine Bestätigung in einem Android-Dialog.

Wenn du die App deinstallierst oder ihren Speicher in den Android-Einstellungen löschst, werden alle Daten gelöscht, die die App auf deinem Handy speichert. Deine Fotos, Videos und Audiodateien werden dadurch nicht gelöscht.

## 3. Daten, die dein Handy verlassen

### 3.1 Werbung in der kostenlosen Version (Google AdMob)

Die kostenlose Version zeigt auf einigen Bildschirmen Bannerwerbung, etwa bei den Scan-Ergebnissen, und höchstens eine Vollbildanzeige pro Sitzung, nachdem du eine Bereinigung abgeschlossen hast. Während ein Scan oder eine Bereinigung läuft, erscheint nie Werbung. Mit KeepSift Pro lädt die App keine Werbung.

Um Werbung anzuzeigen, erhebt Google AdMob Daten von deinem Gerät: IP-Adresse (aus der sich ein ungefährer Standort ableiten lässt), Werbe-ID und App-Set-ID, Interaktionen mit Anzeigen sowie Diagnose- und Absturzdaten der Werbesoftware. Google nutzt diese Daten, um Anzeigen auszuliefern und zu messen, Betrug zu verhindern und, sofern du es erlaubst, Anzeigen zu personalisieren. Google handelt für diese Daten als eigenständiger Verantwortlicher. Siehe [wie Google Daten von Apps nutzt, die Google-Dienste verwenden](https://policies.google.com/technologies/partner-sites).

Deine Wahlmöglichkeiten:

- **Europäischer Wirtschaftsraum, Vereinigtes Königreich und Schweiz.** Das Einwilligungsformular von Google fragt nach deiner Entscheidung, bevor Anzeigen deine Daten nutzen. Wenn du nicht einwilligst, kann Google eingeschränkte oder nicht personalisierte Anzeigen zeigen. Du kannst deine Entscheidung unter Einstellungen › „Datenschutzoptionen für Werbung“ ändern.
- **US-Bundesstaaten mit Datenschutzgesetzen.** Mit dem Formular von Google kannst du dem „Verkauf“ (sale) oder der „Weitergabe“ (sharing) deiner Daten für personalisierte Werbung widersprechen. Öffne es unter Einstellungen › „Datenschutzoptionen für Werbung“.
- **Überall.** In den Android-Einstellungen deines Handys kannst du deine Werbe-ID löschen oder zurücksetzen. Damit endet die Personalisierung von Anzeigen auf Basis dieser ID.

Die App startet den Werbedienst erst, nachdem sie deinen Einwilligungsstatus geprüft hat.

### 3.2 Käufe (Google Play)

KeepSift Pro wird über Google Play verkauft. Google verarbeitet die Zahlung und deine Google-Kontodaten gemäß der [Datenschutzerklärung von Google](https://policies.google.com/privacy); wir erhalten nie deine Zahlungskartendaten. Die App fragt Google Play auf deinem Handy, ob du Pro besitzt, und speichert die Antwort auf dem Handy. Google übermittelt uns begrenzte Bestellinformationen wie Bestellnummer, Datum, Preis und Land, die wir nur nutzen, um Erstattungen zu bearbeiten und unsere Buchhaltung zu führen.

### 3.3 Nutzungsstatistiken und Absturzberichte (Google Firebase), nur wenn du sie einschaltest

Der Schalter „Anonyme Daten senden“ ist standardmäßig aus. Du kannst ihn auf dem Willkommensbildschirm und in den Einstellungen ein- oder ausschalten. Solange er aus ist, sendet die App keine Nutzungsstatistiken und keine Absturzberichte.

Solange er an ist, sendet die App:

- **Nutzungsereignisse (Google Analytics for Firebase):** Scan gestartet und beendet (mit Anzahl der Elemente und Dauer in Bereichen), Anzahl gefundener Duplikatgruppen (in Bereichen), Größe einer Auswahl (in Bereichen), Bereinigung bestätigt (Aktion und Anzahl der Elemente in Bereichen), Wiederherstellen aus dem Papierkorb, Fotos komprimiert (Komprimierungsstufe, Anzahl der Kopien und Anteil des eingesparten Speicherplatzes, in Bereichen), Bildschirm von KeepSift Pro geöffnet (von wo aus), Kauf abgeschlossen, Anzeige gezeigt (Typ) und die App-Sprache. Analytics erfasst außerdem automatische Ereignisse wie erstes Öffnen, Sitzungsbeginn, App-Update, In-App-Kauf und Interaktionszeit, mit Gerätemodell, Android-Version, App-Version und Land oder Region.
- **Absturzberichte (Firebase Crashlytics):** was im Code schiefgelaufen ist, Gerätemodell, Android-Version, App-Version, freier Arbeitsspeicher und Speicherplatz sowie der Zeitpunkt des Absturzes.

Beide Dienste verwenden zufällige IDs, die für jede Installation der App erstellt werden. Die Daten sind nicht mit deinem Namen oder deiner E-Mail-Adresse verknüpft, aber wegen dieser IDs sind sie pseudonym und nicht vollständig anonym. Die App sendet über diese Dienste nie Dateinamen, Ordnerpfade, Fotos, Hashes, Standortdaten oder deine Werbe-ID.

Google verarbeitet diese Daten als unser Dienstleister. Wir haben die Einstellungen von Google Analytics ausgeschaltet, mit denen Google die Daten für eigene Zwecke nutzen könnte, und Google signals ausgeschaltet. Wenn du den Schalter ausschaltest, endet das Senden ab diesem Moment.

### 3.4 E-Mails, die du uns sendest

Wenn du uns eine E-Mail schreibst, zum Beispiel über „Übersetzungsfehler melden“ (das die App-Sprache und -Version ausfüllt), erhalten wir deine E-Mail-Adresse und das, was du schreibst. Wir nutzen sie nur, um dir zu antworten und Probleme zu beheben.

## 4. Rechtsgrundlagen (Europäischer Wirtschaftsraum, Vereinigtes Königreich und Schweiz)

- **Einwilligung:** Nutzungsstatistiken und Absturzberichte; personalisierte Werbung sowie das Speichern oder Auslesen von Werbedaten auf deinem Gerät über das Einwilligungsformular von Google. Du kannst deine Einwilligung jederzeit widerrufen, wie oben beschrieben.
- **Berechtigte Interessen:** das Anzeigen eingeschränkter oder nicht personalisierter Werbung zur Finanzierung der kostenlosen Version, das Verhindern von Werbebetrug und das Beantworten deiner E-Mails.
- **Vertrag:** der Verkauf von KeepSift Pro und das Wiederherstellen deines Kaufs.
- **Rechtliche Verpflichtung:** das Führen von Buchhaltungsunterlagen über Käufe.

## 5. Wer Daten erhält

Wir verkaufen deine Daten nicht gegen Geld. Daten verlassen dein Handy nur an Google, für die Zwecke in Abschnitt 3: an Google AdMob und Google Play als eigenständige Verantwortliche und an Google Firebase als unseren Dienstleister. Wir können Daten offenlegen, wenn das Gesetz es verlangt.

## 6. Internationale Übermittlungen

Google verarbeitet Daten auf Servern in den Vereinigten Staaten und anderen Ländern. Soweit gesetzlich erforderlich, stützen sich diese Übermittlungen auf Garantien wie Standardvertragsklauseln. E-Mails, die du uns sendest, werden in Vietnam verarbeitet.

## 7. Wie lange Daten gespeichert werden

| Daten | Speicherdauer |
|---|---|
| Daten auf deinem Handy (Abschnitt 2) | Bis du sie löschst, den Speicher der App löschst oder die App deinstallierst |
| Nutzungsereignisse (Analytics) | 2 Monate; zusammenfassende Berichte ohne IDs können länger gespeichert werden |
| Absturzberichte (Crashlytics) | 90 Tage |
| Werbedaten (AdMob) | Gemäß den Richtlinien von Google |
| Bestellinformationen | So lange, wie Buchhaltungs- und Steuerrecht es verlangen |
| E-Mails | So lange, wie es zur Bearbeitung deiner Anfrage nötig ist |

## 8. Deine Rechte

Je nach Wohnort hast du möglicherweise das Recht auf Auskunft, Berichtigung oder Löschung deiner personenbezogenen Daten, auf Einschränkung der Verarbeitung oder Widerspruch gegen sie, auf Datenübertragbarkeit sowie das Recht, deine Einwilligung zu widerrufen. Um diese Rechte auszuüben, schreib uns eine E-Mail.

Da die App kein Konto hat, haben wir fast nichts, was dich identifiziert, und wir können die Daten, die sich auf dich beziehen, in den Diensten von Google möglicherweise nicht finden. Die Einstellungen, die sofort wirken, befinden sich auf deinem Handy: der Schalter „Anonyme Daten senden“, „Datenschutzoptionen für Werbung“, die Einstellungen deiner Android-Werbe-ID und das Deinstallieren der App.

Wir antworten innerhalb der Frist, die das anwendbare Recht vorsieht.

### Europäischer Wirtschaftsraum, Vereinigtes Königreich und Schweiz

Du hast außerdem das Recht, bei deiner Datenschutzaufsichtsbehörde Beschwerde einzulegen.

### US-Bundesstaaten mit Datenschutzgesetzen

Einwohner Kaliforniens und anderer Bundesstaaten mit Datenschutzgesetzen haben möglicherweise das Recht zu erfahren, welche personenbezogenen Informationen erhoben werden, sie löschen und berichtigen zu lassen sowie ihrem „Verkauf“, ihrer „Weitergabe“ oder ihrer Nutzung für gezielte Werbung (targeted advertising) zu widersprechen. Wir verkaufen keine personenbezogenen Informationen gegen Geld, aber personalisierte Werbung in der kostenlosen Version kann nach diesen Gesetzen als „Verkauf“, „Weitergabe“ oder gezielte Werbung gelten. Um zu widersprechen, nutze Einstellungen › „Datenschutzoptionen für Werbung“, sofern dieser Punkt angezeigt wird, oder lösche deine Werbe-ID in den Android-Einstellungen. Wir behandeln dich nicht anders, weil du diese Rechte ausübst. Du kannst einen bevollmächtigten Vertreter einsetzen.

In den letzten 12 Monaten wurden über die App folgende Kategorien personenbezogener Informationen erhoben: Kennungen (Werbe-ID, App-Set-ID, Installations-IDs, IP-Adresse); Internet- oder andere Netzwerkaktivität (Interaktionen mit der App und mit Anzeigen); ungefährer Standort (aus der IP-Adresse); und kommerzielle Informationen (Kauf von KeepSift Pro). Sie stammen von deinem Gerät und von Google Play, für die Zwecke in Abschnitt 3. Wir verkaufen oder geben wissentlich keine personenbezogenen Informationen von Personen unter 16 Jahren weiter.

### Vietnam

Nach dem Gesetz über den Schutz personenbezogener Daten Nr. 91/2025/QH15 und dem Dekret Nr. 356/2025/ND-CP hast du das Recht, informiert zu werden, deine Einwilligung zu erteilen und zu widerrufen, auf deine Daten zuzugreifen, sie zu berichtigen und zu löschen, die Verarbeitung einzuschränken und ihr zu widersprechen sowie Beschwerde einzulegen und Rechtsbehelfe in Anspruch zu nehmen.

### Andere Länder

Du hast möglicherweise Rechte nach deinem örtlichen Recht. Schreib uns eine E-Mail, und wir helfen dir.

## 9. Kinder

KeepSift richtet sich nicht an Kinder. Wir erheben wissentlich keine personenbezogenen Daten von Kindern unter 13 Jahren (unter 16 Jahren im Europäischen Wirtschaftsraum). Wenn du glaubst, dass uns ein Kind Daten gesendet hat, schreib uns eine E-Mail, und wir löschen sie.

## 10. Sicherheit

Die Fotoanalyse läuft auf deinem Handy, in der App-Sandbox von Android. Daten, die an Google gesendet werden, werden über verschlüsselte Verbindungen übertragen. Wir betreiben keine eigenen Server, die kompromittiert werden könnten. Kein System ist vollkommen sicher, aber wir beschränken die Daten, die dein Handy verlassen, auf das hier beschriebene Minimum.

## 11. Änderungen dieser Erklärung

Wenn wir diese Erklärung ändern, veröffentlichen wir die neue Fassung unter derselben Adresse mit neuem Datum. Wenn eine Änderung deine erneute Einwilligung erfordert, etwa weil die App eine neue Art von Daten erheben würde, fragt die App dich, bevor sie diese erhebt.

## 12. Kontakt

Fragen oder Anfragen: [support@xocami.com](mailto:support@xocami.com)

Siehe auch die [Nutzungsbedingungen](../terms-of-use/de.md).
