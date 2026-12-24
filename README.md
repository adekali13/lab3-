# Digital Signal Processing on TI TMS320C6713

**Embedded C · C6000 VLIW assembly · cycle profiling · software pipelining**

A two-laboratory academic project exploring low-level digital signal processing on the Texas Instruments TMS320C6713 DSP. The work progresses from C implementations and C/assembly interfacing to instruction scheduling and cycle-level optimization.

**Academic context:** SYS835, École de technologie supérieure (ÉTS), Montréal — Fall 2025. Reports co-authored by Aymen Dekali and William Magnan.

## Lab 2 — DSP programming fundamentals

| Project | Implementation | Expected output |
| --- | --- | ---: |
| [Lab 2a](lab2/lab2a/) | C implementation of a 40-sample dot product | 6880 |
| [Lab 2b](lab2/lab2b/) | Weighted sum in C, hand-written assembly and TI linear assembly | 60 |

The dot product computes the sum of x[i] × h[i] for 40 signed 16-bit samples, where x[i] = 2i − 68 and h[i] = 25 − 3i. The weighted-sum exercise computes the sum of w[i] × a[i] + b[i] for three entries. It illustrates pointer-based array access, argument passing, register usage and the C/assembly calling interface.

Both original C functions were independently compiled and checked on a host using the provided vectors; they returned the expected values. The assembly implementations require the matching TI toolchain for target verification.

## Lab 3 — Assembly optimization

The [original CCS project](lab3/) implements four versions of the same 40-sample dot product. The fifth method, software pipelining, was documented in the lab report and is preserved separately as a [historical assembly listing](docs/pipline.asm).

| Implementation | First run (cycles) | Second run (cycles) |
| --- | ---: | ---: |
| [Baseline assembly](lab3/ass_nonopt.asm) | 680 | 649 |
| [Parallel loads](lab3/ass_par.asm) | 618 | 608 |
| [Delay-slot scheduling](lab3/ass_nopp.asm) | 333 | 328 |
| [Loop unrolling ×2 + LDW](lab3/ass_ldw.asm) | 167 | 167 |
| [Software pipelining](docs/pipline.asm) | — | **53** |

Compared with the second-run baseline, the reported pipeline implementation uses **91.8% fewer cycles (12.2× speedup)**. All five methods are reported to return 6880 for the reference input. The numbers are exclusive CPU-cycle counts from the original CCS C6713 cycle-accurate simulator profiler (Lab 3 report, Figs. 5–8), not newly reproduced hardware benchmarks.

![Original CCS profiler capture: second-run results for the four assembly implementations](docs/ccs-lab3-second-run.png)

![Original CCS profiler capture: software pipelining, 53 cycles](docs/ccs-lab3-pipeline.png)

### Optimization techniques explored

- Parallel halfword loads (LDH) and use of multiple functional units.
- Scheduling useful instructions in delay slots to reduce NOP overhead.
- Two-sample loop unrolling using 32-bit word loads (LDW), MPY/MPYH and separate accumulators.
- Overlapping successive iterations through software pipelining.

## Repository structure

- `lab2/lab2a/` — original CCS dot-product project and C source.
- `lab2/lab2b/` — original CCS weighted-sum project, C, assembly and linear assembly.
- `lab3/` — existing CCS optimization project, with its four original assembly methods.
- `docs/` — selected original profiler screenshots and the report's pipeline listing.
- `tests/` — portable test harness for the two Lab 2 C functions.

Each CCS project is isolated so that it has its own entry point and build configuration. Generated binaries, build output directories and full course reports are not included.

## Build and validation

The supplied CCS projects target TMS320C6713, little-endian, C6000 code generation tools (Lab 2: v7.3.4, COFF ABI). In a compatible legacy CCS setup, import the desired project directory individually, select Debug or Release, build it, and inspect the result in the debugger (`y` for the dot product or `z` for the weighted sum). Use the C6713 cycle-accurate simulator where available. Modern CCS versions may not support this legacy simulator/toolchain.

Portable sanity check from the repository root:

```sh
cc -std=c11 -Wall -Wextra -Werror tests/check_reference.c \
  lab2/lab2a/fonction_somme.c lab2/lab2b/child.c -o /tmp/dsp-check
/tmp/dsp-check
```

Expected output: `dot=6880 weighted=60`.

The host check does not assemble, link or time C6000 code. The software-pipeline listing is transcribed from the report rather than a supplied source project, and is not part of the default Lab 3 build. Its scheduling and memory-access bounds should be revalidated on the target before reuse. The Lab 2 functions use short accumulators; the reference inputs pass, but arbitrary ranges require overflow analysis.

## Skills demonstrated

Embedded C · TI C6000 assembly · digital signal processing · fixed-width data · C/assembly interoperation · VLIW instruction scheduling · cycle profiling · loop optimization · technical documentation.

The source projects and academic results are presented as coursework. The TI linker command files retain their original vendor notices.
