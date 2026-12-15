## How it works

Uvema lab chip is a small floating-gate compute-in-memory test array for the Imperial Lightning (Uvema) AI chip.

- **Array:** 32 rows x 8 columns of one-transistor floating-gate cells (GF180 3.3 V NMOS, floating poly gate lifted by the bitline metal). Each cell stores one analog weight as its threshold.
- **Rows (inputs):** each row gets a 4-bit code. A row is pulsed to ground for a time set by its code. The pulse edges come from a 16-tap delay line (about 250 ps per step, set by the `ua[4]` bias).
- **Columns (outputs):** each column has a bitline hold amplifier and an integrator. The integrator collects charge in proportion to the sum of (row code x cell current). Seven columns hold weights and one is a reference.
- **Readout:** the comparators drive `uo[0]`. One selected column's integrator also drives the analog bus on `ua[0]`.
- **Programming:** an on-chip pump makes about 5.8 V (`vp`) for hot-electron programming through the bitlines.
- **Erase:** a second pump lifts the rows to about 7 V through 6 V row drivers (about 5.6 V in low mode). Diode clamps keep every junction below its 8.5 V limit.

## How to test

Power-up and bias:

1. Feed 80 uA into `ua[5]` (the bias pin; it sits near 1.0 V).
2. Set `ua[4]` (tap delay bias) to about 1.90 V, `ua[2]` (precharge level) to 3.0 V, and `ua[3]` (row rest level) to about 0.94 V.
3. Set `uio[3]` (read select) high.

Read pass:

1. Shift 128 bits (32 rows x 4 bits, last row first) into `ui[0]` on rising edges of `ui[1]`. The chain output on `uio[0]` echoes the bits 128 clocks later.
2. Select columns: shift into `ui[2]` with clock `ui[3]`.
3. Hold `ui[7]` (sample/hold) high. Pulse `ui[6]` (precharge) high for at least 20 ns, then low.
4. Raise `ui[4]` (start). All rows fire at once, and the pass settles within 20 ns.
5. Read the comparator on `uo[0]` while sweeping the ramp on `ua[1]`, or measure `ua[0]` directly.
6. Repeat with start held low to get the baseline droop, and subtract it.

Programming and erase (slow, lab only):

- **Program:** set `uio[2]` high (program pump on) and run a clock of about 10 MHz on `clk`. Select the target column and set `ui[5]` (program) high. Pulse the target row. Use write-verify: read after each pulse until the column hits its target.
- **Erase:** set `uio[5]` (erase) and `uio[1]` (erase pump) high, with `clk` running. Set `uio[4]` high for the lower erase level.

Simulated from the extracted layout:

- Reads track the expected weighted sums with a correlation of 0.986-0.988.
- The erase rail reaches about 7.5 V and the rows about 7.1 V within 2 us.
- The program rail reaches about 5.8 V.

## External hardware

- Precision current source (80 uA) and 3 adjustable voltage sources (0.9-3.0 V) for the analog pins.
- Oscilloscope or ADC on `ua[0]`, and a ramp source for `ua[1]`.
- Pattern generator or microcontroller for the digital pins: 10 MHz pump clock, row and column shift chains.
