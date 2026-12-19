#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.animation.compound

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- J2MEUtil/jm_isHTML [& args] (JR/call jfile "../../../../org/allbinary/J2MEUtil" "jm_isHTML" args))
(import ../../../../org/allbinary/animation/IndexedAnimation :as IndexedAnimation)
(defn- SWTUtil/jstatic_isSWT [& args] (JR/call jfile "../../../../org/allbinary/game/layer/SWTUtil" "jstatic_isSWT" args))
(defn- PrimitiveIntUtil/jm_getArrayInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/PrimitiveIntUtil" "jm_getArrayInstance" args))
(import ../../../../java/lang/Integer :as Integer)

#Similar to ScollBar
# Java class SliderAnimation
(var jproto nil)
(var jnew_4 nil)
(var jm_dxhack nil)
(var jm_setFrame nil)
(var jm_getFrame nil)
(var jm_getSize nil)
(var jm_previousFrame nil)
(var jm_setSequence nil)
(var jm_getSequence nil)
(var jm_nextFrame nil)
(var jm_paintXY nil)
(var jm_paintThreedXYZ nil)
(var jm_getAnimationInterfaceArray nil)
(var jm_setAnimationInterfaceArray nil)
(var jm_setValue nil)
(var jm_setValue2 nil)
(var jm_getThumbDx nil)
(var jm_getThumbWidth nil)
(var jm_getValue nil)
(var jm_setFocus nil)

    
(set jnew_4 (fn jnew_4 [_animationInterfaceArray _width _height _animationBehavior]
    (var this (JR/constructorTable @{:jclass "SliderAnimation" :jname "org.allbinary.animation.compound.SliderAnimation" :f_animationInterfaceArray nil :f_width 0 :f_height 0 :f_dx 0 :f_value 0 :f_hasFocus false} jproto))
        (JR/initReceiver this IndexedAnimation/jproto IndexedAnimation/jnew_1 _animationBehavior)
    
    
    
    
    
    
        (set (this :f_animationInterfaceArray) _animationInterfaceArray)
        (set (this :f_dx) (JR/invoke ((this :f_animationInterfaceArray) 3) :jm_getDx))
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (var _animation ((this :f_animationInterfaceArray) 4))
        (if (SWTUtil/jstatic_isSWT)
            (do
            (var _h (JR/invoke this :jm_dxhack))
            (JR/invoke _animation :jm_setDy (JR/i32 (* (JR/idiv (JR/i32 (- _h)) 3) 2))))
            (do
            (var _h (JR/invoke this :jm_dxhack))
            (JR/invoke _animation :jm_setDy (JR/i32 (+ (JR/i32 (- _h)) (JR/idiv _h 10))))))
    this))
    
(set jm_dxhack (fn jm_dxhack [this]
        (if (J2MEUtil/jm_isHTML)
            (do
            (break (JR/idiv (JR/i32 (* (this :f_height) 2)) 3)))
            (do
            (break (this :f_height))))))
    
(set jm_setFrame (fn jm_setFrame [this _frameIndex]
        (do
            (var _index (length (this :f_animationInterfaceArray)))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (JR/invoke ((this :f_animationInterfaceArray) _index) :jm_setFrame _frameIndex))))))
    
(set jm_getFrame (fn jm_getFrame [this]
        (JR/invoke ((this :f_animationInterfaceArray) 0) :jm_getFrame)))
    
(set jm_getSize (fn jm_getSize [this]
        (JR/invoke ((this :f_animationInterfaceArray) 0) :jm_getSize)))
    
(set jm_previousFrame (fn jm_previousFrame [this]
        (do
            (var _index (length (this :f_animationInterfaceArray)))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (JR/invoke ((this :f_animationInterfaceArray) _index) :jm_previousFrame))))))
    
(set jm_setSequence (fn jm_setSequence [this _sequence]
    nil))
    
(set jm_getSequence (fn jm_getSequence [this]
        (PrimitiveIntUtil/jm_getArrayInstance)))
    
(set jm_nextFrame (fn jm_nextFrame [this]
        (do
            (var _index (length (this :f_animationInterfaceArray)))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (JR/invoke ((this :f_animationInterfaceArray) _index) :jm_nextFrame))))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (var _size (length (this :f_animationInterfaceArray)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke ((this :f_animationInterfaceArray) _index) :jm_paintXY _graphics _x _y))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_paintThreedXYZ (fn jm_paintThreedXYZ [this _graphics _x _y _z]
        (var _size (length (this :f_animationInterfaceArray)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke ((this :f_animationInterfaceArray) _index) :jm_paintThreedXYZ _graphics _x _y _z))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_getAnimationInterfaceArray (fn jm_getAnimationInterfaceArray [this]
        (this :f_animationInterfaceArray)))
    
