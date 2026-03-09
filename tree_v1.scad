// ── Forest Tree Generator ────────────────────────────────────────────────────
//
// module tree(levels, branching_factor, seed)
//
//   levels           – branching depth; 3–5 is realistic
//   branching_factor – child branches per node; 2–4 is realistic
//   seed             – integer; change to get a structurally different tree
//
// ────────────────────────────────────────────────────────────────────────────


// --- internal scaling helpers -----------------------------------------------

// Base trunk length / radius scale down geometrically toward the tips.
function _len(level, levels) = 26 * pow(0.63, levels - level);
function _rad(level, levels) = 2.5 * pow(0.60, levels - level);


// --- cheap integer hash for propagating independent child seeds --------------
//
// Mixing seed, child index, and current level keeps each branch's random
// values independent without needing a global random stream.

function _hash(s, i, l) = (s * 1664525 + i * 22695477 + l * 1013904) % 99991;


// --- foliage cluster rendered at each branch tip ----------------------------

module _foliage(radius, seed) {
    g = 0.38 + rands(0, 0.18, 1, seed)[0];   // slight hue variation
    color([0.10, g, 0.08])
    sphere(r = radius * 5.5, $fn = 8);
}


// --- recursive branch -------------------------------------------------------
//
// Random values drawn at each node control:
//   rv[0] – length jitter          (±20% of the nominal length)
//   rv[1] – tilt jitter            (20–60° from vertical)
//   rv[2] – azimuthal spread jitter(spreads children less uniformly)
//   rv[3] – (reserved / unused, keeps the draw consistent)

module _branch(level, levels, bf, seed) {
    rv  = rands(0, 1, 4, seed);
    len = _len(level, levels) * (0.80 + rv[0] * 0.40);
    r1  = _rad(level, levels);
    r2  = r1 * 0.72;

    // Bark colour lightens slightly toward the tips.
    bk = 0.22 + 0.03 * (levels - level);
    color([bk + 0.13, bk, bk * 0.60])
    cylinder(h = len, r1 = r1, r2 = r2, $fn = 7);

    translate([0, 0, len]) {
        if (level >= levels) {
            _foliage(r2, seed);
        } else {
            for (i = [0 : bf - 1]) {
                cs   = _hash(seed, i, level);
                crv  = rands(0, 1, 2, cs);
                tilt = 20 + crv[0] * 40;                   // 20–60° from vertical
                az   = (360.0 / bf) * i
                      + (crv[1] - 0.5) * (120.0 / bf);    // azimuthal jitter

                rotate([0, 0, az])
                rotate([tilt, 0, 0])
                _branch(level + 1, levels, bf, cs);
            }
        }
    }
}


// --- public module ----------------------------------------------------------

module tree(levels = 4, branching_factor = 3, seed = 42) {
    _branch(1, levels, branching_factor, seed);
}


// ── Example usage ───────────────────────────────────────────────────────────
//
// Uncomment variations to compare different structures:
//
//   tree(levels=3, branching_factor=2, seed=42);   // sparse sapling
//   tree(levels=4, branching_factor=3, seed=42);   // typical forest tree
//   tree(levels=5, branching_factor=3, seed=99);   // dense canopy
//   tree(levels=4, branching_factor=4, seed=7);    // wide bushy tree

tree(levels = 4, branching_factor = 3, seed = 42);
