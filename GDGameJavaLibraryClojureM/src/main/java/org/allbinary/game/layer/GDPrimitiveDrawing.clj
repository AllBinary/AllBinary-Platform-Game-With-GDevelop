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
  (JR/fdefault this :composite nil)
  (JR/fdefault this :fill 0)
  (JR/fdefault this :outline 0)
  (JR/fdefault this :clearBetweenFrames false)
  (JR/fdefault this :strokes nil)
  (JR/fdefault this :strokeIndex 0)
  (JR/fdefault this :nextStroke 0)
  (JR/fdefault this :absolute false)
  (JR/fdefault this :filled false)
  (JR/fdefault this :fillOpacity 0)
  (JR/fdefault this :outlineSize 0)
  (JR/fdefault this :outlineOpacity 0)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :animationListArray (JR/afrom "Object" 1 [(BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0)]))
    (JR/fset this :circularIndexUtil (JR/scall 'CircularIndexUtil :jm_createInstance_1 (JR/alen (JR/fget this :animationListArray))))
    (JR/fset this :colorAnimationInUseList (BasicArrayListD/jnew_0))
    (JR/fset this :colorAnimationCacheList (BasicArrayListD/jnew_0))
    (JR/fset this :aRetangleFilledAnimationInUseList (BasicArrayListD/jnew_0))
    (JR/fset this :aRetangleFilledAnimationCacheList (BasicArrayListD/jnew_0))
    (JR/fset this :animationList (JR/aget* (JR/fget this :animationListArray) (unchecked-int (unchecked-subtract (JR/alen (JR/fget this :animationListArray)) 1))))
    (JR/fset this :composite (JR/anew "INT" 1 0))
    (JR/fset this :fill (unchecked-int 0xffffff))
    (JR/fset this :clearBetweenFrames true)
    (JR/fset this :strokes (JR/jvm-new java.util.ArrayList))
    (JR/fset this :filled true)
    (JR/fset this :fillOpacity 255)
    (JR/fset this :outlineSize 1)
    (JR/fset this :outlineOpacity 255)
  this)

(defn jinit_0 [this]
  (Animation/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPrimitiveDrawing)] (jinit_0 o) o))

    
(defn jm_over_2 [p_foreground p_background]
  (let [this nil l_foreground p_foreground l_background p_background l_front (volatile! nil) l_back (volatile! nil) l_alpha (volatile! nil) l_result (volatile! nil) l_channel (volatile! nil) l_shift (volatile! nil)](JR/method
        (vreset! l_front (JR/urshift l_foreground 24))
        (vreset! l_back (JR/idiv (unchecked-int (unchecked-multiply (JR/urshift l_background 24) (unchecked-int (unchecked-subtract 255 @l_front)))) 255))
        (if (== @l_back 0)
            (do
            (JR/jreturn l_foreground)))
        (vreset! l_alpha (unchecked-int (unchecked-add @l_front @l_back)))
        (vreset! l_result (JR/ishl @l_alpha 24))
        (do (vreset! l_shift 0)
            (JR/jfor false false (<= @l_shift 16) (do (vreset! l_shift (unchecked-int (unchecked-add @l_shift 8))))
            (vreset! l_channel (JR/idiv (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (bit-and (JR/ishr l_foreground @l_shift) 255) @l_front)) (unchecked-int (unchecked-multiply (bit-and (JR/ishr l_background @l_shift) 255) @l_back)))) @l_alpha))
            (vreset! l_result (bit-or @l_result (JR/ishl @l_channel @l_shift)))))
        @l_result)))

    
