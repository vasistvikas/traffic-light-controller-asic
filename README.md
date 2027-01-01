# Traffic Light Controller | RTL-to-GDSII (90 nm)

A six-state Verilog FSM and academic ASIC physical-design project using Cadence Genus and Innovus. The repository includes source RTL, a self-checking testbench, synthesis constraints, historical synthesis reports, a gate-level netlist and a layout image.

## Architecture

The one-hot FSM drives two three-bit signal groups. Each phase has a fixed duration in clock cycles.

| State | North-South | West-East | Cycles |
|---|---|---|---:|
| S0 | Green | Red | 15 |
| S1 | Yellow | Red | 2 |
| S2 | Red | Red | 3 |
| S3 | Red | Green | 2 |
| S4 | Red | Yellow | 2 |
| S5 | Red | Red | 2 |

Encoding: green = `001`, yellow = `010`, red = `100`. Active-high asynchronous reset starts S0. Invalid state decoding defaults to all-red, and the next clock recovers through S5. This is an educational controller, not a certified traffic-safety system.

```mermaid
stateDiagram-v2
    [*] --> S0
    S0 --> S1: 15 clocks
    S1 --> S2: 2 clocks
    S2 --> S3: 3 clocks
    S3 --> S4: 2 clocks
    S4 --> S5: 2 clocks
    S5 --> S0: 2 clocks
```

## Functional simulation

Install Icarus Verilog (or use your preferred Verilog simulator):

```sh
make test
```

The testbench checks two full state sequences, phase lengths, asynchronous reset and absence of simultaneous green indications. The first corrected-RTL regression passed on 1 January 2027 in [GitHub Actions](https://github.com/vasistvikas/traffic-light-controller-asic/actions/runs/53112980351). This verifies behavioral simulation only, not revised synthesis or physical design.

## Historical synthesis results

The checked-in Genus 21.14 reports were generated on 28 March 2026. They are retained as historical evidence, **not reruns of the corrected RTL**.

| Metric | Historical result |
|---|---:|
| Technology | 90 nm |
| Clock target | 1 ns (1 GHz) |
| Cell count | 60 |
| Cell area | 535.128 µm² |
| Critical data-path delay | 616 ps |
| Reported setup slack | +284 ps |
| Reported total power estimate | 0.277 mW |

Source: [area](trafficlight_area.rpt), [timing](trafficlight_timing.rpt), [power](trafficlight_power.rpt). The timing report is at the typical operating condition and is a Genus synthesis report, not post-route sign-off. The historical power report also lists latch power; the revised combinational decoder now includes defaults to avoid inferring latches. Re-run synthesis and physical design to determine the revised results.

## Physical design

The original academic flow included synthesis, floorplanning, power planning, placement, CTS, routing and physical verification. The layout image is included below. A post-route timing report and DRC/LVS sign-off reports are not present in this repository, so those results cannot be independently verified here.

![Historical layout](TF_layout.jpg)

## Repository contents

| File | Purpose |
|---|---|
| `trafficlight.v` | Revised FSM RTL |
| `trafficlight_tb.v` | Self-checking regression |
| `Makefile` | Portable simulation command |
| `trafficlight_input.sdc` | Original synthesis constraints |
| `trafficlight_netlist.v` | Historical generated netlist |
| `trafficlight_*.rpt` | Historical synthesis reports |
| `genus.cmd*`, `genus.log*` | Original tool commands and logs |
| `TF_layout.jpg` | Original layout image |

The original Cadence flow depends on locally licensed tools and technology libraries not included in this repository. Do not redistribute those libraries. Review report provenance and permissions before sharing additional tool output.

## Author

Vasist Vikas Reddy T. · B.E. Electronics and Communication Engineering · CBIT (expected June 2027)

[LinkedIn](https://www.linkedin.com/in/vasist-vikas-reddy-3b2179303/)
