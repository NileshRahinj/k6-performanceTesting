import http from 'k6/http';
import { sleep } from 'k6';

export let options = {
    stages: [
        { duration: '5s', target: 2 },   // ramp up to 2 users
        { duration: '10s', target: 5 },  // ramp up to 5 users
        { duration: '5s', target: 0 },   // ramp down to 0 users
    ],
};

export default function () {
    http.get('https://test.k6.io');
    sleep(1);
}
