import logging
import os

from dotenv import load_dotenv
from telegram import Update
from telegram.ext import (
    Application,
    CommandHandler,
    ContextTypes,
    MessageHandler,
    filters,
)


load_dotenv()

logging.basicConfig(
    format="%(asctime)s | %(levelname)s | %(name)s | %(message)s",
    level=logging.INFO,
)
logger = logging.getLogger(__name__)
logging.getLogger("httpx").setLevel(logging.WARNING)


async def start(update: Update, context: ContextTypes.DEFAULT_TYPE) -> None:
    user = update.effective_user
    name = user.first_name if user else "there"

    await update.message.reply_text(
        f"Привет, {name}! Я Telegram-бот и уже работаю.\n\n"
        "Команды:\n"
        "/help - помощь\n"
        "/ping - проверка связи\n"
        "/echo текст - повторить текст"
    )


async def help_command(update: Update, context: ContextTypes.DEFAULT_TYPE) -> None:
    await update.message.reply_text(
        "Напиши мне любое сообщение, и я отвечу.\n"
        "Для проверки используй /ping, для эха - /echo ваш текст."
    )


async def ping(update: Update, context: ContextTypes.DEFAULT_TYPE) -> None:
    await update.message.reply_text("pong")


async def echo_command(update: Update, context: ContextTypes.DEFAULT_TYPE) -> None:
    text = " ".join(context.args).strip()

    if not text:
        await update.message.reply_text("После /echo добавь текст, например: /echo привет")
        return

    await update.message.reply_text(text)


async def reply_to_text(update: Update, context: ContextTypes.DEFAULT_TYPE) -> None:
    await update.message.reply_text(
        "Получил сообщение. Если хочешь, чтобы я повторил текст, используй /echo."
    )


async def error_handler(update: object, context: ContextTypes.DEFAULT_TYPE) -> None:
    logger.exception("Telegram update failed", exc_info=context.error)


def get_token() -> str:
    token = os.getenv("TELEGRAM_BOT_TOKEN", "").strip()
    if not token:
        raise RuntimeError(
            "TELEGRAM_BOT_TOKEN is not set. Copy .env.example to .env and paste your token."
        )
    return token


def build_application() -> Application:
    application = Application.builder().token(get_token()).build()

    application.add_handler(CommandHandler("start", start))
    application.add_handler(CommandHandler("help", help_command))
    application.add_handler(CommandHandler("ping", ping))
    application.add_handler(CommandHandler("echo", echo_command))
    application.add_handler(MessageHandler(filters.TEXT & ~filters.COMMAND, reply_to_text))
    application.add_error_handler(error_handler)

    return application


def main() -> None:
    application = build_application()
    logger.info("Bot started")
    application.run_polling(allowed_updates=Update.ALL_TYPES)


if __name__ == "__main__":
    main()
