# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)

# Per-emitter history in update frames, independent of render frequency. 
# Java class GDShadowClones
(var jproto nil)
(var jnew_1 nil)
(var jm_trim nil)
(var jm_expired nil)
(var jm_scale nil)
(var jm_animate nil)
(JR/aliasClass (curenv) "GDShadowClones/")
(var Pose/jproto nil)
(var Pose/jnew_0 nil)
(var Pose/jm_read nil)

# Java member class Pose
(def- jenv_Pose (make-env (curenv)))
(each jform '[
# Java class Pose
(var jproto nil)
(var jnew_0 nil)
(var jm_read nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Pose" :jname "org.allbinary.game.canvas.Pose" :f_x 0 :f_y 0 :f_angle 0 :f_scaleX 0.0 :f_scaleY 0.0 :f_animation 0 :f_frame 0} jproto))
        
        
        
        
        
        
        
    this))

        
(set jm_read (fn jm_read [this _owner]
            (var _anyType (_owner :f_gdObject))
            (set (this :f_x) (JR/invoke _anyType :jm_X))
            (set (this :f_y) (JR/invoke _anyType :jm_Y))
            (set (this :f_angle) (JR/invoke _anyType :jm_Angle))
            (set (this :f_scaleX) (_anyType :f_scaleX))
            (set (this :f_scaleY) (_anyType :f_scaleY))
            (set (this :f_animation) (_anyType :f_animation))
            (set (this :f_frame) (JR/invoke (JR/invoke _owner :jm_getIndexedAnimationInterface) :jm_getFrame))))

(set jproto @{:java-type "Pose" :java-interfaces [] :jm_read jm_read :types_jm_read_1 ["Any" "GDGameLayer" ]  :jm_read_1 jm_read})

] (eval jform jenv_Pose))
(JR/mergeClass (curenv) jenv_Pose "Pose/")

    
(set jnew_1 (fn jnew_1 [_owner]
    (var this (JR/constructorTable @{:jclass "GDShadowClones" :jname "org.allbinary.game.canvas.GDShadowClones" :f_owner nil :f_clones nil :f_history nil :f_head 0} jproto))
    
    (put this :f_clones (ArrayList/jnew_0))
    (put this :f_history (ArrayList/jnew_0))
    
        (set (this :f_owner) _owner)
    this))
    
(set jm_trim (fn jm_trim [this _count]
        (do
            (while (> (JR/invoke (this :f_clones) :jm_size) _count)
                (do
            (var _clone (JR/invoke (this :f_clones) :jm_remove (JR/i32 (- (JR/invoke (this :f_clones) :jm_size) 1))))
            (JR/invoke ((this :f_owner) :f_linkedGDGameLayerList) :jm_remove _clone)
            (JR/invoke (_clone :f_linkedGDGameLayerList) :jm_remove (this :f_owner))
            (if (not (JR/invoke _clone :jm_isDestroyed))
                (do
                (JR/invoke _clone :jm_setDestroyed true))))))))
    
(set jm_expired (fn jm_expired [this]
        (if (not (JR/invoke (this :f_owner) :jm_isDestroyed))
            (do
            (break false)))
        (JR/invoke this :jm_trim 0)
        (break true)))
    
(set jm_scale (fn jm_scale [_value _end _ratio _copyScale _copyFlip]
        (var _magnitude (if (not= _end 1) (+ (* (math/abs _value) (- 1 _ratio)) (* _end _ratio)) (if _copyScale (math/abs _value) 1)))
        (JR/f32 (if (and _copyFlip (< _value 0)) (- _magnitude) _magnitude))))
    
