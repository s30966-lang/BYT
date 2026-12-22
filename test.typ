= Plany testów

== Cel i zakres testów

Celem testów jest weryfikacja zgodności systemu informatycznego uczelni "KTAJP" z wymaganiami funkcjonalnymi i niefunkcjonalnymi oraz scenariuszami przypadków użycia. Testy obejmują uwierzytelnianie. uprawnienia, obsugę kandydatów i studentów, dzienniki, oceny, opłaty, stypendia, plany zajęć, dane pracowników i planowanie egzaminów.

#block[*Informacja:* Identyfikatory FR-01–FR-19 oraz NFR-01–NFR-08 odpowiadają numerom pozycji w tabelach wymagań. Planowanie egzaminu jest testowane na podstawie scenariusza przypadku użycia, ponieważ nie ma odrębnego wymagania FR w tabeli.]

== Środowisko i strategia

Testy należy przeprowadzić na odizolowanym środowisku testowym z syntetycznymi danymi. Należy przygotować konta studenta, pracownika akademickiego, przewodniczącego katedry i dziekanatu, co najmniej dwóch studentów, kandydata, przedmiot, grupę, zajęcia i dzienniki. Testy wydajnościowe wymagają kontrolowanego łącza 10 Mb/s i udokumentowanej konfiguracji sprzętu średniej klasy. Testy odtwarzania należy wykonywać na kopii środowiska, nie na danych produkcyjnych.

Przewiduje się testy funkcjonalne, integracyjne, bezpieczeństwa, wydajnościowe, odtwarzania oraz regresji. Przypadki pozytywne sprawdzają poprawne operacje, a negatywne – walidację, uprawnienia i zachowanie systemu w sytuacjach wyjątkowych.

== Kryteria rozpoczęcia i zakończenia

- Rozpoczęcie: dostępna wersja systemu, skonfigurowane środowisko, konta i dane testowe oraz uzgodnione wymagania.
- Zakończenie: wykonanie wszystkich zaplanowanych przypadków, spełnienie wymagań, brak otwartych błędów krytycznych i wysokiego priorytetu oraz udokumentowanie wyników i regresji.
- Wynik przypadku: zaliczony, niezaliczony lub zablokowany. Do czasu wykonania wszystkie przypadki pozostają niewykonane.

== Przypadki testowe funkcjonalne

#let przypadek(id, nazwa, wymaganie, akt, warunki, kroki, rezultat) = block(above: 1em, below: 1em)[
  #strong[#id] *#nazwa*
  #table(
    columns: (3.4cm, 1fr),
    table.header([Pole], [Opis]),
    [Powiązanie], wymaganie,
    [Aktor], akt,
    [Warunki wstępne], warunki,
    [Kroki testu], kroki,
    [Oczekiwany rezultat], rezultat,
    [Status], [niewykonany],
  )
]

#przypadek(
  "TC-01",
  [Logowanie poprawne],
  [FR-01],
  [Użytkownik],
  [Aktywne konto.],
  [Wprowadź poprawny login i hasło; zaloguj się (dla dziekanatu ukończ MFA).],
  [System udostępnia pulpit właściwy dla roli.],
)

#przypadek(
  "TC-02",
  [Logowanie błędne],
  [FR-01],
  [Użytkownik],
  [Aktywne konto.],
  [Podaj błędne hasło; powtórz z nieistniejącym loginem.],
  [Odmowa dostępu bez wskazania błędnego pola.],
)

#przypadek(
  "TC-03",
  [Wylogowanie],
  [FR-02],
  [Użytkownik],
  [Aktywna sesja.],
  [Wyloguj się; spróbuj ponownie użyć poprzedniej sesji.],
  [Sesja unieważniona; dostęp wymaga logowania.],
)
#przypadek(
  "TC-04",
  [Kontrola uprawnień],
  [FR-03],
  [Student],
  [Konto studenta.],
  [Spróbuj otworzyć funkcję wystawiania ocen również przez bezpośrednie żądanie.],
  [Odmowa dostępu; brak zmiany danych.],
)

#przypadek(
  "TC-05",
  [Rejestracja kandydata],
  [FR-04],
  [Dziekanat],
  [Unikalny numer dokumentu.],
  [Wprowadź komplet poprawnych danych osobowych, kontaktowych i ulubiony LLM; zatwierdź.],
  [Kandydat otrzymuje identyfikator; system potwierdza rejestrację.],
)

