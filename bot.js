require("dotenv").config();
const { Telegraf } = require("telegraf");
const { giga } = require("./gigachat");
const fetch = require("node-fetch");

function initBot() {
  const bot = new Telegraf(process.env.BOT_TOKEN);

  // /start
  bot.start((ctx) => {
    const helpMessage = `
👋 Привет! Я AI-бот на GigaChat.

Вот что я умею:
▫️ /start — показать это меню
▫️ /routes — вывести список маршрутов с сайта
▫️ Просто напиши любой вопрос — и я отвечу через GigaChat
    `;
    ctx.reply(helpMessage);
  });

  // /routes
  // /routes
  bot.command("routes", async (ctx) => {
    try {
      const response = await fetch("http://localhost:3000/api/routes/all");

      if (!response.ok) {
        throw new Error(`Ошибка API: ${response.status}`);
      }

      const routes = await response.json();

      if (!routes || routes.length === 0) {
        return ctx.reply("🚫 Маршрутов пока нет.");
      }

      let message = "📍 Все маршруты из базы:\n\n";
      routes.forEach((r, i) => {
        message += `🔹 ${i + 1}. ${r.name}\n`;
        message += `   📝 Описание: ${r.description}\n`;
        message += `   🗺️ Локация: ${r.location}\n`;
        message += `   ⏳ Продолжительность: ${r.duration}\n`;
        message += `   ⭐ Рейтинг: ${r.rating}\n\n`;
      });

      ctx.reply(message);
    } catch (error) {
      console.error("Ошибка при получении маршрутов:", error);
      ctx.reply("⚠️ Не удалось загрузить маршруты. Попробуйте позже.");
    }
  });




  // GigaChat для любых сообщений
  bot.on("text", async (ctx) => {
    const question = ctx.message.text;
    await ctx.reply("⌛ Думаю...");
    try {
      const answer = await giga(
        question,
        "Ты дружелюбный помощник по путешествиям. Отвечай понятно и кратко."
      );
      await ctx.reply(answer);
    } catch (e) {
      console.error("Ошибка:", e.message);
      await ctx.reply("⚠️ Не удалось получить ответ от AI. Попробуйте позже.");
    }
  });

  bot.launch();
  console.log("🤖 Telegram-бот запущен");
}

module.exports = { initBot };
