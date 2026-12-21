;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.animation.compound

;;Similar to ScollBar
(ns SliderAnimation)

(JR/register 'SliderAnimation 'IndexedAnimation '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :animationInterfaceArray nil)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :dx 0)
  (JR/fdefault this :value 0)
  (JR/fdefault this :hasFocus false)
  this)

    
(defn jinit_4 [this p_animationInterfaceArray p_width p_height p_animationBehavior]
  (let [ l_animationInterfaceArray p_animationInterfaceArray l_width p_width l_height p_height l_animationBehavior p_animationBehavior l_animation (volatile! nil) l_h (volatile! nil)]
        (IndexedAnimation/jinit_1 this l_animationBehavior) (jinitfields this)
        (JR/fset this :animationInterfaceArray l_animationInterfaceArray)
        (JR/fset this :dx (JR/invoke (JR/aget* (JR/fget this :animationInterfaceArray) 3) :jm_getDx_0))
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (vreset! l_animation (JR/aget* (JR/fget this :animationInterfaceArray) 4))
        (if (JR/sget 'SWTUtil "isSWT")
            (do
            (vreset! l_h (SliderAnimation/jm_dxhack_0 this))
            (JR/invoke @l_animation :jm_setDy_1 (unchecked-int (unchecked-multiply (JR/idiv (unchecked-int (unchecked-negate (JR/c2i @l_h))) 3) 2))))
            (do
            (vreset! l_h (SliderAnimation/jm_dxhack_0 this))
            (JR/invoke @l_animation :jm_setDy_1 (unchecked-int (unchecked-add (unchecked-int (unchecked-negate (JR/c2i @l_h))) (JR/idiv @l_h 10)))))))
  this)

(defn jnew_4 [p_animationInterfaceArray p_width p_height p_animationBehavior ]
  (let [o (JR/alloc 'SliderAnimation)] (jinit_4 o p_animationInterfaceArray p_width p_height p_animationBehavior) o))

    
(defn jm_dxhack_0 [this]
  (let []
        (if (JR/scall 'J2MEUtil :jm_isHTML_0)
            (do
            (JR/idiv (unchecked-int (unchecked-multiply (JR/fget this :height) 2)) 3))
            (do
            (JR/fget this :height)))))

    
(defn jm_setFrame_1 [this p_frameIndex]
  (let [ l_frameIndex p_frameIndex l_index (volatile! nil)]
        (do (vreset! l_index (JR/alen (JR/fget this :animationInterfaceArray)))
            (JR/jfor false false (>= (JR/vinc l_index -1 :int false) 0) (do )
            (JR/invoke (JR/aget* (JR/fget this :animationInterfaceArray) @l_index) :jm_setFrame_1 l_frameIndex)))))
(JR/signature 'SliderAnimation :jm_setFrame_1 "I" 'jm_setFrame_1)

    
(defn jm_getFrame_0 [this]
  (let []
        (JR/invoke (JR/aget* (JR/fget this :animationInterfaceArray) 0) :jm_getFrame_0)))

    
(defn jm_getSize_0 [this]
  (let []
        (JR/invoke (JR/aget* (JR/fget this :animationInterfaceArray) 0) :jm_getSize_0)))

    
(defn jm_previousFrame_0 [this]
  (let [ l_index (volatile! nil)]
        (do (vreset! l_index (JR/alen (JR/fget this :animationInterfaceArray)))
            (JR/jfor false false (>= (JR/vinc l_index -1 :int false) 0) (do )
            (JR/invoke (JR/aget* (JR/fget this :animationInterfaceArray) @l_index) :jm_previousFrame_0)))))

    
(defn jm_setSequence_1 [this p_sequence]
  (let [ l_sequence p_sequence]
        nil))
(JR/signature 'SliderAnimation :jm_setSequence_1 "[I" 'jm_setSequence_1)

    
(defn jm_getSequence_0 [this]
  (let []
        (JR/scall 'PrimitiveIntUtil :jm_getArrayInstance_0)))

    
(defn jm_nextFrame_0 [this]
  (let [ l_index (volatile! nil)]
        (do (vreset! l_index (JR/alen (JR/fget this :animationInterfaceArray)))
            (JR/jfor false false (>= (JR/vinc l_index -1 :int false) 0) (do )
            (JR/invoke (JR/aget* (JR/fget this :animationInterfaceArray) @l_index) :jm_nextFrame_0)))))

    
(defn jm_paintXY_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_size (volatile! nil) l_index (volatile! nil)]
        (vreset! l_size (JR/alen (JR/fget this :animationInterfaceArray)))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/aget* (JR/fget this :animationInterfaceArray) @l_index) :jm_paintXY_3 l_graphics l_x l_y)))))
(JR/signature 'SliderAnimation :jm_paintXY_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paintXY_3)

    
(defn jm_paintThreedXYZ_4 [this p_graphics p_x p_y p_z]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_z p_z l_size (volatile! nil) l_index (volatile! nil)]
        (vreset! l_size (JR/alen (JR/fget this :animationInterfaceArray)))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/aget* (JR/fget this :animationInterfaceArray) @l_index) :jm_paintThreedXYZ_4 l_graphics l_x l_y l_z)))))