(defn jm_paintStrokes_5 [this p_graphics p_list p_start p_x p_y]
  (let [ l_graphics p_graphics l_list p_list l_start p_start l_x p_x l_y p_y l_end (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil) l_stroke (volatile! nil) l_radius (volatile! nil) l_bx (volatile! nil) l_by (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_end l_start)
        (vreset! l_left java.lang.Integer/MAX_VALUE)
        (vreset! l_top java.lang.Integer/MAX_VALUE)
        (vreset! l_right java.lang.Integer/MIN_VALUE)
        (vreset! l_bottom java.lang.Integer/MIN_VALUE)
        (JR/jwhile true false (and (< @l_end (JR/invoke l_list :jm_size_0)) (JR/instance-of (JR/invoke l_list :jm_get_1 @l_end) 'GDPrimitiveDrawing_Stroke))
            (vreset! l_stroke (JR/invoke l_list :jm_get_1 @l_end))
            (if (or (or (or (or (JR/fget @l_stroke :rectangle) (< (JR/fget @l_stroke :outlineAlpha) 255)) (and (JR/eq (JR/fget @l_stroke :opacity) 255) (JR/fget this :clearBetweenFrames))) (> (JR/fget @l_stroke :thickness) 0)) (< (JR/fget @l_stroke :fill) 0))
                (do
                (JR/jbreak)))
            (vreset! l_radius (if (JR/fget @l_stroke :circle) (JR/fget @l_stroke :size) (JR/div (JR/add (JR/fget @l_stroke :size) 1) 2)))
            (vreset! l_bx (if (JR/fget @l_stroke :circle) (JR/fget @l_stroke :x1) (JR/fget @l_stroke :x2)))
            (vreset! l_by (if (JR/fget @l_stroke :circle) (JR/fget @l_stroke :y1) (JR/fget @l_stroke :y2)))
            (vreset! l_left (min @l_left (- (JR/add l_x (min (JR/fget @l_stroke :x1) @l_bx)) @l_radius)))
            (vreset! l_right (max @l_right (JR/add (JR/add (JR/add l_x (max (JR/fget @l_stroke :x1) @l_bx)) @l_radius) 1)))
            (vreset! l_top (min @l_top (- (JR/add l_y (min (JR/fget @l_stroke :y1) @l_by)) @l_radius)))
            (vreset! l_bottom (max @l_bottom (JR/add (JR/add (JR/add l_y (max (JR/fget @l_stroke :y1) @l_by)) @l_radius) 1)))
            (JR/vinc l_end 1 :int false))
        (if (<= @l_end (unchecked-int (unchecked-add l_start 1)))
            (do
            (JR/jreturn l_start)))
        (vreset! l_left (max @l_left (JR/invoke l_graphics :jm_getClipX_0)))
        (vreset! l_top (max @l_top (JR/invoke l_graphics :jm_getClipY_0)))
        (vreset! l_right (min @l_right (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipX_0) (JR/invoke l_graphics :jm_getClipWidth_0)))))
        (vreset! l_bottom (min @l_bottom (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipY_0) (JR/invoke l_graphics :jm_getClipHeight_0)))))
        (vreset! l_width (unchecked-int (unchecked-subtract @l_right @l_left)))
        (vreset! l_height (unchecked-int (unchecked-subtract @l_bottom @l_top)))
        (if (or (<= @l_width 0) (<= @l_height 0))
            (do
            (JR/jreturn @l_end)))
        (if (< (JR/alen (JR/fget this :composite)) (unchecked-int (unchecked-multiply @l_width @l_height)))
            (do
            (JR/fset this :composite (JR/anew "INT" 1 (unchecked-int (unchecked-multiply @l_width @l_height))))))
        (java.util.Arrays/fill (JR/fget this :composite) 0 (unchecked-int (unchecked-multiply @l_width @l_height)) 0)
        (do (vreset! l_i l_start)
            (JR/jfor false false (< @l_i @l_end) (do (JR/vinc l_i 1 :int false))
            (vreset! l_stroke (JR/invoke l_list :jm_get_1 @l_i))
            (JR/invoke @l_stroke :jm_raster_7 (JR/fget this :composite) @l_left @l_top @l_width @l_height l_x l_y)))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :composite) 0 @l_width @l_left @l_top @l_width @l_height true)
        @l_end)))
(JR/signature 'GDPrimitiveDrawing :jm_paintStrokes_5 "Ljavax/microedition/lcdui/Graphics;Lorg/allbinary/util/BasicArrayList;III" 'jm_paintStrokes_5)

    
(defn jm_drawBand_3 [this p_x p_upper p_lower]
  (let [ l_x p_x l_upper p_upper l_lower p_lower](JR/method
        (if (or (or (< (JR/alen l_x) 2) (not (== (JR/alen l_x) (JR/alen l_upper)))) (not (== (JR/alen l_x) (JR/alen l_lower))))
            (do
            (JR/jreturn)))
        (JR/invoke (JR/aget* (JR/fget this :animationListArray) (JR/invoke (JR/fget this :circularIndexUtil) :jm_getIndex_0)) :jm_add_1 (GDPrimitiveDrawing_Band/jnew_4 l_x l_upper l_lower this)))))
(JR/signature 'GDPrimitiveDrawing :jm_drawBand_3 "[I[I[I" 'jm_drawBand_3)

    
(defn jm_clearShapes_0 [this]
  (let []
        (JR/invoke (JR/aget* (JR/fget this :animationListArray) (JR/invoke (JR/fget this :circularIndexUtil) :jm_getIndex_0)) :jm_clear_0)
        (JR/fset this :strokeIndex (JR/fget this :nextStroke))))

    
(defn jm_rectangle_4 [this p_x p_y p_x2 p_y2]
  (let [ l_x p_x l_y p_y l_x2 p_x2 l_y2 p_y2]
        (JR/invoke this :jm_draw_6 false l_x l_y l_x2 l_y2 1)
        (JR/fset (JR/invoke (JR/fget this :strokes) :jm_get_1 (unchecked-int (unchecked-subtract (JR/fget this :strokeIndex) 2))) :rectangle true)))
