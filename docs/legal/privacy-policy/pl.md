# Polityka prywatności KeepSift

[English](en.md) · [Tiếng Việt](vi.md) · [简体中文](zh.md) · [繁體中文](zh_Hant_TW.md) · [日本語](ja.md) · [한국어](ko.md) · [Español](es.md) · [Français](fr.md) · [Deutsch](de.md) · [Português](pt.md) · [Русский](ru.md) · [العربية](ar.md) · [हिन्दी](hi.md) · [Bahasa Indonesia](id.md) · [ไทย](th.md) · [Bahasa Melayu](ms.md) · [Italiano](it.md) · [Türkçe](tr.md) · **Polski** · [Nederlands](nl.md)

Ostatnia aktualizacja: 9 grudnia 2026 r.

KeepSift to aplikacja na Androida, która pokazuje, co zajmuje pamięć telefonu, znajduje duplikaty i podobne zdjęcia oraz pomaga zwolnić miejsce. Ta polityka wyjaśnia, jakie dane przetwarza aplikacja, co opuszcza Twój telefon i jakie masz wybory. To jest tłumaczenie [wersji angielskiej](en.md). W razie rozbieżności rozstrzyga wersja angielska.

## W skrócie

- Twoje zdjęcia, filmy, pliki dźwiękowe i ich skróty są analizowane na telefonie i nigdy nie są wysyłane.
- Nie ma konta ani logowania. Nie prowadzimy własnych serwerów.
- Dane opuszczają Twój telefon tylko przez usługi Google: reklamy w wersji bezpłatnej, zakupy w Google Play oraz — tylko jeśli włączysz „Wysyłaj dane anonimowe” — statystyki użytkowania i raporty o awariach.
- „Wysyłaj dane anonimowe” możesz w każdej chwili wyłączyć w sekcji Ustawienia, a wybory dotyczące reklam zmienić w sekcji Ustawienia › „Ustawienia prywatności reklam”, jeśli ta opcja jest widoczna.

## 1. Kim jesteśmy

Wydawcą KeepSift jest Xocami Studio, nazwa handlowa, pod którą działa Lê Viết Hùng, indywidualny programista z siedzibą w Wietnamie. Lê Viết Hùng jest administratorem danych osobowych opisanych w tej polityce („my”, „nas”).

Kontakt: [support@xocami.com](mailto:support@xocami.com)

## 2. Dane, które zostają na Twoim telefonie

### 2.1 Uprawnienia

- **Zdjęcia i filmy.** Potrzebne, aby zmierzyć zajmowane przez nie miejsce, wyświetlić filmy według rozmiaru oraz znaleźć duplikaty i podobne zdjęcia. Na Androidzie 14 i nowszym możesz zezwolić na dostęp tylko do wybranych zdjęć; aplikacja działa wtedy tylko z nimi. Na Androidzie 11 i 12 aplikacja prosi zamiast tego o dostęp do pamięci, z którego korzysta tylko w przypadku plików multimedialnych.
- **Dźwięk.** Prośba pojawia się tylko wtedy, gdy otworzysz kategorię „Dźwięk”.
- **Powiadomienia.** Prośba pojawia się tylko wtedy, gdy dotkniesz przycisku na ekranie skanowania, aby pokazywać postęp skanowania.
- **Lokalizacja zdjęć.** Prośba pojawia się tylko wtedy, gdy otworzysz ekran kompresji zdjęć. Aplikacja używa jej wyłącznie do skopiowania miejsca wykonania zdjęcia z oryginału do skompresowanej kopii. Lokalizacja zostaje na Twoim telefonie i nigdzie nie jest wysyłana. Jest opcjonalna: jeśli odmówisz, skompresowane kopie nie będą miały lokalizacji, a kompresja nadal działa.

Aplikacja odczytuje pliki tylko przez bibliotekę multimediów Androida (MediaStore). Nie prosi o dostęp do wszystkich plików, lokalizacji Twojego urządzenia, Twoich kontaktów ani kont.

### 2.2 Co aplikacja przechowuje na Twoim telefonie

- Indeks Twoich multimediów: identyfikator w bibliotece multimediów, typ, rozmiar, szerokość i wysokość, daty, nazwę albumu i folderu oraz informację, czy element jest ulubiony lub jest zrzutem ekranu.
- Skróty zdjęć (sumy kontrolne SHA-1 i skróty percepcyjne) wraz z wartościami ostrości i jasności, używane do znajdowania duplikatów i podobnych zdjęć.
- Grupy duplikatów, zdjęcie proponowane do zachowania i powód tej propozycji.
- Historię czyszczenia: datę, działanie, liczbę elementów i rozmiar.
- Zapisy kompresji: z którego oryginalnego zdjęcia pochodzi każda skompresowana kopia, aby aplikacja nie proponowała oryginału i jego kopii jako duplikatów oraz mogła zaproponować przeniesienie oryginałów do kosza. Skompresowane kopie to zwykłe zdjęcia zapisane w `Pictures/KeepSift/`; odinstalowanie aplikacji ich nie usuwa.
- Ustawienia: czy ekran powitalny został już wyświetlony, stan przełącznika „Wysyłaj dane anonimowe”, czy KeepSift Pro jest odblokowany, wybrany język oraz wybory zgody zapisane przez formularz zgody Google.

