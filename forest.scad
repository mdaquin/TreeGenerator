use <tree.scad>

N           = 60;     // number of trees
area        = 300;    // forest footprint (area x area square, centred on origin)
master_seed = 0;      // change to get a different forest layout

// Ground – larger than the forest so its edges stay out of frame
color([0.22, 0.18, 0.10])
    translate([0, 0, -1]) cube([800, 800, 2], center=true);

// Sky backdrop on three sides (leave the front open for the camera).
// Panels are tall, wide, and set well back beyond the forest edge.
sky_d = 400;   // distance from centre to each panel
sky_w = 1000;  // panel width (wide enough to cover corners)
sky_h = 500;   // panel height

color([0.45, 0.68, 0.92]) {
    translate([0,      sky_d, sky_h/2]) cube([sky_w, 4, sky_h], center=true);  // back
    translate([-sky_d, 0,     sky_h/2]) cube([4, sky_w, sky_h], center=true);  // left
    translate([ sky_d, 0,     sky_h/2]) cube([4, sky_w, sky_h], center=true);  // right
}

xs  = rands(-area/2, area/2,  N, master_seed);
ys  = rands(-area/2, area/2,  N, master_seed + 1);
lvl = rands(3, 5.99,          N, master_seed + 2);
bf  = rands(3, 6.99,          N, master_seed + 3);
s   = rands(0, 99999,         N, master_seed + 4);

for (i = [0:N-1])
    translate([xs[i], ys[i], 0])
        tree(levels=floor(lvl[i]), branching_factor=floor(bf[i]), seed=floor(s[i]));
