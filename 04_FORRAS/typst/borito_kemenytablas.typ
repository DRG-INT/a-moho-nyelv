#set page(width: 410.5mm, height: 282mm, margin: 0mm, fill: rgb("#1b1c2b"))
#set document(title: "A mohó nyelv, borító", author: "Lizicska Péter Pál")
#set text(font: "Recursive Sans", lang: "hu", fill: rgb("#fbf9f4"), hyphenate: false)
#set par(justify: false)
#place(top + left, image("/01_BORITO_ELOZEK/hatkep_behajtas.jpg", width: 194mm))
#place(top + left, dx: 216.5mm, image("/01_BORITO_ELOZEK/boritokep_behajtas.jpg", width: 194mm))
#place(top + left, dx: 194mm, rect(width: 22.5mm, height: 283mm, fill: rgb("#8f1d46")))
#place(top + left, dx: 240.5mm, dy: 31mm, text(size: 14pt, weight: 500)[Lizicska Péter Pál])
#place(top + left, dx: 239.5mm, dy: 42mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 58pt, weight: 800)[A mohó nyelv])
#place(top + left, dx: 240.5mm, dy: 62mm, text(size: 14pt, weight: 500)[Könyv a Julia programnyelvről])
#place(top + left, dx: 36mm, dy: 34mm, block(width: 132mm)[
  #text(size: 19pt, weight: 800, fill: rgb("#f6c65b"))[Hány vágány kell egy függvénynek?]
  #v(2mm)
  #set text(font: "Konyv Serif", size: 10.6pt)
  #set par(leading: 0.68em, spacing: 1.05em)
  2012-ben négy ember olyan nyelvet kért, amely gyors, mint a C, és kényelmes, mint a Python. Ez a könyv megméri, mennyit kaptak meg belőle.

Harmincöt fejezet az első összeadástól a grafikus kártyáig. Minden példa lefutott, minden szám mérés. A fejezetek végén számozott tételek mondják meg, mi biztos, mi valószínű, és mi nyitott.

A függelékben puskalap, átállás Pythonról, R-ről és MATLAB-ról, meg huszonegy feladat megoldással.

  #text(font: "Recursive Sans", size: 10pt, weight: 500)[Minősítés: doktrína]
])
#place(top + left, dx: 194mm, dy: 0mm, box(width: 22.5mm, height: 282mm, align(center + horizon, rotate(90deg, reflow: true, box(width: 212mm)[#set align(horizon)
#text(size: 17.0pt, weight: 800)[A mohó nyelv] #h(1fr) #text(size: 12.0pt)[Lizicska Péter Pál]]))))
