#import "styles/szablon.typ": *

#show: dokumentacja.with(
  tytul: "System informatyczny uczelni „KTAJP”",
  podtytul: "Analiza wymagań i model przypadków użycia",
  uczelnia: "Polsko-Japońska Akademia Technik Komputerowych",
  wydzial: "Wydział Informatyki",
  zespol: (
    (indeks: "s31696", imie: "Agnieszka Wójcik"),
    (indeks: "s30177", imie: "Denys Boiko"),
    (indeks: "s30628", imie: "Mateusz Zieliński"),
    (indeks: "s31127", imie: "Mykhailo Liaskin"),
    (indeks: "s30966", imie: "Wojciech Kropaczewski"),
  ),
  data: datetime(year: 2026, month: 12, day: 10),
)

#spis-tresci()
#spis-diagramow()
#spis-tabel()
#spis-makiet()

= Opis dziedziny problemu

== Wypowiedź klienta

#cytat-klienta[
  Uczelnia „KTAJP” określiła swoje wymagania odnoszące się do systemu
  informatycznego, który pomógłby w produkcji vibecoderów. W systemie powinny
  być przechowywane dane osobowe i kontaktowe potencjalnych vibecoderów oraz
  ich ulubiony LLM. Każdy kandydat powinien mieć swój dziennik przechowujący
  oceny, osiągnięcia i (przede wszystkim) opłaty oraz (rzadziej) stypendia.
  System potrzebuje posiadać też ogólny plan zajęć oraz indywidualny,
  dopasowany do każdego studenta i pracownika akademickiego. Pracownik
  akademicki powinien mieć dane osobowe, wypłatę (opcjonalnie). Ma możliwość
  wprowadzenia zmiany w swoim indywidualnym planie. Zmiana powinna mieć swój
  status (oczekująca, przyjęta, odrzucona), zleceniodawcę zmiany oraz termin
  i zajęcia, których dotyczy. Może też wystawić ocenę, zmienić ją i usunąć.
  Zmiany aprobuje użytkownik-dziekanat, o uprawnieniach rozszerzających
  uprawnienia pracownika akademickiego. System powinien działać.
]

= Wymagania funkcjonalne

