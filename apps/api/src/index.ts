import express from "express";
import { json } from "body-parser";

const app = express();

app.use(json());

app.get("/health", (_req, res) => res.send({ ok: true }));

const port = process.env.PORT || 8080;
app.listen(port, () => console.log(`API running on :${port}`));