(JR/signature 'GDPrimitiveDrawing :jm_rectangle_4 "IIII" 'jm_rectangle_4)

    
(defn jm_color_2 [this p_changeFill p_value]
  (let [ l_changeFill p_changeFill l_value p_value]
        (if l_changeFill
            (do
            (JR/fset this :fill l_value))
            (do
            (JR/fset this :outline l_value)))))
(JR/signature 'GDPrimitiveDrawing :jm_color_2 "ZI" 'jm_color_2)

    
(defn jm_draw_6 [this p_circle p_x p_y p_endX p_endY p_size]
  (let [ l_circle p_circle l_x p_x l_y p_y l_endX p_endX l_endY p_endY l_size p_size l_stroke (volatile! nil)]
        (JR/jwhile false false (<= (JR/invoke (JR/fget this :strokes) :jm_size_0) (JR/fget this :strokeIndex))
            (JR/invoke (JR/fget this :strokes) :jm_add_1 (GDPrimitiveDrawing_Stroke/jnew_0)))
        (vreset! l_stroke (JR/invoke (JR/fget this :strokes) :jm_get_1 (JR/fget this :strokeIndex)))
        (JR/fset this :strokeIndex (unchecked-int (unchecked-add (JR/fget this :strokeIndex) 2)))
        (JR/fset @l_stroke :circle l_circle)
        (JR/fset @l_stroke :rectangle false)
        (JR/fset @l_stroke :outlineAlpha (JR/fget this :outlineOpacity))
        (JR/fset @l_stroke :x1 l_x)
        (JR/fset @l_stroke :y1 l_y)
        (JR/fset @l_stroke :x2 l_endX)
        (JR/fset @l_stroke :y2 l_endY)
        (JR/fset @l_stroke :size (max 1 l_size))
        (JR/fset @l_stroke :fill (if (JR/fget this :filled) (JR/fget this :fill) (unchecked-int (unchecked-negate (JR/c2i 1)))))
        (JR/fset @l_stroke :opacity (JR/fget this :fillOpacity))
        (JR/fset @l_stroke :outline (JR/fget this :outline))
        (JR/fset @l_stroke :thickness (JR/fget this :outlineSize))
        (JR/invoke (JR/aget* (JR/fget this :animationListArray) (JR/invoke (JR/fget this :circularIndexUtil) :jm_getIndex_0)) :jm_add_1 @l_stroke)))
