# FDMA Simulation Using MATLAB

## Overview
This project demonstrates the simulation of a **Frequency Division Multiple Access (FDMA)** system using **MATLAB**. In FDMA, the available frequency spectrum is divided into multiple frequency channels, and each user is assigned a unique channel for communication. This allows multiple users to communicate simultaneously without interference.

The simulation evaluates the performance of the FDMA system using:
- Channel Bandwidth
- Data Rate
- Signal-to-Noise Ratio (SNR)

---

## Objectives

1. **To simulate an FDMA system** by allocating individual frequency channels to multiple users and determine the channel bandwidth assigned to each user.

2. **To calculate the data rate** achieved by each user in the FDMA system based on the allocated channel bandwidth using BPSK modulation.

3. **To evaluate the communication quality** of the FDMA system by calculating the Signal-to-Noise Ratio (SNR) for different users.

---

## Software Required
- MATLAB (R2018a or later)

---

## Repository Structure

```
FDMA-Simulation/
│── Code.m
│── Result.png
│── README.md
```

---

## File Description

| File | Description |
|------|-------------|
| **Code.m** | MATLAB program for FDMA simulation, including channel allocation, data rate, and SNR calculations. |
| **Result.png** | Screenshot of the simulation output graphs. |
| **README.md** | Project documentation. |

---

## Simulation Parameters

| Parameter | Value |
|-----------|-------|
| Total Bandwidth | 600 kHz |
| Number of Users | 3 |
| Carrier Frequencies | 100 kHz, 300 kHz, 500 kHz |
| Channel Bandwidth | 200 kHz per user |
| Modulation Scheme | BPSK |
| Signal Power | 1 W |
| Noise Power | 0.1 W, 0.05 W, 0.01 W |

---

## Features
- FDMA channel allocation for multiple users.
- Equal bandwidth allocation.
- Data rate calculation using BPSK modulation.
- Signal-to-Noise Ratio (SNR) calculation.
- MATLAB graphical visualization of results.

---

## Output

The MATLAB simulation generates:
- FDMA Channel Allocation Graph
- Channel Bandwidth Allocation Graph
- Data Rate Graph
- Signal-to-Noise Ratio (SNR) Graph

---

## Result

The FDMA system was successfully simulated in MATLAB. Each user was assigned a separate frequency channel with equal bandwidth and data rate. The SNR analysis showed that communication quality improves as the noise power decreases.

---

## Applications
- Cellular Communication Systems
- Satellite Communication
- Radio Broadcasting
- Wireless Communication Networks
- Microwave Communication Systems

---

## Conclusion

This project successfully demonstrates the working principle of Frequency Division Multiple Access (FDMA). The simulation verifies channel allocation, bandwidth distribution, data rate calculation, and SNR analysis, providing a clear understanding of FDMA communication using MATLAB.