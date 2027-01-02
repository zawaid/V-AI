import unittest
from fastapi.testclient import TestClient
from app.main import app

class ApiSmokeTests(unittest.TestCase):
    def setUp(self):
        self.client = TestClient(app)

    def test_health(self):
        response = self.client.get("/health")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.json()["status"], "ok")

    def test_capabilities_catalogue_has_twelve_items(self):
        response = self.client.get("/api/capabilities")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(len(response.json()), 12)

    def test_task_intake_requires_prompt(self):
        response = self.client.post("/api/tasks", json={"prompt": "Summarize this", "language": "en"})
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.json()["status"], "queued_for_review")

if __name__ == "__main__":
    unittest.main()
