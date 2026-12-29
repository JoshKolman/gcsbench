unit mm
use std

mx := 65.05191910421242
my := 0

// The channel wall written out: the generatrix is the cubic B-spline with poles (30, 0),
// (33.5, 10), (34, 20), (33.5, 30), (30, 40) in (radius, z) on clamped uniform knots, taken
// round the z axis. `m1` has for its coordinates the second, third and fourth blending
// functions along u, as in ball_over_hills.
component Channel(o: point, x: line, y: line, z: line, u: Scalar, v: Scalar) {
  ma := min(2 * u, 1)
  mb := max(2 * u - 1, 0)
  m1 := point hint((0.25, 0.5, 0.25))
  o distance((3 * ma * (1 - ma)^2 + 1.5 * ma^2 * (1 - ma) + ma^3 / 4) * (1 - mb)^3, along: x) m1
  o distance(1.5 * ma^2 * (1 - ma) + ma^3 * ((1 - mb)^3 / 2 + 1.5 * mb * (1 - mb)^2), along: y) m1
  o distance(ma^3 * ((1 - mb)^3 / 4 + 1.5 * mb * (1 - mb)^2 + 3 * mb^2 * (1 - mb)), along: z) m1
  r := 30 * (1 - ma)^3 + 33.5 * m1.x + 34 * m1.y + 33.5 * m1.z + 30 * mb^3
  h := 10 * m1.x + 20 * m1.y + 30 * m1.z + 40 * mb^3
  p := point hint((33.75, 0, 20))
  o distance(r * cos(v * 360deg), along: x) p
  o distance(r * sin(v * 360deg), along: y) p
  o distance(h, along: z) p
}

o := point
fix((0, 0, 0)) o
ex := point
ey := point
ez := point
fix((1, 0, 0)) ex
fix((0, 1, 0)) ey
fix((0, 0, 1)) ez
xl := line(o, ex)
yl := line(o, ey)
zl := line(o, ez)
channel := trace(Channel(o, xl, yl, zl).p over (u in (0, 1), v in (0, 1)))


A := point hint((32.53, -6.59, 11.875))
B := point hint((32.53, 6.59, 11.875))
A2 := point hint((34.08, -6.91, 21.75))
B2 := point hint((34.08, 6.91, 21.75))
A coincident channel
B coincident channel
o distance(11.875, along: zl) A
o distance(11.875, along: zl) B
ab := line(A, B)
length(13.186676831522188) ab
M := point hint((32.53, 0, 11.875))
o distance(mx / 2, along: xl) M
o distance(my / 2, along: yl) M
o distance(11.875, along: zl) M
am := line(A, M)
bm := line(B, M)
length(6.593338415761094) am
length(6.593338415761094) bm
// tangency stated by the ruling geometry: length 10, rise to z 21.7494
// (slope 0.16 along the generatrix), cross distance pinning the same angle
// as the foot; the surface-perpendicular statement does not solve
aa := line(A, A2)
length(10) aa
length(16.797811734379323) line(A2, B)
o distance(21.74940631916705, along: zl) A2
bb := line(B, B2)
length(10) bb
length(16.797811734379323) line(B2, A)
o distance(21.74940631916705, along: zl) B2
