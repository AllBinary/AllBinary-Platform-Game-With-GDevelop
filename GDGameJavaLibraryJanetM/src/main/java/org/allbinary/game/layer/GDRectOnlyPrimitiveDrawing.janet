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

# Java class GDRectOnlyPrimitiveDrawing
(var jproto nil)
(var jnew_0 nil)
(var jm_nextFrame nil)
(var jm_addFillColor nil)
(var jm_addFillRectangle nil)
(var jm_paintXY nil)
(var jm_paintThreedXYZ nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDRectOnlyPrimitiveDrawing" :jname "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing" :f_logUtil nil :f_rectangleFilledAnimation nil :f_x 0 :f_y 0} jproto))
    (JR/initReceiver this Animation/jproto Animation/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_rectangleFilledAnimation (ARectangleFilledAnimation/jnew_0))
    
    
    this))

    
(set jm_nextFrame (fn jm_nextFrame [this]
    nil))
    
(set jm_addFillColor (fn jm_addFillColor [this _basicColor]
        (JR/invoke (this :f_rectangleFilledAnimation) :jm_setBasicColorP _basicColor)))
    
(set jm_addFillRectangle (fn jm_addFillRectangle [this _x _y _x2 _y2]
        (set ((this :f_rectangleFilledAnimation) :f_x) _x)
        (set ((this :f_rectangleFilledAnimation) :f_y) _y)
        (JR/invoke (this :f_rectangleFilledAnimation) :jm_setWidth (JR/i32 (- _x2 _x)))
        (JR/invoke (this :f_rectangleFilledAnimation) :jm_setHeight (JR/i32 (- _y2 _y)))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke (this :f_rectangleFilledAnimation) :jm_paintXY _graphics (this :f_x) (this :f_y))))
    
(set jm_paintThreedXYZ (fn jm_paintThreedXYZ [this _graphics _x _y _z]
    nil))

(set jproto (table/setproto @{:java-type "GDRectOnlyPrimitiveDrawing" :java-interfaces [] :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_addFillColor jm_addFillColor :types_jm_addFillColor_1 ["Any" "BasicColor" ]  :jm_addFillColor_1 jm_addFillColor :jm_addFillRectangle jm_addFillRectangle :jm_addFillRectangle_4 jm_addFillRectangle :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_paintThreedXYZ jm_paintThreedXYZ :types_jm_paintThreedXYZ_4 ["Any" "Graphics" "INT" "INT" "INT" ]  :jm_paintThreedXYZ_4 jm_paintThreedXYZ} Animation/jproto))


