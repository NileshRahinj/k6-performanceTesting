import http from 'k6/http';
import { sleep } from 'k6';

export let options = {
    tags: {
        runID: `${__VU}-${Date.now()}` // Unique ID for this run
    }
};

export default function () {
    // Make a GET request to the demo site
    http.get('https://test.k6.io');
    sleep(1); // wait for 1 second
}