#przypadek(
  "TC-06",
  [Niepoprawne dane kandydata],
  [FR-04],
  [Dziekanat],
  [Formularz rejestracji.],
  [Pomiń wymagane pole; następnie podaj dane w błędnym formacie; zatwierdź.],
  [Komunikaty walidacji; ponowne wyświetlenie formularza; brak rejestracji.],
)

#przypadek(
  "TC-07",
  [Duplikat kandydata],
  [FR-04],
  [Dziekanat],
  [Istniejący kandydat.],
  [Wprowadź numer dokumentu istniejącej osoby; zatwierdź.],
  [Brak duplikatu; propozycja przejścia do istniejących danych.],
)

#przypadek(
  "TC-08",
  [Anulowanie rejestracji],
  [FR-04],
  [Dziekanat],
  [Rozpoczęty formularz.],
  [Wprowadź dane; anuluj przed zatwierdzeniem.],
  [Brak nowego rekordu i zmian danych.],
)

#przypadek(
  "TC-09",
  [Edycja danych],
  [FR-05],
  [Dziekanat],
  [Istnieją kandydat, student i pracownik.],
  [Dla każdej osoby zmień dane osobowe i kontaktowe; zapisz; otwórz ponownie.],
  [Zapisane dane są zgodne ze zmianami.],
)

#przypadek(
  "TC-10",
  [Wyszukiwanie osoby],
  [FR-06],
  [Dziekanat],
  [Osoba o znanym nazwisku i student z numerem albumu.],
  [Wyszukaj po nazwisku, następnie po numerze albumu.],
  [System zwraca odpowiadające rekordy.],
)

#przypadek(
  "TC-11",
  [Przyjęcie kandydata],
  [FR-07],
  [Dziekanat],
  [Zarejestrowany kandydat.],
  [Zmień status na studenta; sprawdź jego dane.],
  [Status studenta oraz przypisany dziennik i plan indywidualny.],
)

#przypadek(
  "TC-12",
  [Własny dziennik],
  [FR-08],
  [Student],
  [Dziennik zawiera dane we wszystkich sekcjach.],
  [Otwórz dziennik; przejrzyj oceny, osiągnięcia, opłaty i stypendia.],
  [Wyświetlone są własne dane i saldo.],
)

#przypadek(
  "TC-13",
  [Cudzy dziennik],
  [FR-08, FR-03],
  [Student],
  [Istnieje drugi student.],
  [Spróbuj odczytać dziennik drugiego studenta przez zmianę identyfikatora żądania.],
  [Odmowa bez ujawnienia istnienia dziennika ani jego danych.],
)

#przypadek(
  "TC-14",
  [Zaległość w opłatach],
  [FR-08],
  [Student],
  [Ujemne saldo.],
  [Otwórz dziennik.],
  [Dziennik jest widoczny wraz z informacją o kwocie zaległości.],
)

#przypadek(
  "TC-15",
  [Wystawienie oceny],
  [FR-09],
  [Pracownik akademicki],
  [Własne zajęcia; zapisany student bez oceny.],
  [Wybierz zajęcia, studenta i poprawną ocenę; zatwierdź.],
  [Ocena zapisana z datą i identyfikatorem aktora; potwierdzenie.],
)

#przypadek(
  "TC-16",
  [Ocena już istnieje],
  [FR-09],
  [Pracownik akademicki],
  [Student ma ocenę z zajęć.],
  [Spróbuj wystawić kolejną ocenę.],
  [System proponuje zmianę istniejącej oceny; nie tworzy duplikatu.],
)

#przypadek(
  "TC-17",
  [Student skreślony],
  [FR-09],
  [Pracownik akademicki],
  [Student skreślony po otwarciu listy.],
  [Spróbuj zapisać ocenę dla skreślonego studenta.],
  [Komunikat błędu i ponowny wybór studenta oraz oceny; brak zapisu.],
)

#przypadek(
  "TC-18",
  [Ocena za cudze zajęcia],
  [FR-09, FR-03],
  [Pracownik akademicki],
  [Zajęcia innego prowadzącego.],
  [Spróbuj wystawić ocenę za te zajęcia.],
  [Odmowa; brak zapisu oceny.],
)

#przypadek(
  "TC-19",
  [Zmiana oceny],
  [FR-10],
  [Pracownik akademicki],
  [Własna wystawiona ocena.],
  [Zmień wartość oceny; odczytaj dziennik.],
  [Nowa wartość zapisana.],
)

#przypadek(
  "TC-20",
  [Usunięcie oceny],
  [FR-11],
  [Pracownik akademicki],
  [Własna wystawiona ocena.],
  [Usuń ocenę; sprawdź dziennik i rejestr zdarzeń.],
  [Ocena usunięta; operacja zarejestrowana.],
)

