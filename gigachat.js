require("dotenv").config();
const axios = require("axios");
const { v4: uuidv4 } = require("uuid");
const qs = require("qs");
const https = require("https");

// Создаём агент, который не проверяет сертификаты
const agent = new https.Agent({ rejectUnauthorized: false });

const gigaAuth = process.env.GIGACHAT_AUTH;

async function getToken() {
  const config = {
    method: "post",
    url: "https://ngw.devices.sberbank.ru:9443/api/v2/oauth",
    httpsAgent: agent, // добавляем агент
    headers: {
      "Content-Type": "application/x-www-form-urlencoded",
      Accept: "application/json",
      RqUID: uuidv4(),
      Authorization: `Basic ${gigaAuth}`,
    },
    data: qs.stringify({ scope: "GIGACHAT_API_PERS" }),
  };

  const response = await axios(config);
  return response.data.access_token;
}

async function giga(question, system = "") {
  const token = await getToken();

  const messages = [];
  if (system) messages.push({ role: "system", content: system });
  messages.push({ role: "user", content: question });

  const response = await axios({
    method: "post",
    url: "https://gigachat.devices.sberbank.ru/api/v1/chat/completions",
    httpsAgent: agent, // тоже добавляем агент
    headers: {
      "Content-Type": "application/json",
      Accept: "application/json",
      Authorization: `Bearer ${token}`,
    },
    data: JSON.stringify({
      model: "GigaChat",
      messages,
      max_tokens: 512,
      temperature: 1,
    }),
  });

  return response.data.choices[0].message.content;
}

module.exports = { giga };
