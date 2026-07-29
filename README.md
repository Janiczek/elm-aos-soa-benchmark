# Results

### AoS vs SoA / 10 particles / generate

| Implementation | Runs/s | Comparison |
|:---|---:|:---|
| AoS Array | 2,645,994 | **fastest** |
| AoS List | 2,593,388 | 1.02x slower |
| SoA List | 1,066,896 | 2.48x slower |
| SoA Array | 911,909 | 2.90x slower |

### AoS vs SoA / 10 particles / step (x y <- x y vx vy)

| Implementation | Runs/s | Comparison |
|:---|---:|:---|
| SoA List | 8,382,003 | **fastest** |
| AoS List | 5,308,006 | 1.58x slower |
| AoS Array | 4,129,112 | 2.03x slower |
| SoA Array - native | 1,734,829 | 4.83x slower |
| SoA Array - list | 1,582,867 | 5.30x slower |

### AoS vs SoA / 10 particles / kineticEnergy: _ <- mass vx vy

| Implementation | Runs/s | Comparison |
|:---|---:|:---|
| AoS Array | 12,216,054 | **fastest** |
| AoS List | 11,904,202 | 1.03x slower |
| SoA List | 4,942,713 | 2.47x slower |
| SoA Array - get | 2,886,960 | 4.23x slower |
| SoA Array - list | 2,441,430 | 5.00x slower |
| SoA Array - map3 fold | 1,742,493 | 7.01x slower |
| SoA Array - map3 list | 1,674,763 | 7.29x slower |

### AoS vs SoA / 10 particles / sumX: _ <- x

| Implementation | Runs/s | Comparison |
|:---|---:|:---|
| SoA List | 40,102,760 | **fastest** |
| SoA Array | 15,287,382 | 2.62x slower |
| AoS Array - native | 12,717,148 | 3.15x slower |
| AoS List - fold | 12,394,818 | 3.24x slower |
| AoS List - map | 5,862,838 | 6.84x slower |
| AoS Array - list map | 4,394,031 | 9.13x slower |
| AoS Array - map list | 3,230,261 | 12.41x slower |

### AoS vs SoA / 100 particles / generate

| Implementation | Runs/s | Comparison |
|:---|---:|:---|
| AoS Array | 269,294 | **fastest** |
| AoS List | 243,201 | 1.11x slower |
| SoA Array | 112,098 | 2.40x slower |
| SoA List | 100,162 | 2.69x slower |

### AoS vs SoA / 100 particles / step (x y <- x y vx vy)

| Implementation | Runs/s | Comparison |
|:---|---:|:---|
| SoA List | 832,418 | **fastest** |
| AoS Array | 784,614 | 1.06x slower |
| AoS List | 550,707 | 1.51x slower |
| SoA Array - native | 212,267 | 3.92x slower |
| SoA Array - list | 194,577 | 4.28x slower |

### AoS vs SoA / 100 particles / kineticEnergy: _ <- mass vx vy

| Implementation | Runs/s | Comparison |
|:---|---:|:---|
| AoS Array | 1,512,546 | **fastest** |
| AoS List | 1,442,321 | 1.05x slower |
| SoA List | 578,601 | 2.61x slower |
| SoA Array - get | 281,302 | 5.38x slower |
| SoA Array - list | 278,788 | 5.43x slower |
| SoA Array - map3 fold | 208,043 | 7.27x slower |
| SoA Array - map3 list | 201,586 | 7.50x slower |

### AoS vs SoA / 100 particles / sumX: _ <- x

| Implementation | Runs/s | Comparison |
|:---|---:|:---|
| SoA List | 6,169,727 | **fastest** |
| SoA Array | 1,689,254 | 3.65x slower |
| AoS Array - native | 1,570,087 | 3.93x slower |
| AoS List - fold | 1,526,436 | 4.04x slower |
| AoS List - map | 624,030 | 9.89x slower |
| AoS Array - map list | 582,156 | 10.60x slower |
| AoS Array - list map | 455,242 | 13.55x slower |

### AoS vs SoA / 1000 particles / generate

| Implementation | Runs/s | Comparison |
|:---|---:|:---|
| AoS Array | 26,477 | **fastest** |
| AoS List | 23,132 | 1.14x slower |
| SoA Array | 12,928 | 2.05x slower |
| SoA List | 9,246 | 2.86x slower |

### AoS vs SoA / 1000 particles / step (x y <- x y vx vy)

| Implementation | Runs/s | Comparison |
|:---|---:|:---|
| AoS Array | 86,001 | **fastest** |
| SoA List | 55,213 | 1.56x slower |
| AoS List | 46,740 | 1.84x slower |
| SoA Array - native | 23,731 | 3.62x slower |
| SoA Array - list | 20,713 | 4.15x slower |

### AoS vs SoA / 1000 particles / kineticEnergy: _ <- mass vx vy

| Implementation | Runs/s | Comparison |
|:---|---:|:---|
| AoS Array | 141,779 | **fastest** |
| AoS List | 140,968 | 1.01x slower |
| SoA List | 56,702 | 2.50x slower |
| SoA Array - get | 28,578 | 4.96x slower |
| SoA Array - list | 27,719 | 5.11x slower |
| SoA Array - map3 fold | 22,190 | 6.39x slower |
| SoA Array - map3 list | 21,095 | 6.72x slower |

### AoS vs SoA / 1000 particles / sumX: _ <- x

| Implementation | Runs/s | Comparison |
|:---|---:|:---|
| SoA List | 687,312 | **fastest** |
| SoA Array | 172,048 | 3.99x slower |
| AoS Array - native | 155,646 | 4.42x slower |
| AoS List - fold | 149,521 | 4.60x slower |
| AoS Array - map list | 63,394 | 10.84x slower |
| AoS List - map | 48,310 | 14.23x slower |
| AoS Array - list map | 42,712 | 16.09x slower |
