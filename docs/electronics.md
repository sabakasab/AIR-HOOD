# Electronics — RF remote fake hood

No switch on the housing: on/off via an RF keyfob. A master switch inside the bay cuts
the cell for storage. The motor runs straight off the 1S cell — no boost converter.

Moscow SKUs and shop links: **[shopping.md](shopping.md)** (Russian).

## BOM (buy)

| Item | Spec | Notes |
|------|------|-------|
| DC motor | 3–6 V class, body ≤ Ø21 × 39 mm, shaft Ø2 × ≥ 10 mm (ChipDip R140-08500 5 V) | Sits in the bay saddle. Measure body and shaft after purchase, set `motor_*` in `config.scad`, re-run the checks |
| LiPo pouch 1S | 300–800 mAh, ≤ 45 × 25 × 9 mm, **with protection PCB** | Lies flat on the bay shelf. No 18650 — it does not fit |
| Charger board | TP4056 **Type-C with protection** (DW01 + FS8205), about 26 × 17 mm | On edge in the bay grooves. Charge current ≤ 0.5 C: replace `RPROG` — most boards ship with 1.2 kΩ (1 A) |
| RF kit | 433 MHz receiver + keyfob, receiver supply must cover **3.0–4.2 V** (e.g. modules marked 3.6–24 V DC), **toggle** mode | Never a 220 V module |
| MOSFET | only for a receiver with a logic output: IRLML6344 / AO3400 (SOT-23) or similar logic-level N-channel | A receiver with a relay output needs nothing else |
| LED | 5 mm, diffused | In the cover boss |
| Resistor | 220 Ω for red/green, 100 Ω for white/blue | LED ballast from the 3.0–4.2 V rail |
| Capacitor | 100 nF ceramic | Across the motor terminals (brush noise into the receiver) |
| Fuse | 1 A (polyfuse or a miniature fuse holder) | In the battery lead — the cell can deliver far more than the wiring can take |
| Master switch | any small slide or toggle switch | Inside the bay |
| Wire | 26–28 AWG silicone, 2 colours | Motor, LED (two wires ~200 mm), receiver |

## Wiring

```
LiPo + ────[fuse 1 A]────[master switch]──── TP4056 B+
LiPo − ───────────────────────────────────── TP4056 B−

TP4056 OUT+ ──┬── receiver V+
               └── relay COM            (relay-output receiver)
TP4056 OUT− ───── GND common

receiver relay NO ──┬── motor + ──[100 nF]── motor − ── GND
                    └── LED + ──[R]── LED − ── GND

-- or, for a logic-output receiver --
receiver OUT ── MOSFET gate (+ 100 kΩ to GND)
TP4056 OUT+ ── motor + , LED + (through R)
MOSFET drain ── motor − , LED −        MOSFET source ── GND
```

One keyfob button toggles motor and LED together. On a learning receiver: press its
learn button, press the keyfob button once.

- Motor wires twisted together, 100 nF right at the terminals.
- The receiver output must not feed back into the charger: take the load from `OUT+`/`OUT−`
  (through the protection), never from `B+`.
- LED wires run from the bay through the closed path in [assembly.md](assembly.md);
  allow 200 mm.

## Placement (inside the bay, behind the baffle)

- Motor in the saddle, two zip ties. Battery flat on the +Y shelf (the hood top),
  velcro strap. TP4056 on edge in the grooves, USB-C in the cutout at the bay bottom.
- Receiver and MOSFET/relay: the free space beside the motor (left or right of the
  saddle, between it and the bay wall). Fix with double-sided foam tape or a wire
  clamp; keep 5 mm clear of the board grooves and of the battery.
- Antenna (17 cm wire on 433 MHz receivers): run it straight up along the inside of
  the bay wall. PLA is transparent for RF, but keep the wire off the motor and battery.
- Master switch and fuse reachable from the open rear of the bay (the wall plate comes
  off with 2 screws).

## Charging

- `RPROG` sets the current: I = 1.2 V / RPROG. Stock 1.2 kΩ = 1 A is too much for a
  small pouch. 3.9 kΩ ≈ 310 mA for 600–800 mAh cells, 5.1 kΩ ≈ 240 mA for 300–500 mAh.
- Switch the master switch off while charging: the TP4056 has no load sharing, a running
  motor keeps it from terminating.
- USB-C cable with a **straight** plug (overmold ≤ 12.4 × 6.5 mm); right-angle overmolds
  do not fit the 13 × 13 cutout.
- Charge cut-off 4.2 V; the protection board cuts the load at about 3.0 V. Charge when
  the impeller visibly slows down.

## Runtime (estimate)

| Load | At 3.7 V |
|------|----------|
| Motor R140 with the impeller, free-running | ~80–150 mA |
| LED | ~10 mA |
| Receiver | ~5 mA standby, ~40 mA while a relay module is on |
| Total | ~100–200 mA |

500 mAh pack → 3–4 h; 800 mAh pack → 5–7 h. The receiver's standby current drains the
pack in about a week — that is what the master switch is for.

## Rejected

- Boost converter (5 V / 12 V): motor and wide-input receivers run from 3.0–4.2 V
  directly; a boost only costs efficiency and space.
- 18650 cell: does not fit the bay; the pouch does.
- Spring/pogo contacts in the cover; a visible wall switch; always-on without remote.