(JR/signature 'GDPrimitiveDrawing :jm_draw_6 "ZIIIII" 'jm_draw_6)

    
(defn jm_nextFrame_0 [this]
  (let [](JR/method
        (if (not (JR/fget this :clearBetweenFrames))
            (do
            (JR/fset this :animationList (JR/aget* (JR/fget this :animationListArray) (JR/invoke (JR/fget this :circularIndexUtil) :jm_getIndex_0)))
            (JR/jreturn)))
        (JR/fset this :nextStroke (bit-xor (JR/fget this :nextStroke) 1))
        (JR/fset this :strokeIndex (JR/fget this :nextStroke))
        (JR/fset this :animationList (JR/aget* (JR/fget this :animationListArray) (JR/invoke (JR/fget this :circularIndexUtil) :jm_getIndex_0)))
        (JR/invoke (JR/fget this :circularIndexUtil) :jm_next_0)
        (JR/invoke (JR/aget* (JR/fget this :animationListArray) (JR/invoke (JR/fget this :circularIndexUtil) :jm_getIndex_0)) :jm_clear_0)
        (JR/invoke (JR/fget this :colorAnimationCacheList) :jm_addAllList_1 (JR/fget this :colorAnimationInUseList))
        (JR/invoke (JR/fget this :colorAnimationInUseList) :jm_clear_0)
        (JR/invoke (JR/fget this :aRetangleFilledAnimationCacheList) :jm_addAllList_1 (JR/fget this :aRetangleFilledAnimationInUseList))
        (JR/invoke (JR/fget this :aRetangleFilledAnimationInUseList) :jm_clear_0))))

    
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
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_animationList (volatile! nil) l_size (volatile! nil) l_end (volatile! nil) l_index (volatile! nil)]
        (vreset! l_animationList (JR/fget this :animationList))
        (vreset! l_size (JR/invoke @l_animationList :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false true (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (if (JR/instance-of (JR/invoke @l_animationList :jm_get_1 @l_index) 'GDPrimitiveDrawing_Stroke)
                (do
                (vreset! l_end (GDPrimitiveDrawing/jm_paintStrokes_5 this l_graphics @l_animationList @l_index l_x l_y))
                (if (> @l_end @l_index)
                    (do
                    (vreset! l_index (unchecked-int (unchecked-subtract @l_end 1)))
                    (JR/jcontinue)))))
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


(ns GDPrimitiveDrawing_Stroke)

(JR/register 'GDPrimitiveDrawing_Stroke 'Animation '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :x1 0)
  (JR/fdefault this :y1 0)
  (JR/fdefault this :x2 0)
  (JR/fdefault this :y2 0)
  (JR/fdefault this :size 0)
  (JR/fdefault this :fill 0)
  (JR/fdefault this :outline 0)
  (JR/fdefault this :thickness 0)
  (JR/fdefault this :opacity 0)
  (JR/fdefault this :circle false)
  (JR/fdefault this :rectangle false)
  (JR/fdefault this :outlineAlpha 0)
  (JR/fdefault this :pixels nil)
        (JR/fset this :pixels (JR/anew "INT" 1 0))
  this)

(defn jinit_0 [this]
  (Animation/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPrimitiveDrawing_Stroke)] (jinit_0 o) o))

        
(defn jm_paintWithOutline_5 [this p_graphics p_ax p_ay p_bx p_by]
  (let [ l_graphics p_graphics l_ax p_ax l_ay p_ay l_bx p_bx l_by p_by l_sizeRadius (volatile! nil) l_extent (volatile! nil) l_minX (volatile! nil) l_minY (volatile! nil) l_maxX (volatile! nil) l_maxY (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_inside (volatile! nil) l_outside (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_length (volatile! nil) l_edge (volatile! nil) l_index (volatile! nil) l_s (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_square (volatile! nil) l_distance (volatile! nil) l_col (volatile! nil) l_row (volatile! nil)](JR/method
            (vreset! l_sizeRadius (if (JR/fget this :rectangle) 0 (if (JR/fget this :circle) (JR/fget this :size) (* (double (JR/c2i (JR/fget this :size))) 0.5))))
            (vreset! l_extent (unchecked-int (unchecked-add (JR/d2i (java.lang.Math/ceil (double @l_sizeRadius))) (JR/fget this :thickness))))
            (vreset! l_minX (min l_ax l_bx))
            (vreset! l_minY (min l_ay l_by))
            (vreset! l_maxX (max l_ax l_bx))
            (vreset! l_maxY (max l_ay l_by))
            (vreset! l_left (max (JR/invoke l_graphics :jm_getClipX_0) (unchecked-int (unchecked-subtract @l_minX @l_extent))))
            (vreset! l_top (max (JR/invoke l_graphics :jm_getClipY_0) (unchecked-int (unchecked-subtract @l_minY @l_extent))))
            (vreset! l_right (min (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipX_0) (JR/invoke l_graphics :jm_getClipWidth_0))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_maxX @l_extent)) 1))))
            (vreset! l_bottom (min (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipY_0) (JR/invoke l_graphics :jm_getClipHeight_0))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_maxY @l_extent)) 1))))
            (vreset! l_width (unchecked-int (unchecked-subtract @l_right @l_left)))
            (vreset! l_height (unchecked-int (unchecked-subtract @l_bottom @l_top)))
            (if (or (<= @l_width 0) (<= @l_height 0))
                (do
                (JR/jreturn)))
            (if (< (JR/alen (JR/fget this :pixels)) (unchecked-int (unchecked-multiply @l_width @l_height)))
                (do
                (JR/fset this :pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply @l_width @l_height))))))
            (vreset! l_inside (if (< (JR/fget this :fill) 0) 0 (bit-or (JR/ishl (JR/fget this :opacity) 24) (bit-and (JR/fget this :fill) (unchecked-int 0xffffff)))))
            (vreset! l_outside (if (< (JR/fget this :outline) 0) 0 (bit-or (JR/ishl (JR/fget this :outlineAlpha) 24) (bit-and (JR/fget this :outline) (unchecked-int 0xffffff)))))
            (vreset! l_dx (double (JR/c2i (unchecked-int (unchecked-subtract l_bx l_ax)))))
            (vreset! l_dy (double (JR/c2i (unchecked-int (unchecked-subtract l_by l_ay)))))
            (vreset! l_length (JR/add (* @l_dx @l_dx) (* @l_dy @l_dy)))
            (vreset! l_edge (JR/add @l_sizeRadius (double (JR/c2i (JR/fget this :thickness)))))
            (vreset! l_index 0)
            (do (vreset! l_row @l_top)
                (JR/jfor false false (< @l_row @l_bottom) (do (JR/vinc l_row 1 :int false))
                (do (vreset! l_col @l_left)
                    (JR/jfor false false (< @l_col @l_right) (do (JR/vinc l_col 1 :int false))
                    (if (JR/fget this :rectangle)
                        (do
                        (vreset! l_distance (max (max (unchecked-int (unchecked-subtract @l_minX @l_col)) (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_col @l_maxX)) 1))) (max (unchecked-int (unchecked-subtract @l_minY @l_row)) (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_row @l_maxY)) 1)))))
                        (JR/aset* (JR/fget this :pixels) (JR/vinc l_index 1 :int true) (if (<= @l_distance 0) @l_inside (if (<= @l_distance (JR/fget this :thickness)) @l_outside 0))))
                        (do
                        (vreset! l_s (if (== @l_length 0.0) 0 (min 1 (max 0 (/ (double (JR/add (* (double (JR/c2i (unchecked-int (unchecked-subtract @l_col l_ax)))) @l_dx) (* (double (JR/c2i (unchecked-int (unchecked-subtract @l_row l_ay)))) @l_dy))) @l_length)))))
                        (vreset! l_x (- (double (JR/c2i (unchecked-int (unchecked-subtract @l_col l_ax)))) (* @l_s @l_dx)))
                        (vreset! l_y (- (double (JR/c2i (unchecked-int (unchecked-subtract @l_row l_ay)))) (* @l_s @l_dy)))
                        (vreset! l_square (JR/add (* @l_x @l_x) (* @l_y @l_y)))
                        (JR/aset* (JR/fget this :pixels) (JR/vinc l_index 1 :int true) (if (<= @l_square (* @l_sizeRadius @l_sizeRadius)) @l_inside (if (<= @l_square (* @l_edge @l_edge)) @l_outside 0)))))))))
            (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) 0 @l_width @l_left @l_top @l_width @l_height true))))