#tabela-wymagan("Wymagania funkcjonalne", (
  [Użytkownik loguje się loginem i hasłem. Przy błędnych danych system odmawia
    dostępu, nie wskazując, które pole jest niepoprawne.],
  [Użytkownik wylogowuje się, a system unieważnia sesję.],
  [System udostępnia funkcję wyłącznie roli, która ma do niej uprawnienie.],
  [#aktor[Dziekanat] wprowadza dane osobowe, dane kontaktowe i ulubiony LLM
    kandydata.],
  [#aktor[Dziekanat] poprawia dane osobowe i kontaktowe kandydata, studenta
    lub pracownika.],
  [#aktor[Dziekanat] odnajduje osobę po nazwisku lub numerze albumu.],
  [#aktor[Dziekanat] zmienia status kandydata na studenta; system zakłada mu
    dziennik i plan indywidualny.],
  [#aktor[Student] przegląda wyłącznie własny dziennik: oceny, osiągnięcia,
    opłaty i stypendia.],
  [#aktor[Pracownik akademicki] wystawia ocenę za zajęcia, które prowadzi.],
  [#aktor[Pracownik akademicki] zmienia wystawioną przez siebie ocenę.],
  [#aktor[Pracownik akademicki] usuwa wystawioną przez siebie ocenę; operacja
    trafia do dziennika zdarzeń.],
  [#aktor[Pracownik akademicki] dopisuje osiągnięcie do dziennika studenta.],
  [#aktor[Dziekanat] rejestruje opłatę; system przelicza saldo studenta.],
  [#aktor[Dziekanat] przyznaje studentowi stypendium na wskazany okres.],
  [Zalogowany użytkownik przegląda ogólny plan zajęć uczelni.],
  [#aktor[Student] i #aktor[Pracownik akademicki] przeglądają własny plan
    indywidualny.],
  [#aktor[Pracownik akademicki] zgłasza zmianę we własnym planie, podając
    termin i zajęcia. Zmiana otrzymuje status #stan[oczekująca].],
  [#aktor[Dziekanat] nadaje zmianie status #stan[przyjęta] albo
    #stan[odrzucona]. System zapisuje zleceniodawcę zmiany.],
  [#aktor[Dziekanat] prowadzi dane osobowe pracownika akademickiego oraz -
    opcjonalnie - jego wypłatę.],
))


= Wymagania niefunkcjonalne


#tabela-wymagan("Wymagania niefunkcjonalne", (
  [System jest dostępny przez 99,5% czasu w roku akademickim, z oknem
    serwisowym w niedziele od 2:00 do 5:00.],
  [95% żądań zostaje obsłużonych w czasie poniżej 1,5 s przy łączu 10 Mb/s
    i na sprzęcie średniej klasy.],
  [System obsługuje 500 jednoczesnych użytkowników bez przekroczenia czasu
    odpowiedzi z pozycji 2.],
  [Dane osobowe są szyfrowane algorytmem AES-256 w spoczynku, a transmisja
    odbywa się przez TLS 1.3.],
  [Konta o uprawnieniach aktora #aktor[Dziekanat] wymagają drugiego składnika
    uwierzytelniania przy każdym logowaniu.],
  [Kopia zapasowa powstaje co 24 h. Po awarii system odtwarza dane sprzed nie
    więcej niż 24 h w czasie nieprzekraczającym 4 h.],
  [Operacje wystawienia, zmiany i usunięcia oceny trafiają do dziennika
    zdarzeń przechowywanego 12 miesięcy, z identyfikatorem użytkownika
    i znacznikiem czasu.],
  [System realizuje prawo dostępu do danych osobowych i prawo do ich usunięcia
    w ciągu 30 dni od zgłoszenia.],
))

= Diagram przypadków użycia

#diagram(
  image("images/use_case_model.pdf", width: 90%),
  caption: [Przypadki użycia systemu],
)
#pagebreak()

= Scenariusze przypadków użycia

== Zaplanuj egzamin

#diagram(
  image("images/use_case_scenario_enterprise.pdf", width: 90%),
  caption: [Scenariusz przypadku użycia „Zaplanuj egzamin” wygenerowany w Enterprise Architect],
)
#pagebreak()

== Zarejestruj kandydata
\
1. Aktor: Dziekanat

2. Cel i kontekst: Wprowadzenie do systemu osoby zainteresowanej kształceniem w uczelni „KTAJP”.

3. Założenia:
  - Aktor może w dowolnym momencie przerwać wykonywanie przypadku użycia. W takiej sytuacji system wraca do takiego stanu, jakby aktor nigdy nie zaczął wywoływać tego przypadku.
  - System nie weryfikuje prawdziwości danych kandydata, a jedynie ich kompletność i format.

4. Wymagania wstępne:
  - Aktor ma uprawnienia dziekanatu.\
  - Osoba o tym samym numerze dokumentu tożsamości nie jest jeszcze zarejestrowana.

5. Podstawowy przepływ zdarzeń:
  1. Aktor rozpoczyna przypadek użycia.
  2. System prosi aktora o dane osobowe i kontaktowe kandydata oraz o jego ulubiony LLM.
  3. Aktor podaje dane.
  4. System rejestruje kandydata i nadaje mu identyfikator.
  5. System informuje aktora o zarejestrowaniu kandydata.

6. Alternatywne przepływy zdarzeń:
  - 3a. Dane są niekompletne lub mają nieprawidłowy format, system informuje o błędach w danych i ponownie odpytuje o dane kandydata. \
  - 3b. Kandydat o podanym numerze dokumentu jest już zarejestrowany. System informuje o tym aktora i proponuje przejście do danych istniejącej osoby.

7. Wymagania końcowe:
  - Kandydat został pomyślnie zarejestrowany w systemie

#pagebreak()

== Przeglądaj dziennik
\

1. Aktor: Student

2. Cel i kontekst: Student chce sprawdzić własne oceny, osiągnięcia, opłaty i stypendia.

3. Założenia:
  - Aktor może w dowolnym momencie przerwać wykonywanie przypadku użycia. W takiej sytuacji system wraca do takiego stanu, jakby aktor nigdy nie zaczął wywoływać tego przypadku.
  - System nie udostępnia aktorowi żadnych danych spoza jego własnego dziennika.

4. Wymagania wstępne:
  - Aktor jest zalogowany jako student. \
  - Istnieje dziennik przypisany do aktora.

5. Podstawowy przepływ zdarzeń:
  1. Aktor rozpoczyna przypadek użycia.
  2. System ustala dziennik przypisany do aktora.
  3. System pobiera z dziennika oceny, osiągnięcia, opłaty i stypendia.
  4. System przedstawia aktorowi dziennik wraz z saldem opłat.
  5. Aktor przegląda wybraną sekcję dziennika.

6. Alternatywne przepływy zdarzeń:
  - 2a. Wskazany dziennik nie należy do aktora, system odmawia  dostępu bez ujawniania, czy taki dziennik istnieje, i kończy przypadek użycia. \
  - 4a. Saldo opłat jest ujemne, system informuje aktora o kwocie zaległości i przedstawia dziennik.

7. Wymagania końcowe:
  - Dziennik został pomyślnie przedstawiony aktorowi.

#pagebreak()
== Wystaw ocenę
\

1. Aktor: Pracownik akademicki

2. Cel i kontekst: Zapisanie w dzienniku studenta oceny za zajęcia prowadzone przez aktora.

3. Założenia:
  - Aktor może w dowolnym momencie przerwać wykonywanie przypadku użycia. W takiej sytuacji system wraca do takiego stanu, jakby aktor nigdy nie zaczął wywoływać tego przypadku.
  - System pozwala wystawić ocenę wyłącznie za zajęcia prowadzone przez aktora.

4. Wymagania wstępne:
  - Istnieją zajęcia prowadzone przez aktora.
  - Istnieje przynajmniej jeden student zapisany na te zajęcia.

5. Podstawowy przepływ zdarzeń:
  1. Aktor rozpoczyna przypadek użycia.
  2. System prosi aktora o wskazanie prowadzonych przez niego zajęć.
  3. Aktor wskazuje zajęcia.
  4. System przedstawia aktorowi listę zapisanych studentów wraz z dotychczasowymi ocenami.
  5. System prosi aktora o wskazanie studenta i wartość oceny.
  6. Aktor podaje dane.
  7. System zapisuje ocenę w dzienniku studenta wraz z datą i identyfikatorem aktora.
  8. System informuje aktora o wystawieniu oceny.

6. Alternatywne przepływy zdarzeń:
  - 6a. Student ma już ocenę z tych zajęć, system informuje o tym aktora i proponuje zmianę istniejącej oceny.
  - 6b. Student został skreślony z listy zajęć, system informuje o błędzie i ponownie odpytuje o studenta i ocenę.

7. Wymagania końcowe:
  - Ocena została pomyślnie zapisana w dzienniku studenta
#pagebreak()
== Zgłoś zmianę w planie
\
1. Aktor: Pracownik akademicki

2. Cel i kontekst: Pracownik składa wniosek o zmianę terminu zajęć, które prowadzi, podając nowy termin i uzasadnienie.

3. Założenia:
  - Aktor może w dowolnym momencie przerwać wykonywanie przypadku użycia. W takiej sytuacji system wraca do takiego stanu, jakby aktor nigdy nie zaczął wywoływać tego przypadku.
  - Zgłoszenie zmiany nie modyfikuje planu indywidualnego. Plan zmienia się dopiero po przyjęciu zmiany przez dziekanat.

4. Wymagania wstępne:
  - Istnieją zajęcia prowadzone przez aktora.
  - Istnieje przynajmniej jeden student zapisany na te zajęcia.

5. Podstawowy przepływ zdarzeń:
  1. Aktor rozpoczyna przypadek użycia.
  2. System przedstawia aktorowi jego plan indywidualny.
  3. System prosi aktora o wskazanie zajęć oraz o nowy termin, zleceniodawcę i uzasadnienie zmiany.
  4. Aktor podaje dane.
  5. System tworzy zmianę o statusie oczekująca, informuje aktora o przyjęciu zgłoszenia i skierowaniu go do rozpatrzenia przez dziekanat.

6. Alternatywne przepływy zdarzeń:
  - 4a. Nowy termin koliduje z innymi zajęciami aktora, system informuje o kolizji i odpytuje aktora, czy mimo to zgłosić zmianę.
  - 4b. Aktor potwierdza zgłoszenie, system dołącza informację o kolizji do zmiany.

7. Wymagania końcowe:
  - Zmiana została pomyślnie zgłoszona i oczekuje na rozpatrzenie przez dziekanat.

//#pagebreak()


= Makiety interfejsu użytkownika

== Ekrany wspólne

#makieta(
  image("images/ui-01-logowanie.pdf", width: 100%),
  caption: [Logowanie do systemu],
)

#makieta(
  image("images/ui-02-pulpit.pdf", width: 100%),
  caption: [Pulpit po zalogowaniu],
)