(set jm_animate (fn jm_animate [this _state _factory _count _gap _start _end _targetScale _scaleX _scaleY _angle _animation _frame _horizontal _vertical]
        (if (or (or (< _count 0) (< _gap 0)) (JR/lge (JR/lmul _count (max _gap 1)) (Integer/jstatic_MAX_VALUE)))
            (do
            (error (JR/newException "IllegalArgumentException" "Invalid shadow history size"))))
        (var _source ((this :f_owner) :f_gdObject))
        (var _size (JR/i32 (+ (JR/imul _count _gap) 1)))
        (if (not= (JR/invoke (this :f_history) :jm_size) _size)
            (do
            (JR/invoke (this :f_history) :jm_clear)
            (set (this :f_head) 0)
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) _size)
                    (do
                (var _initial (Pose/jnew_0))
                (JR/invoke _initial :jm_read (this :f_owner))
                (JR/invoke (this :f_history) :jm_add _initial))
                    (do (set _i (JR/i32 (+ _i 1))))))))
        (JR/invoke (JR/invoke (this :f_history) :jm_get (this :f_head)) :jm_read (this :f_owner))
        (JR/invoke this :jm_trim _count)
        (var _lastOpacity (max _end (/ (- _start _end) (JR/i32 (+ _count 1)))))
        (var _lastScale (max _targetScale (/ 1.0 (JR/i32 (+ _count 1)))))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) _count)
                (do
            (var _pose (JR/invoke (this :f_history) :jm_get (JR/irem (JR/i32 (- (JR/i32 (+ (this :f_head) _size)) (JR/imul (JR/i32 (+ _i 1)) _gap))) _size)))
            (if (or (= (JR/invoke (this :f_clones) :jm_size) _i) (JR/invoke (JR/invoke (this :f_clones) :jm_get _i) :jm_isDestroyed))
                (do
                (var _next (JR/invoke _factory :jm_create _state (_pose :f_x) (_pose :f_y) (_source :f_gdLayerName)))
                (if (= (JR/invoke (this :f_clones) :jm_size) _i)
                    (do
                    (JR/invoke (this :f_clones) :jm_add _next))
                    (do
                    (JR/invoke ((this :f_owner) :f_linkedGDGameLayerList) :jm_remove (JR/invoke (this :f_clones) :jm_set _i _next))))
                (JR/invoke ((this :f_owner) :f_linkedGDGameLayerList) :jm_add _next)
                (JR/invoke (_next :f_linkedGDGameLayerList) :jm_add (this :f_owner))
                (set ((_next :f_gdObject) :f_zOrder) (JR/i32 (- (_source :f_zOrder) 1)))
                (JR/invoke _next :jm_moveDXYZ 0 0 (JR/i32 (- ((_next :f_gdObject) :f_zOrder) (JR/invoke _next :jm_getZP))))
                (JR/invoke _state :jm_updateDepth _next)))
            (var _clone (JR/invoke (this :f_clones) :jm_get _i))
            (var _anyType (_clone :f_gdObject))
            (var _ratio (/ (+ _i 1.0) _count))
            (JR/invoke _clone :jm_setPosition (_pose :f_x) (_pose :f_y) (_anyType :f_zOrder))
            (set (_anyType :f_opacity) (JR/f32 (* (_source :f_opacity) (+ (* _start (- 1 _ratio)) (* _lastOpacity _ratio)))))
            (set (_anyType :f_scaleX) (jm_scale (_pose :f_scaleX) _lastScale _ratio _scaleX _horizontal))
            (set (_anyType :f_scaleY) (jm_scale (_pose :f_scaleY) _lastScale _ratio _scaleY _vertical))
            (if _angle
                (do
                (JR/invoke _anyType :jm_setAngle (_pose :f_angle) _clone)))
            (if (and _animation (JR/invoke _anyType :jm_setAnimationByIndex (_pose :f_animation)))
                (do
                (JR/invoke _clone :jm_resetAnimation)))
            (if _frame
                (do
                (JR/invoke _clone :jm_pauseAnimation)
                (JR/invoke _clone :jm_changeFrame (_pose :f_frame))))
            (JR/invoke _clone :jm_updateGDObject 0))
                (do (set _i (JR/i32 (+ _i 1))))))
        (set (this :f_head) (JR/irem (JR/i32 (+ (this :f_head) 1)) _size))))

(set jproto @{:java-type "GDShadowClones" :java-interfaces [] :jm_trim jm_trim :jm_trim_1 jm_trim :jm_expired jm_expired :jm_expired_0 jm_expired :jm_animate jm_animate :types_jm_animate_14 ["Any" "GDInstructionState" "GDExtensionObjectList" "INT" "INT" "DOUBLE" "DOUBLE" "DOUBLE" "BOOLEAN" "BOOLEAN" "BOOLEAN" "BOOLEAN" "BOOLEAN" "BOOLEAN" "BOOLEAN" ]  :jm_animate_14 jm_animate})


