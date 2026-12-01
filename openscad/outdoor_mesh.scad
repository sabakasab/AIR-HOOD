// Fine square-cell mesh disc for the outdoor pipe tip (printable).
// Seats behind the tip lip; mesh_retainer clamps it from the inside.
include <common.scad>;

module outdoor_mesh() {
    od = mesh_fine_od;
    t = mesh_fine_t;
    pitch = mesh_fine_pitch;
    bar = mesh_fine_bar;
    frame = mesh_fine_frame;
    // Lattice spans past the frame ID so bars fuse into the rim
    span = od - frame + 1.0;
    n = ceil(span / pitch);

    union() {
        // Solid rim
        difference() {
            cylinder(d = od, h = t);
            translate([0, 0, -0.1])
                cylinder(d = od - 2 * frame, h = t + 0.2);
        }

        // Additive XY lattice (fast CGAL vs hundreds of hole cuts)
        intersection() {
            translate([0, 0, -0.05])
                cylinder(d = od - 0.2, h = t + 0.1);
            union() {
                for (i = [-n : n]) {
                    x = i * pitch;
                    translate([x - bar / 2, -span / 2, 0])
                        cube([bar, span, t]);
                }
                for (i = [-n : n]) {
                    y = i * pitch;
                    translate([-span / 2, y - bar / 2, 0])
                        cube([span, bar, t]);
                }
            }
        }
    }
}

outdoor_mesh();