(JR/signature 'GDPrimitiveDrawing_Stroke :jm_paintWithOutline_5 "Ljavax/microedition/lcdui/Graphics;IIII" 'jm_paintWithOutline_5)

        
(defn jm_paintFill_5 [this p_graphics p_ax p_ay p_bx p_by]
  (let [ l_graphics p_graphics l_ax p_ax l_ay p_ay l_bx p_bx l_by p_by l_radius (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil) l_width (volatile! nil) l_height (volatile! nil)](JR/method
            (if (or (== (JR/fget this :opacity) 0) (< (JR/fget this :fill) 0))
                (do
                (JR/jreturn)))
            (vreset! l_radius (if (JR/fget this :circle) (JR/fget this :size) (JR/idiv (unchecked-int (unchecked-add (JR/fget this :size) 1)) 2)))
            (vreset! l_left (max (JR/invoke l_graphics :jm_getClipX_0) (- (min l_ax l_bx) @l_radius)))
            (vreset! l_top (max (JR/invoke l_graphics :jm_getClipY_0) (- (min l_ay l_by) @l_radius)))
            (vreset! l_right (min (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipX_0) (JR/invoke l_graphics :jm_getClipWidth_0))) (JR/add (JR/add (max l_ax l_bx) @l_radius) 1)))
            (vreset! l_bottom (min (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipY_0) (JR/invoke l_graphics :jm_getClipHeight_0))) (JR/add (JR/add (max l_ay l_by) @l_radius) 1)))
            (vreset! l_width (unchecked-int (unchecked-subtract @l_right @l_left)))
            (vreset! l_height (unchecked-int (unchecked-subtract @l_bottom @l_top)))
            (if (or (<= @l_width 0) (<= @l_height 0))
                (do
                (JR/jreturn)))
            (if (< (JR/alen (JR/fget this :pixels)) (unchecked-int (unchecked-multiply @l_width @l_height)))
                (do
                (JR/fset this :pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply @l_width @l_height))))))
            (java.util.Arrays/fill (JR/fget this :pixels) 0 (unchecked-int (unchecked-multiply @l_width @l_height)) 0)
            (GDPrimitiveDrawing_Stroke/jm_raster_7 this (JR/fget this :pixels) @l_left @l_top @l_width @l_height (unchecked-int (unchecked-subtract l_ax (JR/fget this :x1))) (unchecked-int (unchecked-subtract l_ay (JR/fget this :y1))))
            (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) 0 @l_width @l_left @l_top @l_width @l_height true))))
