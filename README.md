# 🌍 QuakeMap
Aplikacja mobilna na system iOS napisana w **SwiftUI**, służąca do monitorowania trzęsień ziemi w czasie rzeczywistym na podstawie aktualnych danych.

---

## ✨ Funkcjonalności

* **Dane na żywo z USGS** - pobieranie listy wstrząsów sejsmicznych z ostatnich 24 godzin wraz z ich magnitudą, lokalizacją i czasem wystąpienia.
* **Interaktywna mapa** - wizualizacja epicentrów za pomocą kolorowych znaczników odpowiadających sile wstrząsu:
  * 🟢 **Słaby** (< 3.0)
  * 🟡 **Umiarkowany** (3.0 – 4.9)
  * 🔴 **Silny** (≥ 5.0)
* **Filtrowanie wyników** - konfiguracja minimalnej magnitudy oraz promienia wyszukiwania (w kilometrach) względem lokalizacji użytkownika.
* **Szczegóły wstrząsu** - podgląd dokładnych parametrów po kliknięciu wybranego punktu na mapie.
* **Gest potrząśnięcia** - potrząśnięcie telefonem automatycznie centruje mapę na najsilniejszym zarejestrowanym wstrząsie.
* **Lokalizacja GPS** - wyznaczanie pozycji użytkownika i określanie odległości od zagrożenia.

---

## 🛠️ Technologie i architektura

* **Język:** Swift
* **Interfejs:** SwiftUI
* **Mapy i lokalizacja:** MapLibre
* **API:** JESZCZE NIE WIADOMO

Skład: Szymon Masalski, Gabriel Smyk