(set jm_setAnimationInterfaceArray (fn jm_setAnimationInterfaceArray [this _animationInterfaceArray]
        (set (this :f_animationInterfaceArray) _animationInterfaceArray)))
    
(set jm_setValue (fn jm_setValue [this _value]
        (if (and (>= _value 0) (< _value 101))
            (do
            (set (this :f_value) _value)
            (var _newDx (JR/i32 (+ (this :f_dx) (JR/idiv (JR/i32 (* _value (this :f_width))) 100))))
            (JR/invoke ((this :f_animationInterfaceArray) 3) :jm_setDx _newDx)
            (var _customTextAnimation ((this :f_animationInterfaceArray) 4))
            (JR/invoke _customTextAnimation :jm_setText (JR/str (this :f_value)))
            (JR/invoke _customTextAnimation :jm_setDx (JR/i32 (- (JR/i32 (+ _newDx (JR/idiv (JR/invoke this :jm_getThumbWidth) 2))) (JR/idiv (JR/invoke _customTextAnimation :jm_getWidth) 2))))))))
    
(set jm_setValue2 (fn jm_setValue2 [this _thumbX]
        (var _usedThumbX _thumbX)
        (var _maxX (this :f_width))
        (if (and (>= _thumbX (this :f_dx)) (< _thumbX (JR/i32 (+ (this :f_dx) (this :f_width)))))
            (do
            nil)
            (if (< _thumbX 0)
            (do
            (set _usedThumbX 0))
            (if (> _thumbX _maxX)
            (do
            (set _usedThumbX _maxX)))))
        (var _value (JR/idiv (JR/i32 (* 100 _usedThumbX)) (this :f_width)))
        (if (> _value 100)
            (do
            (set _value 100)))
        (JR/invoke this :jm_setValue _value)))
    
(set jm_getThumbDx (fn jm_getThumbDx [this]
        (JR/invoke ((this :f_animationInterfaceArray) 3) :jm_getDx)))
    
(set jm_getThumbWidth (fn jm_getThumbWidth [this]
        (JR/invoke ((this :f_animationInterfaceArray) 3) :jm_getWidth)))
    
(set jm_getValue (fn jm_getValue [this]
        (this :f_value)))
    
(set jm_setFocus (fn jm_setFocus [this _hasFocus]
        (set (this :f_hasFocus) _hasFocus)))

(set jproto (table/setproto @{:java-type "SliderAnimation" :java-interfaces [] :jm_dxhack jm_dxhack :jm_dxhack_0 jm_dxhack :jm_setFrame jm_setFrame :jm_setFrame_1 jm_setFrame :jm_getFrame jm_getFrame :jm_getFrame_0 jm_getFrame :jm_getSize jm_getSize :jm_getSize_0 jm_getSize :jm_previousFrame jm_previousFrame :jm_previousFrame_0 jm_previousFrame :jm_setSequence jm_setSequence :jm_setSequence_1 jm_setSequence :jm_getSequence jm_getSequence :jm_getSequence_0 jm_getSequence :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_paintThreedXYZ jm_paintThreedXYZ :types_jm_paintThreedXYZ_4 ["Any" "Graphics" "INT" "INT" "INT" ]  :jm_paintThreedXYZ_4 jm_paintThreedXYZ :jm_getAnimationInterfaceArray jm_getAnimationInterfaceArray :jm_getAnimationInterfaceArray_0 jm_getAnimationInterfaceArray :jm_setAnimationInterfaceArray jm_setAnimationInterfaceArray :jm_setAnimationInterfaceArray_1 jm_setAnimationInterfaceArray :jm_setValue jm_setValue :jm_setValue_1 jm_setValue :jm_setValue2 jm_setValue2 :jm_setValue2_1 jm_setValue2 :jm_getThumbDx jm_getThumbDx :jm_getThumbDx_0 jm_getThumbDx :jm_getThumbWidth jm_getThumbWidth :jm_getThumbWidth_0 jm_getThumbWidth :jm_getValue jm_getValue :jm_getValue_0 jm_getValue :jm_setFocus jm_setFocus :jm_setFocus_1 jm_setFocus} IndexedAnimation/jproto))


