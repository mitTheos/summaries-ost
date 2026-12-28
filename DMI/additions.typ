#import "@preview/mannot:0.4.0": *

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

$1 + 9 dot k = t%2 eq.triple 0 =>"Multiplikatives Inverses von 2"$

$1 + 9 dot 1 = 10 -> 10%2 = 0 -> 10/2 =underline(underline(5 = "Multiplikatives Inverses"))$

verwende Euklidischer Algorithmus um zu berechnen bei komplexen Faellen

== RSA Verschluesslung

+ Waehle zwei Primzahlen $p, q$
+ Berechne $n=q dot p$
+ Berechne $phi(n)= (q-1) dot (p-1)$
+ Waehle $a,b$ so dass, $a dot b eq.triple 1 mod phi(n)$
  + Falls b gegeben choose any ggT($x,b$)=1 _(same for a)_
  + Erweitereter Euklidscher Algorithmus mit $x,b$
  + $a=$ Multiplkates Inverses von $b_x$
+ $n,b = "public key", n,b = "private key"$

#pagebreak()
== Vollstaendige Induktion
_beweisen, dass etwas immer gilt_

e.g.

$display(S(n)=mark(sum_(k=1)^n k, #orange, #<ver>)=mark(1/2n dot (n+1), #blue, #<indu>))$

\
1. Verankerung
\
$display(S(n)=mark(sum_(k=1)^1 k, #orange, #<ver>)=mark(1/2 dot 1 dot (1+1), #blue, #<indu>))$
#annot(<ver>, pos: top + left, dy: -0.5em, leader-connect: "elbow")[ $n=1 "einsetzen"$]
#annot(<indu>, pos: top + right, dy: -0.5em, leader-connect: "elbow")[ $n=1 "einsetzen"$]

2. Induktionsschritt
  1. Annahme: Formal gilt fuer $n$
  $display(S(n)=sum_(k=1)^(n) k = mark(1/2 dot n dot (n+1), #blue))$
  2. Zu zeigen: Formel gilt auch fuer $n+1$
  $display(S(n+1)=sum_(k=1)^(n+1) k = mark(1/2 dot (n+1) dot ((n+1) + 1), #purple))$
  3. Beweisen: unter Annahme (1.) stimmt
  $display(S(n+1)= sum_(k=1)^(n+1) k = sum_(k=1)^n k mark(+(n+1), #teal))$

  (1.) -> $mark(1/2 dot (n+1) dot ((n+1) + 1), #purple) mark(+(n+1), #teal)$

  Es bleibt zu zeigen:

  $mark(1/2 dot n dot (n+1), #blue) mark(+(n+1), #teal) = mark(1/2 dot (n+1) dot ((n+1) + 1), #purple)$

  $mark(1/2 dot n dot cancel((n+1)), #blue) mark(cancel(+(n+1)), #teal) = mark(1/2 dot cancel((n+1)) dot (n+2), #purple)$

  $mark(1/2 dot n, #blue) mark(+1, #teal) = mark(1/2 dot (n+2), #purple)$

  $underline(underline(mark(1/2 dot n, #blue) mark(+1, #teal) = mark(1/2 dot n+1, #purple)))$