(JR/signature 'GDPrimitiveDrawing_Stroke :jm_paintFill_5 "Ljavax/microedition/lcdui/Graphics;IIII" 'jm_paintFill_5)

        
(defn jm_raster_7 [this p_buffer p_minX p_minY p_width p_height p_originX p_originY]
  (let [ l_buffer p_buffer l_minX p_minX l_minY p_minY l_width p_width l_height p_height l_originX p_originX l_originY p_originY l_ax (volatile! nil) l_ay (volatile! nil) l_bx (volatile! nil) l_by (volatile! nil) l_radius (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil) l_color (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_length (volatile! nil) l_extent (volatile! nil) l_index (volatile! nil) l_t (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_col (volatile! nil) l_row (volatile! nil)](JR/method
            (if (or (== (JR/fget this :opacity) 0) (< (JR/fget this :fill) 0))
                (do
                (JR/jreturn)))
            (vreset! l_ax (unchecked-int (unchecked-add l_originX (JR/fget this :x1))))
            (vreset! l_ay (unchecked-int (unchecked-add l_originY (JR/fget this :y1))))
            (vreset! l_bx (if (JR/fget this :circle) @l_ax (unchecked-int (unchecked-add l_originX (JR/fget this :x2)))))
            (vreset! l_by (if (JR/fget this :circle) @l_ay (unchecked-int (unchecked-add l_originY (JR/fget this :y2)))))
            (vreset! l_radius (if (JR/fget this :circle) (JR/fget this :size) (JR/idiv (unchecked-int (unchecked-add (JR/fget this :size) 1)) 2)))
            (vreset! l_left (max l_minX (- (min @l_ax @l_bx) @l_radius)))
            (vreset! l_top (max l_minY (- (min @l_ay @l_by) @l_radius)))
            (vreset! l_right (min (unchecked-int (unchecked-add l_minX l_width)) (JR/add (JR/add (max @l_ax @l_bx) @l_radius) 1)))
            (vreset! l_bottom (min (unchecked-int (unchecked-add l_minY l_height)) (JR/add (JR/add (max @l_ay @l_by) @l_radius) 1)))
            (vreset! l_color (bit-or (JR/ishl (JR/fget this :opacity) 24) (bit-and (JR/fget this :fill) (unchecked-int 0xffffff))))
            (vreset! l_dx (double (JR/c2i (unchecked-int (unchecked-subtract @l_bx @l_ax)))))
            (vreset! l_dy (double (JR/c2i (unchecked-int (unchecked-subtract @l_by @l_ay)))))
            (vreset! l_length (JR/add (* @l_dx @l_dx) (* @l_dy @l_dy)))
            (vreset! l_extent (if (JR/fget this :circle) (JR/fget this :size) (* (double (JR/c2i (JR/fget this :size))) 0.5)))
            (do (vreset! l_row @l_top)
                (JR/jfor false false (< @l_row @l_bottom) (do (JR/vinc l_row 1 :int false))
                (vreset! l_index (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract @l_row l_minY)) l_width)) @l_left)) l_minX)))
                (do (vreset! l_col @l_left)
                    (JR/jfor false false (< @l_col @l_right) (do (JR/vinc l_col 1 :int false))
                    (vreset! l_t (if (== @l_length 0.0) 0 (max 0 (min 1 (/ (double (JR/add (* (double (JR/c2i (unchecked-int (unchecked-subtract @l_col @l_ax)))) @l_dx) (* (double (JR/c2i (unchecked-int (unchecked-subtract @l_row @l_ay)))) @l_dy))) @l_length)))))
                    (vreset! l_x (- (double (JR/c2i (unchecked-int (unchecked-subtract @l_col @l_ax)))) (* @l_t @l_dx)))
                    (vreset! l_y (- (double (JR/c2i (unchecked-int (unchecked-subtract @l_row @l_ay)))) (* @l_t @l_dy)))
                    (if (<= (JR/add (* @l_x @l_x) (* @l_y @l_y)) (* @l_extent @l_extent))
                        (do
                        (JR/aset* l_buffer @l_index (GDPrimitiveDrawing/jm_over_2 @l_color (JR/aget* l_buffer @l_index)))))
                    (JR/vinc l_index 1 :int false))))))))
