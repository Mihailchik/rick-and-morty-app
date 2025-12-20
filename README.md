# Rick and Morty Characters

Приложение для просмотра персонажей "Рик и Морти" с поддержкой избранного, оффлайн-режима и премиальным дизайном.

## Ключевые особенности

*   **Cache-First Архитектура**: Приложение запускается мгновенно, показывая данные из локальной базы, пока обновляет их из сети в фоне.
*   **Полный Оффлайн**: Весь контент (включая картинки) доступен без интернета.
*   **Premium Design**: Монохромный стиль, шрифты SF Pro, мягкие тени и скругления.
*   **Синхронизация**: Состояние "Избранного" мгновенно синхронизируется между экранами.
*   **Сортировка**: Фильтрация избранного по имени и статусу.
*   **Темы**: Поддержка темной темы с возможностью ручного переключения.
*   **Анимации**: Кастомные анимации (Skeleton loading) и реакции интерфейса.

## Технический стек

*   **Flutter**: 3.x
*   **Архитектура**: Clean Architecture (Simplified) - Repository Pattern.
*   **State Management**: provider.
*   **Network**: dio (REST API).
*   **Database**: sqflite (SQLite) + path.
*   **Images**: cached_network_image.

## Как запустить

1.  Установите Flutter SDK.
2.  Клонируйте репозиторий.
3.  Установите зависимости:
    ```bash
    flutter pub get
    ```
4.  Запустите:
    ```bash
    flutter run
    ```

## Структура проекта

```
lib/
├── core/           # Константы
├── data/           # Data Layer
│   ├── local/      # SQLite (DatabaseHelper)
│   ├── models/     # POJO классы (Character)
│   ├── remote/     # API Client (Dio)
│   └── repositories/ # Repository Pattern
├── presentation/   # UI Layer
│   ├── providers/  # State Management
│   ├── screens/    # Экраны (Home, Favorites)
│   └── widgets/    # Виджеты (Card, Skeleton)
└── main.dart       # App entry point
```

## Реализованные требования

*   [x] Главный экран с бесконечным скроллом.
*   [x] Экран избранного (сортировка, удаление).
*   [x] Навигация.
*   [x] Кеширование (SQLite) — работает без сети.
*   [x] Кастомный дизайн.
*   [x] Обработка ошибок.
