import http from 'k6/http';
import { sleep, check } from 'k6';

// Test configuration
export let options = {
    stages: [
        { duration: '5s', target: 2 },   // ramp up to 2 users
        { duration: '10s', target: 5 },  // ramp up to 5 users
        { duration: '5s', target: 0 },   // ramp down to 0 users
    ],
};

export default function () {
    // 1️⃣ Home Page
    let homeRes = http.get('https://test.k6.io');
    check(homeRes, { 'Home page status is 200': (r) => r.status === 200 });

    // 2️⃣ Login Page
    let loginRes = http.get('https://test.k6.io/login');
    check(loginRes, { 'Login page status is 200': (r) => r.status === 200 });

    // 3️⃣ Authenticate User (demo credentials)
    let authRes = http.post('https://test.k6.io/login', {
        username: 'testuser',
        password: 'testpass',
    });
    check(authRes, { 'Login successful': (r) => r.status === 200 || r.status === 302 });

    // 4️⃣ Dashboard
    let dashboardRes = http.get('https://test.k6.io/dashboard');
    check(dashboardRes, { 'Dashboard page status is 200': (r) => r.status === 200 });

    // Random wait to simulate user reading/interacting
    sleep(Math.random() * 3 + 1); // wait 1-4 seconds
}
