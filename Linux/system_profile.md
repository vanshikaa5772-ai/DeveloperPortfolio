# Workstation profile

Record the values seen on the Linux workstation used for the live evaluation.

| Component | Specification |
| --- | --- |
| CPU model and physical cores | Pending workstation run: lscpu |
| Total and available memory | Pending workstation run: free -h |
| Primary storage capacity and medium | Pending workstation run: lsblk -d -o NAME,SIZE,ROTA,MODEL. Confirm the host drive type if virtualised. |
| Operating system and kernel | Pending workstation run: cat /etc/os-release and uname -a |

## Binary Number Representation

| Dividend | Quotient after dividing by 2 | Remainder |
| ---: | ---: | ---: |
| 75 | 37 | 1 |
| 37 | 18 | 1 |
| 18 | 9 | 0 |
| 9 | 4 | 1 |
| 4 | 2 | 0 |
| 2 | 1 | 0 |
| 1 | 0 | 1 |

Reading the remainders from bottom to top gives **1001011**.

For **110101**, the place values from left to right are 32, 16, 8, 4, 2 and 1. Its decimal value is 1×32 + 1×16 + 0×8 + 1×4 + 0×2 + 1×1 = **53**.

Computers use binary because digital circuits can reliably distinguish two voltage ranges.
