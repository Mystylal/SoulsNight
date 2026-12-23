<p align="center">
  <img src="SoulsNight/Resources/Assets.xcassets/SoulsNightLogo.imageset/SoulsNightLogo.png" width="220" alt="SoulsNight">
</p>

<h1 align="center">SoulsNight</h1>

<p align="center">
  <img src="https://img.shields.io/badge/Swift-F05138?style=flat&logo=swift&logoColor=white" alt="Swift">
  <img src="https://img.shields.io/badge/SwiftUI-007AFF?style=flat&logo=swift&logoColor=white" alt="SwiftUI">
  <img src="https://img.shields.io/badge/iOS-26.2+-black?style=flat&logo=apple" alt="iOS">
  <img src="https://img.shields.io/badge/MVVM-8E44AD" alt="MVVM">
  <img src="https://img.shields.io/badge/Firebase-FFCA28?style=flat&logo=firebase&logoColor=black" alt="Firebase">
  <img src="https://img.shields.io/badge/Steam-171A21?style=flat&logo=steam&logoColor=white" alt="Steam">
</p>

## О проекте

SoulsNight помогает отслеживать достижения Steam в играх жанра Soulslike на iPhone и iPad.

Допустим, ты прошёл Elden Ring и решил собрать все достижения. В SoulsNight можно посмотреть, сколько осталось до 100% и какие достижения ты ещё не получил. Для некоторых из них я добавил подсказки по прохождению.

## Возможности приложения

Для регистрации понадобятся электронная почта и пароль. К аккаунту можно привязать свой Steam ID. Если забудешь пароль, его можно восстановить по электронной почте.

В каталоге есть поиск по названию игры. На экране достижений виден общий прогресс, а в карточке отдельного достижения можно посмотреть, какой процент игроков Steam его получил.

По умолчанию приложение использует системную тему. В настройках можно выбрать светлую или тёмную тему вручную.

## Скриншоты

### iPhone

| Авторизация | Каталог игр | Об игре |
|:---:|:---:|:---:|
| <img src="Screenshots/auth.png" width="250"> | <img src="Screenshots/games.png" width="250"> | <img src="Screenshots/game-details.png" width="250"> |

| Достижения | Подсказки | Настройки |
|:---:|:---:|:---:|
| <img src="Screenshots/achievements.png" width="250"> | <img src="Screenshots/achievement-details.png" width="250"> | <img src="Screenshots/settings.png" width="250"> |

### iPad

| Каталог игр | Об игре |
|:---:|:---:|
| <img src="Screenshots/ipad-games.png" width="400"> | <img src="Screenshots/ipad-details.png" width="400"> |

## Стек технологий

- Swift, SwiftUI
- MVVM, Observation
- Swift Concurrency (async/await)
- URLSession, Decodable
- Firebase Authentication, Cloud Firestore
- Steam Web API
- Yandex Cloud Functions, Yandex Lockbox
- Swift Package Manager

## Архитектура

Приложение написано на Swift и SwiftUI. В качестве архитектуры выбрал MVVM. Логику экранов вынес во ViewModel, а для отслеживания изменений состояния использовал Observation.

Для работы с сетью и Firebase создал отдельные сервисы. Зависимости передаются через инициализаторы.

Сетевые запросы выполняются через `URLSession` с помощью `async/await`. Для разбора JSON используется `Decodable`.

## Дизайн и адаптивность

Для оформления приложения сделал общую дизайн-систему. В ней собрал цвета и шрифты, задал отступы и радиусы скругления.

На iPhone каталог игр отображается списком. На iPad я использовал `LazyVGrid`, чтобы количество карточек в ряду менялось в зависимости от ширины окна.

## Работа с данными и API

Каталог хранится на устройстве, поэтому обложки и описания игр доступны без интернета. Личный прогресс и статистику достижений приложение получает через Steam Web API.

Для работы со Steam я написал серверную функцию на Node.js и разместил её в Yandex Cloud Functions. Когда ты открываешь экран достижений, сервер проверяет токен Firebase и запрашивает данные у Steam. Затем объединяет результаты в один ответ и отправляет приложению.

Ключ Steam API хранится в Yandex Lockbox. За вход в аккаунт отвечает Firebase Authentication. Steam ID и подсказки хранятся в Cloud Firestore.

### Методы Steam Web API

Метод `GetPlayerAchievements` возвращает список достижений и показывает, какие из них уже открыты. За названия и описания отвечает `GetSchemaForGame`. Этот же метод возвращает ссылки на иконки.

По данным `GetGlobalAchievementPercentagesForApp` можно узнать, какой процент игроков Steam получил каждое достижение.

Сервер отправляет запросы параллельно. Время ожидания дополнительных данных ограничено двумя секундами. Если иконки или статистика редкости не успеют загрузиться, приложение всё равно покажет полученные данные о достижениях.

## Поддерживаемые игры

Сейчас в каталоге семь игр. Для пяти из них доступно отслеживание достижений Steam. Для Bloodborne и Demon's Souls пока доступны только обложки и описания.

## Как посмотреть свои достижения

В настройках SoulsNight нужно указать 17-значный Steam ID. В профиле Steam должен быть открыт доступ к игровой статистике.

## Системные требования

Для запуска SoulsNight нужна iOS или iPadOS версии 26.2 и выше. Для сборки проекта понадобится Xcode с поддержкой iOS 26.2.

## Планы развития

В дальнейшем хочу добавить загрузку всей библиотеки Steam, чтобы можно было отслеживать достижения и в других играх. Ещё планирую добавить фильтрацию по статусу и сортировку по редкости.

Хочу добавить комментарии к достижениям, чтобы игроки могли задавать вопросы, делиться своим опытом и помогать друг другу с прохождением.

И в конце, планирую поработать над кешированием данных, пополнить базу подсказок и добавить поддержку английского языка.

## Автор

Вадим — [Mystylal](https://github.com/Mystylal)