(JR/signature 'GDPrimitiveDrawing_Stroke :jm_raster_7 "[IIIIIII" 'jm_raster_7)

        
(defn jm_paintXY_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_ax (volatile! nil) l_ay (volatile! nil) l_radius (volatile! nil) l_i (volatile! nil) l_bx (volatile! nil) l_by (volatile! nil) l_horizontal (volatile! nil) l_first (volatile! nil) l_color (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_ax (unchecked-int (unchecked-add l_x (JR/fget this :x1))))
            (vreset! l_ay (unchecked-int (unchecked-add l_y (JR/fget this :y1))))
            (if (or (JR/fget this :rectangle) (< (JR/fget this :outlineAlpha) 255))
                (do
                (GDPrimitiveDrawing_Stroke/jm_paintWithOutline_5 this l_graphics @l_ax @l_ay (if (JR/fget this :circle) @l_ax (unchecked-int (unchecked-add l_x (JR/fget this :x2)))) (if (JR/fget this :circle) @l_ay (unchecked-int (unchecked-add l_y (JR/fget this :y2)))))
                (JR/jreturn)))
            (if (< (JR/fget this :opacity) 255)
                (do
                (GDPrimitiveDrawing_Stroke/jm_paintFill_5 this l_graphics @l_ax @l_ay (if (JR/fget this :circle) @l_ax (unchecked-int (unchecked-add l_x (JR/fget this :x2)))) (if (JR/fget this :circle) @l_ay (unchecked-int (unchecked-add l_y (JR/fget this :y2)))))))
            (if (JR/fget this :circle)
                (do
                (if (and (>= (JR/fget this :fill) 0) (== (JR/fget this :opacity) 255))
                    (do
                    (JR/invoke l_graphics :jm_setColor_1 (bit-or (unchecked-int 0xff000000) (JR/fget this :fill)))
                    (JR/invoke l_graphics :jm_fillArc_6 (unchecked-int (unchecked-subtract @l_ax (JR/fget this :size))) (unchecked-int (unchecked-subtract @l_ay (JR/fget this :size))) (unchecked-int (unchecked-multiply 2 (JR/fget this :size))) (unchecked-int (unchecked-multiply 2 (JR/fget this :size))) 0 360)))
                (if (>= (JR/fget this :outline) 0)
                    (do
                    (JR/invoke l_graphics :jm_setColor_1 (bit-or (unchecked-int 0xff000000) (JR/fget this :outline)))
                    (do (vreset! l_i 0)
                        (JR/jfor false false (< @l_i (JR/fget this :thickness)) (do (JR/vinc l_i 1 :int false))
                        (vreset! l_radius (unchecked-int (unchecked-add (JR/fget this :size) @l_i)))
                        (JR/invoke l_graphics :jm_drawArc_6 (unchecked-int (unchecked-subtract @l_ax @l_radius)) (unchecked-int (unchecked-subtract @l_ay @l_radius)) (unchecked-int (unchecked-multiply 2 @l_radius)) (unchecked-int (unchecked-multiply 2 @l_radius)) 0 360)))))
                (JR/jreturn)))
            (vreset! l_bx (unchecked-int (unchecked-add l_x (JR/fget this :x2))))
            (vreset! l_by (unchecked-int (unchecked-add l_y (JR/fget this :y2))))
            (vreset! l_horizontal (>= (abs (unchecked-int (unchecked-subtract @l_bx @l_ax))) (abs (unchecked-int (unchecked-subtract @l_by @l_ay)))))
            (vreset! l_first (unchecked-int (unchecked-negate (JR/c2i (JR/idiv (JR/fget this :size) 2)))))
            (do (vreset! l_index (unchecked-int (unchecked-negate (JR/c2i (JR/fget this :thickness)))))
                (JR/jfor false true (< @l_index (unchecked-int (unchecked-add (JR/fget this :size) (JR/fget this :thickness)))) (do (JR/vinc l_index 1 :int false))
                (if (and (and (>= @l_index 0) (< @l_index (JR/fget this :size))) (< (JR/fget this :opacity) 255))
                    (do
                    (JR/jcontinue)))
                (vreset! l_color (if (or (< @l_index 0) (>= @l_index (JR/fget this :size))) (JR/fget this :outline) (JR/fget this :fill)))
                (if (< @l_color 0)
                    (do
                    (JR/jcontinue)))
                (JR/invoke l_graphics :jm_setColor_1 (bit-or (unchecked-int 0xff000000) @l_color))
                (vreset! l_dx (if @l_horizontal 0 (unchecked-int (unchecked-add @l_first @l_index))))
                (vreset! l_dy (if @l_horizontal (unchecked-int (unchecked-add @l_first @l_index)) 0))
                (JR/invoke l_graphics :jm_drawLine_4 (unchecked-int (unchecked-add @l_ax @l_dx)) (unchecked-int (unchecked-add @l_ay @l_dy)) (unchecked-int (unchecked-add @l_bx @l_dx)) (unchecked-int (unchecked-add @l_by @l_dy))))))))