#makieta(
  image("images/ui-03-plan-indywidualny.pdf", width: 100%),
  caption: [Indywidualny plan zajęć],
)

#makieta(
  image("images/ui-04-zmiana-w-planie.pdf", width: 100%),
  caption: [Zgłoszenie zmiany w planie - scenariusz 5.5],
)

#makieta(
  image("images/ui-05-dane-osobowe.pdf", width: 100%),
  caption: [Edycja danych osobowych],
)

== Ekrany studenta

#makieta(
  image("images/ui-06-dziennik.pdf", width: 100%),
  caption: [Dziennik studenta - scenariusz 5.3],
)

#makieta(
  image("images/ui-07-czesne.pdf", width: 100%),
  caption: [Czesne i historia opłat],
)

#makieta(
  image("images/ui-08-stypendium.pdf", width: 100%),
  caption: [Wniosek o stypendium],
)

== Ekrany pracownika akademickiego i przewodniczącego katedry

#makieta(
  image("images/ui-09-lista-studentow.pdf", width: 100%),
  caption: [Lista studentów zajęć - scenariusz 5.4],
)

#makieta(
  image("images/ui-10-obecnosc.pdf", width: 100%),
  caption: [Sprawdzanie obecności],
)

#makieta(
  image("images/ui-11-materialy.pdf", width: 100%),
  caption: [Materiały do zajęć],
)

