#import "@preview/cetz:0.3.4"

#let parameterform-bild = cetz.canvas({
  import cetz.draw: *

  // Punkt der Ebene: A + s * AB + t * AC
  let E(s, t) = (1.7 + 1.9 * s + 0.9 * t, 2.5 - 0.4 * s + 1.2 * t)
  let (O, A, B, C, D, X) = ((0, 0), E(0, 0), E(1, 0), E(0, 1), E(2, 0), E(2, 1.5))

  // seite: Seite der Beschriftung, die am Pfeil liegt
  let pfeil(a, b, farbe, name, seite, dick: 1.6pt, dash: none, pos: 50%) = {
    line(
      a,
      b,
      stroke: (paint: farbe, thickness: dick, dash: dash),
      mark: (end: "stealth", fill: farbe, stroke: (dash: "solid")),
    )
    content((a, pos, b), text(farbe, name), anchor: seite, padding: 0.12)
  }
  let achse = pfeil.with(dick: 0.8pt, pos: 100%)

  // Achsen
  achse(O, (-1.4, -0.75), gray, $x$, "north-east")
  achse(O, (8.7, 0), gray, $y$, "west")
  achse(O, (0, 5.7), gray, $z$, "south")

  // Ebene
  line(E(-0.4, -0.6), E(2.95, -0.6), E(2.95, 2), E(-0.4, 2), close: true, fill: rgb("#fbecc1"), stroke: rgb("#b8902a"))
  content(E(-0.15, 1.75), $E$)

  // Vektoren
  pfeil(B, D, red, $s dot arrow(A B)$, "north-east", dick: 1pt, dash: "dashed", pos: 90%)
  pfeil(D, X, purple, $t dot arrow(A C)$, "north-west", dick: 1pt, dash: "dashed")
  pfeil(O, X, black, $arrow(x)$, "south-east", dick: 1.2pt, pos: 70%)
  pfeil(O, A, blue, $arrow(p)$, "south-east")
  pfeil(A, B, orange, $arrow(A B)$, "north-east", pos: 75%)
  pfeil(A, C, red, $arrow(A C)$, "north-west", pos: 70%)

  // Punkte
  for (p, name, seite) in ((O, $O$, "south-east"), (A, $A$, "south-east"), (X, $X$, "south-west")) {
    circle(p, radius: 0.06, fill: black)
    content(p, name, anchor: seite, padding: 0.12)
  }
})

