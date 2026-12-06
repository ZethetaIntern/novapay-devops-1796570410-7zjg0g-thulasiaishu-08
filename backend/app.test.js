
const request = require("supertest");
const app = require("./server");

describe("NovaPay Health API", () => {
  test("GET /health should return status UP", async () => {
    const response = await request(app).get("/health");

    expect(response.statusCode).toBe(200);
    expect(response.body.status).toBe("UP");
    expect(response.body.message).toBe(
      "NovaPay backend is running"
    );
  });
});
