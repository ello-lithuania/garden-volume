(ns garden-volume.core-test
  (:require [clojure.test :refer [deftest is]]
            [garden-volume.core :as g]))

(defn- near? [a b] (< (abs (- a b)) 1e-7))

(deftest shapes
  (is (near? 1000 (g/bed 1 1 100)))
  (is (near? 864 (g/bed 2.4 1.2 30)))
  (is (near? (* Math/PI 100) (g/round-bed 2 10)))
  (is (near? Math/PI (g/pot 20 20 10)))
  (is (< (g/pot 30 22 28) (g/pot 30 30 28)))
  (is (near? 6 (g/covers (g/bed 3 2 5) 5))))

(deftest limits
  (doseq [bad [0 -1 ##NaN ##Inf]]
    (is (thrown? clojure.lang.ExceptionInfo (g/bed bad 1 1)))
    (is (thrown? clojure.lang.ExceptionInfo (g/bags 10 bad)))))

(deftest whole-bags
  (is (= 2 (g/bags 100 50)))
  (is (= 3 (g/bags 101 50)))
  (is (= 10 (g/bags (* 10 (g/bed 0.1 0.3 10)) 3)))
  (is (= 1 (g/bags 1 3))))
