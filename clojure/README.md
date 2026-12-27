# garden-volume

Soil, compost, mulch and gravel volumes for garden beds and pots. Pure Clojure, no dependencies.

```clojure
;; deps.edn
net.clojars.ellolt/garden-volume {:mvn/version "1.0.0"}
```

```clojure
(require '[garden-volume.core :as garden])

(def litres (garden/bed 2.4 1.2 30)) ; metres, metres, centimetres: about 864
(garden/bags litres 50)              ; 18
(garden/pot 30 22 28)                ; a pot that narrows downwards, in centimetres
(garden/covers 1000 5)               ; square metres covered 5 cm deep: 20.0
```

Inputs that make no sense throw an `ex-info` instead of giving a wrong number.

Source: https://github.com/ello-lithuania/garden-volume

Made by [sodybai.lt](https://sodybai.lt/), a Lithuanian shop for home and garden, including [raised beds](https://sodybai.lt/produkto-kategorija/pakeltos-lysves/) (in Lithuanian). MIT licence.
