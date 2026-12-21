;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(ns GDPrimitiveDrawingLinesOnly)

(JR/register 'GDPrimitiveDrawingLinesOnly 'Animation '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :NULL_ALLBINARY_LAYER nil)
  (JR/fdefault this :colorAnimation nil)
  (JR/fdefault this :linePathAnimation nil)
  (JR/fdefault this :pointList nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :NULL_ALLBINARY_LAYER (JR/sget 'AllBinaryLayer "NULL_ALLBINARY_LAYER"))
    (JR/fset this :colorAnimation (Animation/jnew_0))
    (JR/fset this :linePathAnimation (LinePathAnimation/jnew_0))
    (JR/fset this :pointList (BasicArrayListD/jnew_0))
  this)

(defn jinit_0 [this]
  (Animation/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPrimitiveDrawingLinesOnly)] (jinit_0 o) o))

    
(defn jm_nextFrame_0 [this]
  (let []
        nil))

    
(defn jm_clear_0 [this]
  (let []
        (JR/invoke (JR/fget this :pointList) :jm_clear_0)))

    
(defn jm_addFillColor_1 [this p_basicColor]
  (let [ l_basicColor p_basicColor]
        (JR/invoke (JR/fget this :colorAnimation) :jm_setBasicColorP_1 l_basicColor)))
(JR/signature 'GDPrimitiveDrawingLinesOnly :jm_addFillColor_1 "Lorg/allbinary/graphics/color/BasicColor;" 'jm_addFillColor_1)

    
(defn jm_addLineV2_5 [this p_x p_y p_x2 p_y2 p_thickness]
  (let [ l_x p_x l_y p_y l_x2 p_x2 l_y2 p_y2 l_thickness p_thickness]
        (JR/invoke (JR/fget this :pointList) :jm_add_1 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 l_x l_y))
        (JR/invoke (JR/fget this :pointList) :jm_add_1 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 l_x2 l_y2))))
(JR/signature 'GDPrimitiveDrawingLinesOnly :jm_addLineV2_5 "IIIII" 'jm_addLineV2_5)

    
(defn jm_paintXY_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_size (volatile! nil) l_point (volatile! nil) l_nextPoint (volatile! nil) l_index (volatile! nil)]
        (JR/invoke (JR/fget this :colorAnimation) :jm_paintXY_3 l_graphics l_x l_y)
        (vreset! l_size (JR/invoke (JR/fget this :pointList) :jm_size_0))
        (vreset! l_point nil)
        (vreset! l_nextPoint nil)
        (do (vreset! l_index 1)
            (JR/jfor false false (< @l_index @l_size) (do (vreset! l_index (unchecked-int (unchecked-add @l_index 2))))
            (vreset! l_point (JR/invoke (JR/fget this :pointList) :jm_get_1 (unchecked-int (unchecked-subtract @l_index 1))))
            (vreset! l_nextPoint (JR/invoke (JR/fget this :pointList) :jm_get_1 @l_index))
            (JR/invoke (JR/fget this :linePathAnimation) :jm_paint_4 l_graphics @l_point @l_nextPoint (JR/fget this :NULL_ALLBINARY_LAYER))))))
(JR/signature 'GDPrimitiveDrawingLinesOnly :jm_paintXY_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paintXY_3)

    
(defn jm_paintThreedXYZ_4 [this p_graphics p_x p_y p_z]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_z p_z]
        nil))
(JR/signature 'GDPrimitiveDrawingLinesOnly :jm_paintThreedXYZ_4 "Ljavax/microedition/lcdui/Graphics;III" 'jm_paintThreedXYZ_4)