Nic z tego nie jest wysyłane do nas ani do nikogo innego. Indeks, skróty, grupy i historia czyszczenia są wyłączone z kopii zapasowej Androida. Jeśli na Twoim urządzeniu włączona jest kopia zapasowa, Android może zapisać ustawienia na Twoim koncie Google zgodnie z warunkami Google.

### 2.3 Usuwanie plików

„Przenieś do kosza” przenosi pliki do systemowego kosza Androida, który przechowuje je do 30 dni; nadal zajmują tam miejsce. „Usuń trwale” usuwa pliki na stałe. Oba działania wymagają Twojego potwierdzenia w oknie dialogowym Androida.

Odinstalowanie aplikacji lub wyczyszczenie jej pamięci w ustawieniach Androida usuwa wszystkie dane, które aplikacja przechowuje na Twoim telefonie. Nie usuwa to Twoich zdjęć, filmów ani plików dźwiękowych.

## 3. Dane, które opuszczają Twój telefon

### 3.1 Reklamy w wersji bezpłatnej (Google AdMob)

Wersja bezpłatna wyświetla banery reklamowe na niektórych ekranach, np. z wynikami skanowania, oraz najwyżej jedną reklamę pełnoekranową na sesję po zakończeniu czyszczenia. Reklamy nigdy nie pojawiają się w trakcie skanowania ani czyszczenia. Z KeepSift Pro aplikacja nie wczytuje reklam.