(JR/signature 'GDPrimitiveDrawing_Stroke :jm_paintXY_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paintXY_3)


;; A filled strip between two sampled curves sharing ascending horizontal coordinates. 
(ns GDPrimitiveDrawing_Band)

(JR/register 'GDPrimitiveDrawing_Band 'Animation '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :x nil)
  (JR/fdefault this :upper nil)
  (JR/fdefault this :lower nil)
  (JR/fdefault this :fill 0)
  (JR/fdefault this :outline 0)
  (JR/fdefault this :thickness 0)
  this)

        
(defn jinit_4 [this p_x p_upper p_lower p_painter]
  (let [ l_x p_x l_upper p_upper l_lower p_lower l_painter p_painter]
    (Animation/jinit_0 this) (jinitfields this)
            (JR/fset this :x l_x)
            (JR/fset this :upper l_upper)
            (JR/fset this :lower l_lower)
            (JR/fset this :fill (if (and (JR/fget l_painter :filled) (> (JR/fget l_painter :fillOpacity) 0)) (JR/fget l_painter :fill) (unchecked-int (unchecked-negate (JR/c2i 1)))))
            (JR/fset this :outline (if (> (JR/fget l_painter :outlineOpacity) 0) (JR/fget l_painter :outline) (unchecked-int (unchecked-negate (JR/c2i 1)))))
            (JR/fset this :thickness (JR/fget l_painter :outlineSize)))
  this)

(defn jnew_4 [p_x p_upper p_lower p_painter ]
  (let [o (JR/alloc 'GDPrimitiveDrawing_Band)] (jinit_4 o p_x p_upper p_lower p_painter) o))

        
(defn jm_paintXY_3 [this p_graphics p_left p_top]
  (let [ l_graphics p_graphics l_left p_left l_top p_top l_min (volatile! nil) l_max (volatile! nil) l_start (volatile! nil) l_width (volatile! nil) l_end (volatile! nil) l_fraction (volatile! nil) l_a (volatile! nil) l_b (volatile! nil) l_column (volatile! nil) l_i (volatile! nil) l_last (volatile! nil) l_offset (volatile! nil)](JR/method
            (if (>= (JR/fget this :fill) 0)
                (do
                (JR/invoke l_graphics :jm_setColor_1 (bit-or (unchecked-int 0xff000000) (JR/fget this :fill)))
                (vreset! l_min (unchecked-int (unchecked-subtract (JR/invoke l_graphics :jm_getClipX_0) l_left)))
                (vreset! l_max (unchecked-int (unchecked-add @l_min (JR/invoke l_graphics :jm_getClipWidth_0))))
                (do (vreset! l_i 1)
                    (JR/jfor false false (< @l_i (JR/alen (JR/fget this :x))) (do (JR/vinc l_i 1 :int false))
                    (vreset! l_start (JR/aget* (JR/fget this :x) (unchecked-int (unchecked-subtract @l_i 1))))
                    (vreset! l_width (unchecked-int (unchecked-subtract (JR/aget* (JR/fget this :x) @l_i) @l_start)))
                    (vreset! l_end (min @l_max (JR/aget* (JR/fget this :x) @l_i)))
                    (do (vreset! l_column (max @l_min @l_start))
                        (JR/jfor false false (< @l_column @l_end) (do (JR/vinc l_column 1 :int false))
                        (vreset! l_fraction (/ (double (double (JR/c2i (unchecked-int (unchecked-subtract @l_column @l_start))))) (double (JR/c2i @l_width))))
                        (vreset! l_a (unchecked-int (unchecked-add (JR/aget* (JR/fget this :upper) (unchecked-int (unchecked-subtract @l_i 1))) (JR/i32 (java.lang.Math/round (double (* @l_fraction (double (JR/c2i (unchecked-int (unchecked-subtract (JR/aget* (JR/fget this :upper) @l_i) (JR/aget* (JR/fget this :upper) (unchecked-int (unchecked-subtract @l_i 1))))))))))))))
                        (vreset! l_b (unchecked-int (unchecked-add (JR/aget* (JR/fget this :lower) (unchecked-int (unchecked-subtract @l_i 1))) (JR/i32 (java.lang.Math/round (double (* @l_fraction (double (JR/c2i (unchecked-int (unchecked-subtract (JR/aget* (JR/fget this :lower) @l_i) (JR/aget* (JR/fget this :lower) (unchecked-int (unchecked-subtract @l_i 1))))))))))))))
                        (JR/invoke l_graphics :jm_drawLine_4 (unchecked-int (unchecked-add l_left @l_column)) (unchecked-int (unchecked-add l_top @l_a)) (unchecked-int (unchecked-add l_left @l_column)) (unchecked-int (unchecked-add l_top @l_b)))))))))
            (if (< (JR/fget this :outline) 0)
                (do
                (JR/jreturn)))
            (JR/invoke l_graphics :jm_setColor_1 (bit-or (unchecked-int 0xff000000) (JR/fget this :outline)))
            (do (vreset! l_offset 0)
                (JR/jfor false false (< @l_offset (JR/fget this :thickness)) (do (JR/vinc l_offset 1 :int false))
                (do (vreset! l_i 1)
                    (JR/jfor false false (< @l_i (JR/alen (JR/fget this :x))) (do (JR/vinc l_i 1 :int false))
                    (JR/invoke l_graphics :jm_drawLine_4 (unchecked-int (unchecked-add l_left (JR/aget* (JR/fget this :x) (unchecked-int (unchecked-subtract @l_i 1))))) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_top (JR/aget* (JR/fget this :upper) (unchecked-int (unchecked-subtract @l_i 1))))) @l_offset)) (unchecked-int (unchecked-add l_left (JR/aget* (JR/fget this :x) @l_i))) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_top (JR/aget* (JR/fget this :upper) @l_i))) @l_offset)))
                    (JR/invoke l_graphics :jm_drawLine_4 (unchecked-int (unchecked-add l_left (JR/aget* (JR/fget this :x) (unchecked-int (unchecked-subtract @l_i 1))))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_top (JR/aget* (JR/fget this :lower) (unchecked-int (unchecked-subtract @l_i 1))))) @l_offset)) (unchecked-int (unchecked-add l_left (JR/aget* (JR/fget this :x) @l_i))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_top (JR/aget* (JR/fget this :lower) @l_i))) @l_offset)))))
                (vreset! l_last (unchecked-int (unchecked-subtract (JR/alen (JR/fget this :x)) 1)))
                (JR/invoke l_graphics :jm_drawLine_4 (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_left (JR/aget* (JR/fget this :x) @l_last))) @l_offset)) (unchecked-int (unchecked-add l_top (JR/aget* (JR/fget this :upper) @l_last))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_left (JR/aget* (JR/fget this :x) @l_last))) @l_offset)) (unchecked-int (unchecked-add l_top (JR/aget* (JR/fget this :lower) @l_last)))))))))
(JR/signature 'GDPrimitiveDrawing_Band :jm_paintXY_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paintXY_3)



