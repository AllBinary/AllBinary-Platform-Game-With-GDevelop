;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Scene-local 2D simplex noise for procedural terrain expressions. 
(ns GDNoise2D)

(JR/register 'GDNoise2D nil '[])

(def jsv_SKEW (atom 0.0))
(def jsv_UNSKEW (atom 0.0))
(def jsv_X (atom nil))
(def jsv_Y (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_SKEW [] (JR/ensure-init jclinit-state jclinit) @jsv_SKEW)
(defn jstatic_set_SKEW [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_SKEW v))
(defn jstatic_UNSKEW [] (JR/ensure-init jclinit-state jclinit) @jsv_UNSKEW)
(defn jstatic_set_UNSKEW [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_UNSKEW v))
(defn jstatic_X [] (JR/ensure-init jclinit-state jclinit) @jsv_X)
(defn jstatic_set_X [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_X v))
(defn jstatic_Y [] (JR/ensure-init jclinit-state jclinit) @jsv_Y)
(defn jstatic_set_Y [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_Y v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_SKEW (/ (double (- (java.lang.Math/sqrt (double 3)) 1.0)) 2.0))
    (reset! jsv_UNSKEW (/ (double (- 3.0 (java.lang.Math/sqrt (double 3)))) 6.0))
    (reset! jsv_X (JR/afrom "INT" 1 [1 (unchecked-int (unchecked-negate (JR/c2i 1))) 1 (unchecked-int (unchecked-negate (JR/c2i 1))) 1 (unchecked-int (unchecked-negate (JR/c2i 1))) 1 (unchecked-int (unchecked-negate (JR/c2i 1))) 0 0 0 0]))
    (reset! jsv_Y (JR/afrom "INT" 1 [1 1 (unchecked-int (unchecked-negate (JR/c2i 1))) (unchecked-int (unchecked-negate (JR/c2i 1))) 0 0 0 0 1 (unchecked-int (unchecked-negate (JR/c2i 1))) 1 (unchecked-int (unchecked-negate (JR/c2i 1)))]))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :permutation nil)
  (JR/fdefault this :seed 0)
    (JR/fset this :permutation (JR/anew "INT" 1 256))
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        (GDNoise2D/jm_setSeed_1 this 0))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDNoise2D)] (jinit_0 o) o))

    
(defn jm_seed_0 [this]
  (let []
        (JR/fget this :seed)))

    
(defn jm_setSeed_1 [this p_seed]
  (let [ l_seed p_seed l_random (volatile! nil) l_j (volatile! nil) l_i (volatile! nil)]
        (JR/fset this :seed l_seed)
        (vreset! l_random (JR/jvm-new java.util.Random l_seed))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/alen (JR/fget this :permutation))) (do (JR/vinc l_i 1 :int false))
            (vreset! l_j (JR/invoke @l_random :jm_nextInt_1 (unchecked-int (unchecked-add @l_i 1))))
            (JR/aset* (JR/fget this :permutation) @l_i (JR/aget* (JR/fget this :permutation) @l_j))
            (JR/aset* (JR/fget this :permutation) @l_j @l_i)))))
(JR/signature 'GDNoise2D :jm_setSeed_1 "I" 'jm_setSeed_1)

    
(defn jm_contribution_4 [this p_i p_j p_x p_y]
  (let [ l_i p_i l_j p_j l_x p_x l_y p_y l_weight (volatile! nil) l_gradient (volatile! nil) l_square (volatile! nil)](JR/method
        (vreset! l_weight (- (- 0.5 (* l_x l_x)) (* l_y l_y)))
        (if (<= @l_weight 0.0)
            (do
            (JR/jreturn 0.0)))
        (vreset! l_gradient (rem (JR/aget* (JR/fget this :permutation) (bit-and (unchecked-int (unchecked-add l_i (JR/aget* (JR/fget this :permutation) (bit-and l_j 255)))) 255)) (JR/alen (GDNoise2D/jstatic_X))))
        (vreset! l_square (* @l_weight @l_weight))
        (* (* @l_square @l_square) (JR/add (* l_x (JR/aget* (GDNoise2D/jstatic_X) @l_gradient)) (* l_y (JR/aget* (GDNoise2D/jstatic_Y) @l_gradient)))))))
(JR/signature 'GDNoise2D :jm_contribution_4 "IIDD" 'jm_contribution_4)

    
(defn jm_value_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_skew (volatile! nil) l_i (volatile! nil) l_j (volatile! nil) l_unskew (volatile! nil) l_a (volatile! nil) l_b (volatile! nil) l_stepX (volatile! nil) l_stepY (volatile! nil) l_far (volatile! nil) l_total (volatile! nil)]
        (vreset! l_skew (* (JR/add l_x l_y) (GDNoise2D/jstatic_SKEW)))
        (vreset! l_i (JR/d2i (java.lang.Math/floor (double (JR/add l_x @l_skew)))))
        (vreset! l_j (JR/d2i (java.lang.Math/floor (double (JR/add l_y @l_skew)))))
        (vreset! l_unskew (* (double (JR/c2i (unchecked-int (unchecked-add @l_i @l_j)))) (GDNoise2D/jstatic_UNSKEW)))
        (vreset! l_a (JR/add (- l_x (double (JR/c2i @l_i))) @l_unskew))
        (vreset! l_b (JR/add (- l_y (double (JR/c2i @l_j))) @l_unskew))
        (vreset! l_stepX (if (> @l_a @l_b) 1 0))
        (vreset! l_stepY (unchecked-int (unchecked-subtract 1 @l_stepX)))
        (vreset! l_far (- (* 2.0 (GDNoise2D/jstatic_UNSKEW)) 1.0))
        (vreset! l_total (JR/add (JR/add (GDNoise2D/jm_contribution_4 this @l_i @l_j @l_a @l_b) (GDNoise2D/jm_contribution_4 this (unchecked-int (unchecked-add @l_i @l_stepX)) (unchecked-int (unchecked-add @l_j @l_stepY)) (JR/add (- @l_a (double (JR/c2i @l_stepX))) (GDNoise2D/jstatic_UNSKEW)) (JR/add (- @l_b (double (JR/c2i @l_stepY))) (GDNoise2D/jstatic_UNSKEW)))) (GDNoise2D/jm_contribution_4 this (unchecked-int (unchecked-add @l_i 1)) (unchecked-int (unchecked-add @l_j 1)) (JR/add @l_a @l_far) (JR/add @l_b @l_far))))
        (max (- 1.0) (min 1.0 (* 70.0 @l_total)))))
(JR/signature 'GDNoise2D :jm_value_2 "DD" 'jm_value_2)



