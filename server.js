const express = require("express");
const mysql = require("mysql2");
require("dotenv").config();

const app = express();

app.use(express.json());
app.use(express.static("public"));

const db = mysql.createConnection({
    host: process.env.DB_HOST,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME,
    port: process.env.DB_PORT
});

db.connect((err) => {
    if (err) {
        console.log("Database gagal terhubung:", err.message);
    } else {
        console.log("Database berhasil terhubung!");
    }
});
app.listen(process.env.PORT || 3000, () => {
    console.log("Server berjalan di http://localhost:3000");
});