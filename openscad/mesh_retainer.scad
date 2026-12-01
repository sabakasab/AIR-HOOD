// Backing ring for a purchased insect mesh disc: slides into the pipe tip
include <common.scad>;

module mesh_retainer() {
    duct_tube(duct_id - 2 * fit_slide, duct_id - 2 * fit_slide - 4.8, retainer_h);
}

mesh_retainer();
