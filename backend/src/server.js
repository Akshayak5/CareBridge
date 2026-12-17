const app = require("./app");

const port = process.env.PORT || 8080;
app.listen(port, () => console.log(`CareBridge running on http://localhost:${port}`));