(JR/signature 'SliderAnimation :jm_paintThreedXYZ_4 "Ljavax/microedition/lcdui/Graphics;III" 'jm_paintThreedXYZ_4)

    
(defn jm_getAnimationInterfaceArray_0 [this]
  (let []
        (JR/fget this :animationInterfaceArray)))

    
(defn jm_setAnimationInterfaceArray_1 [this p_animationInterfaceArray]
  (let [ l_animationInterfaceArray p_animationInterfaceArray]
        (JR/fset this :animationInterfaceArray l_animationInterfaceArray)))
(JR/signature 'SliderAnimation :jm_setAnimationInterfaceArray_1 "[Lorg/allbinary/animation/IndexedAnimation;" 'jm_setAnimationInterfaceArray_1)

    
(defn jm_setValue_1 [this p_value]
  (let [ l_value p_value l_newDx (volatile! nil) l_customTextAnimation (volatile! nil)]
        (if (and (>= l_value 0) (< l_value 101))
            (do
            (JR/fset this :value l_value)
            (vreset! l_newDx (unchecked-int (unchecked-add (JR/fget this :dx) (JR/idiv (unchecked-int (unchecked-multiply l_value (JR/fget this :width))) 100))))
            (JR/invoke (JR/aget* (JR/fget this :animationInterfaceArray) 3) :jm_setDx_1 @l_newDx)
            (vreset! l_customTextAnimation (JR/aget* (JR/fget this :animationInterfaceArray) 4))
            (JR/invoke @l_customTextAnimation :jm_setText_1 (JR/s (JR/fget this :value)))
            (JR/invoke @l_customTextAnimation :jm_setDx_1 (- (unchecked-int (unchecked-add @l_newDx (JR/idiv (JR/invoke this :jm_getThumbWidth_0) 2))) (JR/div (JR/invoke @l_customTextAnimation :jm_getWidth_0) 2)))))))
(JR/signature 'SliderAnimation :jm_setValue_1 "I" 'jm_setValue_1)

    
(defn jm_setValue2_1 [this p_thumbX]
  (let [ l_thumbX p_thumbX l_usedThumbX (volatile! nil) l_maxX (volatile! nil) l_value (volatile! nil)]
        (vreset! l_usedThumbX l_thumbX)
        (vreset! l_maxX (JR/fget this :width))
        (if (and (>= l_thumbX (JR/fget this :dx)) (< l_thumbX (unchecked-int (unchecked-add (JR/fget this :dx) (JR/fget this :width)))))
            (do
            nil)
            (if (< l_thumbX 0)
            (do
            (vreset! l_usedThumbX 0))
            (if (> l_thumbX @l_maxX)
            (do
            (vreset! l_usedThumbX @l_maxX)))))
        (vreset! l_value (JR/idiv (unchecked-int (unchecked-multiply 100 @l_usedThumbX)) (JR/fget this :width)))
        (if (> @l_value 100)
            (do
            (vreset! l_value 100)))
        (JR/invoke this :jm_setValue_1 @l_value)))
(JR/signature 'SliderAnimation :jm_setValue2_1 "I" 'jm_setValue2_1)

    
(defn jm_getThumbDx_0 [this]
  (let []
        (JR/invoke (JR/aget* (JR/fget this :animationInterfaceArray) 3) :jm_getDx_0)))

    
(defn jm_getThumbWidth_0 [this]
  (let []
        (JR/invoke (JR/aget* (JR/fget this :animationInterfaceArray) 3) :jm_getWidth_0)))

    
(defn jm_getValue_0 [this]
  (let []
        (JR/fget this :value)))

    
(defn jm_setFocus_1 [this p_hasFocus]
  (let [ l_hasFocus p_hasFocus]
        (JR/fset this :hasFocus l_hasFocus)))
(JR/signature 'SliderAnimation :jm_setFocus_1 "Z" 'jm_setFocus_1)



