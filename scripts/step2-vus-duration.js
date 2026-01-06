import http from 'k6/http';
import { sleep, check } from 'k6';

// Define the load configuration
export let options = {
    vus: 5,
    duration: '15s',
    tags: {
        runID: `${__VU}-${Date.now()}`, // unique ID per run
    },
};

export default function () {
    const res = http.get('https://test.k6.io');

    // Simple check to generate metrics
    check(res, {
        'status is 200': (r) => r.status === 200,
    });

    sleep(1);
}
