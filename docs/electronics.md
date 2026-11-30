# Electronics — RF remote fake hood

No external switch on the housing. On/off via RF keyfob (“by air” look).

Concrete Moscow SKUs and shop links: **[shopping.md](shopping.md)**.

## BOM (buy)

| Item | Spec | Notes |
|------|------|-------|
| DC motor | 5 V, body ~Ø21×25–39; **shaft often Ø2 mm** (ChipDip R140-08500) | Not a ready PC fan; retune `motor_shaft_d` after purchase |
| Impeller | **Printed** (`impeller.scad`) | Low pitch, dense blades |
| Li-ion cell | **LiPo 1S 600–1000 mAh** (≤45×25×9) or 14500 | ~60 min motor+LED; fits cradle in `motor_bay` |
| Charger | TP4056 with protection, Type-C mini | On internal PCB shelf; port at bay bottom cutout |
| Boost | 5 V / ≥0.5 A, or TP4056+boost combo | Same compartment behind baffle |
| RF kit | 433 MHz mini RX **3.6–24 V** + keyfob, toggle | Inside bay; **not** 220 V; no external switch on housing |
| LED | 5 mm | Status “running” |
| Resistor | 220–470 Ω for LED | Match LED Vf and 5 V rail |
| Wire | 26–28 AWG silicone | Motor + LED + RX |
| Set screw / glue | M2 × 4–6 or CA on Ø2 shaft | Impeller hub |

## Wiring (ASCII)

```
[18650] --+-- [TP4056 BAT+/-]
          |
          +-- [Boost 5V OUT] --+-- [RF RX VCC]
                               |
                               +-- [RF RX OUT] --> gate/coil
                               |
                               +-- MOSFET/relay NO --+-- [Motor +]
                                                     +-- [LED +]-R-
                               GND ------------------+-- [Motor -]
                                                     +-- [LED -]
                                                     +-- [RX GND]
```

Remote button toggles RX output → motor and LED together.

## Placement

- Battery cradle + PCB shelf: **inside** `motor_bay`, behind the baffle (no external pocket).
- Charge USB-C: cutout at bottom of bay cylinder.
- LED: `grille_cover` boss; wires through baffle wire holes.
- Access: unsnap grille → impeller; unsnap bay from wall plate for battery/RF service.

## Runtime target (~60 min)

| Load | Estimate |
|------|----------|
| Motor (R140 + mild impeller) | ~100–180 mA @ 5 V |
| LED + RX | ~25–40 mA |
| Total | ~150–220 mA |
| Pack | 600–1000 mAh 1S → **~45–90 min** usable after boost losses |

Size the pack for **about one hour**, not all-day.

## Rejected

- Spring/pogo contacts in the cover (operator preference).
- Visible wall switch.
- Always-on without remote (battery life + less “air control” story).
