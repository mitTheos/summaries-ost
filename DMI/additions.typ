#import "@preview/mannot:0.4.0": *
#import "img/parameterform-illustration.typ": parameterform-bild

#set heading(numbering: "1.")
#set enum(numbering: "1.1.")

= Additions to DMI Summary

== Multiplikatives Inverses
For alle $a in ZZ_q$ ist $b in ZZ_q$ das multiplikative inverse wenn $a dot b eq.triple 1"mod"q$

$<==> a dot b eq.triple 1 + k dot q$

$<==> "ggT(q,b)"$

=== Quick Check bei einfachen beispielen
e.g. Multiplikatives Inverses von 2 in $ZZ_9$

zu eins 9 hinzufuegen bis etwas ensteht, dass durch 2 Zeilbar ist

$1 + 9 dot k = t%2 eq.triple 0 =>$ Multiplikatives Inverses von 2

$1 + 9 dot 1 = 10 -> 10%2 = 0 -> 10/2 =underline(underline(5 = "Multiplikatives Inverses"))$

verwende Euklidischer Algorithmus um zu berechnen bei komplexen Faellen

== Eulersche $phi$ funktion
1. $n =$ Primzahl und $n in NN$
  $ phi(n) = n-1 $
  $ "e.g." phi(7) = 6 $
2. $n =$ Primzahl, $n in NN$ und $p in NN without {0}$
  $ phi(n^p) = n^(p-1) dot (n-1) $
  $ "e.g." phi(3^4) = 3^3 dot 2 = 54 $
3. $n !=$ Primzahl, ggT($n,m$) = 1 und $m,n in NN without {0}$
  $ phi(n dot m) = phi(n) dot phi(m) $
  $ "e.g." phi(91) = phi(7) dot phi(13) = 6 dot 12 = 72 $

== RSA Verschluesslung

+ Waehle zwei Primzahlen $p, q$
+ Berechne $n=q dot p$
+ Berechne $phi(n)= (q-1) dot (p-1)$
+ Waehle $a,b$ so dass, $a dot b eq.triple 1 mod phi(n)$
  + Falls b gegeben choose any ggT($x,b$)=1 _(same for a)_
  + Erweitereter Euklidscher Algorithmus mit $x,b$
  + $a=$ Multiplkates Inverses von $b_x$
+ $n,b = "public key", n,a = "private key"$

_Verschluesseln_: $v = k^b mod n$


_Entschluesseln_: $k = v^a mod n = k^a^b mod n$

wobei: v = verschluesselung, k = klartext

#pagebreak()
== Vollstaendige Induktion
_beweisen, dass etwas immer gilt_

e.g.

$ S(n)=mark(sum_(k=1)^n k, #orange, #<ver>)=mark(1/2n dot (n+1), #blue, #<indu>)), forall n in NN, n >=1 $

1. Verankerung
_stimmt bei $n=1$_
$ S(n)=mark(sum_(k=1)^1 k, #orange, #<ver>)=mark(1/2 dot 1 dot (1+1), #blue, #<indu>) $
#annot((<ver>, <indu>), pos: top, dy: -0.5em, leader-connect: "elbow")[ $n=1 "einsetzen"$]

2. Induktionsschritt
  1. Annahme: Formal gilt fuer $n$
  $ S(n)=sum_(k=1)^(n) k = mark(1/2 dot n dot (n+1), #blue) $
  2. Zu zeigen: Formel gilt auch fuer $n+1$
  $ S(n+1)=sum_(k=1)^(n+1) k = mark(1/2 dot (n+1) dot ((n+1) + 1), #purple) $
  3. Beweisen: unter Annahme (1.) stimmt
  $ S(n+1)= sum_(k=1)^(n+1) k = sum_(k=1)^n k mark(+(n+1), #teal) $

  $ "(1.)" -> mark(1/2 dot n dot (n+1), #blue) mark(+(n+1), #teal) $

  Es bleibt zu zeigen:

  $ mark(1/2 dot n dot (n+1), #blue) mark(+(n+1), #teal) = mark(1/2 dot (n+1) dot ((n+1) + 1), #purple) $

  $
    mark(1/2 dot n dot cancel((n+1)), #blue) mark(cancel(+(n+1)), #teal) = mark(1/2 dot cancel((n+1)) dot (n+2), #purple)
  $

  $ mark(1/2 dot n, #blue) mark(+1, #teal) = mark(1/2 dot (n+2), #purple) $

  $ underline(underline(mark(1/2 dot n, #blue) mark(+1, #teal) = mark(1/2 dot n+1, #purple))) $

#pagebreak()

== Ebenen
=== Parameterform
#figure(scale(80%, reflow: true, parameterform-bild))

$
  E: arrow(x) = mark(arrow(0 A), #fuchsia, #<stutzvec>) + s dot mark(arrow(A B), #orange, #<spannvec1>) + t dot mark(arrow(A C), #red, #<spannvec2>)
$
#annot(<stutzvec>)[$"Stueztvektor" arrow(p)$]
#annot((<spannvec1>, <spannvec2>), pos: top, dy: -0.5em, leader-connect: "elbow")[Spannvektoren]

==== Aus Koordinatenform umwandeln:
e.g.
$ 3x + 2y + 6z = 4 $
1. Nach einfachster Variabel aufloesen:
$ 2y = -3x - 6z + 4 $
$ y = -3/2x - 3z + 2 $
2. Andere Variablen definieren:
$ x=s $
$ z=t $
3. Einsetzen
$ vec(s, -3/2s-3t+2, t) $
$ = vec(0, 2, 0)+s dot vec(1, -3/2, 0) + t dot vec(0, -3, 1) $

=== Normalenform
$ E: (arrow(x)-mark(arrow(p), #fuchsia)) dot mark(arrow(n), #olive, #<normvec>) $
#annot(<normvec>)[Normalenvektor]

==== Aus Parameterform umwandeln:

$
  mark(arrow(p), #fuchsia) "bleibt" , mark(arrow(n), #olive) = mark(arrow(A B), #orange) times mark(arrow(A C), #red)
$

==== Normvektor aus Koordinatenform umwandeln:
_Stuetzvektor anhand Umformung in Parameterform_

$ E: markul(a, #red)x + markul(b, #blue)y + markul(c, #purple)z = 0 $

$ mark(arrow(n), #olive, #<normvec>) = vec(markul(a, #red), markul(b, #blue), markul(c, #purple)) $

=== Vereinfachte Normalenform

$ E: mark(arrow(b), #blue) = mark(arrow(p), #fuchsia) dot mark(arrow(n), #olive) $

$ E: arrow(x) dot mark(arrow(n), #olive) - mark(arrow(b), #blue) $

=== Koordinatenform
$ E: a x + b y + c z + d = 0 $

==== Aus Parameterform umwandeln:

$
  vec(
    x-mark(arrow(p)_1, #fuchsia),
    y-mark(arrow(p)_2, #fuchsia),
    z-mark(arrow(p)_3, #fuchsia),
  ) dot mark(arrow(n), #olive) = 0 = a x + b y + c z + d
$

== Winkel zwischen Vektoren
$
  arrow(a) dot arrow(b)
  = |arrow(a)| dot |arrow(b)| dot cos(phi)
  = a_1 dot b_1 + a_2 dot b_2 + a_3 dot b_3
$
$ arccos((arrow(a) dot arrow(b)) / (|arrow(a)| dot |arrow(b)|)) = phi $