Aby wyświetlać reklamy, Google AdMob zbiera dane z Twojego urządzenia: adres IP (na jego podstawie można ustalić przybliżoną lokalizację), identyfikator wyświetlania reklam i identyfikator zestawu aplikacji, interakcje z reklamami oraz dane diagnostyczne i dane o awariach oprogramowania reklamowego. Google używa tych danych do wyświetlania i mierzenia reklam, zapobiegania oszustwom oraz — jeśli na to pozwolisz — personalizowania reklam. Google działa jako niezależny administrator tych danych. Zobacz, [jak Google wykorzystuje informacje z aplikacji korzystających z jego usług](https://policies.google.com/technologies/partner-sites).

Twoje wybory:

- **Europejski Obszar Gospodarczy, Wielka Brytania i Szwajcaria.** Formularz zgody Google prosi o Twój wybór, zanim reklamy użyją Twoich danych. Jeśli nie wyrazisz zgody, Google może wyświetlać reklamy ograniczone lub niespersonalizowane. Wybór możesz zmienić w sekcji Ustawienia › „Ustawienia prywatności reklam”.
- **Stany USA z przepisami o ochronie prywatności.** Formularz Google pozwala zrezygnować ze „sprzedaży” (sale) lub „udostępniania” (sharing) Twoich danych na potrzeby reklam spersonalizowanych. Otwórz go w sekcji Ustawienia › „Ustawienia prywatności reklam”.
- **Wszędzie.** W ustawieniach Androida na telefonie możesz usunąć lub zresetować identyfikator wyświetlania reklam, co wyłącza personalizację reklam na jego podstawie.

Aplikacja uruchamia usługę reklamową dopiero po sprawdzeniu stanu Twojej zgody.

### 3.2 Zakupy (Google Play)

KeepSift Pro jest sprzedawany przez Google Play. Google przetwarza płatność i dane Twojego konta Google zgodnie z [Polityką prywatności Google](https://policies.google.com/privacy); nigdy nie otrzymujemy danych Twojej karty płatniczej. Aplikacja pyta Google Play na Twoim telefonie, czy masz Pro, i zapisuje odpowiedź na telefonie. Google przekazuje nam ograniczone informacje o zamówieniu, takie jak numer zamówienia, data, cena i kraj. Używamy ich wyłącznie do obsługi zwrotów i prowadzenia ewidencji księgowej.

### 3.3 Statystyki użytkowania i raporty o awariach (Google Firebase), tylko jeśli je włączysz

Przełącznik „Wysyłaj dane anonimowe” jest domyślnie wyłączony. Możesz go włączyć lub wyłączyć na ekranie powitalnym i w sekcji Ustawienia. Gdy jest wyłączony, aplikacja nie wysyła żadnych statystyk użytkowania ani raportów o awariach.

Gdy jest włączony, aplikacja wysyła:

- **Zdarzenia użytkowania (Google Analytics for Firebase):** rozpoczęcie i zakończenie skanowania (z liczbą elementów i czasem trwania w przedziałach), liczba znalezionych grup duplikatów (w przedziałach), rozmiar zaznaczenia (w przedziałach), potwierdzenie czyszczenia (działanie i liczba elementów w przedziałach), przywrócenie z kosza, kompresowanie zdjęć (poziom kompresji, liczba kopii i odsetek zaoszczędzonego miejsca w przedziałach), otwarcie ekranu KeepSift Pro (skąd), ukończenie zakupu, wyświetlenie reklamy (typ) oraz język aplikacji. Analytics rejestruje też zdarzenia automatyczne, takie jak pierwsze otwarcie, rozpoczęcie sesji, aktualizacja aplikacji, zakup w aplikacji i czas zaangażowania, wraz z modelem urządzenia, wersją Androida, wersją aplikacji oraz krajem lub regionem.
- **Raporty o awariach (Firebase Crashlytics):** co poszło nie tak w kodzie, model urządzenia, wersja Androida, wersja aplikacji, ilość wolnej pamięci i miejsca na dane oraz czas awarii.

Obie usługi używają losowych identyfikatorów tworzonych dla każdej instalacji aplikacji. Dane nie są powiązane z Twoim imieniem i nazwiskiem ani adresem e-mail, ale z powodu tych identyfikatorów są spseudonimizowane, a nie w pełni anonimowe. Aplikacja nigdy nie wysyła przez te usługi nazw plików, ścieżek folderów, zdjęć, skrótów, lokalizacji ani Twojego identyfikatora wyświetlania reklam.

Google przetwarza te dane jako nasz dostawca usług. Wyłączyliśmy ustawienia Google Analytics, które pozwalałyby Google wykorzystywać dane do własnych celów, oraz wyłączyliśmy Google signals. Wyłączenie przełącznika zatrzymuje wysyłanie od tej chwili.

### 3.4 E-maile, które do nas wysyłasz

Jeśli napiszesz do nas, np. przez „Zgłoś błąd tłumaczenia” (który sam uzupełnia język i wersję aplikacji), otrzymamy Twój adres e-mail i treść wiadomości. Używamy ich wyłącznie po to, aby Ci odpowiedzieć i naprawić problemy.

## 4. Podstawy prawne (Europejski Obszar Gospodarczy, Wielka Brytania i Szwajcaria)

- **Zgoda:** statystyki użytkowania i raporty o awariach; reklamy spersonalizowane oraz przechowywanie i odczytywanie danych reklamowych na Twoim urządzeniu, przez formularz zgody Google. Zgodę możesz wycofać w każdej chwili, jak opisano wyżej.
- **Prawnie uzasadnione interesy:** wyświetlanie reklam ograniczonych lub niespersonalizowanych w celu finansowania wersji bezpłatnej, zapobieganie oszustwom reklamowym i odpowiadanie na Twoje e-maile.
- **Umowa:** sprzedaż KeepSift Pro i przywracanie Twojego zakupu.
- **Obowiązek prawny:** prowadzenie ewidencji księgowej zakupów.

## 5. Kto otrzymuje dane

Nie sprzedajemy Twoich danych za pieniądze. Dane opuszczają Twój telefon wyłącznie do Google, w celach opisanych w sekcji 3: do Google AdMob i Google Play jako niezależnych administratorów oraz do Google Firebase jako naszego dostawcy usług. Możemy ujawnić dane, jeśli wymaga tego prawo.

## 6. Przekazywanie danych za granicę

Google przetwarza dane na serwerach w Stanach Zjednoczonych i innych krajach. Tam, gdzie wymaga tego prawo, przekazywanie to opiera się na zabezpieczeniach takich jak standardowe klauzule umowne. E-maile, które do nas wysyłasz, są przetwarzane w Wietnamie.

## 7. Jak długo przechowujemy dane

| Dane | Okres przechowywania |
|---|---|
| Dane na Twoim telefonie (sekcja 2) | Do czasu, aż je usuniesz, wyczyścisz pamięć aplikacji lub odinstalujesz aplikację |
| Zdarzenia użytkowania (Analytics) | 2 miesiące; raporty zbiorcze bez identyfikatorów mogą być przechowywane dłużej |
| Raporty o awariach (Crashlytics) | 90 dni |
| Dane reklamowe (AdMob) | Zgodnie z zasadami Google |
| Informacje o zamówieniach | Tak długo, jak wymagają tego przepisy o rachunkowości i przepisy podatkowe |
| E-maile | Tak długo, jak to potrzebne do obsługi Twojej prośby |

## 8. Twoje prawa

W zależności od miejsca zamieszkania możesz mieć prawo dostępu do swoich danych osobowych, ich sprostowania lub usunięcia, ograniczenia ich przetwarzania lub wniesienia sprzeciwu wobec przetwarzania, przenoszenia danych oraz wycofania zgody. Aby z nich skorzystać, napisz do nas.

Ponieważ aplikacja nie ma kont, nie mamy prawie żadnych danych, które Cię identyfikują, i możemy nie być w stanie znaleźć danych dotyczących Ciebie w usługach Google. Narzędzia działające od razu są na Twoim telefonie: przełącznik „Wysyłaj dane anonimowe”, „Ustawienia prywatności reklam”, ustawienia identyfikatora wyświetlania reklam w Androidzie oraz odinstalowanie aplikacji.

Odpowiadamy w terminie określonym przez obowiązujące prawo.

### Europejski Obszar Gospodarczy, Wielka Brytania i Szwajcaria

Masz też prawo wnieść skargę do właściwego organu nadzorczego ds. ochrony danych.

### Stany USA z przepisami o ochronie prywatności

Mieszkańcy Kalifornii i innych stanów z przepisami o ochronie prywatności mogą mieć prawo do informacji, jakie dane osobowe są zbierane, do ich usunięcia i sprostowania oraz do rezygnacji z ich „sprzedaży”, „udostępniania” lub wykorzystywania do reklamy ukierunkowanej (targeted advertising). Nie sprzedajemy danych osobowych za pieniądze, ale reklamy spersonalizowane w wersji bezpłatnej mogą być uznane za „sprzedaż”, „udostępnianie” lub reklamę ukierunkowaną w rozumieniu tych przepisów. Aby zrezygnować, użyj opcji Ustawienia › „Ustawienia prywatności reklam”, jeśli jest widoczna, lub usuń identyfikator wyświetlania reklam w ustawieniach Androida. Nie będziemy traktować Cię inaczej za korzystanie z tych praw. Możesz działać przez upoważnionego pełnomocnika.

W ciągu ostatnich 12 miesięcy przez aplikację zbierano następujące kategorie danych osobowych: identyfikatory (identyfikator wyświetlania reklam, identyfikator zestawu aplikacji, identyfikatory instalacji, adres IP); aktywność w internecie lub innej sieci (interakcje z aplikacją i z reklamami); przybliżona lokalizacja (na podstawie adresu IP); informacje handlowe (zakup KeepSift Pro). Pochodzą one z Twojego urządzenia i z Google Play i służą celom opisanym w sekcji 3. Świadomie nie sprzedajemy ani nie udostępniamy danych osobowych osób poniżej 16 lat.

### Wietnam

Zgodnie z ustawą o ochronie danych osobowych nr 91/2025/QH15 i dekretem nr 356/2025/ND-CP masz prawo do informacji, do wyrażenia i wycofania zgody, do dostępu do swoich danych, ich sprostowania i usunięcia, do ograniczenia przetwarzania i wniesienia sprzeciwu oraz do złożenia skargi i dochodzenia środków ochrony prawnej.

### Inne kraje

Możesz mieć prawa wynikające z lokalnych przepisów. Napisz do nas, a pomożemy.

## 9. Dzieci

Aplikacja KeepSift nie jest przeznaczona dla dzieci. Nie zbieramy świadomie danych osobowych dzieci poniżej 13 lat (poniżej 16 lat w Europejskim Obszarze Gospodarczym). Jeśli uważasz, że dziecko przesłało nam dane, napisz do nas, a usuniemy je.

## 10. Bezpieczeństwo

Analiza zdjęć odbywa się na Twoim telefonie, w piaskownicy aplikacji Androida. Dane wysyłane do Google są przesyłane szyfrowanymi połączeniami. Nie prowadzimy własnych serwerów, do których ktoś mógłby się włamać. Żaden system nie jest w pełni bezpieczny, ale ograniczamy dane opuszczające Twój telefon do opisanego tu minimum.

## 11. Zmiany tej polityki

Gdy zmieniamy tę politykę, publikujemy nową wersję pod tym samym adresem z nową datą. Jeśli zmiana wymaga Twojej nowej zgody, np. dlatego, że aplikacja zaczęłaby zbierać nowy rodzaj danych, aplikacja zapyta Cię o nią, zanim zacznie je zbierać.

## 12. Kontakt

Pytania lub prośby: [support@xocami.com](mailto:support@xocami.com)

Zobacz też [Warunki korzystania](../terms-of-use/pl.md).
