use <tree.scad>

N           = 50;     // number of trees
area        = 300;    // forest footprint (area x area square, centred on origin)
master_seed = 0;      // change to get a different forest layout

xs  = rands(-area/2, area/2,  N, master_seed);
ys  = rands(-area/2, area/2,  N, master_seed + 1);
lvl = rands(3, 5.99,          N, master_seed + 2);
bf  = rands(3, 6.99,          N, master_seed + 3);
s   = rands(0, 99999,         N, master_seed + 4);

for (i = [0:N-1])
    translate([xs[i], ys[i], 0])
        tree(levels=floor(lvl[i]), branching_factor=floor(bf[i]), seed=floor(s[i]));