#przypadek(
  "TC-21",
  [Modyfikacja cudzej oceny],
  [FR-10, FR-11],
  [Pracownik akademicki],
  [Ocena wystawiona przez innego pracownika.],
  [Spróbuj zmienić, a następnie usunąć ocenę.],
  [Obie operacje odrzucone; ocena bez zmian.],
)

#przypadek(
  "TC-22",
  [Dodanie osiągnięcia],
  [FR-12],
  [Pracownik akademicki],
  [Istniejący student z dziennikiem.],
  [Dodaj osiągnięcie; otwórz dziennik.],
  [Osiągnięcie zapisane w dzienniku studenta.],
)

#przypadek(
  "TC-23",
  [Rejestracja opłaty],
  [FR-13],
  [Dziekanat],
  [Saldo studenta wynosi −500 zł.],
  [Zarejestruj opłatę 200 zł; sprawdź saldo.],
  [Opłata zapisana; saldo wynosi −300 zł.],
)

#przypadek(
  "TC-25",
  [Plan ogólny],
  [FR-15],
  [Użytkownik],
  [Zalogowane konto; istnieją zajęcia.],
  [Otwórz ogólny plan uczelni.],
  [Plan przedstawia zajęcia zgodnie z zapisanymi danymi.],
)

#przypadek(
  "TC-26",
  [Plan indywidualny],
  [FR-16],
  [Student i pracownik akademicki],
  [Obie role mają przypisane zajęcia.],
  [Zaloguj się kolejno na oba konta; otwórz plan indywidualny.],
  [Każda osoba widzi własny plan.],
)

#przypadek(
  "TC-27",
  [Zgłoszenie zmiany],
  [FR-17],
  [Pracownik akademicki],
  [Własne zajęcia z zapisanym studentem.],
  [Wybierz zajęcia; podaj nowy termin, zleceniodawcę i uzasadnienie; zatwierdź.],
  [Status oczekująca; plan pozostaje bez zmian.],
)

#przypadek(
  "TC-28",
  [Kolizja terminów],
  [FR-17],
  [Pracownik akademicki],
  [Nowy termin koliduje z własnymi zajęciami.],
  [Zgłoś zmianę; potwierdź mimo ostrzeżenia.],
  [Ostrzeżenie; zgłoszenie oczekujące zawiera informację o kolizji.],
)

#przypadek(
  "TC-29",
  [Anulowanie zmiany],
  [FR-17],
  [Pracownik akademicki],
  [Rozpoczęte zgłoszenie.],
  [Wprowadź dane; anuluj przed zatwierdzeniem.],
  [Brak zgłoszenia i zmian w planie.],
)

#przypadek(
  "TC-30",
  [Akceptacja zmiany],
  [FR-18],
  [Dziekanat],
  [Oczekujące zgłoszenie bez kolizji.],
  [Przyjmij zmianę; sprawdź status, zleceniodawcę i plan.],
  [Status przyjęta; zleceniodawca zapisany; plan zaktualizowany.],
)

#przypadek(
  "TC-31",
  [Odrzucenie zmiany],
  [FR-18],
  [Dziekanat],
  [Oczekujące zgłoszenie.],
  [Odrzuć zmianę; sprawdź status i plan.],
  [Status odrzucona; zleceniodawca zapisany; plan bez zmian.],
)

#przypadek(
  "TC-32",
  [Dane pracownika i wypłata],
  [FR-19],
  [Dziekanat],
  [Dane testowego pracownika.],
  [Zapisz dane bez wypłaty; następnie uzupełnij wypłatę i zapisz.],
  [Oba zapisy poprawne; wypłata jest opcjonalna.],
)

#przypadek(
  "TC-33",
  [Planowanie egzaminu],
  [Scenariusz: Zaplanuj egzamin],
  [Przewodniczący katedry],
  [Istnieją przedmiot i grupa.],
  [Podaj przedmiot, grupę, datę, godzinę, czas trwania, lokalizację i egzaminatorów; odpowiedz na pytanie o poprawkę.],
  [Egzamin zarejestrowany; system potwierdza zaplanowanie.],
)
#przypadek(
  "TC-34",
  [Błędne dane egzaminu],
  [Scenariusz: Zaplanuj egzamin],
  [Przewodniczący katedry],
  [Istnieją przedmiot, grupa i kolidujący egzamin.],
  [Podaj niepoprawne dane; powtórz z kolidującym terminem.],
  [System informuje o błędach i ponownie odpytuje o dane; brak błędnego zapisu.],
)

