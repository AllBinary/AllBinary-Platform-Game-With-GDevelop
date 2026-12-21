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

(ns GDPrimitiveDrawing)

(JR/register 'GDPrimitiveDrawing 'Animation '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :animationListArray nil)
  (JR/fdefault this :circularIndexUtil nil)
  (JR/fdefault this :colorAnimationInUseList nil)
  (JR/fdefault this :colorAnimationCacheList nil)
  (JR/fdefault this :aRetangleFilledAnimationInUseList nil)
  (JR/fdefault this :aRetangleFilledAnimationCacheList nil)
  (JR/fdefault this :animationList nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :animationListArray (JR/afrom "Object" 1 [(BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0)]))
    (JR/fset this :circularIndexUtil (JR/scall 'CircularIndexUtil :jm_createInstance_1 (JR/alen (JR/fget this :animationListArray))))
    (JR/fset this :colorAnimationInUseList (BasicArrayListD/jnew_0))
    (JR/fset this :colorAnimationCacheList (BasicArrayListD/jnew_0))
    (JR/fset this :aRetangleFilledAnimationInUseList (BasicArrayListD/jnew_0))
    (JR/fset this :aRetangleFilledAnimationCacheList (BasicArrayListD/jnew_0))
    (JR/fset this :animationList (JR/aget* (JR/fget this :animationListArray) (unchecked-int (unchecked-subtract (JR/alen (JR/fget this :animationListArray)) 1))))
  this)

(defn jinit_0 [this]
  (Animation/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPrimitiveDrawing)] (jinit_0 o) o))

    
(defn jm_nextFrame_0 [this]
  (let []
        (JR/fset this :animationList (JR/aget* (JR/fget this :animationListArray) (JR/invoke (JR/fget this :circularIndexUtil) :jm_getIndex_0)))
        (JR/invoke (JR/fget this :circularIndexUtil) :jm_next_0)
        (JR/invoke (JR/aget* (JR/fget this :animationListArray) (JR/invoke (JR/fget this :circularIndexUtil) :jm_getIndex_0)) :jm_clear_0)
        (JR/invoke (JR/fget this :colorAnimationCacheList) :jm_addAllList_1 (JR/fget this :colorAnimationInUseList))
        (JR/invoke (JR/fget this :colorAnimationInUseList) :jm_clear_0)
        (JR/invoke (JR/fget this :aRetangleFilledAnimationCacheList) :jm_addAllList_1 (JR/fget this :aRetangleFilledAnimationInUseList))
        (JR/invoke (JR/fget this :aRetangleFilledAnimationInUseList) :jm_clear_0)))

    
(defn jm_addFillColor_1 [this p_basicColor]
  (let [ l_basicColor p_basicColor l_colorAnimation (volatile! nil)]
        (if (== (JR/invoke (JR/fget this :colorAnimationCacheList) :jm_size_0) 0)
            (do
            (vreset! l_colorAnimation (Animation/jnew_0))
            (JR/invoke @l_colorAnimation :jm_setBasicColorP_1 l_basicColor)
            (JR/invoke (JR/aget* (JR/fget this :animationListArray) (JR/invoke (JR/fget this :circularIndexUtil) :jm_getIndex_0)) :jm_add_1 @l_colorAnimation)
            (JR/invoke (JR/fget this :colorAnimationInUseList) :jm_add_1 @l_colorAnimation))
            (do
            (vreset! l_colorAnimation (JR/invoke (JR/fget this :colorAnimationCacheList) :jm_removeAt_1 (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :colorAnimationCacheList) :jm_size_0) 1))))
            (JR/invoke @l_colorAnimation :jm_setBasicColorP_1 l_basicColor)
            (JR/invoke (JR/aget* (JR/fget this :animationListArray) (JR/invoke (JR/fget this :circularIndexUtil) :jm_getIndex_0)) :jm_add_1 @l_colorAnimation)
            (JR/invoke (JR/fget this :colorAnimationInUseList) :jm_add_1 @l_colorAnimation)))))
