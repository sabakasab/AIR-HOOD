# Assembly and masking checklist

Dimensions and fits: [dimensions.md](dimensions.md). Wiring: [electronics.md](electronics.md).

## Hardware (not printed)

| Item | Qty | Used for |
|------|----:|----------|
| M3×10 self-tapping screw (for plastics, pan or countersunk head) | 8 | 2 bay → wall plate, 2 cover → bay, 2 louvers → flange, 2 pipe → louvers |
| M2×8 socket set screw, fully threaded (DIN 913) | 1 | impeller on the motor shaft |
| Zip tie 2.5 mm | 2 | motor in the saddle (clamp + stop) |
| Small zip tie ~100 mm | 1 | TP4056 board in its grooves |
| Velcro strap 10 mm, ~150 mm | 1 | battery on the shelf |
| 5 mm LED + resistor | 1 | status LED |
| Wall anchors for Ø5 holes | 8 | 4 indoor, 4 outdoor |

## Print settings (starting point)

All STLs are exported in print orientation. Layer 0.2 mm, 3 perimeters, 20–30 % infill.

| Part | Material | Orientation | Supports | Notes |
|------|----------|-------------|----------|-------|
| `wall_mount` | PLA | plate on the bed | none | |
| `motor_bay` | PLA | light-trap ring on the bed | **build plate only** | Supports land under the baffle centre, 3 mm above the bed. Everything inside stands on the baffle; the PCB fins are short one-sided bridges, sag there is harmless. |
| `impeller` | PLA | hub on the bed | none | Wide overlapping paddles + tip shroud; root ribs bridge to the hub. Print slow (≤ 40 mm/s) so the thin paddles bond. |
| `grille_cover` | PLA | face on the bed | none | The wire rib stands on the trap ring. |
| `outdoor_flange` | PETG / ASA | plate on the bed | none | |
| `outdoor_louvers` | PETG / ASA | as exported | none | 42° slabs |
| `outdoor_pipe` | PETG / ASA | tip on the bed | none | 102 mm tall; tip lip catches `outdoor_mesh` |
| `outdoor_mesh` | PETG / ASA | flat | none | fine lattice; print slow (≤ 40 mm/s), 100 % infill |
| `mesh_retainer` | PETG | flat | none | clamps `outdoor_mesh` against the tip lip |

The sliding fits use 0.3 mm radial clearance: print one part first (the bay) and check it
with the cover before running the whole set. If a fit is tight, sand the spigot — do not
scale the parts. Deburr the Ø3.4 clearance holes; the Ø2.5 pilots are meant to be threaded
by the screw.

## Indoor order

1. **Motor.** Slide the motor into the saddle from behind, shaft first through the Ø12
   hole in the baffle, until its face touches the baffle. Zip ties through the slot pairs:
   one on the body, one behind the motor as a stop. Trim.
2. **Battery.** Velcro strap through the two slots in the shelf, pack flat on the shelf
   (+Y side, the hood top), strap around the pack.
3. **TP4056.** Solder the wires first. Slide the board on edge into the grooves from the
   centre of the bay, USB-C toward the cutout at the bay bottom, until the connector is
   flush with the bay wall. Check with the cable: the plug must reach the connector.
   Zip tie through the slots of the two end towers.
4. **Wiring** inside the bay per [electronics.md](electronics.md). Leave two LED wires
   ~150 mm long.
5. **LED wires through the baffle.** Push both wire ends into the notch at the top edge
   of the baffle (+Y) from the electronics side; pull them out of the notch at the bay
   front. They now lie in the open notch of the bay rim.
6. **Impeller.** Slide it onto the shaft, nose toward the cover, until the nose tip
   stands about 12 mm proud of the light-trap ring face. The hub bottom then clears the
   baffle by 0.3 mm (a strip of paper). The bore is deeper than the shaft, so nothing
   bottoms out — the set screw fixes the height. Tighten the M2×8 set screw between two
   blades, hex key from the front. Check that the impeller turns free of the baffle and
   the light trap.
7. **LED.** Push the LED into the cover hole from the front until flush. Bend the legs
   into the channel on the back of the face and solder the extension wires (strain-relief:
   the channel ends 1.5 mm past the LED axis). Lay the wires along the channel toward the
   axis, turn them outward into the notch behind the trap ring and push them into the
   slot of the wire rib on the skirt (tweezers from the back of the cover) until they
   come out of its open end.
8. **Cover on the bay.** LED side up (+Y is the hood top, the battery shelf side).
   Offer the cover straight, guide the wire ends from the rib slot into the notch of the
   bay rim, and slide the skirt over the bay. Stop when the two screw holes in the skirt
   line up with the pilots in the bay. 2 × M3×10 from below.
9. Pull the LED wires back through the baffle notch from inside the bay, solder to the
   driver. Close with the master switch off.
10. **Wall.** Plate on the wall with 4 anchors (no through-hole). Slide the bay's rear
    spigot into the plate cup, 2 × M3×10 from below through the cup. The plate screws sit
    behind the cover face and stay hidden.

## Outdoor order

1. `outdoor_louvers` over the flange spigot, 2 × M3×10 through the louver tube into the
   spigot pads (one on each side).
2. From the rear of the pipe tip: slide `outdoor_mesh` in until it seats on the tip lip,
   then `mesh_retainer` behind it (presses the disc against the lip). Optional: a bought
   mosquito disc instead of / in front of the print.
3. `outdoor_pipe` with its rear ring into the louver front, 2 × M3×10 through the louver
   tube into the ring.
4. Flange to the exterior wall, coaxial with the indoor unit (visual only).

## Paint / look

- Interiors of both assemblies: **matte black** (baffle, light traps, behind the louvers,
  the blind cone, the inner face of the cover and skirt, the wire rib).
- Exterior: match a real vent / the facade colour.
- Impeller: dark grey or black so the gaps disappear. Do not paint the hub bore or the
  blade roots heavily.

## Flashlight test (must pass)

1. Indoor, motor **off**: shine a torch through the grille → overlapping paddles block
   the line of sight (заход); no bright baffle between blades.
2. Indoor, motor **on**: weak airflow only. A strong draught into the room means the
   impeller pitch or speed is too high — accept as is for stealth, or use a lower voltage.
3. Outdoor: torch into the mesh → louvers and the blind cone hide the wall; no "end of
   tunnel" bright wall.
4. LED on: light must not leak through the cover face around the LED boss.

## Service

- 2 screws → cover off → impeller (unscrew the set screw) and the whole bay front.
- 2 screws → bay off the wall plate → battery, TP4056 and the receiver.
- Charging: USB-C cable with a **straight** plug through the cutout at the bay bottom.
