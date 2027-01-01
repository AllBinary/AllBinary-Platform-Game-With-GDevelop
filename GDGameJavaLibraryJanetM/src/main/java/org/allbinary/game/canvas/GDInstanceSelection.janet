# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/IdentityHashMap :as IdentityHashMap)
(import ../../../../java/util/Random :as Random)
(import ../../../../java/lang/Boolean :as Boolean)
(import ../../../../java/lang/Math :as Math)

# Picks are scoped by the generated condition/action IDs, including parent event picks. 
# Java class GDInstanceSelection
(var jproto nil)
(var jnew_0 nil)
(var jm_reset nil)
(var jm_include nil)
(var jm_includes nil)
(var jm_consider nil)
(var jm_restrict nil)
(var jm_choose nil)
(var jm_facing nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDInstanceSelection" :jname "org.allbinary.game.canvas.GDInstanceSelection" :f_members nil} jproto))
    (put this :f_members (IdentityHashMap/jnew_0))
    this))

    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_members) :jm_clear)))
    
(set jm_include (fn jm_include [this _layer]
        (JR/invoke (this :f_members) :jm_put _layer true)))
    
(set jm_includes (fn jm_includes [this _layer]
        (= true (JR/invoke (this :f_members) :jm_get _layer))))
    
(set jm_consider (fn jm_consider [this _layer]
        (if (not (JR/invoke (this :f_members) :jm_containsKey _layer))
            (do
            (JR/invoke (this :f_members) :jm_put _layer false)))))
    
(set jm_restrict (fn jm_restrict [this _layers]
        (do
            (var _i (JR/i32 (- (JR/invoke _layers :jm_size) 1)))
            (while (>= (let [jv _i] jv) 0)
                (do
            (var _layer (JR/invoke _layers :jm_get _i))
            (if (= false (JR/invoke (this :f_members) :jm_get _layer))
                (do
                (JR/invoke _layers :jm_remove _i))))
                (do (set _i (JR/i32 (- _i 1))))))))
    
(set jm_choose (fn jm_choose [this _layers _random]
    (label jreturn
        (var _live 0)
        (do (def jeach (JR/iterableValues _layers)) (var jindex 0)
            (while (< jindex (length jeach)) (var _layer (jeach jindex)) (++ jindex)
                (do
            (JR/invoke this :jm_consider _layer)
            (if (not (JR/invoke _layer :jm_isDestroyed))
                (do
                (set _live (JR/i32 (+ _live 1))))))))
        (if (= _live 0)
            (do
            (return jreturn false)))
        (var _index (JR/invoke _random :jm_nextInt _live))
        (do (def jeach (JR/iterableValues _layers)) (var jindex 0)
            (while (< jindex (length jeach)) (var _layer (jeach jindex)) (++ jindex)
                (do
            (if (and (not (JR/invoke _layer :jm_isDestroyed)) (= (do (def jold _index) (set _index (JR/i32 (- _index 1))) jold) 0))
                (do
                (JR/invoke this :jm_include _layer)
                (return jreturn true))))))
        (return jreturn false))))
    
(set jm_facing (fn jm_facing [this _subjects _targets _tolerance _inverted]
        (var _matched false)
        (if (not _inverted)
            (do
            (do (def jeach (JR/iterableValues _targets)) (var jindex 0)
                (while (< jindex (length jeach)) (var _layer (jeach jindex)) (++ jindex)
                    (do
                (JR/invoke this :jm_consider _layer))))))
        (do (def jeach (JR/iterableValues _subjects)) (var jindex 0)
            (while (< jindex (length jeach)) (var _first (jeach jindex)) (++ jindex)
                (while true
            (JR/invoke this :jm_consider _first)
            (if (JR/invoke _first :jm_isDestroyed)
                (do
                (break)))
            (var _subject (_first :f_gdObject))
            (var _x (+ (JR/invoke _subject :jm_X) (* (_subject :f_width) 0.5)))
            (var _y (+ (JR/invoke _subject :jm_Y) (* (_subject :f_height) 0.5)))
            (var _any false)
            (do (def jeach (JR/iterableValues _targets)) (var jindex 0)
                (while (< jindex (length jeach)) (var _second (jeach jindex)) (++ jindex)
                    (while true
                (if (or (= _first _second) (JR/invoke _second :jm_isDestroyed))
                    (do
                    (break)))
                (var _target (_second :f_gdObject))
                (var _dx (- (+ (JR/invoke _target :jm_X) (* (_target :f_width) 0.5)) _x))
                (var _dy (- (+ (JR/invoke _target :jm_Y) (* (_target :f_height) 0.5)) _y))
                (var _angle (* (math/atan2 _dy _dx) (/ 180 math/pi)))
                (var _delta (JR/math_IEEEremainder (- (JR/invoke _subject :jm_Angle) _angle) 360.0))
                (if (<= (math/abs _delta) (* _tolerance 0.5))
                    (do
                    (set _any true)
                    (if (not _inverted)
                        (do
                        (JR/invoke this :jm_include _second))))) (break))))
            (if (not= _any _inverted)
                (do
                (JR/invoke this :jm_include _first)
                (set _matched true))) (break))))
        _matched))

(set jproto @{:java-type "GDInstanceSelection" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_include jm_include :types_jm_include_1 ["Any" "GDGameLayer" ]  :jm_include_1 jm_include :jm_includes jm_includes :types_jm_includes_1 ["Any" "GDGameLayer" ]  :jm_includes_1 jm_includes :jm_consider jm_consider :types_jm_consider_1 ["Any" "GDGameLayer" ]  :jm_consider_1 jm_consider :jm_restrict jm_restrict :types_jm_restrict_1 ["Any" "ArrayList" ]  :jm_restrict_1 jm_restrict :jm_choose jm_choose :types_jm_choose_2 ["Any" "ArrayList" "Random" ]  :jm_choose_2 jm_choose :jm_facing jm_facing :types_jm_facing_4 ["Any" "ArrayList" "ArrayList" "DOUBLE" "BOOLEAN" ]  :jm_facing_4 jm_facing})


