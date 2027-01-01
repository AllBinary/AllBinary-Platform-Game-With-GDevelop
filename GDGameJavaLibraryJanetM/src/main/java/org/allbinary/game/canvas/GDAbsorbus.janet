# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/lang/Math :as Math)

# Native implementation of the supplied Absorbus event functions. 
# Java class GDAbsorbus
(var jproto nil)
(var jcell_REFERENCE_DIAMETER :jnone)
(var jstatic_REFERENCE_DIAMETER nil)
(var jsetstatic_REFERENCE_DIAMETER nil)
(var jnew_0 nil)
(var jm_selected nil)
(var jm_execute nil)
(var jm_center nil)
(var jm_resize nil)

(set jstatic_REFERENCE_DIAMETER (fn jstatic_REFERENCE_DIAMETER []
  (when (= jcell_REFERENCE_DIAMETER :jnone) (set jcell_REFERENCE_DIAMETER 124))
  jcell_REFERENCE_DIAMETER))
(set jsetstatic_REFERENCE_DIAMETER (fn jsetstatic_REFERENCE_DIAMETER [value] (set jcell_REFERENCE_DIAMETER value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDAbsorbus" :jname "org.allbinary.game.canvas.GDAbsorbus"} jproto))
    this))
    
(set jm_selected (fn jm_selected [_candidates _picked _slot _newest]
    (label jreturn
        (if (and (and (>= _slot 0) (< _slot (length _picked))) (JR/invoke _candidates :jm_contains (_picked _slot)))
            (do
            (return jreturn (_picked _slot))))
        (do (def jeach (JR/iterableValues _picked)) (var jindex 0)
            (while (< jindex (length jeach)) (var _candidate (jeach jindex)) (++ jindex)
                (do
            (if (and (not (nil? _candidate)) (JR/invoke _candidates :jm_contains _candidate))
                (do
                (return jreturn _candidate))))))
        (return jreturn (JR/invoke _candidates :jm_get (if _newest (JR/i32 (- (JR/invoke _candidates :jm_size) 1)) 0))))))
    
(set jm_execute (fn jm_execute [_data _action _picked _sourceSlot _targetSlot]
    (label jreturn
        (var _place (= _action "Absorbus::PlaceImage"))
        (var _remove (= _action "Absorbus::RemoveWithImage"))
        (var _sources (ArrayList/jnew_0))
        (var _targets (ArrayList/jnew_0))
        (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 1) _sources)
        (JR/invoke _data :jm_collect (JR/invoke _data :jm_p (if (or _place _remove) 2 3)) _targets)
        (if (or (JR/invoke _sources :jm_isEmpty) (JR/invoke _targets :jm_isEmpty))
            (do
            (return jreturn false)))
        (var _first (jm_selected _sources _picked _sourceSlot _place))
        (if (JR/invoke _first :jm_isDestroyed)
            (do
            (return jreturn false)))
        (if _remove
            (do
            (var _attached false)
            (do (def jeach (JR/iterableValues _targets)) (var jindex 0)
                (while (< jindex (length jeach)) (var _image (jeach jindex)) (++ jindex)
                    (do
                (if (and (not (JR/invoke _image :jm_isDestroyed)) (JR/invoke (_data :f_state) :jm_attached _image _first))
                    (do
                    (JR/invoke _image :jm_setDestroyed true)
                    (set _attached true))))))
            (if _attached
                (do
                (JR/invoke _first :jm_setDestroyed true)))
            (return jreturn _attached)))
        (var _second (jm_selected _targets _picked _targetSlot _place))
        (if (or (= _second _first) (JR/invoke _second :jm_isDestroyed))
            (do
            (return jreturn false)))
        (if _place
            (do
            (var _scale (/ ((_first :f_gdObject) :f_width) (jstatic_REFERENCE_DIAMETER)))
            (set ((_second :f_gdObject) :f_scaleX) _scale)
            (set ((_second :f_gdObject) :f_scaleY) _scale)
            (JR/invoke _second :jm_setScalable)
            (jm_center _second (JR/invoke (_first :f_gdObject) :jm_CenterX) (JR/invoke (_first :f_gdObject) :jm_CenterY))
            (return jreturn true)))
        (var _physics (JR/invoke (_data :f_state) :jm_physics))
        (if (not (JR/invoke _physics :jm_ready))
            (do
            (return jreturn false)))
        (var _dx (JR/i32 (- (JR/invoke (_second :f_gdObject) :jm_CenterX) (JR/invoke (_first :f_gdObject) :jm_CenterX))))
        (var _dy (JR/i32 (- (JR/invoke (_second :f_gdObject) :jm_CenterY) (JR/invoke (_first :f_gdObject) :jm_CenterY))))
        (var _vx (JR/invoke _physics :jm_velocity _first true))
        (var _vy (JR/invoke _physics :jm_velocity _first false))
        (var _otherX (JR/invoke _physics :jm_velocity _second true))
        (var _otherY (JR/invoke _physics :jm_velocity _second false))
        (if (= _action "Absorbus::AreGoingNearer")
            (do
            (return jreturn (> (+ (* _dx (- _vx _otherX)) (* _dy (- _vy _otherY))) 0))))
        (var _diameter ((_first :f_gdObject) :f_width))
        (var _other ((_second :f_gdObject) :f_width))
        (var _reduced (max 0 (- (* 2 (JR/math_hypot _dx _dy)) _diameter)))
        (if (or (>= _reduced _other) (<= _diameter 0))
            (do
            (return jreturn false)))
        (var _original (* _diameter _diameter))
        (var _transferred (- (* _other _other) (* _reduced _reduced)))
        (var _total (+ _original _transferred))
        (jm_resize _physics _first (JR/l2i (JR/javaRound (math/sqrt _total) false)))
        (jm_resize _physics _second (JR/l2i (JR/javaRound _reduced false)))
        (JR/invoke _physics :jm_velocity _first (/ (+ (* _vx _original) (* _otherX _transferred)) _total) (/ (+ (* _vy _original) (* _otherY _transferred)) _total))
        (return jreturn true))))
    
(set jm_center (fn jm_center [_layer _x _y]
        (JR/invoke _layer :jm_setPosition (JR/i32 (- (JR/i32 (+ (JR/invoke _layer :jm_getXP) _x)) (JR/invoke (_layer :f_gdObject) :jm_CenterX))) (JR/i32 (- (JR/i32 (+ (JR/invoke _layer :jm_getYP) _y)) (JR/invoke (_layer :f_gdObject) :jm_CenterY))) (JR/invoke _layer :jm_getZP))
        (JR/invoke _layer :jm_updateGDObject 0)))
    
(set jm_resize (fn jm_resize [_physics _layer _size]
        (var _anyType (_layer :f_gdObject))
        (var _x (JR/invoke _anyType :jm_CenterX))
        (var _y (JR/invoke _anyType :jm_CenterY))
        (set (_anyType :f_scaleX) (* (_anyType :f_scaleX) (/ _size (max 1 (_anyType :f_width)))))
        (set (_anyType :f_scaleY) (* (_anyType :f_scaleY) (/ _size (max 1 (_anyType :f_height)))))
        (JR/invoke _anyType :jm_updateSize _size _size)
        (JR/invoke _layer :jm_updateSize)
        (JR/invoke _layer :jm_setScalable)
        (jm_center _layer _x _y)
        (JR/invoke _physics :jm_resizeCircle _layer _size)))

(set jproto @{:java-type "GDAbsorbus" :java-interfaces [] })


