require("dotenv").config();
const express = require("express");
const path = require("path");
const app = express();

// Подключение маршрутов
const travelRoutes = require("./routes/travelRoutes");
const userRoutes = require("./routes/userRoutes");
const authRoutes = require("./routes/authRoutes");

// Подключаем бота
const { initBot } = require("./bot");

// Подключаем GigaChat
const { giga } = require("./gigachat");

// Middleware для обработки JSON
app.use(express.json());

// Раздача статических файлов из папки public
app.use(express.static(path.join(__dirname, "public")));

// Подключение маршрутов API
app.use("/api", travelRoutes);
app.use("/api", userRoutes);
app.use("/api", authRoutes);

// 🔹 Новый маршрут для AI помощника
const travelRouteModel = require("./models/travelRouteModel");

// 🔹 AI помощник с доступом к БД
app.post("/api/ask", async (req, res) => {
  try {
    const { question } = req.body;
    if (!question) {
      return res.status(400).json({ message: "Нет вопроса" });
    }

    let extraContext = "";

    // 👉 Простейшая логика: если в вопросе есть слово "маршрут" → достаем маршруты из БД
    if (question.toLowerCase().includes("маршрут")) {
      const routes = await travelRouteModel.getAllRoutes();

      if (routes.length > 0) {
        extraContext = "Вот список маршрутов из базы:\n\n";
        routes.forEach((r, i) => {
          extraContext += `🔹 ${i + 1}. ${r.name}\n`;
          extraContext += `   📝 ${r.description}\n`;
          extraContext += `   🗺️ ${r.location}\n`;
          extraContext += `   ⏳ ${r.duration}\n`;
          extraContext += `   ⭐ ${r.rating}\n\n`;
        });
      } else {
        extraContext = "В базе пока нет маршрутов.";
      }
    }

    // Формируем полный запрос к GigaChat
    const prompt = `
Ты дружелюбный помощник по путешествиям. 
Отвечай кратко и понятно.
Вопрос пользователя: ${question}

${extraContext}
    `;

    const answer = await giga(question, prompt);

    res.json({ answer });
  } catch (error) {
    console.error("Ошибка AI:", error);
    res.status(500).json({ message: "Ошибка AI" });
  }
});


// Обработка корневого пути
app.get("/", (req, res) => {
  res.sendFile(path.join(__dirname, "public", "index.html"));
});

// Обработка ошибки 404
app.use((req, res) => {
  res.status(404).json({ message: "Route not found" });
});

// Обработка ошибок сервера
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ message: "Internal server error" });
});

// Запуск сервера
const port = process.env.SERVER_PORT || 3000;
app.listen(port, () => {
  console.log(`🌍 Server is running on http://localhost:${port}`);

  // Запускаем Telegram-бота вместе с сервером
  initBot();
});
