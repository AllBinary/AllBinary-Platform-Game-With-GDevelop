# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Graphics/jstatic_TOP [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_TOP" args))
(defn- Graphics/jstatic_LEFT [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_LEFT" args))
(import ../../../../java/lang/Math :as Math)
(defn- GDWorldImage/jm_load [& args] (JR/call jfile "./GDWorldImage" "jm_load" args))

# Grid and map buttons use the authored tile order, including snake layouts. 
# Java class GDLevelSelector
(var jproto nil)
(var jcell_NONE :jnone)
(var jstatic_NONE nil)
(var jsetstatic_NONE nil)
(var jnew_0 nil)
(var jnew_5 nil)
(var jm_setStars nil)
(var jm_goToLevel nil)
(var jm_click nil)
(var jm_region nil)
(var jm_paint nil)

(set jstatic_NONE (fn jstatic_NONE []
  (when (= jcell_NONE :jnone) (set jcell_NONE (jnew_0)))
  jcell_NONE))
(set jsetstatic_NONE (fn jsetstatic_NONE [value] (set jcell_NONE value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDLevelSelector" :jname "org.allbinary.game.layer.GDLevelSelector" :f_positions nil :f_total 0 :f_slots 0 :f_atlas nil :f_showStars false :f_stars nil :f_unlocked 0 :f_chosen 0 :f_page 0} jproto))
    
    
    
    
    
    (put this :f_stars (array/new-filled 0 nil))
    
    
    
        (set (this :f_positions) (JR/tagArray "I" (array/new-filled 0 0)))
        (set (this :f_total) 0)
        (set (this :f_slots) 0)
        (set (this :f_atlas) (array/new-filled 0 nil))
        (set (this :f_showStars) false)
    this))
    
(set jnew_5 (fn jnew_5 [_resource _count _available _showStars _positions]
    (var this (JR/constructorTable @{:jclass "GDLevelSelector" :jname "org.allbinary.game.layer.GDLevelSelector" :f_positions nil :f_total 0 :f_slots 0 :f_atlas nil :f_showStars false :f_stars nil :f_unlocked 0 :f_chosen 0 :f_page 0} jproto))
    
    
    
    
    
    (put this :f_stars (array/new-filled 0 nil))
    
    
    
        (set (this :f_positions) _positions)
        (set (this :f_total) _count)
        (set (this :f_unlocked) _available)
        (set (this :f_slots) (JR/i32 (- (JR/idiv (length _positions) 2) 3)))
        (set (this :f_showStars) _showStars)
        (set (this :f_atlas) @[(GDWorldImage/jm_load _resource)])
    this))
    
(set jm_setStars (fn jm_setStars [this _values]
        (set (this :f_stars) _values)))
    
(set jm_goToLevel (fn jm_goToLevel [this _level]
        (if (> (this :f_slots) 0)
            (do
            (set (this :f_page) (JR/idiv (max 0 (JR/i32 (- (min _level (this :f_total)) 1))) (this :f_slots)))))))
    
(set jm_click (fn jm_click [this _x _y]
    (label jreturn
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/i32 (+ (this :f_slots) 2)))
                (while true
            (var _dx (JR/i32 (- _x ((this :f_positions) (JR/i32 (* _i 2))))))
            (var _dy (JR/i32 (- _y ((this :f_positions) (JR/i32 (+ (JR/i32 (* _i 2)) 1))))))
            (var _size (if (< _i (this :f_slots)) 96 64))
            (if (or (or (or (< _dx 0) (< _dy 0)) (>= _dx _size)) (>= _dy _size))
                (do
                (break)))
            (if (= _i (this :f_slots))
                (do
                (set (this :f_page) (max 0 (JR/i32 (- (this :f_page) 1)))))
                (if (> _i (this :f_slots))
                (do
                (if (< (JR/imul (JR/i32 (+ (this :f_page) 1)) (this :f_slots)) (this :f_total))
                    (do
                    (set (this :f_page) (JR/i32 (+ (this :f_page) 1))))))
                (do
                (var _level (JR/i32 (+ (JR/i32 (+ (JR/imul (this :f_page) (this :f_slots)) _i)) 1)))
                (if (and (<= _level (this :f_unlocked)) (<= _level (this :f_total)))
                    (do
                    (set (this :f_chosen) _level))))))
            (return jreturn) (break))
                (do (set _i (JR/i32 (+ _i 1)))))))))
    
(set jm_region (fn jm_region [this _graphics _index _width _height _x _y]
        (JR/invoke _graphics :jm_drawRegion ((this :f_atlas) 0) (JR/i32 (* (% _index 10) 96)) (JR/i32 (* (JR/idiv _index 10) 96)) _width _height 0 _x _y (JR/bitOr (Graphics/jstatic_TOP) (Graphics/jstatic_LEFT)))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
        (do
            (var _i 0)
            (var jbreak false)
            (while (and (not jbreak) (< (let [jv _i] jv) (this :f_slots)))
                (while true
            (var _level (JR/i32 (+ (JR/i32 (+ (JR/imul (this :f_page) (this :f_slots)) _i)) 1)))
            (if (> _level (this :f_total))
                (do
                (do (set jbreak true) (break))))
            (var _left (JR/i32 (+ _x ((this :f_positions) (JR/i32 (* 2 _i))))))
            (var _top (JR/i32 (+ _y ((this :f_positions) (JR/i32 (+ (JR/i32 (* 2 _i)) 1))))))
            (JR/invoke this :jm_region _graphics (if (<= _level (this :f_unlocked)) _level 0) 96 96 _left _top)
            (if (this :f_showStars)
                (do
                (var _score (if (and (<= _level (length (this :f_stars))) (JR/instanceOf ((this :f_stars) (JR/i32 (- _level 1))) "Number")) (JR/invoke ((this :f_stars) (JR/i32 (- _level 1))) :jm_intValue) 0))
                (JR/invoke this :jm_region _graphics (JR/i32 (+ (JR/i32 (+ (this :f_total) 1)) (max 0 (min 3 _score)))) 91 35 (JR/i32 (+ _left 2)) (JR/i32 (+ _top 98))))) (break))
                (unless jbreak (set _i (JR/i32 (+ _i 1))))))
        (if (> (this :f_total) (this :f_slots))
            (do
            (JR/invoke this :jm_region _graphics (JR/i32 (+ (JR/i32 (+ (this :f_total) 7)) (this :f_page))) 96 40 (JR/i32 (+ _x ((this :f_positions) (JR/i32 (- (length (this :f_positions)) 2))))) (JR/i32 (+ _y ((this :f_positions) (JR/i32 (- (length (this :f_positions)) 1))))))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) 2)
                    (do
                (var _offset (JR/i32 (* 2 (JR/i32 (+ (this :f_slots) _i)))))
                (JR/invoke this :jm_region _graphics (JR/i32 (+ (JR/i32 (+ (this :f_total) 5)) _i)) 64 64 (JR/i32 (+ _x ((this :f_positions) _offset))) (JR/i32 (+ _y ((this :f_positions) (JR/i32 (+ _offset 1)))))))
                    (do (set _i (JR/i32 (+ _i 1))))))))))

(set jproto @{:java-type "GDLevelSelector" :java-interfaces [] :jm_setStars jm_setStars :jm_setStars_1 jm_setStars :jm_goToLevel jm_goToLevel :jm_goToLevel_1 jm_goToLevel :jm_click jm_click :jm_click_2 jm_click :jm_region jm_region :types_jm_region_6 ["Any" "Graphics" "INT" "INT" "INT" "INT" "INT" ]  :jm_region_6 jm_region :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


