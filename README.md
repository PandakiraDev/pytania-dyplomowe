# Informatyka Fiszki

Aplikacja mobilna do nauki pytan na egzamin dyplomowy z informatyki.

## Funkcjonalnosci

- **Fiszki** - przegladanie pytan i odpowiedzi z mozliwoscia odwracania karty
- **Quiz** - losowe pytania z oznaczaniem jako "umiem"/"nie umiem"
- **Statystyki** - sledzenie postepu nauki i historii quizow
- **Lista pytan** - przegladanie wszystkich 50 pytan z filtrowaniem

## Wymagania

- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0

## Instalacja

1. Zainstaluj Flutter: https://docs.flutter.dev/get-started/install

2. Przejdz do folderu projektu:
   ```bash
   cd informatyka_fiszki
   ```

3. Pobierz zaleznosci:
   ```bash
   flutter pub get
   ```

4. Uruchom aplikacje:
   ```bash
   # Na emulatorze/symulatorze
   flutter run

   # Na podlaczonym urzadzeniu
   flutter run -d <device_id>

   # Lista dostepnych urzadzen
   flutter devices
   ```

## Budowanie aplikacji

### Android (APK)
```bash
flutter build apk --release
```
Plik APK znajdziesz w: `build/app/outputs/flutter-apk/app-release.apk`

### Android (App Bundle dla Google Play)
```bash
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## Struktura projektu

```
lib/
  ├── main.dart              # Punkt wejscia aplikacji
  ├── data/
  │   └── questions_data.dart # 50 pytan i odpowiedzi
  ├── models/
  │   └── question.dart       # Model pytania
  ├── screens/
  │   ├── home_screen.dart        # Ekran glowny
  │   ├── flashcards_screen.dart  # Tryb fiszek
  │   ├── quiz_screen.dart        # Tryb quizu
  │   ├── stats_screen.dart       # Statystyki
  │   └── questions_list_screen.dart # Lista pytan
  ├── services/
  │   └── storage_service.dart    # Zapis postepu
  └── widgets/                    # Widgety wielokrotnego uzytku
```

## Zaleznosci

- `shared_preferences` - przechowywanie postepu lokalnie
- `flip_card` - animacja odwracania fiszek
- `percent_indicator` - wykresy postepu
- `google_fonts` - czcionka Poppins

## Autor

Wygenerowane przez Claude AI
