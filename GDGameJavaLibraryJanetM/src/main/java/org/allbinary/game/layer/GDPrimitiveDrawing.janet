# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/animation/Animation :as Animation)
(defn- ARectangleFilledAnimation/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/animation/vector/ARectangleFilledAnimation" "jnew_0" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- CircularIndexUtil/jm_createInstance [& args] (JR/call jfile "../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstance" args))

# Java class GDPrimitiveDrawing
(var jproto nil)
(var jnew_0 nil)
(var jm_nextFrame nil)
(var jm_addFillColor nil)
(var jm_addFillRectangle nil)
(var jm_paintXY nil)
(var jm_paintThreedXYZ nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPrimitiveDrawing" :jname "org.allbinary.game.layer.GDPrimitiveDrawing" :f_logUtil nil :f_animationListArray nil :f_circularIndexUtil nil :f_colorAnimationInUseList nil :f_colorAnimationCacheList nil :f_aRetangleFilledAnimationInUseList nil :f_aRetangleFilledAnimationCacheList nil :f_animationList nil} jproto))
    (JR/initReceiver this Animation/jproto Animation/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_animationListArray @[(BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0)])
    (put this :f_circularIndexUtil (CircularIndexUtil/jm_createInstance (length (this :f_animationListArray))))
    (put this :f_colorAnimationInUseList (BasicArrayListD/jnew_0))
    (put this :f_colorAnimationCacheList (BasicArrayListD/jnew_0))
    (put this :f_aRetangleFilledAnimationInUseList (BasicArrayListD/jnew_0))
    (put this :f_aRetangleFilledAnimationCacheList (BasicArrayListD/jnew_0))
    (put this :f_animationList ((this :f_animationListArray) (JR/i32 (- (length (this :f_animationListArray)) 1))))
    this))

    
(set jm_nextFrame (fn jm_nextFrame [this]
        (set (this :f_animationList) ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)))
        (JR/invoke (this :f_circularIndexUtil) :jm_next)
        (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_clear)
        (JR/invoke (this :f_colorAnimationCacheList) :jm_addAllList (this :f_colorAnimationInUseList))
        (JR/invoke (this :f_colorAnimationInUseList) :jm_clear)
        (JR/invoke (this :f_aRetangleFilledAnimationCacheList) :jm_addAllList (this :f_aRetangleFilledAnimationInUseList))
        (JR/invoke (this :f_aRetangleFilledAnimationInUseList) :jm_clear)))
    
(set jm_addFillColor (fn jm_addFillColor [this _basicColor]
        (if (= (JR/invoke (this :f_colorAnimationCacheList) :jm_size) 0)
            (do
            (var _colorAnimation (Animation/jnew_0))
            (JR/invoke _colorAnimation :jm_setBasicColorP _basicColor)
            (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_add _colorAnimation)
            (JR/invoke (this :f_colorAnimationInUseList) :jm_add _colorAnimation))
            (do
            (var _colorAnimation (JR/invoke (this :f_colorAnimationCacheList) :jm_removeAt (JR/i32 (- (JR/invoke (this :f_colorAnimationCacheList) :jm_size) 1))))
            (JR/invoke _colorAnimation :jm_setBasicColorP _basicColor)
            (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_add _colorAnimation)
            (JR/invoke (this :f_colorAnimationInUseList) :jm_add _colorAnimation)))))
    
(set jm_addFillRectangle (fn jm_addFillRectangle [this _x _y _x2 _y2]
        (if (= (JR/invoke (this :f_aRetangleFilledAnimationCacheList) :jm_size) 0)
            (do
            (var _rectangleFilledAnimation (ARectangleFilledAnimation/jnew_0))
            (set (_rectangleFilledAnimation :f_x) _x)
            (set (_rectangleFilledAnimation :f_y) _y)
            (JR/invoke _rectangleFilledAnimation :jm_setWidth (JR/i32 (- _x2 _x)))
            (JR/invoke _rectangleFilledAnimation :jm_setHeight (JR/i32 (- _y2 _y)))
            (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_add _rectangleFilledAnimation)
            (JR/invoke (this :f_aRetangleFilledAnimationInUseList) :jm_add _rectangleFilledAnimation))
            (do
            (var _rectangleFilledAnimation (JR/invoke (this :f_aRetangleFilledAnimationCacheList) :jm_removeAt (JR/i32 (- (JR/invoke (this :f_aRetangleFilledAnimationCacheList) :jm_size) 1))))
            (set (_rectangleFilledAnimation :f_x) _x)
            (set (_rectangleFilledAnimation :f_y) _y)
            (JR/invoke _rectangleFilledAnimation :jm_setWidth (JR/i32 (- _x2 _x)))
            (JR/invoke _rectangleFilledAnimation :jm_setHeight (JR/i32 (- _y2 _y)))
            (JR/invoke ((this :f_animationListArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex)) :jm_add _rectangleFilledAnimation)
            (JR/invoke (this :f_aRetangleFilledAnimationInUseList) :jm_add _rectangleFilledAnimation)))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (var _animationList (this :f_animationList))
        (var _size (JR/invoke _animationList :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke (JR/invoke _animationList :jm_get _index) :jm_paintXY _graphics _x _y))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_paintThreedXYZ (fn jm_paintThreedXYZ [this _graphics _x _y _z]
        (var _animationList (this :f_animationList))
        (var _size (JR/invoke _animationList :jm_size))
        (var _animation nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _animation (JR/invoke _animationList :jm_get _index))
            (JR/invoke _animation :jm_paintThreedXYZ _graphics _x _y _z))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GDPrimitiveDrawing" :java-interfaces [] :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_addFillColor jm_addFillColor :types_jm_addFillColor_1 ["Any" "BasicColor" ]  :jm_addFillColor_1 jm_addFillColor :jm_addFillRectangle jm_addFillRectangle :jm_addFillRectangle_4 jm_addFillRectangle :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_paintThreedXYZ jm_paintThreedXYZ :types_jm_paintThreedXYZ_4 ["Any" "Graphics" "INT" "INT" "INT" ]  :jm_paintThreedXYZ_4 jm_paintThreedXYZ} Animation/jproto))