#przypadek(
  "TC-35",
  [Anulowanie egzaminu],
  [Scenariusz: Zaplanuj egzamin],
  [Przewodniczący katedry],
  [Rozpoczęte planowanie.],
  [Wprowadź dane; przerwij przed zakończeniem.],
  [Brak nowego egzaminu.],
)







== Przypadki testowe niefunkcjonalne

#przypadek(
  "TC-36",
  [Dostępność],
  [NFR-01],
  [Administrator],
  [Monitoring przez rok akademicki.],
  [Rejestruj dostępność i okna serwisowe w niedziele 2:00–5:00; oblicz dostępność.],
  [Co najmniej 99,5%; sposób uwzględnienia okien serwisowych uzgodniony przed pomiarem.],
)

#przypadek(
  "TC-37",
  [Czas odpowiedzi],
  [NFR-02],
  [Tester],
  [Łącze 10 Mb/s; sprzęt średniej klasy.],
  [Wykonaj reprezentatywny zestaw żądań; zmierz czas każdego.],
  [Co najmniej 95% żądań trwa poniżej 1,5 s.],
)

#przypadek(
  "TC-38",
  [Obciążenie],
  [NFR-03, NFR-02],
  [Tester],
  [Skonfigurowany generator obciążenia.],
  [Uruchom 500 jednoczesnych użytkowników wykonujących reprezentatywne operacje; zmierz czasy.],
  [Przy 500 użytkownikach co najmniej 95% żądań trwa poniżej 1,5 s.],
)

#przypadek(
  "TC-39",
  [Szyfrowanie],
  [NFR-04],
  [Administrator],
  [Dostęp do konfiguracji i środowiska testowego.],
  [Sprawdź konfigurację szyfrowania danych osobowych w spoczynku oraz negocjowany protokół transmisji.],
  [AES-256 w spoczynku; TLS 1.3 w transmisji.],
)

#przypadek(
  "TC-40",
  [Drugi składnik],
  [NFR-05],
  [Dziekanat],
  [Konto z MFA.],
  [Zaloguj się poprawnym hasłem bez drugiego składnika; następnie z poprawnym składnikiem; wyloguj i powtórz.],
  [Dostęp dopiero po poprawnym MFA przy każdym logowaniu.],
)

#przypadek(
  "TC-41",
  [Kopie zapasowe i odtwarzanie],
  [NFR-06],
  [Administrator],
  [Kopie i dane ze znacznikami czasu.],
  [Sprawdź harmonogram i historię kopii; zasymuluj awarię na kopii środowiska; odtwórz dane i zmierz czas.],
  [Kopie co 24 h; utrata danych maksymalnie 24 h; odtworzenie maksymalnie 4 h.],
)

#przypadek(
  "TC-42",
  [Dziennik zdarzeń],
  [NFR-07],
  [Administrator],
  [Konto pracownika i dostęp do audytu.],
  [Wystaw, zmień i usuń ocenę; sprawdź wpisy i politykę retencji; zweryfikuj zachowanie na danych o odpowiednim wieku.],
  [Każda operacja ma identyfikator użytkownika i czas; wpisy przechowywane 12 miesięcy.],
)

#przypadek(
  "TC-43",
  [Prawa do danych],
  [NFR-08],
  [Administrator],
  [Syntetyczna osoba i rejestrowane zgłoszenia.],
  [Złóż żądanie dostępu do danych oraz osobne żądanie usunięcia; sprawdź realizację i daty.],
  [Oba prawa zrealizowane w ciągu 30 dni od zgłoszenia.],
)

== Raportowanie i ryzyka

Każdy wynik należy uzupełnić o datę, wersję systemu, osobę wykonującą test, rezultat rzeczywisty i dowód wykonania. W przypadku niezgodności należy zarejestrować błąd, określić jego priorytet, a po poprawce powtórzyć test i odpowiednie testy regresji.

#block[*Ryzyko:* Brak gotowego środowiska lub danych może zablokować wykonanie testów. Testy dostępności i retencji wymagają długotrwałej obserwacji; weryfikacja konfiguracji nie zastępuje pełnego pomiaru.]

#block[*Uwaga:* Przed wykonaniem należy uzgodnić profil obciążenia, konfigurację sprzętu średniej klasy i sposób rozliczania okien serwisowych. Wartości te nie zostały szczegółowo określone w wymaganiach.]
