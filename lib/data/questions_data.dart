import '../models/question.dart';

final List<Question> allQuestions = [
  Question(
    id: 1,
    question: 'System informatyczny a system komputerowy.',
    answer: '''Zeby zrozumiec roznice miedzy tymi pojeciami, wyobraz sobie firme.

System komputerowy to po prostu sprzet i oprogramowanie - komputer, na ktorym pracujesz. Sklada sie z procesora, pamieci RAM, dysku twardego, monitora, klawiatury oraz systemu operacyjnego i programow. To narzedzie techniczne, ktore samo w sobie nic nie robi bez czlowieka.

System informatyczny to cos znacznie szerszego - to caly "ekosystem" przetwarzania informacji w organizacji. Obejmuje:
- Komputery i oprogramowanie (czyli systemy komputerowe)
- Ludzi - pracownikow, administratorow, uzytkownikow
- Procedury - jak sie logowac, jak robic kopie zapasowe
- Dane - wszystkie informacje przechowywane i przetwarzane
- Strukture organizacyjna - kto za co odpowiada

Prosta analogia: System komputerowy to samochod. System informatyczny to cala firma transportowa - samochody, kierowcy, dyspozytorzy, procedury dostaw, baza klientow i struktura zarzadzania.''',
    category: 'Systemy',
    shortAnswer: 'System komputerowy to sprzet i oprogramowanie, system informatyczny to sprzet, oprogramowanie, ludzie, procedury i dane',
    wrongAnswers: [
      'System komputerowy obejmuje ludzi i procedury, system informatyczny to tylko sprzet',
      'System komputerowy i informatyczny to synonimy oznaczajace to samo',
      'System informatyczny to tylko oprogramowanie, system komputerowy to sprzet z ludzmi',
    ],
  ),
  Question(
    id: 2,
    question: 'Struktura i zadania systemu operacyjnego.',
    answer: '''System operacyjny (np. Windows, Linux, macOS) to program, ktory zarzadza calym komputerem i umozliwia uruchamianie innych programow.

Struktura systemu operacyjnego:

1. Jadro (kernel) - serce systemu. Dziala najblizej sprzetu, zarzadza pamiecia, procesorem i urzadzeniami.

2. Powloka (shell) - interfejs dla uzytkownika. Moze byc tekstowy (terminal) lub graficzny (pulpit z oknami).

3. System plikow - organizuje dane na dysku w foldery i pliki, pilnuje kto ma do czego dostep.

4. Sterowniki - tlumacze miedzy systemem a sprzetem (drukarka, karta graficzna).

5. Uslugi systemowe - programy dzialajace w tle (antywirus, uslugi sieciowe).

Glowne zadania systemu operacyjnego:

1. Zarzadzanie procesami - decyduje, ktory program dostaje czas procesora.

2. Zarzadzanie pamiecia - przydziela RAM programom, tworzy "pamiec wirtualna".

3. Zarzadzanie plikami - tworzenie, usuwanie, kopiowanie plikow.

4. Obsluga urzadzen - komunikacja z drukarka, myszka, klawiatura.

5. Bezpieczenstwo - logowanie uzytkownikow, kontrola dostepu.''',
    category: 'Systemy',
    shortAnswer: 'Jadro, powloka, system plikow, sterowniki; zarzadza procesami, pamiecia, plikami i urzadzeniami',
    wrongAnswers: [
      'Tylko interfejs graficzny; zarzadza wylacznie wyswietlaniem obrazu',
      'Procesor, RAM, dysk twardy; wykonuje obliczenia matematyczne',
      'Przegladarka, edytor tekstu, gry; umozliwia dostep do internetu',
    ],
  ),
  Question(
    id: 3,
    question: 'Struktura systemu komputerowego.',
    answer: '''Kazdy komputer, niezaleznie czy to laptop czy superkomputer, ma podobna strukture oparta na architekturze von Neumanna z 1945 roku.

Glowne elementy:

1. Procesor (CPU) - "mozg" komputera. Sklada sie z:
   - Jednostki arytmetyczno-logicznej (ALU) - wykonuje obliczenia
   - Jednostki sterujacej - pobiera instrukcje i koordynuje prace
   - Rejestrow - malych, ultraszybkich komorek pamieci

2. Pamiec glowna (RAM) - przechowuje aktualnie uzywane programy i dane. Jest szybka, ale ulotna - po wylaczeniu komputera traci zawartosc.

3. Pamiec masowa - dysk HDD lub SSD. Przechowuje dane trwale, ale jest wolniejsza od RAM.

4. Urzadzenia wejscia - klawiatura, mysz, mikrofon - pozwalaja wprowadzac dane.

5. Urzadzenia wyjscia - monitor, drukarka, glosniki - prezentuja wyniki.

6. Magistrale (szyny) - "autostrady" laczace komponenty:
   - Szyna danych - transportuje dane
   - Szyna adresowa - wskazuje skad/dokad
   - Szyna sterujaca - przekazuje rozkazy

Hierarchia pamieci (od najszybszej do najwolniejszej):
Rejestry -> Cache L1 -> Cache L2 -> Cache L3 -> RAM -> SSD -> HDD

Im szybsza pamiec, tym jest drozsza i mniejsza.''',
    category: 'Systemy',
    shortAnswer: 'Procesor (CPU), pamiec (RAM), pamiec masowa, urzadzenia wejscia/wyjscia, magistrale',
    wrongAnswers: [
      'Monitor, klawiatura, mysz, drukarka, glosniki',
      'Windows, Linux, macOS, Android, iOS',
      'Internet, chmura, serwer, router, kabel sieciowy',
    ],
  ),
  Question(
    id: 4,
    question: 'Omow podstawowe typy danych i wskaz przykladowe zastosowanie.',
    answer: '''Typy danych to sposob, w jaki komputer interpretuje ciagi zer i jedynek. Ten sam ciag bitow moze oznaczac liczbe, litere lub cos innego - zalezy od typu.

Typy liczbowe:

1. Integer (int) - liczby calkowite bez czesci ulamkowej: -5, 0, 42, 1000
   Zastosowanie: liczniki, indeksy tablic, wiek osoby, liczba sztuk produktu

2. Float/Double - liczby zmiennoprzecinkowe z czescia ulamkowa: 3.14, -0.5
   Float ma okolo 7 cyfr znaczacych, Double okolo 15
   Zastosowanie: obliczenia naukowe, ceny, wspolrzedne GPS

Typy tekstowe:

3. Char - pojedynczy znak: 'A', '7', '@'
   Zastosowanie: przetwarzanie tekstu znak po znaku

4. String - ciag znakow: "Hello World", "Jan Kowalski"
   Zastosowanie: imiona, adresy, teksty, hasla

Typ logiczny:

5. Boolean (bool) - tylko dwie wartosci: true lub false
   Zastosowanie: flagi, warunki (czy uzytkownik zalogowany? czy zamowienie oplacone?)

Zlozenie typow prostych pozwala tworzyc tablice (kolekcje elementow tego samego typu) i struktury/obiekty (grupowanie roznych danych).''',
    category: 'Programowanie',
    shortAnswer: 'Integer (liczby calkowite), Float/Double (ulamkowe), Char/String (tekst), Boolean (prawda/falsz)',
    wrongAnswers: [
      'Tylko Integer i String - inne typy nie istnieja w programowaniu',
      'Word, Excel, PowerPoint, Access - typy dokumentow biurowych',
      'HTTP, FTP, TCP, UDP - typy protokolow sieciowych',
    ],
  ),
  Question(
    id: 5,
    question: 'Porownaj paradygmat programowania strukturalnego i obiektowego.',
    answer: '''Paradygmat to sposob myslenia o programowaniu - filozofia, jak organizowac kod.

Programowanie strukturalne (lata 60-70):

Podstawowa idea: Program to sekwencja instrukcji wykonywanych po kolei, z uzyciem trzech struktur kontrolnych:
- Sekwencja - instrukcje jedna po drugiej
- Selekcja - if/else, wybor sciezki
- Iteracja - petle while, for

Cechy:
- Dzielenie programu na funkcje/procedury
- Zmienne globalne i lokalne
- Dane i funkcje sa oddzielone

Przyklad: jezyk C, Pascal

Programowanie obiektowe (lata 80+):

Podstawowa idea: Program to zbior obiektow, ktore maja dane (atrybuty) i zachowania (metody), oraz komunikuja sie ze soba.

Filary OOP:
1. Enkapsulacja - ukrywanie wewnetrznych danych, dostep przez metody
2. Dziedziczenie - klasa potomna dziedziczy cechy rodzica
3. Polimorfizm - ta sama metoda, rozne zachowanie w roznych klasach
4. Abstrakcja - uproszczony model rzeczywistosci

Przyklad: Java, C++, Python

Glowna roznica: W strukturalnym myslisz "co program ma ROBIC" (funkcje). W obiektowym myslisz "z CZEGO sie sklada swiat programu" (obiekty).''',
    category: 'Programowanie',
    shortAnswer: 'Strukturalne: funkcje i sekwencje instrukcji; Obiektowe: obiekty z danymi i metodami, enkapsulacja, dziedziczenie, polimorfizm',
    wrongAnswers: [
      'Strukturalne: obiekty i klasy; Obiektowe: tylko sekwencje instrukcji bez funkcji',
      'Strukturalne: programowanie w chmurze; Obiektowe: programowanie lokalne',
      'Strukturalne: jezyki kompilowane; Obiektowe: jezyki interpretowane',
    ],
  ),
  Question(
    id: 6,
    question: 'Relacyjny a obiektowy model bazy danych.',
    answer: '''Model bazy danych okresla, jak dane sa zorganizowane i przechowywane.

Relacyjny model (SQL):

Dane przechowywane w tabelach (relacjach):
- Wiersze = rekordy (np. jeden klient)
- Kolumny = atrybuty (np. imie, nazwisko, email)
- Klucz glowny - unikalny identyfikator wiersza
- Klucz obcy - powiazanie z inna tabela

Zalety: prostota, SQL, ACID (transakcje), dojrzalosc
Wady: trudnosc z danymi hierarchicznymi, sztywny schemat

Przyklady: MySQL, PostgreSQL, Oracle, SQL Server

Obiektowy model:

Dane przechowywane jako obiekty (jak w programowaniu obiektowym):
- Obiekt ma atrybuty i metody
- Obiekty moga dziedziczyc po innych
- Brak niezgodnosci impedancji z kodem OOP

Zalety: naturalne mapowanie na kod obiektowy, zlozone struktury danych
Wady: brak standardu (jak SQL), mniejsza popularnosc, trudniejsze zapytania

Przyklady: db4o, ObjectDB

Kompromis - bazy obiektowo-relacyjne: PostgreSQL z typami JSON, dokumentowe bazy jak MongoDB.''',
    category: 'Bazy danych',
    shortAnswer: 'Relacyjny: tabele z wierszami i kolumnami, SQL, klucze; Obiektowy: obiekty z atrybutami i metodami, dziedziczenie',
    wrongAnswers: [
      'Relacyjny: obiekty i dziedziczenie; Obiektowy: tabele i SQL',
      'Relacyjny: tylko dla malych danych; Obiektowy: tylko dla duzych danych',
      'Relacyjny: przechowuje pliki; Obiektowy: przechowuje obrazy',
    ],
  ),
  Question(
    id: 7,
    question: 'Modele barw RGB i CMYK.',
    answer: '''Modele barw to sposoby reprezentowania kolorow za pomoca liczb.

Model RGB (Red, Green, Blue):

Model addytywny - kolory tworzone przez DODAWANIE swiatla.
- Uzywany w monitorach, telewizorach, telefonach
- Kazdy kolor to mieszanka trzech swiatel: czerwonego, zielonego, niebieskiego
- Wartosc kazdego kanalu: 0-255 (8 bitow)
- Czarny = (0, 0, 0) - brak swiatla
- Bialy = (255, 255, 255) - pelne swiatlo wszystkich
- 256 x 256 x 256 = 16.7 miliona kolorow

Model CMYK (Cyan, Magenta, Yellow, Key/Black):

Model subtraktywny - kolory tworzone przez ODEJMOWANIE swiatla (pochlaniane przez farby).
- Uzywany w druku
- Farby pochlanaja czesc swiatla, odbijaja reszte
- Wartosc kazdego kanalu: 0-100%
- Bialy = papier bez farby (0%, 0%, 0%, 0%)
- Czarny = Key (K) - dodawany osobno, bo mieszanie CMY daje brudny braz

Konwersja RGB->CMYK nie jest idealna - niektore jasne kolory RGB nie maja odpowiednika w CMYK (mniejszy gamut).''',
    category: 'Grafika',
    shortAnswer: 'RGB: addytywny, swiatlo, monitory (czerwony+zielony+niebieski); CMYK: subtraktywny, farby, druk (cyjan+magenta+zolty+czarny)',
    wrongAnswers: [
      'RGB: subtraktywny, druk; CMYK: addytywny, monitory',
      'RGB: 4 kolory dla druku; CMYK: 3 kolory dla monitorow',
      'RGB i CMYK to identyczne modele, roznia sie tylko nazwa',
    ],
  ),
  Question(
    id: 8,
    question: 'Grafika rastrowa a wektorowa.',
    answer: '''Dwa fundamentalnie rozne sposoby reprezentowania obrazow w komputerze.

Grafika rastrowa (bitmapa):

Obraz zbudowany z siatki pikseli - malych kwadratow o okreslonym kolorze.

Cechy:
- Ma stala rozdzielczosc (np. 1920x1080 pikseli)
- Przy powiekszeniu widac "schodki" (pikseloza)
- Zdjecia z aparatu sa rastrowe
- Formaty: JPEG, PNG, GIF, BMP, TIFF

Zastosowania: fotografie, skany, grafika do internetu

Grafika wektorowa:

Obraz opisany matematycznie - jako krzywe, linie, ksztalty.

Cechy:
- Nie ma stalej rozdzielczosci
- Skalowanie bez utraty jakosci (mozna powiekszyc w nieskonczonosc)
- Pliki czesto mniejsze niz rastry
- Formaty: SVG, AI, EPS, PDF

Zastosowania: logo, ikony, czcionki, ilustracje techniczne, animacje Flash

Kiedy wybrac:
- Zdjecie? Raster
- Logo firmy? Wektor
- Ikona aplikacji? Wektor
- Malowidlo cyfrowe? Raster''',
    category: 'Grafika',
    shortAnswer: 'Rastrowa: piksele, stala rozdzielczosc, pogarsza sie przy skalowaniu; Wektorowa: krzywe matematyczne, skalowalna bez utraty jakosci',
    wrongAnswers: [
      'Rastrowa: skalowalna bez utraty jakosci; Wektorowa: piksele, pogarsza sie',
      'Rastrowa: tylko dla animacji; Wektorowa: tylko dla zdjec',
      'Rastrowa: format SVG; Wektorowa: format JPEG',
    ],
  ),
  Question(
    id: 9,
    question: 'Glebokość bitowa kolorow w grafice komputerowej.',
    answer: '''Glebokosc bitowa (bit depth) okresla, ile bitow jest uzywanych do opisania koloru jednego piksela.

Im wiecej bitow, tym wiecej mozliwych kolorow:

1 bit = 2 kolory (czarny i bialy)
- Uzywane: dokumenty, kody kreskowe

8 bitow = 256 kolorow (lub odcieni szarosci)
- Uzywane: GIF, proste grafiki, indeksowane palety

24 bity = 16.7 miliona kolorow (True Color)
- 8 bitow na kanal (R, G, B)
- Standard dla zdjec i grafiki internetowej
- Formaty: JPEG, PNG-24

32 bity = 16.7 mln kolorow + kanal alfa (przezroczystosc)
- 8 bitow na kanal (R, G, B, A)
- Uzywane: PNG-32, grafika z przezroczystoscia

48 bitow = Deep Color (miliard kolorow)
- 16 bitow na kanal
- Uzywane: profesjonalna fotografia, obrobka HDR

Wiecej bitow to:
+ Wiecej kolorow, plynniejsze gradienty
+ Lepsza obrobka bez bandingu
- Wieksze pliki
- Wymaga odpowiedniego monitora do wyswietlenia''',
    category: 'Grafika',
    shortAnswer: '24 bity = 16.7 mln kolorow (True Color), 8 bitow na kanal RGB; wieksza glebokosc = wiecej kolorow, wieksze pliki',
    wrongAnswers: [
      '8 bitow = 16.7 mln kolorow; 24 bity = tylko 256 kolorow',
      'Glebokosc bitowa oznacza rozdzielczosc obrazu w pikselach',
      'Wszystkie obrazy maja zawsze 32 bity, nie mozna tego zmienic',
    ],
  ),
  Question(
    id: 10,
    question: 'Metody kompresji obrazow.',
    answer: '''Kompresja zmniejsza rozmiar pliku, co oszczedza miejsce i przyspiesza przesylanie.

Kompresja bezstratna (lossless):

Oryginal mozna idealnie odtworzyc - zadne dane nie sa tracone.

Metody:
- RLE (Run Length Encoding) - zamiast "AAAAABBB" zapisuje "5A3B"
- LZW - szuka powtarzajacych sie wzorcow
- Deflate - kombinacja LZ77 i kodowania Huffmana

Formaty: PNG, GIF, TIFF, BMP (bez kompresji)
Zastosowanie: grafika z ostrymi krawedziami, tekst, loga, screenshoty

Kompresja stratna (lossy):

Czesc danych jest trwale usuwana - nie mozna odtworzyc oryginalu.

Metody:
- DCT (Discrete Cosine Transform) - uzywa JPEG
- Usuwanie szczegolow niewidocznych dla oka
- Redukcja podobnych kolorow

Formaty: JPEG, WebP (moze byc tez bezstratny)
Zastosowanie: zdjecia, grafika internetowa

Wspolczynnik kompresji:
- Bezstratna: 2:1 do 3:1
- Stratna: 10:1 do 50:1 (i wiecej)

Zasada: Stratna daje mniejsze pliki, ale kazdorazowy zapis JPEG dalej pogarsza jakosc.''',
    category: 'Grafika',
    shortAnswer: 'Bezstratna (PNG): pelne odtworzenie, mniejsza kompresja; Stratna (JPEG): utrata danych, duza kompresja',
    wrongAnswers: [
      'JPEG jest bezstratny, PNG jest stratny',
      'Kompresja nie wplywa na jakosc obrazu, tylko na szybkosc ladowania',
      'Wszystkie metody kompresji sa identyczne i daja te same wyniki',
    ],
  ),
  Question(
    id: 11,
    question: 'Model OSI i TCP/IP.',
    answer: '''Modele referencyjne opisuja, jak dziala komunikacja sieciowa - dziela ja na warstwy.

Model OSI (7 warstw) - teoretyczny standard:

7. Aplikacji - to co widzi uzytkownik (HTTP, FTP, SMTP)
6. Prezentacji - formatowanie danych, szyfrowanie (SSL)
5. Sesji - zarzadzanie polaczeniami
4. Transportowa - niezawodny transport (TCP) lub szybki (UDP)
3. Sieciowa - adresowanie logiczne, routing (IP)
2. Lacza danych - adresowanie fizyczne (MAC), ramki
1. Fizyczna - kable, sygnaly elektryczne, bity

Model TCP/IP (4 warstwy) - praktyczny, uzywany w Internecie:

4. Aplikacji = OSI 7+6+5 (HTTP, DNS, FTP)
3. Transportowa = OSI 4 (TCP, UDP)
2. Internetowa = OSI 3 (IP, ICMP)
1. Dostepu do sieci = OSI 2+1 (Ethernet, Wi-Fi)

Enkapsulacja: Dane "zawijane" w kolejne warstwy:
Dane -> Segment (TCP) -> Pakiet (IP) -> Ramka (Ethernet) -> Bity

Kazda warstwa "rozmawia" tylko z odpowiadajaca warstwa po drugiej stronie.''',
    category: 'Sieci',
    shortAnswer: 'OSI: 7 warstw (teoretyczny); TCP/IP: 4 warstwy (praktyczny) - Aplikacji, Transportowa, Internetowa, Dostepu do sieci',
    wrongAnswers: [
      'OSI: 4 warstwy; TCP/IP: 7 warstw',
      'OSI i TCP/IP to rozne nazwy tego samego modelu z ta sama liczba warstw',
      'TCP/IP to protokol, OSI to rodzaj kabla sieciowego',
    ],
  ),
  Question(
    id: 12,
    question: 'Charakterystyka i zastosowanie protokolow TCP i UDP.',
    answer: '''TCP i UDP to protokoly warstwy transportowej - decyduja JAK dane sa przesylane.

TCP (Transmission Control Protocol):

Cechy:
- Polaczeniowy - najpierw nawiazuje polaczenie (3-way handshake)
- Niezawodny - gwarantuje dostarczenie i kolejnosc
- Kontrola przeplywu i przeciazen
- Wolniejszy przez naklad komunikacyjny

Jak dziala niezawodnosc:
1. Dane dzialone na segmenty z numerami
2. Odbiorca potwierdza otrzymanie (ACK)
3. Brak potwierdzenia = retransmisja

Zastosowania: HTTP/HTTPS (strony www), FTP (pliki), SMTP (email), SSH

UDP (User Datagram Protocol):

Cechy:
- Bezpolaczeniowy - "wystrzel i zapomnij"
- Brak gwarancji dostarczenia i kolejnosci
- Brak kontroli przeplywu
- Szybszy - minimalny naklad

Zastosowania: streaming wideo/audio, gry online, VoIP, DNS

Wybor protokolu:
- Wazna niezawodnosc (pliki, strony)? -> TCP
- Wazna szybkosc, tolerancja strat (live video)? -> UDP''',
    category: 'Sieci',
    shortAnswer: 'TCP: polaczeniowy, niezawodny, wolniejszy (WWW, email); UDP: bezpolaczeniowy, szybki, bez gwarancji (streaming, gry)',
    wrongAnswers: [
      'TCP: bezpolaczeniowy, szybki; UDP: polaczeniowy, niezawodny',
      'TCP sluzy do gier online, UDP do przesylania plikow',
      'TCP i UDP sa identyczne, roznia sie tylko nazwa',
    ],
  ),
  Question(
    id: 13,
    question: 'Porownaj adresowanie IPv4 i IPv6.',
    answer: '''Adresy IP identyfikuja urzadzenia w sieci - jak adresy domow.

IPv4 (1981):

Format: 4 liczby 0-255 oddzielone kropkami
Przyklad: 192.168.1.100

Cechy:
- 32 bity = okolo 4.3 miliarda adresow
- Zapis dziesietny
- NAT potrzebny (adresy sie skonczyly!)
- Klasy adresow: A, B, C, D (multicast), E (zarezerwowane)
- Prywatne zakresy: 10.x.x.x, 172.16-31.x.x, 192.168.x.x

IPv6 (1998, wdrazany od ~2010):

Format: 8 grup po 4 znaki hex, oddzielone dwukropkami
Przyklad: 2001:0db8:85a3:0000:0000:8a2e:0370:7334
Skrocony: 2001:db8:85a3::8a2e:370:7334

Cechy:
- 128 bitow = 340 undecylionow adresow (3.4 x 10^38)
- NAT niepotrzebny - kazde urzadzenie ma unikalny adres
- Wbudowane IPsec (bezpieczenstwo)
- Autokonfiguracja (SLAAC)
- Prostszy naglowek

Przejscie IPv4->IPv6: dual-stack, tunelowanie, translacja NAT64.''',
    category: 'Sieci',
    shortAnswer: 'IPv4: 32 bity, 4.3 mld adresow, format x.x.x.x; IPv6: 128 bitow, praktycznie nieograniczone adresy, format x:x:x:x:x:x:x:x',
    wrongAnswers: [
      'IPv4: 128 bitow; IPv6: 32 bity',
      'IPv4 ma wiecej adresow niz IPv6',
      'IPv6 to nowsza wersja adresu MAC, nie IP',
    ],
  ),
  Question(
    id: 14,
    question: 'Normalizacja baz danych - postacie normalne.',
    answer: '''Normalizacja to proces eliminowania redundancji (powtorzen) danych i anomalii. Kazda kolejna postac normalna ma wyzsze wymagania.

1NF (Pierwsza Postac Normalna):
- Kazda komorka zawiera jedna wartosc (atomowa)
- Zle: "Jan, Anna" w jednej komorce
- Dobrze: osobne wiersze dla Jana i Anny

2NF (Druga Postac Normalna):
- Spelnia 1NF
- Kazdy atrybut nie-kluczowy zalezy od CALEGO klucza glownego
- Problem: klucz zlozony, a atrybut zalezy tylko od jego czesci
- Rozwiazanie: wydzielenie do osobnej tabeli

3NF (Trzecia Postac Normalna):
- Spelnia 2NF
- Brak zaleznosci przechodnich - atrybut nie-kluczowy nie zalezy od innego atrybutu nie-kluczowego
- Zle: Miasto zalezy od KodPocztowy, nie od klucza
- Dobrze: osobna tabela Kody_Pocztowe

BCNF (Boyce-Codd Normal Form):
- Kazdy wyznacznik jest kluczem kandydujacym
- Ostrzejsza wersja 3NF

Wyzsze postacie (4NF, 5NF) dotycza wielowartosciowych i polaczeniowych zaleznosci.

Praktyka: Najczesciej wystarczy 3NF. Czasem swiadomie lamie sie normalizacje dla wydajnosci (denormalizacja).''',
    category: 'Bazy danych',
    shortAnswer: '1NF: wartosci atomowe; 2NF: zaleznosc od calego klucza; 3NF: brak zaleznosci przechodnich; BCNF: wyznaczniki sa kluczami',
    wrongAnswers: [
      '1NF: brak kluczy; 2NF: tylko klucze obce; 3NF: brak tabel; BCNF: brak indeksow',
      'Normalizacja zwieksza redundancje danych',
      '3NF wymaga mniej niz 1NF - kazda kolejna postac jest mniej restrykcyjna',
    ],
  ),
  Question(
    id: 15,
    question: 'Transakcje w bazach danych i ACID.',
    answer: '''Transakcja to grupa operacji traktowanych jako jedna niepodzielna calosc - albo wszystkie sie udaja, albo zadna.

Przyklad: Przelew bankowy
1. Odejmij 100zl z konta A
2. Dodaj 100zl do konta B
Obie operacje musza sie udac - inaczej pieniadze "znikna".

ACID - cztery wlasciwosci transakcji:

A - Atomicity (Atomowosc)
Transakcja jest niepodzielna - albo wszystko, albo nic.
Jesli cos sie nie uda, wszystko jest cofane (ROLLBACK).

C - Consistency (Spojnosc)
Baza przechodzi z jednego spojnego stanu do drugiego.
Wszystkie reguly (constraints) musza byc spelnione.

I - Isolation (Izolacja)
Transakcje nie widza swoich posrednich stanow.
Poziomy izolacji: Read Uncommitted, Read Committed, Repeatable Read, Serializable.

D - Durability (Trwalosc)
Po zatwierdzeniu (COMMIT) dane sa trwale zapisane.
Nawet awaria systemu nie powoduje utraty danych.

Komendy: BEGIN, COMMIT (zatwierdz), ROLLBACK (cofnij)''',
    category: 'Bazy danych',
    shortAnswer: 'ACID: Atomowosc (wszystko lub nic), Spojnosc (reguly), Izolacja (niezaleznosc), Trwalosc (dane zapisane po COMMIT)',
    wrongAnswers: [
      'ACID: Asynchronicznosc, Cache, Internet, Dane',
      'ACID dotyczy tylko baz NoSQL, nie relacyjnych',
      'Transakcje sluza tylko do odczytu danych, nie zapisu',
    ],
  ),
  Question(
    id: 16,
    question: 'Wyrozniki informacji i rodzaje skal pomiarowych.',
    answer: '''Skale pomiarowe okreslaja, jakie operacje mozna wykonywac na danych i jak je interpretowac.

Skala nominalna (nazewnicza):
- Tylko kategoryzacja, brak kolejnosci
- Przyklad: plec (M/K), kolor oczu, numer PESEL
- Operacje: rowne/rozne, zliczanie
- Statystyki: moda (wartosc najczestsza)

Skala porzadkowa (rangowa):
- Kategoryzacja + kolejnosc
- Brak stalych odstepow miedzy wartosciami
- Przyklad: oceny szkolne (2,3,4,5), poziom wyksztalcenia
- Operacje: rowne/rozne, wieksze/mniejsze
- Statystyki: moda, mediana

Skala interwalowa (przedzialowa):
- Porzadek + stale odstepy
- Brak absolutnego zera
- Przyklad: temperatura w Celsjuszach, rok kalendarzowy
- Operacje: dodawanie, odejmowanie
- Statystyki: moda, mediana, srednia

Skala stosunkowa (ilorazowa):
- Wszystko co interwalowa + absolutne zero
- Przyklad: wzrost, waga, wiek, temperatura w Kelvinach
- Operacje: wszystkie arytmetyczne, w tym dzielenie
- Statystyki: wszystkie + srednia geometryczna

Kolejne skale daja coraz wiecej mozliwosci analizy.''',
    category: 'Teoria',
    shortAnswer: 'Nominalna (kategorie), Porzadkowa (kolejnosc), Interwalowa (stale odstepy), Stosunkowa (zero absolutne)',
    wrongAnswers: [
      'Cyfrowa, Analogowa, Binarna, Hexadecymalna',
      'Wszystkie skale sa identyczne i pozwalaja na te same operacje',
      'Nominalna ma zero absolutne, Stosunkowa tylko kategoryzuje',
    ],
  ),
  Question(
    id: 17,
    question: 'Przestepstwa komputerowe.',
    answer: '''Przestepstwa komputerowe to czyny zabronione popelniane z uzyciem technologii informatycznych.

Kategorie przestepstw:

1. Hacking - nieautoryzowany dostep do systemow:
   - Wlamanie do sieci/komputera
   - Kradziez danych
   - Art. 267 KK (naruszenie tajemnicy korespondencji)

2. Malware - zlosliwe oprogramowanie:
   - Wirusy, trojany, ransomware
   - Art. 268a KK (niszczenie danych)

3. Phishing - wyludzanie danych:
   - Falszywe strony bankow
   - Oszukancze emaile

4. Oszustwa internetowe:
   - Falszywe sklepy
   - Wyludzenia na aukcjach
   - Art. 286 KK (oszustwo)

5. Kradziez tozsamosci:
   - Wykorzystanie cudzych danych
   - Zakladanie kont na cudze dane

6. Cyberterroryzm i ataki DDoS:
   - Ataki na infrastrukture krytyczna
   - Blokowanie serwerow

7. Piractwo komputerowe:
   - Nielegalne kopiowanie oprogramowania
   - Lamanie zabezpieczen (cracking)

8. CSAM - materialy przedstawiajace wykorzystywanie dzieci

Ochrona: firewalle, antywirusy, edukacja, silne hasla, MFA.''',
    category: 'Bezpieczenstwo',
    shortAnswer: 'Hacking, malware, phishing, oszustwa internetowe, kradziez tozsamosci, ataki DDoS, piractwo, CSAM',
    wrongAnswers: [
      'Programowanie, testowanie, debugowanie, wdrazanie',
      'Przestepstwa komputerowe dotycza tylko fizycznej kradiezy sprzetu',
      'Wszystkie dzialania w internecie sa legalne i dozwolone',
    ],
  ),
  Question(
    id: 18,
    question: 'Biometria.',
    answer: '''Biometria to nauka o mierzeniu i analizowaniu unikalnych cech czlowieka w celu identyfikacji lub weryfikacji tozsamosci.

Dlaczego biometria?

Tradycyjne metody uwierzytelniania maja wady:
- Haslo mozna zapomniec lub ukrasc
- Karte mozna zgubic
- PIN mozna podejrzec

Cech biometrycznych nie da sie zgubic - zawsze je masz przy sobie.

Rodzaje cech biometrycznych:

Cechy fizjologiczne (jak wygladasz):
- Odcisk palca - najpopularniejszy, w telefonach
- Teczowka oka - bardzo dokladna, lotniska
- Geometria twarzy - Face ID
- DNA - najdokladniejsze, ale wolne

Cechy behawioralne (jak sie zachowujesz):
- Sposob pisania na klawiaturze
- Chod
- Glos
- Podpis - dynamika pisania

Jak dziala system biometryczny?

1. Rejestracja - pobranie probki, utworzenie szablonu
2. Weryfikacja (1:1) - porownanie z jednym szablonem
3. Identyfikacja (1:N) - porownanie ze wszystkimi szablonami

Wskazniki jakosci:
- FAR (False Acceptance Rate) - wpuszczenie nieuprawnionego
- FRR (False Rejection Rate) - odrzucenie uprawnionego''',
    category: 'Bezpieczenstwo',
    shortAnswer: 'Identyfikacja po cechach fizycznych (odcisk, twarz, oko) lub behawioralnych (glos, chod); FAR i FRR jako miary jakosci',
    wrongAnswers: [
      'Biometria to nauka o robotach i automatyzacji',
      'Biometria wykorzystuje tylko hasla i kody PIN',
      'Biometria mierzy tylko temperature ciala czlowieka',
    ],
  ),
  Question(
    id: 19,
    question: 'Sztuczny neuron i sieci neuronowe.',
    answer: '''Sztuczny neuron to matematyczny model inspirowany biologicznym neuronem w mozgu.

Model sztucznego neuronu:

Wejscia (x1, x2...) -> Wagi (w1, w2...) -> Suma wazona + bias -> Funkcja aktywacji -> Wyjscie

Elementy:
- Wejscia - dane wejsciowe
- Wagi - waznosc kazdego wejscia, uczone podczas treningu
- Bias - stala przesuniecia
- Funkcja aktywacji - wprowadza nieliniowosc (ReLU, Sigmoid, Tanh)

Proces uczenia (backpropagation):
1. Forward pass - przepusc dane, oblicz wynik
2. Oblicz blad - porownaj z oczekiwanym
3. Backward pass - oblicz gradienty
4. Aktualizuj wagi w kierunku zmniejszajacym blad''',
    category: 'AI',
    shortAnswer: 'Neuron: wejscia, wagi, suma wazona, funkcja aktywacji; uczenie przez backpropagation i aktualizacje wag',
    wrongAnswers: [
      'Neuron to fizyczny uklad elektroniczny bez oprogramowania',
      'Sieci neuronowe nie wymagaja uczenia - dzialaja od razu',
      'Wagi sa stale i nie zmieniaja sie podczas treningu',
    ],
  ),
  Question(
    id: 20,
    question: 'Struktury sieci neuronowych.',
    answer: '''1. MLP (Multi-Layer Perceptron):
- Warstwy: wejsciowa -> ukryte -> wyjsciowa
- Kazdy neuron polaczony z kazdym w nastepnej warstwie
- Zastosowanie: klasyfikacja, regresja

2. CNN (Convolutional Neural Network):
- Filtry przesuwajace sie po obrazie
- Warstwy konwolucyjne + pooling
- Zastosowanie: obrazy, rozpoznawanie twarzy

3. RNN (Recurrent Neural Network):
- Ma pamiec - wyjscie zalezy od poprzednich wejsc
- LSTM, GRU - lepsze dla dlugich sekwencji
- Zastosowanie: tekst, mowa, szeregi czasowe

4. Transformer:
- Mechanizm uwagi (attention)
- Zastosowanie: ChatGPT, BERT, tlumaczenie

5. Autoenkoder:
- Enkoder (kompresja) + Dekoder (dekompresja)
- Zastosowanie: kompresja, usuwanie szumu

6. GAN:
- Generator tworzy falszywe dane
- Dyskryminator odroznia prawdziwe od falszywych
- Zastosowanie: generowanie obrazow''',
    category: 'AI',
    shortAnswer: 'MLP (klasyfikacja), CNN (obrazy), RNN/LSTM (sekwencje), Transformer (jezyk), GAN (generowanie)',
    wrongAnswers: [
      'Istnieje tylko jeden typ sieci neuronowej - MLP',
      'CNN sluzy do przetwarzania tekstu, RNN do obrazow',
      'GAN to siec bez uczenia, dziala na zasadzie regul',
    ],
  ),
  Question(
    id: 21,
    question: 'UML - Unified Modeling Language.',
    answer: '''UML to standardowy jezyk graficzny do modelowania systemow informatycznych.

Diagramy strukturalne (CO jest w systemie):
- Diagram klas - klasy, atrybuty, metody, relacje
- Diagram obiektow - instancje klas
- Diagram komponentow - moduly systemu
- Diagram wdrozenia - sprzet

Diagramy behawioralne (JAK dziala):
- Diagram przypadkow uzycia - co uzytkownik moze robic
- Diagram sekwencji - interakcje w czasie
- Diagram aktywnosci - przeplyw procesu
- Diagram stanow - stany obiektu i przejscia''',
    category: 'Inzynieria',
    shortAnswer: 'Jezyk graficzny; diagramy strukturalne (klas, komponentow) i behawioralne (sekwencji, przypadkow uzycia, aktywnosci)',
    wrongAnswers: [
      'UML to jezyk programowania podobny do Java',
      'UML sluzy tylko do tworzenia baz danych',
      'UML zawiera tylko jeden typ diagramu - diagram klas',
    ],
  ),
  Question(
    id: 22,
    question: 'Modele cyklu zycia oprogramowania.',
    answer: '''1. Kaskadowy (Waterfall):
Analiza -> Projektowanie -> Implementacja -> Testowanie -> Wdrozenie
- Fazy po kolei, brak powrotow
- Prosty, ale malo elastyczny

2. Spiralny:
- Cykle z analiza ryzyka
- Elastyczny, ale skomplikowany

3. Iteracyjno-przyrostowy:
- System budowany w przyrostach
- Po kazdej iteracji dzialajacy produkt

4. Agile (Scrum):
- Sprinty 2-4 tygodnie
- Daily stand-up, retrospektywy
- Elastycznosc, szybkie dostarczanie

5. Kanban:
- Wizualizacja na tablicy
- Limity WIP
- Ciagly przeplyw

6. DevOps:
- CI/CD - automatyczne testowanie i wdrazanie''',
    category: 'Inzynieria',
    shortAnswer: 'Kaskadowy (sekwencyjny), Spiralny (cykle z ryzykiem), Iteracyjny (przyrosty), Agile/Scrum (sprinty), Kanban (ciagly przeplyw)',
    wrongAnswers: [
      'Istnieje tylko model kaskadowy - inne sa nieuzywane',
      'Agile to model bez testowania i dokumentacji',
      'DevOps to model bez automatyzacji',
    ],
  ),
  Question(
    id: 23,
    question: 'Bezpieczenstwo systemow informatycznych.',
    answer: '''Triada CIA:
- Poufnosc - dane tylko dla uprawnionych
- Integralnosc - dane nie zmienione
- Dostepnosc - system dziala gdy potrzebny

Dodatkowe aspekty:
- Autentycznosc - pewnosc tozsamosci
- Niezaprzeczalnosc - nie mozna zaprzeczec akcji
- Rozliczalnosc - kto co zrobil

Mechanizmy ochrony:
- Kontrola dostepu (loginy, role)
- Szyfrowanie
- Firewall, IDS/IPS
- Kopie zapasowe
- Aktualizacje
- Szkolenia''',
    category: 'Bezpieczenstwo',
    shortAnswer: 'Triada CIA: Poufnosc, Integralnosc, Dostepnosc; mechanizmy: szyfrowanie, firewall, kontrola dostepu, kopie zapasowe',
    wrongAnswers: [
      'CIA to nazwa organizacji, nie ma zwiazku z bezpieczenstwem IT',
      'Bezpieczenstwo IT dotyczy tylko ochrony przed wirusami',
      'Dostepnosc oznacza, ze kazdy powinien miec dostep do wszystkich danych',
    ],
  ),
  Question(
    id: 24,
    question: 'Metody szacowania kosztow.',
    answer: '''1. COCOMO:
Naklad = a x (KLOC)^b
- Oparty na liniach kodu

2. Punkty funkcyjne:
- Liczymy funkcje systemu (wejscia, wyjscia, zapytania)
- Niezalezne od technologii

3. Metoda analogii:
- Porownanie z podobnym projektem

4. Delphi:
- Eksperci szacuja, dyskutuja, konsensus

5. PERT:
E = (Optymistyczny + 4xPrawdopodobny + Pesymistyczny) / 6''',
    category: 'Inzynieria',
    shortAnswer: 'COCOMO (linie kodu), Punkty funkcyjne (funkcje), Analogia (podobne projekty), Delphi (eksperci), PERT (3 scenariusze)',
    wrongAnswers: [
      'Koszty szacuje sie tylko intuicyjnie bez zadnych metod',
      'COCOMO to metoda testowania, nie szacowania',
      'Punkty funkcyjne licza tylko bledy w kodzie',
    ],
  ),
  Question(
    id: 25,
    question: 'Jezyk maszynowy.',
    answer: '''Jezyk maszynowy to ciagi bitow (0 i 1), ktore procesor wykonuje bezposrednio.

Charakterystyka:
- Specyficzny dla architektury (x86, ARM)
- Bardzo trudny dla czlowieka
- Najszybszy - bez tlumaczenia

Poziomy:
Jezyk wysokiego poziomu -> Asembler -> Jezyk maszynowy -> Procesor

Asembler uzywa mnemonikow (MOV, ADD, JMP) zamiast bitow.''',
    category: 'Programowanie',
    shortAnswer: 'Ciagi bitow (0 i 1) wykonywane bezposrednio przez procesor; specyficzny dla architektury, najszybszy',
    wrongAnswers: [
      'Jezyk maszynowy to Python lub Java',
      'Jezyk maszynowy jest uniwersalny dla wszystkich procesorow',
      'Jezyk maszynowy jest wolniejszy niz jezyki wysokiego poziomu',
    ],
  ),
  Question(
    id: 26,
    question: 'Jezyk Python.',
    answer: '''Zalety:
- Czytelna skladnia (wciecia zamiast {})
- Latwy do nauki
- Dynamiczne typowanie
- Bogaty ekosystem (NumPy, TensorFlow, Django)
- Wieloplatformowy

Ograniczenia:
- Wolniejszy niz C/C++
- GIL ogranicza wielowatkowosc
- Wieksze zuzycie pamieci
- Bledy typow w runtime

Zastosowania: Data Science, ML, web, automatyzacja''',
    category: 'Programowanie',
    shortAnswer: 'Interpretowany, dynamicznie typowany, czytelna skladnia; zastosowania: Data Science, ML, web, automatyzacja',
    wrongAnswers: [
      'Python jest kompilowany i statycznie typowany',
      'Python jest szybszy niz C++',
      'Python jest uzywany tylko do tworzenia gier',
    ],
  ),
  Question(
    id: 27,
    question: 'Kryptologia w informatyce.',
    answer: '''Szyfrowanie symetryczne:
- Ten sam klucz do szyfrowania i deszyfrowania
- Szybkie (AES, ChaCha20)

Szyfrowanie asymetryczne:
- Klucz publiczny (szyfrowanie) i prywatny (deszyfrowanie)
- Wolniejsze, ale bezpieczniejsza wymiana kluczy (RSA, ECC)

Zastosowania:
- HTTPS, VPN, email
- Podpisy cyfrowe, certyfikaty
- Szyfrowanie dyskow
- Kryptowaluty
- Hashe hasel (bcrypt)''',
    category: 'Bezpieczenstwo',
    shortAnswer: 'Symetryczne (jeden klucz, szybkie - AES); Asymetryczne (klucz publiczny/prywatny, bezpieczniejsze - RSA)',
    wrongAnswers: [
      'Szyfrowanie symetryczne uzywa dwoch kluczy',
      'RSA to szyfrowanie symetryczne',
      'Kryptografia nie jest uzywana w HTTPS',
    ],
  ),
  Question(
    id: 28,
    question: 'MFA - uwierzytelnianie wieloskladnikowe.',
    answer: '''Trzy kategorie:
1. Cos, co WIESZ - haslo, PIN
2. Cos, co MASZ - telefon, token
3. Cos, czym JESTES - biometria

Metody:
- Kod SMS (niezalecany - SIM swap)
- Aplikacja authenticator (zalecany)
- Klucz sprzetowy (najlepszy)

MFA chroni nawet gdy haslo zostanie skradzione.''',
    category: 'Bezpieczenstwo',
    shortAnswer: 'Laczenie: cos co WIESZ (haslo), cos co MASZ (telefon), cos czym JESTES (biometria); chroni przy kradziezy hasla',
    wrongAnswers: [
      'MFA to uzywanie bardzo dlugiego hasla',
      'MFA wymaga tylko jednego skladnika uwierzytelnienia',
      'MFA jest mniej bezpieczne niz samo haslo',
    ],
  ),
  Question(
    id: 29,
    question: 'Transmisja danych.',
    answer: '''Kanaly przewodowe:
- Skretka (Ethernet) - do 10 Gbps, 100m
- Swiatlowod - najszybszy, duze odleglosci

Kanaly bezprzewodowe:
- Wi-Fi - sieci lokalne
- Bluetooth - krotki zasieg
- 4G/5G - internet mobilny

Metody:
- Simplex/Half-duplex/Full-duplex
- Synchroniczna/Asynchroniczna
- Szeregowa/Rownlegla''',
    category: 'Sieci',
    shortAnswer: 'Przewodowe: skretka, swiatlowod; Bezprzewodowe: Wi-Fi, Bluetooth, 4G/5G; tryby: simplex, half/full-duplex',
    wrongAnswers: [
      'Wi-Fi i Bluetooth to transmisja przewodowa',
      'Swiatlowod jest wolniejszy niz skretka',
      'Simplex oznacza transmisje w obie strony jednoczesnie',
    ],
  ),
  Question(
    id: 30,
    question: 'Metody zarzadzania projektem.',
    answer: '''Tradycyjne:
- PRINCE2 - 7 zasad, 7 tematow, 7 procesow
- PMBOK - 5 grup procesow, 10 obszarow wiedzy

Zwinne:
- Scrum - sprinty, daily, retrospektywy
- Kanban - tablica, limity WIP

Narzedzia:
- Diagram Gantta
- PERT/CPM (sciezka krytyczna)
- Macierz RACI
- Burndown chart

Trojkat projektowy: ZAKRES - CZAS - KOSZT''',
    category: 'Inzynieria',
    shortAnswer: 'Tradycyjne: PRINCE2, PMBOK; Zwinne: Scrum (sprinty), Kanban; Trojkat: zakres-czas-koszt',
    wrongAnswers: [
      'Scrum to metoda tradycyjna, PRINCE2 to metoda zwinna',
      'Zarzadzanie projektem nie wymaga planowania',
      'Kanban to narzedzie do pisania kodu',
    ],
  ),
  Question(
    id: 31,
    question: 'Algorytmy sortowania.',
    answer: '''Proste algorytmy O(n^2):

1. Bubble Sort - porownuje sasiednie elementy, zamienia jezeli w zlej kolejnosci
2. Selection Sort - znajduje minimum, wstawia na poczatek
3. Insertion Sort - wstawia element w odpowiednie miejsce posortowanej czesci

Szybkie algorytmy O(n log n):

4. Merge Sort - dziel i zwyciezaj, scala posortowane polowki
5. Quick Sort - pivot, elementy mniejsze na lewo, wieksze na prawo
6. Heap Sort - buduje kopiec, zdejmuje maksimum

Specjalne:
7. Counting Sort - O(n+k), dla liczb z ograniczonego zakresu
8. Radix Sort - sortuje cyfra po cyfrze

Stabilnosc - czy zachowuje kolejnosc rownych elementow:
Stabilne: Merge, Insertion, Bubble
Niestabilne: Quick, Heap, Selection''',
    category: 'Algorytmy',
    shortAnswer: 'Proste O(n^2): Bubble, Selection, Insertion; Szybkie O(n log n): Merge, Quick, Heap; stabilne: Merge, Insertion',
    wrongAnswers: [
      'Bubble Sort jest najszybszy - O(1)',
      'Quick Sort jest zawsze wolniejszy niz Bubble Sort',
      'Wszystkie algorytmy sortowania maja zlozonosc O(n)',
    ],
  ),
  Question(
    id: 32,
    question: 'Algorytmy wyszukiwania.',
    answer: '''Wyszukiwanie liniowe:
- Sprawdza element po elemencie od poczatku
- Zlozonosc: O(n)
- Dziala na nieposortowanych danych
- Proste, ale wolne dla duzych zbiorow

Wyszukiwanie binarne:
- Wymaga posortowanych danych
- Dzieli zbior na pol, porownuje ze srodkiem
- Zlozonosc: O(log n)
- Bardzo szybkie, ale wymaga sortowania

Algorytm:
1. Porownaj szukany element ze srodkowym
2. Jezeli rowny - znaleziono
3. Jezeli mniejszy - szukaj w lewej polowie
4. Jezeli wiekszy - szukaj w prawej polowie
5. Powtarzaj az znajdziesz lub zbior pusty

Drzewa wyszukiwan:
- BST (Binary Search Tree) - O(log n) srednia
- AVL, Red-Black - zbalansowane, gwarantuja O(log n)
- B-tree - uzywane w bazach danych

Hash table:
- O(1) srednia zlozonosc
- Funkcja hashujaca mapuje klucz na indeks''',
    category: 'Algorytmy',
    shortAnswer: 'Liniowe O(n): po kolei; Binarne O(log n): wymaga sortowania, dzieli na pol; Hash O(1): funkcja hashujaca',
    wrongAnswers: [
      'Wyszukiwanie binarne dziala na nieposortowanych danych',
      'Wyszukiwanie liniowe jest szybsze niz binarne',
      'Hash table ma zlozonosc O(n^2)',
    ],
  ),
  Question(
    id: 33,
    question: 'Rekurencja.',
    answer: '''Rekurencja to technika, w ktorej funkcja wywoluje sama siebie.

Elementy rekurencji:
1. Przypadek bazowy - warunek zakonczenia, bez niego nieskonczona petla
2. Przypadek rekurencyjny - wywolanie siebie z "mniejszym" problemem

Klasyczne przyklady:
- Silnia: n! = n * (n-1)!; 0! = 1
- Fibonacci: F(n) = F(n-1) + F(n-2); F(0)=0, F(1)=1
- Wyszukiwanie binarne
- Przeglądanie drzew

Zalety:
- Elegancki, czytelny kod
- Naturalne dla problemow "dziel i zwyciezaj"

Wady:
- Zuzycie stosu (ryzyko stack overflow)
- Wolniejsze niz iteracja
- Trudniejsze debugowanie

Optymalizacja - rekurencja ogonowa (tail recursion):
Kompilator moze zamienic na iteracje, jesli rekurencyjne wywolanie jest ostatnia operacja.

Memoizacja - zapamietywanie wynikow, unika powtornych obliczen (np. Fibonacci).''',
    category: 'Algorytmy',
    shortAnswer: 'Funkcja wywoluje sama siebie; wymaga przypadku bazowego i rekurencyjnego; ryzyko stack overflow',
    wrongAnswers: [
      'Rekurencja nie wymaga warunku zakonczenia',
      'Rekurencja jest zawsze szybsza niz iteracja',
      'Rekurencja to petla for lub while',
    ],
  ),
  Question(
    id: 34,
    question: 'Drzewa binarne i ich zastosowania.',
    answer: '''Drzewo binarne to struktura, gdzie kazdy wezel ma maksymalnie 2 dzieci (lewe i prawe).

Rodzaje:
- Pelne - kazdy wezel ma 0 lub 2 dzieci
- Kompletne - wszystkie poziomy wypelnione, ostatni od lewej
- Zrownowazone - roznica wysokosci poddrzew <= 1

BST (Binary Search Tree):
- Lewe poddrzewo < rodzic < prawe poddrzewo
- Wyszukiwanie, wstawianie, usuwanie: O(log n) srednia
- W najgorszym przypadku (lista): O(n)

Zbalansowane BST:
- AVL - balansowanie po kazdej operacji
- Red-Black - mniej scisle, uzywane w map/set
- Gwarantuja O(log n) w kazdym przypadku

Kopiec (Heap):
- Max-heap: rodzic >= dzieci
- Min-heap: rodzic <= dzieci
- Implementacja kolejki priorytetowej

Zastosowania:
- Bazy danych (indeksy B-tree)
- Slowniki i mapy
- Algorytmy kompresji (Huffman)
- Systemy plikow''',
    category: 'Algorytmy',
    shortAnswer: 'Wezel z max 2 dzieci; BST: lewe < rodzic < prawe, O(log n); zastosowania: indeksy, slowniki, kopce',
    wrongAnswers: [
      'Drzewo binarne musi miec dokladnie 2 dzieci w kazdym wezle',
      'BST przechowuje elementy w losowej kolejnosci',
      'Drzewa binarne sa wolniejsze niz listy we wszystkich operacjach',
    ],
  ),
  Question(
    id: 35,
    question: 'Grafy i algorytmy grafowe.',
    answer: '''Graf to zbior wierzcholkow polaczonych krawedziami.

Rodzaje:
- Skierowany/Nieskierowany - krawedz ma kierunek lub nie
- Wazony - krawedzie maja wagi (koszty)
- Cykliczny/Acykliczny - czy zawiera cykle

Reprezentacje:
- Macierz sasiedztwa - tablica 2D, O(V^2) pamiec
- Lista sasiedztwa - listy sasiadow, O(V+E) pamiec

Podstawowe algorytmy przechodzenia:
- BFS (Breadth-First Search) - wszerz, kolejka, najkrotsza sciezka w niewazonym
- DFS (Depth-First Search) - w glab, stos/rekurencja, wykrywanie cykli

Najkrotsza sciezka:
- Dijkstra - O((V+E)log V), nieujemne wagi
- Bellman-Ford - O(VE), dopuszcza ujemne wagi
- Floyd-Warshall - O(V^3), wszystkie pary

Minimalne drzewo rozpinajace (MST):
- Kruskal - sortuj krawedzie, union-find
- Prim - rozrastaj drzewo od wierzcholka

Zastosowania: nawigacja GPS, sieci spolecznosciowe, routing.''',
    category: 'Algorytmy',
    shortAnswer: 'Wierzcholki + krawedzie; BFS (wszerz), DFS (w glab); Dijkstra (najkrotsza sciezka); zastosowania: GPS, sieci',
    wrongAnswers: [
      'Graf to to samo co drzewo binarne',
      'BFS uzywa stosu, DFS uzywa kolejki',
      'Dijkstra dziala tylko dla grafow z ujemnymi wagami',
    ],
  ),
  Question(
    id: 36,
    question: 'Wzorce projektowe.',
    answer: '''Wzorce projektowe to sprawdzone rozwiazania czestych problemow w projektowaniu oprogramowania.

Kreacyjne (tworzenie obiektow):
- Singleton - tylko jedna instancja klasy
- Factory Method - deleguje tworzenie do podklas
- Abstract Factory - rodziny powizanych obiektow
- Builder - krok po kroku buduje zlozony obiekt

Strukturalne (kompozycja):
- Adapter - dopasowuje interfejs
- Decorator - dodaje funkcjonalnosc dynamicznie
- Facade - upraszcza zlozony podsystem
- Proxy - zastepca kontrolujacy dostep

Behawioralne (komunikacja):
- Observer - powiadamianie o zmianach
- Strategy - wymienne algorytmy
- Command - enkapsulacja zadania jako obiekt
- Iterator - sekwencyjny dostep do kolekcji

Zasady SOLID:
S - Single Responsibility
O - Open/Closed
L - Liskov Substitution
I - Interface Segregation
D - Dependency Inversion''',
    category: 'Programowanie',
    shortAnswer: 'Kreacyjne (Singleton, Factory); Strukturalne (Adapter, Decorator); Behawioralne (Observer, Strategy); zasady SOLID',
    wrongAnswers: [
      'Wzorce projektowe to szablony graficzne UI',
      'Singleton pozwala na wiele instancji klasy',
      'Observer sluzy do tworzenia obiektow',
    ],
  ),
  Question(
    id: 37,
    question: 'Testowanie oprogramowania.',
    answer: '''Poziomy testowania:

1. Testy jednostkowe (unit tests):
- Testuja pojedyncze funkcje/metody
- Izolowane, szybkie, automatyczne
- Frameworki: JUnit, pytest, Jest

2. Testy integracyjne:
- Testuja wspolprace modulow
- Wykrywaja problemy interfejsow

3. Testy systemowe:
- Caly system, wymagania funkcjonalne
- Srodowisko zblizone do produkcyjnego

4. Testy akceptacyjne (UAT):
- Uzytkownik sprawdza czy spelnia wymagania

Rodzaje testow:
- Bialej skrzynki - znajomosc kodu, testuje sciezki
- Czarnej skrzynki - bez znajomosci kodu, testuje wejscia/wyjscia
- Regresyjne - czy nowy kod nie zepsul starego
- Wydajnosciowe - obciazenie, stress testy

TDD (Test-Driven Development):
1. Napisz test (red)
2. Napisz kod zeby przeszedl (green)
3. Refaktoryzuj (refactor)''',
    category: 'Inzynieria',
    shortAnswer: 'Poziomy: jednostkowe, integracyjne, systemowe, akceptacyjne; typy: biala/czarna skrzynka, regresyjne; TDD: test-kod-refaktor',
    wrongAnswers: [
      'Testowanie to tylko reczne klikanie w aplikacji',
      'Testy jednostkowe testuja caly system naraz',
      'TDD oznacza pisanie testow po zakonczeniu projektu',
    ],
  ),
  Question(
    id: 38,
    question: 'Wirtualizacja i konteneryzacja.',
    answer: '''Wirtualizacja:

Tworzenie wirtualnych wersji zasobow (serwer, OS, siec).

Hypervisor (nadzorca):
- Typ 1 (bare-metal): bezposrednio na sprzecie (VMware ESXi, Hyper-V)
- Typ 2 (hosted): na systemie operacyjnym (VirtualBox, VMware Workstation)

Maszyna wirtualna (VM):
- Pelny system operacyjny
- Izolacja na poziomie sprzetu
- Wiecej zasobow, wolniejszy start

Konteneryzacja:

Lzejsza alternatywa - wspoldzieli jadro systemu.

Docker:
- Kontener = aplikacja + zaleznosci w pakiecie
- Obraz = szablon kontenera (Dockerfile)
- Szybki start, maly rozmiar
- Docker Hub - repozytorium obrazow

Kubernetes (K8s):
- Orkiestracja kontenerow
- Skalowanie, load balancing, self-healing
- Pods, Services, Deployments

Roznica: VM wirtualizuje sprzet, kontener wirtualizuje OS.''',
    category: 'Systemy',
    shortAnswer: 'VM: pelny OS, hypervisor, wiecej zasobow; Kontenery (Docker): wspoldzielone jadro, lekkie, szybkie; Kubernetes: orkiestracja',
    wrongAnswers: [
      'Kontener to to samo co maszyna wirtualna',
      'Docker wymaga osobnego systemu operacyjnego dla kazdego kontenera',
      'Wirtualizacja jest szybsza niz konteneryzacja',
    ],
  ),
  Question(
    id: 39,
    question: 'Cloud computing - modele uslug.',
    answer: '''Cloud computing to dostarczanie zasobow IT przez internet na zadanie.

Modele uslug (od najwiekszej do najmniejszej kontroli):

IaaS (Infrastructure as a Service):
- Infrastruktura: serwery, sieci, storage
- Uzytkownik zarzadza OS i aplikacjami
- Przyklady: AWS EC2, Azure VMs, Google Compute

PaaS (Platform as a Service):
- Platforma do tworzenia aplikacji
- Dostawca zarzadza infrastruktura i OS
- Przyklady: Heroku, Google App Engine, Azure App Service

SaaS (Software as a Service):
- Gotowa aplikacja przez przegladarke
- Dostawca zarzadza wszystkim
- Przyklady: Gmail, Salesforce, Microsoft 365

FaaS (Function as a Service) / Serverless:
- Wykonywanie funkcji na zadanie
- Platnosc za czas wykonania
- Przyklady: AWS Lambda, Azure Functions

Modele wdrozenia:
- Public cloud - wspoldzielone zasoby
- Private cloud - dedykowane dla organizacji
- Hybrid cloud - polaczenie obu''',
    category: 'Systemy',
    shortAnswer: 'IaaS (infrastruktura), PaaS (platforma), SaaS (aplikacja), FaaS (funkcje); wdrozenie: public/private/hybrid',
    wrongAnswers: [
      'SaaS daje najwieksza kontrole, IaaS najmniejsza',
      'Cloud computing wymaga fizycznego serwera u uzytkownika',
      'Wszystkie modele chmury sa identyczne',
    ],
  ),
  Question(
    id: 40,
    question: 'API - Application Programming Interface.',
    answer: '''API to interfejs umozliwiajacy komunikacje miedzy programami.

Rodzaje API:

REST (Representational State Transfer):
- Najpopularniejszy styl dla web API
- Uzywa HTTP (GET, POST, PUT, DELETE)
- Bezstanowy - kazde zadanie niezalezne
- Zasoby identyfikowane przez URL
- Format: zwykle JSON

SOAP (Simple Object Access Protocol):
- Starszy, bardziej formalny
- Bazuje na XML
- Wbudowane bezpieczenstwo (WS-Security)
- Uzywany w enterprise

GraphQL:
- Klient okresla dokladnie jakie dane chce
- Jeden endpoint zamiast wielu
- Unika over-fetching i under-fetching

gRPC:
- Szybki, binarny protokol (Protocol Buffers)
- Dwukierunkowe streaming
- Uzywany w mikroserwisach

Elementy REST API:
- Endpoint - URL zasobu
- Metody HTTP - akcje na zasobie
- Headers - metadane (autoryzacja, content-type)
- Body - dane (JSON)
- Status codes - 200 OK, 404 Not Found, 500 Error''',
    category: 'Programowanie',
    shortAnswer: 'Interfejs komunikacji programow; REST (HTTP, JSON), SOAP (XML), GraphQL (elastyczne zapytania), gRPC (binarny)',
    wrongAnswers: [
      'API to jezyk programowania',
      'REST wymaga formatu XML, SOAP uzywa JSON',
      'API sluzy tylko do wyswietlania stron www',
    ],
  ),
  Question(
    id: 41,
    question: 'Systemy kontroli wersji.',
    answer: '''System kontroli wersji (VCS) sluzy do sledzenia zmian w kodzie i wspolpracy.

Git - najpopularniejszy rozproszony VCS:

Podstawowe pojecia:
- Repository (repo) - katalog z historia zmian
- Commit - zapisana wersja zmian
- Branch - rownolegia linia rozwoju
- Merge - laczenie galezi
- Clone - kopia repozytorium
- Pull/Push - pobieranie/wysylanie zmian

Workflow:
1. git clone - pobierz repo
2. git branch feature - utworz galaz
3. git checkout feature - przelacz sie
4. Edytuj pliki
5. git add . - dodaj do staging
6. git commit -m "opis" - zapisz zmiany
7. git push - wyslij na serwer
8. Pull Request - prosba o merge

Platformy:
- GitHub - najpopularniejsza, open source
- GitLab - CI/CD wbudowane
- Bitbucket - integracja z Atlassian

Dobre praktyki:
- Male, czeste commity
- Opisowe wiadomosci commitow
- Feature branches
- Code review przed merge''',
    category: 'Programowanie',
    shortAnswer: 'Git: rozproszony VCS; commit (zapis), branch (galaz), merge (laczenie), pull/push; platformy: GitHub, GitLab',
    wrongAnswers: [
      'Git to platforma internetowa, nie narzedzie',
      'Kontrola wersji sluzy tylko do backupu',
      'Branch oznacza usuwanie kodu',
    ],
  ),
  Question(
    id: 42,
    question: 'Architektura mikroserwisow.',
    answer: '''Architektura mikroserwisow dzieli aplikacje na male, niezalezne uslugi.

Charakterystyka:
- Kazdy serwis ma jedna odpowiedzialnosc
- Niezalezne wdrazanie i skalowanie
- Komunikacja przez API (REST, gRPC, kolejki)
- Rozne technologie w roznych serwisach
- Wlasna baza danych dla kazdego serwisu

Zalety:
- Latwe skalowanie wybranych czesci
- Niezalezne zespoly
- Odporne na awarie (izolacja)
- Elastycznosc technologiczna

Wady:
- Zlozona komunikacja sieciowa
- Trudniejsze debugowanie
- Potrzeba orkiestracji (Kubernetes)
- Latencja miedzy serwisami

Wzorce:
- API Gateway - jeden punkt wejscia
- Service Discovery - automatyczne znajdowanie serwisow
- Circuit Breaker - obsluga awarii
- Saga - rozproszone transakcje

Monolit vs Mikroserwisy:
Monolit prostszy na start, mikroserwisy lepsze dla duzych systemow.''',
    category: 'Programowanie',
    shortAnswer: 'Male niezalezne uslugi, komunikacja przez API; zalety: skalowanie, izolacja; wady: zlozonosc, debugowanie',
    wrongAnswers: [
      'Mikroserwisy to jedna duza aplikacja',
      'Mikroserwisy musza uzywac tej samej bazy danych',
      'Mikroserwisy sa prostsze niz monolit',
    ],
  ),
  Question(
    id: 43,
    question: 'SQL - podstawowe operacje.',
    answer: '''SQL (Structured Query Language) - jezyk do zarzadzania bazami danych.

Pobieranie danych (SELECT):
SELECT kolumna1, kolumna2 FROM tabela
WHERE warunek
ORDER BY kolumna ASC/DESC
LIMIT 10;

Wstawianie (INSERT):
INSERT INTO tabela (kol1, kol2) VALUES (wart1, wart2);

Aktualizacja (UPDATE):
UPDATE tabela SET kolumna = wartosc WHERE warunek;

Usuwanie (DELETE):
DELETE FROM tabela WHERE warunek;

Laczenie tabel (JOIN):
- INNER JOIN - tylko pasujace
- LEFT JOIN - wszystko z lewej + pasujace z prawej
- RIGHT JOIN - wszystko z prawej + pasujace z lewej
- FULL JOIN - wszystko z obu

Agregacje:
COUNT, SUM, AVG, MIN, MAX
GROUP BY - grupowanie
HAVING - warunek na grupach

DDL (definiowanie):
CREATE TABLE, ALTER TABLE, DROP TABLE

Indeksy:
CREATE INDEX - przyspieszaja wyszukiwanie''',
    category: 'Bazy danych',
    shortAnswer: 'SELECT (pobieranie), INSERT (wstawianie), UPDATE (zmiana), DELETE (usuwanie); JOIN (laczenie), GROUP BY (grupowanie)',
    wrongAnswers: [
      'SQL to jezyk programowania obiektowego',
      'DELETE sluzy do pobierania danych',
      'JOIN sluzy do usuwania tabel',
    ],
  ),
  Question(
    id: 44,
    question: 'NoSQL - rodzaje baz danych.',
    answer: '''NoSQL (Not Only SQL) - bazy nie-relacyjne, dla duzych danych i elastycznych schematow.

Rodzaje:

1. Dokumentowe:
- Przechowuja dokumenty (JSON, BSON)
- Elastyczny schemat
- Przyklady: MongoDB, CouchDB
- Zastosowania: CMS, katalogi produktow

2. Klucz-wartosc:
- Najprostsza forma - klucz mapuje na wartosc
- Bardzo szybkie odczyty/zapisy
- Przyklady: Redis, DynamoDB
- Zastosowania: cache, sesje

3. Kolumnowe:
- Dane przechowywane w kolumnach, nie wierszach
- Szybkie agregacje na kolumnach
- Przyklady: Cassandra, HBase
- Zastosowania: analityka, big data

4. Grafowe:
- Wierzcholki i krawedzie
- Efektywne zapytania o relacje
- Przyklady: Neo4j, Amazon Neptune
- Zastosowania: sieci spolecznosciowe, rekomendacje

Theorem CAP:
W systemie rozproszonym mozna miec max 2 z 3:
- Consistency, Availability, Partition tolerance''',
    category: 'Bazy danych',
    shortAnswer: 'Dokumentowe (MongoDB), Klucz-wartosc (Redis), Kolumnowe (Cassandra), Grafowe (Neo4j); CAP: max 2 z 3 cech',
    wrongAnswers: [
      'NoSQL oznacza brak jakichkolwiek zapytan',
      'Wszystkie bazy NoSQL sa identyczne',
      'NoSQL przechowuje dane tylko w tabelach jak SQL',
    ],
  ),
  Question(
    id: 45,
    question: 'Cyberbezpieczenstwo - ataki i ochrona.',
    answer: '''Popularne ataki:

1. Phishing - falszywe strony/emaile wyludzajace dane
2. Malware - wirusy, trojany, ransomware
3. SQL Injection - wstrzykniecie kodu SQL w formularz
4. XSS (Cross-Site Scripting) - wstrzykniecie JavaScript
5. DDoS - przeciazenie serwera zadaniami
6. Man-in-the-Middle - przechwytywanie komunikacji
7. Brute Force - zgadywanie hasel
8. Social Engineering - manipulacja ludzmi

Mechanizmy ochrony:

Sieciowe:
- Firewall - filtrowanie ruchu
- IDS/IPS - wykrywanie/blokowanie intruzow
- VPN - szyfrowany tunel
- WAF - firewall dla aplikacji webowych

Aplikacyjne:
- Walidacja wejscia (sanityzacja)
- Prepared statements (SQL injection)
- HTTPS - szyfrowanie polaczenia
- CORS - kontrola cross-origin

Organizacyjne:
- Szkolenia pracownikow
- Polityki bezpieczenstwa
- Kopie zapasowe
- Plan reagowania na incydenty''',
    category: 'Bezpieczenstwo',
    shortAnswer: 'Ataki: phishing, malware, SQL injection, XSS, DDoS; ochrona: firewall, IDS/IPS, szyfrowanie, walidacja wejscia',
    wrongAnswers: [
      'Firewall chroni przed wszystkimi atakami',
      'HTTPS nie ma zwiazku z bezpieczenstwem',
      'SQL injection to metoda ochrony bazy danych',
    ],
  ),
  Question(
    id: 46,
    question: 'Big Data - charakterystyka i technologie.',
    answer: '''Big Data to zbior danych zbyt duzy lub zlozony dla tradycyjnych metod przetwarzania.

Charakterystyka 5V:
1. Volume - ogromna ilosc danych (TB, PB)
2. Velocity - szybkosc napływu danych
3. Variety - roznorodnosc formatow
4. Veracity - niepewnosc, jakosc danych
5. Value - wartosc biznesowa

Technologie:

Przechowywanie:
- HDFS - rozproszony system plikow
- Amazon S3 - object storage
- Data Lake - surowe dane w roznych formatach

Przetwarzanie:
- Hadoop MapReduce - batch processing
- Apache Spark - szybszy, w pamieci
- Apache Flink - stream processing

Bazy danych:
- Cassandra - kolumnowa, skalowalna
- MongoDB - dokumentowa
- HBase - na HDFS

Analityka:
- Apache Hive - SQL na Hadoop
- Presto - szybkie zapytania
- Tableau, PowerBI - wizualizacja

Machine Learning:
- MLlib (Spark), TensorFlow, PyTorch''',
    category: 'Systemy',
    shortAnswer: '5V: Volume, Velocity, Variety, Veracity, Value; technologie: Hadoop, Spark, HDFS, Cassandra',
    wrongAnswers: [
      'Big Data to dane o rozmiarze ponizej 1 MB',
      'Hadoop sluzy tylko do przechowywania plikow tekstowych',
      'Big Data nie wymaga specjalnych technologii',
    ],
  ),
  Question(
    id: 47,
    question: 'Machine Learning - uczenie maszynowe.',
    answer: '''Machine Learning to dziedzina AI, gdzie algorytmy ucza sie z danych bez jawnego programowania.

Rodzaje uczenia:

1. Nadzorowane (Supervised):
- Dane z etykietami (input -> output)
- Klasyfikacja: spam/nie-spam, rozpoznawanie obrazow
- Regresja: przewidywanie ceny, wartosci ciaglej
- Algorytmy: regresja liniowa, drzewa decyzyjne, SVM, sieci neuronowe

2. Nienadzorowane (Unsupervised):
- Dane bez etykiet
- Klasteryzacja: grupowanie podobnych (K-means)
- Redukcja wymiarow: PCA
- Wykrywanie anomalii

3. Ze wzmocnieniem (Reinforcement):
- Agent uczy sie przez interakcje ze srodowiskiem
- Nagrody i kary
- Gry, robotyka, samochody autonomiczne

Proces ML:
1. Zbieranie danych
2. Czyszczenie i przygotowanie
3. Wybor modelu
4. Trening na zbiorze treningowym
5. Walidacja na zbiorze testowym
6. Strojenie hiperparametrow
7. Wdrozenie (deployment)''',
    category: 'AI',
    shortAnswer: 'Nadzorowane (z etykietami), Nienadzorowane (bez etykiet), Ze wzmocnieniem (nagrody); proces: dane-trening-walidacja-wdrozenie',
    wrongAnswers: [
      'ML wymaga recznie pisanych regul dla kazdego przypadku',
      'Uczenie nadzorowane nie potrzebuje etykiet',
      'Machine Learning dziala bez danych',
    ],
  ),
  Question(
    id: 48,
    question: 'Jezyki skryptowe vs kompilowane.',
    answer: '''Jezyki kompilowane:

Kod zrodlowy -> Kompilator -> Kod maszynowy -> Wykonanie

- Kompilacja przed uruchomieniem
- Szybsze wykonanie
- Bledy wykrywane podczas kompilacji
- Plik wykonywalny specyficzny dla platformy
- Przyklady: C, C++, Rust, Go

Jezyki interpretowane/skryptowe:

Kod zrodlowy -> Interpreter -> Wykonanie (linia po linii)

- Bez etapu kompilacji
- Wolniejsze wykonanie
- Bledy wykrywane w runtime
- Wieloplatformowe (potrzebny interpreter)
- Przyklady: Python, JavaScript, Ruby, PHP

Jezyki hybrydowe:

Kompilacja do bytecode -> Maszyna wirtualna

- Java: kompilacja do bytecode -> JVM
- C#: kompilacja do IL -> CLR (.NET)
- Python: kompilacja do .pyc -> Python VM

Porownanie:
| Cecha | Kompilowane | Interpretowane |
|-------|-------------|----------------|
| Szybkosc | Szybsze | Wolniejsze |
| Bledy | Przy kompilacji | W runtime |
| Przenosznosc | Nizsza | Wyzsza |
| Debugowanie | Trudniejsze | Latwiejsze |''',
    category: 'Programowanie',
    shortAnswer: 'Kompilowane (C++): szybkie, bledy przy kompilacji; Interpretowane (Python): wolniejsze, bledy w runtime, przenoszne',
    wrongAnswers: [
      'Python jest jezykiem kompilowanym',
      'Jezyki kompilowane sa wolniejsze od interpretowanych',
      'C++ wymaga interpretera do uruchomienia',
    ],
  ),
  Question(
    id: 49,
    question: 'Protokoly warstwy aplikacji.',
    answer: '''HTTP/HTTPS (port 80/443):
- Przesylanie stron www
- Request-Response
- Metody: GET, POST, PUT, DELETE
- HTTPS = HTTP + TLS (szyfrowanie)

FTP (port 21):
- Transfer plikow
- Osobny kanal danych i kontrolny
- SFTP/FTPS - bezpieczne wersje

SMTP (port 25/587):
- Wysylanie emaili
- POP3 (110) / IMAP (143) - odbieranie

DNS (port 53):
- Tlumaczenie nazw na IP
- www.google.com -> 142.250.x.x
- UDP dla zapytan, TCP dla transferu stref

DHCP (port 67/68):
- Automatyczne przydzielanie IP
- Discover -> Offer -> Request -> Acknowledge

SSH (port 22):
- Bezpieczny zdalny dostep
- Szyfrowana konsola
- SCP/SFTP - bezpieczny transfer plikow

Telnet (port 23):
- Zdalny dostep, nieszyfrowany
- Zastapiony przez SSH

SNMP:
- Zarzadzanie urzadzeniami sieciowymi''',
    category: 'Sieci',
    shortAnswer: 'HTTP/S (www), FTP (pliki), SMTP/POP3/IMAP (email), DNS (nazwy->IP), DHCP (przydzielanie IP), SSH (zdalny dostep)',
    wrongAnswers: [
      'HTTP sluzy do wysylania emaili',
      'DNS przydziela adresy IP urzadzeniom',
      'SSH nie szyfruje polaczenia',
    ],
  ),
  Question(
    id: 50,
    question: 'RODO - ochrona danych osobowych.',
    answer: '''RODO (GDPR) - Rozporzadzenie o Ochronie Danych Osobowych, obowiazuje od 2018.

Dane osobowe:
Wszystko co identyfikuje osobe: imie, email, IP, cookie, dane biometryczne.

Podstawowe zasady:
1. Zgodnosc z prawem - musi byc podstawa prawna
2. Minimalizacja - tylko niezbedne dane
3. Ograniczenie celu - tylko do podanego celu
4. Prawidlowosc - dane aktualne
5. Ograniczenie przechowywania - nie dluzej niz trzeba
6. Integralnosc i poufnosc - bezpieczenstwo

Prawa osob:
- Prawo dostepu do swoich danych
- Prawo do sprostowania
- Prawo do usuniecia ("prawo do bycia zapomnianym")
- Prawo do przenoszenia danych
- Prawo do sprzeciwu

Role:
- Administrator danych - decyduje o celach przetwarzania
- Procesor - przetwarza w imieniu administratora
- IOD (DPO) - Inspektor Ochrony Danych

Kary:
Do 20 mln EUR lub 4% rocznego obrotu.

Dla IT: privacy by design, pseudonimizacja, szyfrowanie, zgody, polityki prywatnosci.''',
    category: 'Bezpieczenstwo',
    shortAnswer: 'Ochrona danych osobowych; prawa: dostep, usuniecie, przenoszenie; zasady: minimalizacja, ograniczenie celu; kary do 20 mln EUR',
    wrongAnswers: [
      'RODO dotyczy tylko firm w USA',
      'RODO pozwala na dowolne przetwarzanie danych',
      'RODO nie przewiduje zadnych kar',
    ],
  ),
];

final List<String> categories = [
  'Wszystkie',
  'Systemy',
  'Programowanie',
  'Bazy danych',
  'Grafika',
  'Sieci',
  'Teoria',
  'Bezpieczenstwo',
  'AI',
  'Inzynieria',
  'Algorytmy',
];
