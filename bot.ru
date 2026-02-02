import logging
import requests
from aiogram import Bot, Dispatcher, types
from aiogram.utils import executor

# Вставь сюда свой токен от BotFather
API_TOKEN = '8360728715:AAGabPmIsgp74xMdkLQhMFtRcdZJmD_dm-4'

# Настройка логирования
logging.basicConfig(level=logging.INFO)

bot = Bot(token=API_TOKEN)
dp = Dispatcher(bot)

@dp.message_handler(commands=['start'])
async def send_welcome(message: types.Message):
    await message.reply("Привет! Пришли мне ссылку на видео из TikTok, и я скачаю его без водяного знака. 🎥")

@dp.message_handler()
async def download_tiktok(message: types.Message):
    if 'tiktok.com' in message.text:
        await message.answer("⏳ Обрабатываю видео, подожди немного...")
        
        # Используем один из публичных API для парсинга (пример через TikWM)
        try:
            url = f"https://www.tikwm.com/api/?url={message.text}"
            response = requests.get(url).json()
            
            video_url = response['data']['play'] # Ссылка на видео без вотермарки
            caption = response['data']['title'] # Описание видео
            
            await message.answer_video(video_url, caption=f"{caption}\n\nСкачано через @твой_бот")
        except Exception as e:
            await message.reply("Ошибка при скачивании. Проверь ссылку или попробуй позже.")
    else:
        await message.reply("Это не похоже на ссылку из TikTok. Пришли валидную ссылку!")

if __name__ == '__main__':
    executor.start_polling(dp, skip_updates=True)
