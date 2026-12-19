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
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER [& args] (JR/call jfile "../../../../org/allbinary/layer/AllBinaryLayer" "jstatic_NULL_ALLBINARY_LAYER" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- LinePathAnimation/jnew_0 [& args] (JR/call jfile "./LinePathAnimation" "jnew_0" args))

# Java class GDPrimitiveDrawingLinesOnly
(var jproto nil)
(var jnew_0 nil)
(var jm_nextFrame nil)
(var jm_clear nil)
(var jm_addFillColor nil)
(var jm_addLineV2 nil)
(var jm_paintXY nil)
(var jm_paintThreedXYZ nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPrimitiveDrawingLinesOnly" :jname "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly" :f_logUtil nil :f_pointFactory nil :f_NULL_ALLBINARY_LAYER nil :f_colorAnimation nil :f_linePathAnimation nil :f_pointList nil} jproto))
    (JR/initReceiver this Animation/jproto Animation/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_NULL_ALLBINARY_LAYER (AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER))
    (put this :f_colorAnimation (Animation/jnew_0))
    (put this :f_linePathAnimation (LinePathAnimation/jnew_0))
    (put this :f_pointList (BasicArrayListD/jnew_0))
    this))

    
(set jm_nextFrame (fn jm_nextFrame [this]
    nil))
    
(set jm_clear (fn jm_clear [this]
        (JR/invoke (this :f_pointList) :jm_clear)))
    
(set jm_addFillColor (fn jm_addFillColor [this _basicColor]
        (JR/invoke (this :f_colorAnimation) :jm_setBasicColorP _basicColor)))
    
(set jm_addLineV2 (fn jm_addLineV2 [this _x _y _x2 _y2 _thickness]
        (JR/invoke (this :f_pointList) :jm_add (JR/invoke (this :f_pointFactory) :jm_createXY _x _y))
        (JR/invoke (this :f_pointList) :jm_add (JR/invoke (this :f_pointFactory) :jm_createXY _x2 _y2))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke (this :f_colorAnimation) :jm_paintXY _graphics _x _y)
        (var _size (JR/invoke (this :f_pointList) :jm_size))
        (var _point nil)
        (var _nextPoint nil)
        (do
            (var _index 1)
            (while (< _index _size)
                (do
            (set _point (JR/invoke (this :f_pointList) :jm_get (JR/i32 (- _index 1))))
            (set _nextPoint (JR/invoke (this :f_pointList) :jm_get _index))
            (JR/invoke (this :f_linePathAnimation) :jm_paint _graphics _point _nextPoint (this :f_NULL_ALLBINARY_LAYER)))
                (do (set _index (JR/i32 (+ _index 2))))))))
    
(set jm_paintThreedXYZ (fn jm_paintThreedXYZ [this _graphics _x _y _z]
    nil))

(set jproto (table/setproto @{:java-type "GDPrimitiveDrawingLinesOnly" :java-interfaces [] :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_clear jm_clear :jm_clear_0 jm_clear :jm_addFillColor jm_addFillColor :types_jm_addFillColor_1 ["Any" "BasicColor" ]  :jm_addFillColor_1 jm_addFillColor :jm_addLineV2 jm_addLineV2 :jm_addLineV2_5 jm_addLineV2 :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_paintThreedXYZ jm_paintThreedXYZ :types_jm_paintThreedXYZ_4 ["Any" "Graphics" "INT" "INT" "INT" ]  :jm_paintThreedXYZ_4 jm_paintThreedXYZ} Animation/jproto))


