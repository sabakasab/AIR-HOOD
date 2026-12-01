// Backing ring: clamps outdoor_mesh (or a bought disc) against the pipe tip lip
include <common.scad>;

module mesh_retainer() {
    duct_tube(duct_id - 2 * fit_slide, duct_id - 2 * fit_slide - 4.8, retainer_h);
}

mesh_retainer();
