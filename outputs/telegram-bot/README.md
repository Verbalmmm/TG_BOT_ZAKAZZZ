# Telegram Bot

Готовый минимальный Telegram-бот на Python.

## Что умеет

- `/start` - приветствие
- `/help` - помощь
- `/ping` - проверка связи
- `/echo текст` - повторяет текст
- отвечает на обычные текстовые сообщения

## Как запустить локально

1. Создай бота через [@BotFather](https://t.me/BotFather):
   - отправь `/newbot`
   - задай имя и username
   - скопируй токен

2. Создай файл `.env` рядом с `bot.py`:

   ```env
   TELEGRAM_BOT_TOKEN=твой_токен_от_BotFather
   ```

3. Установи зависимости:

   ```powershell
   py -m venv .venv
   .\.venv\Scripts\Activate.ps1
   py -m pip install -r requirements.txt
   ```

4. Запусти бота:

   ```powershell
   py bot.py
   ```

Можно проще:

```powershell
.\start.ps1
```

Если Python не установлен, поставь Python 3.12+ с [python.org](https://www.python.org/downloads/).

## Запуск без терминала

Можно запустить двойным кликом по `run_bot.bat`.

Если хочешь запустить свернутым окном, двойной клик по `start_hidden.bat`. Логи будут в `logs\bot.log`.

Для остановки можно закрыть окно бота или запустить `stop_bot.bat`.

## Запуск через Docker

Если Docker установлен:

```powershell
docker compose up --build
```

## Где менять поведение

Основная логика находится в `bot.py`.

- Добавить новую команду: создай async-функцию и подключи ее через `CommandHandler`.
- Изменить ответ на обычный текст: отредактируй `reply_to_text`.
- Подключить базу данных или API: добавь нужные зависимости в `requirements.txt`.
