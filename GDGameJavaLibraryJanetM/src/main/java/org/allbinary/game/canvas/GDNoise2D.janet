# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/Random :as Random)
(import ../../../../java/lang/Math :as Math)

# Scene-local 2D simplex noise for procedural terrain expressions. 
# Java class GDNoise2D
(var jproto nil)
(var jcell_SKEW :jnone)
(var jstatic_SKEW nil)
(var jsetstatic_SKEW nil)
(var jcell_UNSKEW :jnone)
(var jstatic_UNSKEW nil)
(var jsetstatic_UNSKEW nil)
(var jcell_X :jnone)
(var jstatic_X nil)
(var jsetstatic_X nil)
(var jcell_Y :jnone)
(var jstatic_Y nil)
(var jsetstatic_Y nil)
(var jnew_0 nil)
(var jm_seed nil)
(var jm_setSeed nil)
(var jm_contribution nil)
(var jm_value nil)

(set jstatic_SKEW (fn jstatic_SKEW []
  (when (= jcell_SKEW :jnone) (set jcell_SKEW (/ (- (math/sqrt 3) 1) 2)))
  jcell_SKEW))
(set jsetstatic_SKEW (fn jsetstatic_SKEW [value] (set jcell_SKEW value)))

(set jstatic_UNSKEW (fn jstatic_UNSKEW []
  (when (= jcell_UNSKEW :jnone) (set jcell_UNSKEW (/ (- 3 (math/sqrt 3)) 6)))
  jcell_UNSKEW))
(set jsetstatic_UNSKEW (fn jsetstatic_UNSKEW [value] (set jcell_UNSKEW value)))

(set jstatic_X (fn jstatic_X []
  (when (= jcell_X :jnone) (set jcell_X @[1 (JR/i32 (- 1)) 1 (JR/i32 (- 1)) 1 (JR/i32 (- 1)) 1 (JR/i32 (- 1)) 0 0 0 0]))
  jcell_X))
(set jsetstatic_X (fn jsetstatic_X [value] (set jcell_X value)))

(set jstatic_Y (fn jstatic_Y []
  (when (= jcell_Y :jnone) (set jcell_Y @[1 1 (JR/i32 (- 1)) (JR/i32 (- 1)) 0 0 0 0 1 (JR/i32 (- 1)) 1 (JR/i32 (- 1))]))
  jcell_Y))
(set jsetstatic_Y (fn jsetstatic_Y [value] (set jcell_Y value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDNoise2D" :jname "org.allbinary.game.canvas.GDNoise2D" :f_permutation nil :f_seed 0} jproto))
    (put this :f_permutation (JR/tagArray "I" (array/new-filled 256 0)))
    
        (JR/invoke this :jm_setSeed 0)
    this))
    
(set jm_seed (fn jm_seed [this]
        (this :f_seed)))
    
(set jm_setSeed (fn jm_setSeed [this _seed]
        (set (this :f_seed) _seed)
        (var _random (Random/jnew_1 _seed))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length (this :f_permutation)))
                (do
            (var _j (JR/invoke _random :jm_nextInt (JR/i32 (+ _i 1))))
            (set ((this :f_permutation) _i) ((this :f_permutation) _j))
            (set ((this :f_permutation) _j) _i))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_contribution (fn jm_contribution [this _i _j _x _y]
        (var _weight (- (- 0.5 (* _x _x)) (* _y _y)))
        (if (<= _weight 0)
            (do
            (break 0)))
        (var _gradient (JR/irem ((this :f_permutation) (JR/bitAnd (JR/i32 (+ _i ((this :f_permutation) (JR/bitAnd _j 255)))) 255)) (length (jstatic_X))))
        (var _square (* _weight _weight))
        (break (* (* _square _square) (JR/add (* _x ((jstatic_X) _gradient)) (* _y ((jstatic_Y) _gradient)) true)))))
    
(set jm_value (fn jm_value [this _x _y]
        (var _skew (* (+ _x _y) (jstatic_SKEW)))
        (var _i (JR/d2i (math/floor (+ _x _skew))))
        (var _j (JR/d2i (math/floor (+ _y _skew))))
        (var _unskew (* (JR/i32 (+ _i _j)) (jstatic_UNSKEW)))
        (var _a (+ (- _x _i) _unskew))
        (var _b (+ (- _y _j) _unskew))
        (var _stepX (if (> _a _b) 1 0))
        (var _stepY (JR/i32 (- 1 _stepX)))
        (var _far (- (* 2 (jstatic_UNSKEW)) 1))
        (var _total (+ (+ (JR/invoke this :jm_contribution _i _j _a _b) (JR/invoke this :jm_contribution (JR/i32 (+ _i _stepX)) (JR/i32 (+ _j _stepY)) (+ (- _a _stepX) (jstatic_UNSKEW)) (+ (- _b _stepY) (jstatic_UNSKEW)))) (JR/invoke this :jm_contribution (JR/i32 (+ _i 1)) (JR/i32 (+ _j 1)) (+ _a _far) (+ _b _far))))
        (max (- 1.0) (min 1.0 (* 70 _total)))))

(set jproto @{:java-type "GDNoise2D" :java-interfaces [] :jm_seed jm_seed :jm_seed_0 jm_seed :jm_setSeed jm_setSeed :jm_setSeed_1 jm_setSeed :jm_contribution jm_contribution :jm_contribution_4 jm_contribution :jm_value jm_value :jm_value_2 jm_value})


