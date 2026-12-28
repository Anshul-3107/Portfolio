from unittest.mock import patch

from django.core.cache import cache
from django.test import SimpleTestCase, override_settings


@override_settings(CORS_ALLOWED_ORIGINS=['https://portfolio.example'])
class PortfolioTests(SimpleTestCase):
    def setUp(self):
        cache.clear()
        self.addCleanup(cache.clear)

    def chat(self, **data):
        return self.client.post('/api/chat/', data, content_type='application/json')

    @patch('chatbot.views.GeminiDandelionService.generate_reply')
    def test_validation_precedes_model_call(self, reply):
        history = [{'sender': 'user', 'text': 'Hello'}] * 7
        for data in [{'message': ' '}, {'message': 'x' * 1501},
                     {'message': 'Hi', 'history': history}]:
            self.assertEqual(self.chat(**data).status_code, 400)
        reply.assert_not_called()

    @patch('chatbot.views.LeetCodeService.get_stats', return_value={})
    @patch('chatbot.views.GeminiDandelionService.generate_reply', return_value='Hello')
    def test_chat_quota_is_separate_from_stats(self, reply, stats):
        for _ in range(10):
            self.assertEqual(self.chat(message='Hi').json()['reply'], 'Hello')
        self.assertEqual(self.chat(message='Hi').status_code, 429)
        self.assertEqual(reply.call_count, 10)
        self.assertEqual(self.client.get('/api/leetcode/').status_code, 200)

    @override_settings(SECURE_SSL_REDIRECT=True, SECURE_HSTS_SECONDS=300,
                       SECURE_PROXY_SSL_HEADER=('HTTP_X_FORWARDED_PROTO', 'https'))
    def test_https_proxy_does_not_redirect_https_requests(self):
        self.assertEqual(self.client.get('/api/chat/').status_code, 301)
        response = self.client.options('/api/chat/', HTTP_X_FORWARDED_PROTO='https')
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response['Strict-Transport-Security'], 'max-age=300')

    def test_origin_allowlist(self):
        for origin in ['https://portfolio.example', 'https://other.example']:
            response = self.client.options('/api/chat/', HTTP_ORIGIN=origin,
                                           HTTP_ACCESS_CONTROL_REQUEST_METHOD='POST')
            expected = origin if origin == 'https://portfolio.example' else None
            self.assertEqual(response.get('Access-Control-Allow-Origin'), expected)
            self.assertNotIn('Access-Control-Allow-Credentials', response)
