unit mm
use std

gap := 5

in std.front {
  O := point
  fix((0, 0)) O
  low := circle(center: O) hint(r: 30)
  radius(30) low

  Q0 := point hint((35, 0))
  Q1 := point hint((35, 35))
  Q2 := point hint((0, 35))
  R := point hint((24.75, 24.75))

  // feet on the lower curve, each a gap away along the radius there,
  // which is the curve normal
  F0 := point hint((30, 0))
  F1 := point hint((21.21, 21.21))
  F2 := point hint((0, 30))
  F0 coincident low
  F1 coincident low
  F2 coincident low
  length(gap) line(F0, Q0)
  length(gap) line(F1, R)
  length(gap) line(F2, Q2)
  length(30 + gap) line(O, Q0)
  length(30 + gap) line(O, R)
  length(30 + gap) line(O, Q2)
  length(1.4142135623730951 * (30 + gap)) line(O, Q1)

  horizontal line(F0, Q0)
  vertical line(F2, Q2)
  // R and Q1 on the diagonal: both on one ray from the origin, at 45 degrees
  D := point
  fix((10, 10)) D
  R coincident line(O, D)
  Q1 coincident line(O, D)
}
