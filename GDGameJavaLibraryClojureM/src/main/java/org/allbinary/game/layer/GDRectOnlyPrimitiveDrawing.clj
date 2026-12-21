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

(ns GDRectOnlyPrimitiveDrawing)

(JR/register 'GDRectOnlyPrimitiveDrawing 'Animation '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :rectangleFilledAnimation nil)
  (JR/fdefault this :x 0)
  (JR/fdefault this :y 0)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :rectangleFilledAnimation (ARectangleFilledAnimation/jnew_0))
  this)

(defn jinit_0 [this]
  (Animation/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDRectOnlyPrimitiveDrawing)] (jinit_0 o) o))

    
(defn jm_nextFrame_0 [this]
  (let []
        nil))

    
(defn jm_addFillColor_1 [this p_basicColor]
  (let [ l_basicColor p_basicColor]
        (JR/invoke (JR/fget this :rectangleFilledAnimation) :jm_setBasicColorP_1 l_basicColor)))
(JR/signature 'GDRectOnlyPrimitiveDrawing :jm_addFillColor_1 "Lorg/allbinary/graphics/color/BasicColor;" 'jm_addFillColor_1)

    
(defn jm_addFillRectangle_4 [this p_x p_y p_x2 p_y2]
  (let [ l_x p_x l_y p_y l_x2 p_x2 l_y2 p_y2]
        (JR/fset (JR/fget this :rectangleFilledAnimation) :x l_x)
        (JR/fset (JR/fget this :rectangleFilledAnimation) :y l_y)
        (JR/invoke (JR/fget this :rectangleFilledAnimation) :jm_setWidth_1 (unchecked-int (unchecked-subtract l_x2 l_x)))
        (JR/invoke (JR/fget this :rectangleFilledAnimation) :jm_setHeight_1 (unchecked-int (unchecked-subtract l_y2 l_y)))))
(JR/signature 'GDRectOnlyPrimitiveDrawing :jm_addFillRectangle_4 "IIII" 'jm_addFillRectangle_4)

    
(defn jm_paintXY_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y]
        (JR/invoke (JR/fget this :rectangleFilledAnimation) :jm_paintXY_3 l_graphics (JR/fget this :x) (JR/fget this :y))))
(JR/signature 'GDRectOnlyPrimitiveDrawing :jm_paintXY_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paintXY_3)

    
(defn jm_paintThreedXYZ_4 [this p_graphics p_x p_y p_z]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_z p_z]
        nil))
(JR/signature 'GDRectOnlyPrimitiveDrawing :jm_paintThreedXYZ_4 "Ljavax/microedition/lcdui/Graphics;III" 'jm_paintThreedXYZ_4)