(JR/signature 'GDPrimitiveDrawing :jm_addFillColor_1 "Lorg/allbinary/graphics/color/BasicColor;" 'jm_addFillColor_1)

    
(defn jm_addFillRectangle_4 [this p_x p_y p_x2 p_y2]
  (let [ l_x p_x l_y p_y l_x2 p_x2 l_y2 p_y2 l_rectangleFilledAnimation (volatile! nil)]
        (if (== (JR/invoke (JR/fget this :aRetangleFilledAnimationCacheList) :jm_size_0) 0)
            (do
            (vreset! l_rectangleFilledAnimation (ARectangleFilledAnimation/jnew_0))
            (JR/fset @l_rectangleFilledAnimation :x l_x)
            (JR/fset @l_rectangleFilledAnimation :y l_y)
            (JR/invoke @l_rectangleFilledAnimation :jm_setWidth_1 (unchecked-int (unchecked-subtract l_x2 l_x)))
            (JR/invoke @l_rectangleFilledAnimation :jm_setHeight_1 (unchecked-int (unchecked-subtract l_y2 l_y)))
            (JR/invoke (JR/aget* (JR/fget this :animationListArray) (JR/invoke (JR/fget this :circularIndexUtil) :jm_getIndex_0)) :jm_add_1 @l_rectangleFilledAnimation)
            (JR/invoke (JR/fget this :aRetangleFilledAnimationInUseList) :jm_add_1 @l_rectangleFilledAnimation))
            (do
            (vreset! l_rectangleFilledAnimation (JR/invoke (JR/fget this :aRetangleFilledAnimationCacheList) :jm_removeAt_1 (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :aRetangleFilledAnimationCacheList) :jm_size_0) 1))))
            (JR/fset @l_rectangleFilledAnimation :x l_x)
            (JR/fset @l_rectangleFilledAnimation :y l_y)
            (JR/invoke @l_rectangleFilledAnimation :jm_setWidth_1 (unchecked-int (unchecked-subtract l_x2 l_x)))
            (JR/invoke @l_rectangleFilledAnimation :jm_setHeight_1 (unchecked-int (unchecked-subtract l_y2 l_y)))
            (JR/invoke (JR/aget* (JR/fget this :animationListArray) (JR/invoke (JR/fget this :circularIndexUtil) :jm_getIndex_0)) :jm_add_1 @l_rectangleFilledAnimation)
            (JR/invoke (JR/fget this :aRetangleFilledAnimationInUseList) :jm_add_1 @l_rectangleFilledAnimation)))))
(JR/signature 'GDPrimitiveDrawing :jm_addFillRectangle_4 "IIII" 'jm_addFillRectangle_4)

    
(defn jm_paintXY_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_animationList (volatile! nil) l_size (volatile! nil) l_index (volatile! nil)]
        (vreset! l_animationList (JR/fget this :animationList))
        (vreset! l_size (JR/invoke @l_animationList :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/invoke @l_animationList :jm_get_1 @l_index) :jm_paintXY_3 l_graphics l_x l_y)))))
(JR/signature 'GDPrimitiveDrawing :jm_paintXY_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paintXY_3)

    
(defn jm_paintThreedXYZ_4 [this p_graphics p_x p_y p_z]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_z p_z l_animationList (volatile! nil) l_size (volatile! nil) l_animation (volatile! nil) l_index (volatile! nil)]
        (vreset! l_animationList (JR/fget this :animationList))
        (vreset! l_size (JR/invoke @l_animationList :jm_size_0))
        (vreset! l_animation nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_animation (JR/invoke @l_animationList :jm_get_1 @l_index))
            (JR/invoke @l_animation :jm_paintThreedXYZ_4 l_graphics l_x l_y l_z)))))
(JR/signature 'GDPrimitiveDrawing :jm_paintThreedXYZ_4 "Ljavax/microedition/lcdui/Graphics;III" 'jm_paintThreedXYZ_4)



