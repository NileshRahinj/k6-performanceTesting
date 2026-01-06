# k6-performanceTesting

This repository contains **performance testing scripts** using [k6](https://k6.io/) for automated load testing of web applications.  

It also demonstrates integration with **InfluxDB** for metrics storage and **Grafana** for real-time dashboards and visualization.

## Features

- Load testing scripts written in JavaScript (k6)
- Metrics stored in **InfluxDB**
- Real-time visualization using **Grafana**
- Easy to extend for multiple environments and scenarios
- Example dashboards for monitoring test performance and system metrics

## Getting Started

### Prerequisites

- [Node.js](https://nodejs.org/) (optional, if using additional scripts)
- [k6](https://k6.io/)
- [InfluxDB](https://www.influxdata.com/)
- [Grafana](https://grafana.com/)

### Running Tests

1. Clone this repository:

```bash
git clone https://github.com/YourUsername/k6-performanceTesting.git
cd k6-performanceTesting


2. Run a k6 script and send metrics to InfluxDB:

```bash
k6 run --out influxdb=http://localhost:8086/k6 my-test-script.js

3. Open Grafana and configure a dashboard to visualize the k6 metrics from InfluxDB.

Example Dashboards

Requests per second

Response time trends

Error rates

Test run comparison

Contributing

Feel free to submit pull requests or create issues for improvements and additional scripts.
