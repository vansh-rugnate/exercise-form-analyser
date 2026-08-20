# 1. On-Device Machine Learning via Google ML Kit

* Status: Accepted
* Date: 2026-08-20

## Context
I require real-time pose estimation to analyse exercise form (such as bicep curls and squats) via a smartphone camera. I evaluated cloud-based inference APIs versus on-device edge AI.

## Decision
I will utilise **Google ML Kit Pose Detection** operating completely on-device.

## Consequences
* **Pros:** I achieve zero network latency, ensure strict data privacy (no video streams leave the device), and operate completely offline without recurring backend infrastructure costs.
* **Cons:** I am bound by mobile hardware capabilities and the performance thresholds of the target device's CPU/GPU.
