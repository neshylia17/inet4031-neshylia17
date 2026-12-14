import http from 'k6/http';
import { check, sleep } from 'k6';

const BASE_URL = __ENV.BASE_URL || 'http://localhost:8080';

export const options = {
  vus: 3,
  duration: __ENV.DURATION || '20s',
  discardResponseBodies: true,
  thresholds: {
    'http_req_duration{endpoint:health}': ['p(95)<200'],
    http_req_failed: ['rate<0.01'],
  },
};

export default function () {
  const res = http.get(`${BASE_URL}/health`, { tags: { endpoint: 'health' } });
  check(res, { 'health is 200': (r) => r.status === 200 });
  sleep(0.5);
}