#makieta(
  image("images/ui-12-urlop.pdf", width: 100%),
  caption: [Wniosek urlopowy],
)

#makieta(
  image("images/ui-13-przedmioty.pdf", width: 100%),
  caption: [Przedmioty katedry],
)

#makieta(
  image("images/ui-14-zmiana-prowadzacego.pdf", width: 100%),
  caption: [Zmiana prowadzącego przedmiotu],
)

#makieta(
  image("images/ui-15-egzamin.pdf", width: 100%),
  caption: [Planowanie egzaminu - scenariusz 5.1],
)

== Ekrany dziekanatu

#makieta(
  image("images/ui-16-wnioski.pdf", width: 100%),
  caption: [Wnioski do rozpatrzenia],
)

#makieta(
  image("images/ui-17-karta-wniosku.pdf", width: 100%),
  caption: [Karta wniosku z decyzją dziekanatu],
)

#makieta(
  image("images/ui-18-kandydaci.pdf", width: 100%),
  caption: [Wyszukiwanie kandydatów i studentów],
)

#makieta(
  image("images/ui-19-rejestracja-kandydata.pdf", width: 100%),
  caption: [Rejestracja kandydata - scenariusz 5.2],
)

== Stany odpowiadające przepływom alternatywnym

#makieta(
  image("images/ui-19a-rejestracja-bledne-dane.pdf", width: 100%),
  caption: [Rejestracja kandydata, przepływ 3a: dane niekompletne lub w złym formacie],
)

#makieta(
  image("images/ui-19b-rejestracja-juz-istnieje.pdf", width: 100%),
  caption: [Rejestracja kandydata, przepływ 3b: kandydat już zarejestrowany],
)

#makieta(
  image("images/ui-06a-dziennik-brak-uprawnien.pdf", width: 100%),
  caption: [Dziennik studenta, przepływ 2a: dziennik nie należy do aktora],
)

#makieta(
  image("images/ui-06b-dziennik-zaleglosc.pdf", width: 100%),
  caption: [Dziennik studenta, przepływ 4a: ujemne saldo opłat],
)

#makieta(
  image("images/ui-09a-ocena-juz-istnieje.pdf", width: 100%),
  caption: [Wystawianie oceny, przepływ 6a: student ma już ocenę z tych zajęć],
)

#makieta(
  image("images/ui-09b-student-skreslony.pdf", width: 100%),
  caption: [Wystawianie oceny, przepływ 6b: student skreślony z listy zajęć],
)

#makieta(
  image("images/ui-04a-kolizja-terminow.pdf", width: 100%),
  caption: [Zgłoszenie zmiany w planie, przepływ 4a: kolizja terminów],
)

#makieta(
  image("images/ui-15a-egzamin-bledne-dane.pdf", width: 100%),
  caption: [Planowanie egzaminu, przepływ 3a: dane nieprawidłowe lub kolidujące],
)
