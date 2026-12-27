(ns garden-volume.core
  "Volume of soil, compost, mulch or gravel for beds and pots, in litres.")

(defn- check-sizes [& values]
  (when-not (every? #(< 0 % ##Inf) values)
    (throw (ex-info "sizes must be above zero" {:values values}))))

(defn bed
  "Litres that fill a rectangular bed."
  [length-m width-m depth-cm]
  (check-sizes length-m width-m depth-cm)
  (* length-m width-m depth-cm 10.0))

(defn round-bed
  "Litres that fill a round bed."
  [diameter-m depth-cm]
  (check-sizes diameter-m depth-cm)
  (let [r (/ diameter-m 2.0)]
    (* Math/PI r r depth-cm 10)))

(defn pot
  "Litres that fill a round pot that narrows towards the bottom (a cut cone)."
  [top-cm bottom-cm height-cm]
  (check-sizes top-cm bottom-cm height-cm)
  (let [a (/ top-cm 2.0)
        b (/ bottom-cm 2.0)]
    (/ (* Math/PI (/ height-cm 3.0) (+ (* a a) (* a b) (* b b))) 1000)))

(defn bags
  "Whole bags needed for a volume."
  [litres bag-litres]
  (check-sizes litres bag-litres)
  ;; Rounding first keeps 100.00000000000001 / 50 from asking for a third bag.
  (long (Math/ceil (/ (Math/rint (* (/ (double litres) bag-litres) 1e9)) 1e9))))

(defn covers
  "Square metres that a volume covers at a given depth."
  [litres depth-cm]
  (check-sizes litres depth-cm)
  (/ litres (* depth-cm 10.0)))
