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
;; package org.allbinary.game.layout

(ns GDObject)

(JR/register 'GDObject nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :noDecimalTrigTable nil)
  (JR/fdefault this :initialVariables nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :type nil)
  (JR/fdefault this :behaviorArray nil)
  (JR/fdefault this :isBehaviorEnabledArray nil)
  (JR/fdefault this :hasBehaviorArray nil)
  (JR/fdefault this :offsetBehavior nil)
  (JR/fdefault this :xP 0)
  (JR/fdefault this :yP 0)
  (JR/fdefault this :zOrder 0)
  (JR/fdefault this :rotationP 0.0)
  (JR/fdefault this :rotationZP 0.0)
  (JR/fdefault this :angleP 0)
  (JR/fdefault this :movement_angle 0)
  (JR/fdefault this :scaleX 0.0)
  (JR/fdefault this :scaleY 0.0)
  (JR/fdefault this :initScaleX 0.0)
  (JR/fdefault this :initScaleY 0.0)
  (JR/fdefault this :customScale 0.0)
  (JR/fdefault this :animation 0)
  (JR/fdefault this :timeScale 0.0)
  (JR/fdefault this :opacity 0.0)
  (JR/fdefault this :basicColor nil)
  (JR/fdefault this :widthAtInitialScale 0)
  (JR/fdefault this :heightAtInitialScale 0)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :halfWidth 0)
  (JR/fdefault this :halfHeight 0)
  (JR/fdefault this :updateSinceSetAngle false)
  (JR/fdefault this :forceAngle 0)
  (JR/fdefault this :offsetX 0.0)
  (JR/fdefault this :offsetY 0.0)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :noDecimalTrigTable (JR/scall 'NoDecimalTrigTable :jm_getInstance_0))
    (JR/fset this :initialVariables (JR/scall 'GDInitialVariables :jm_getInstance_0))
    (JR/fset this :behaviorArray (JR/anew "Object" 1 (JR/fget (JR/scall 'GDBehaviorUtil :jm_getInstance_0) :MAX)))
    (JR/fset this :isBehaviorEnabledArray (JR/anew "BOOLEAN" 1 10))
    (JR/fset this :hasBehaviorArray (JR/anew "BOOLEAN" 1 10))
    (JR/fset this :scaleX 1.0)
    (JR/fset this :scaleY 1.0)
    (JR/fset this :initScaleX 1.0)
    (JR/fset this :initScaleY 1.0)
    (JR/fset this :customScale 1.0)
    (JR/fset this :timeScale 1.0)
    (JR/fset this :opacity 255.0)
    (JR/fset this :basicColor (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :NULL_COLOR))
    (JR/fset this :forceAngle 0)
    (JR/fset this :offsetX (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getInverseScale_0))
    (JR/fset this :offsetY 1.00)
  this)

    
(defn jinit_4 [this p_width p_height p_name p_type]
  (let [ l_width p_width l_height p_height l_name p_name l_type p_type l_features (volatile! nil) l_openGLFeatureFactory (volatile! nil)]
    nil (jinitfields this)
        (JR/fset this :name l_name)
        (JR/fset this :type l_type)
        (JR/invoke this :jm_updateSize_2 l_width l_height)
        (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
        (vreset! l_openGLFeatureFactory (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0))
        (if (or (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_2D_AND_3D)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_3D)))
            (do
            (JR/fset this :offsetBehavior (JR/scall 'BaseOffsetBehavior :jm_getInstance_0)))
            (do
            (JR/fset this :offsetBehavior (JR/scall 'OffsetBehavior :jm_getInstance_0)))))
  this)

(defn jnew_4 [p_width p_height p_name p_type ]
  (let [o (JR/alloc 'GDObject)] (jinit_4 o p_width p_height p_name p_type) o))

    
(defn jm_set_4 [this p_unknown p_x p_y p_zOrder]
  (let [ l_unknown p_unknown l_x p_x l_y p_y l_zOrder p_zOrder]
        (JR/fset this :xP l_x)
        (JR/fset this :yP l_y)
        (JR/fset this :zOrder l_zOrder)))
(JR/signature 'GDObject :jm_set_4 "Ljava/lang/String;III" 'jm_set_4)

    
(defn jm_updateScale_2 [this p_scaleX p_scaleY]
  (let [ l_scaleX p_scaleX l_scaleY p_scaleY]
        (JR/fset this :initScaleX l_scaleX)
        (JR/fset this :initScaleY l_scaleY)
        (JR/invoke this :jm_updateSize_2 (JR/d2i (* (JR/f32 (JR/fget this :width)) l_scaleX)) (JR/d2i (* (JR/f32 (JR/fget this :height)) l_scaleY)))))
(JR/signature 'GDObject :jm_updateScale_2 "FF" 'jm_updateScale_2)

    
(defn jm_updateSize_2 [this p_width p_height]
  (let [ l_width p_width l_height p_height]
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :halfWidth (JR/idiv l_width 2))
        (JR/fset this :halfHeight (JR/idiv l_height 2))))
(JR/signature 'GDObject :jm_updateSize_2 "II" 'jm_updateSize_2)

    
(defn jm_ForceAngle_0 [this]
  (let []
        (JR/fget this :forceAngle)))

    
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
        (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)))
(JR/signature 'GDObject :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

    
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName]
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
(JR/signature 'GDObject :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

    
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName]
        false))
(JR/signature 'GDObject :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)

    
(defn jm_Width_1 [this p_graphicsCanBeNull]
  (let [ l_graphicsCanBeNull p_graphicsCanBeNull]
        (JR/fget this :width)))
(JR/signature 'GDObject :jm_Width_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_Width_1)

    
(defn jm_Height_1 [this p_graphicsCanBeNull]
  (let [ l_graphicsCanBeNull p_graphicsCanBeNull]
        (JR/fget this :height)))
(JR/signature 'GDObject :jm_Height_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_Height_1)

    
(defn jm_setX_1_oD [this p_x]
  (let [ l_x p_x]
        (JR/invoke this :jm_setX_1 (JR/d2i l_x))))
(JR/signature 'GDObject :jm_setX_1 "D" 'jm_setX_1_oD)

(declare jm_setX_1_oD jm_setX_1_oI)
(defn jm_setX_1 [& jargs]
  (JR/overload "jm_setX_1" [["D" jm_setX_1_oD]["I" jm_setX_1_oI]] (rest jargs) jargs))

    
(defn jm_setX_1_oI [this p_x]
  (let [ l_x p_x]
        (JR/fset this :xP l_x)))
(JR/signature 'GDObject :jm_setX_1 "I" 'jm_setX_1_oI)

    
(defn jm_setY_1_oD [this p_y]
  (let [ l_y p_y]
        (JR/invoke this :jm_setY_1 (JR/d2i l_y))))
(JR/signature 'GDObject :jm_setY_1 "D" 'jm_setY_1_oD)

(declare jm_setY_1_oD jm_setY_1_oI)
(defn jm_setY_1 [& jargs]
  (JR/overload "jm_setY_1" [["D" jm_setY_1_oD]["I" jm_setY_1_oI]] (rest jargs) jargs))

    
(defn jm_setY_1_oI [this p_y]
  (let [ l_y p_y]
        (JR/fset this :yP l_y)))
(JR/signature 'GDObject :jm_setY_1 "I" 'jm_setY_1_oI)

    
(defn jm_X_0 [this]
  (let []
        (JR/fget this :xP)))

    
(defn jm_Y_0 [this]
  (let []
        (JR/fget this :yP)))

    
(defn jm_X2_0 [this]
  (let []
        (unchecked-int (unchecked-add (JR/fget this :xP) (JR/fget this :width)))))

    
(defn jm_Y2_0 [this]
  (let []
        (unchecked-int (unchecked-add (JR/fget this :yP) (JR/fget this :height)))))

    
(defn jm_PointX_1 [this p_point]
  (let [ l_point p_point l_adjustedAngle (volatile! nil) l_x (volatile! nil)]
        (vreset! l_adjustedAngle (JR/fget this :angleP))
        (JR/jwhile false false (> @l_adjustedAngle 359)
            (vreset! l_adjustedAngle (unchecked-int (unchecked-subtract @l_adjustedAngle 360))))
        (JR/jwhile false false (< @l_adjustedAngle 0)
            (vreset! l_adjustedAngle (unchecked-int (unchecked-add @l_adjustedAngle 360))))
        (vreset! l_x (JR/div (JR/i32 (* (JR/invoke (JR/fget this :noDecimalTrigTable) :jm_cos_1 @l_adjustedAngle) (- (- (JR/invoke l_point :jm_getX_0) (JR/fget this :halfWidth)) (JR/idiv (JR/fget this :halfWidth) 2)))) (JR/fget (JR/fget this :noDecimalTrigTable) :SCALE)))
        (JR/i32 (JR/add (JR/add (JR/f32 (JR/fget this :xP)) (* (JR/f32 @l_x) (JR/fget this :offsetX))) (JR/invoke (JR/fget this :offsetBehavior) :jm_PointX_1 (JR/fget this :halfWidth))))))
(JR/signature 'GDObject :jm_PointX_1 "Lorg/allbinary/graphics/GPoint;" 'jm_PointX_1)

    
(defn jm_PointY_1 [this p_point]
  (let [ l_point p_point l_adjustedAngle (volatile! nil) l_y (volatile! nil)]
        (vreset! l_adjustedAngle (JR/fget this :angleP))
        (JR/jwhile false false (> @l_adjustedAngle 359)
            (vreset! l_adjustedAngle (unchecked-int (unchecked-subtract @l_adjustedAngle 360))))
        (JR/jwhile false false (< @l_adjustedAngle 0)
            (vreset! l_adjustedAngle (unchecked-int (unchecked-add @l_adjustedAngle 360))))
        (if (> (JR/invoke l_point :jm_getX_0) (JR/fget this :halfWidth))
            (do
            (vreset! l_y (JR/div (JR/i32 (* (JR/invoke (JR/fget this :noDecimalTrigTable) :jm_sin_1 @l_adjustedAngle) (- (JR/invoke l_point :jm_getY_0) (JR/idiv (JR/fget this :halfHeight) 2)))) (JR/fget (JR/fget this :noDecimalTrigTable) :SCALE)))
            (JR/i32 (JR/add (JR/add (JR/f32 (JR/fget this :yP)) (* (JR/f32 @l_y) (JR/fget this :offsetY))) (JR/invoke (JR/fget this :offsetBehavior) :jm_PointY_1 (JR/fget this :halfHeight)))))
            (do
            (vreset! l_y (JR/div (JR/i32 (* (JR/invoke (JR/fget this :noDecimalTrigTable) :jm_sin_1 @l_adjustedAngle) (- (- (JR/invoke l_point :jm_getY_0) (JR/idiv (JR/fget this :halfHeight) 2))))) (JR/fget (JR/fget this :noDecimalTrigTable) :SCALE)))
            (JR/i32 (JR/add (JR/add (JR/f32 (JR/fget this :yP)) (* (JR/f32 @l_y) (JR/fget this :offsetY))) (JR/invoke (JR/fget this :offsetBehavior) :jm_PointY_1 (JR/fget this :halfHeight))))))))
(JR/signature 'GDObject :jm_PointY_1 "Lorg/allbinary/graphics/GPoint;" 'jm_PointY_1)

    
(defn jm_setAngle_1 [this p_angle]
  (let [ l_angle p_angle]
        (JR/fset this :angleP l_angle)))
(JR/signature 'GDObject :jm_setAngle_1 "S" 'jm_setAngle_1)

    
(defn jm_setAngle_2 [this p_angle p_gameLayer]
  (let [ l_angle p_angle l_gameLayer p_gameLayer l_adjustedAngle (volatile! nil)]
        (JR/fset this :updateSinceSetAngle false)
        (vreset! l_adjustedAngle l_angle)
        (JR/jwhile false false (> @l_adjustedAngle 359)
            (vreset! l_adjustedAngle (JR/i16 (unchecked-int (unchecked-subtract @l_adjustedAngle 360)))))
        (JR/jwhile false false (< @l_adjustedAngle 0)
            (vreset! l_adjustedAngle (JR/i16 (unchecked-int (unchecked-add @l_adjustedAngle 360)))))
        (JR/fset this :angleP @l_adjustedAngle)
        (JR/invoke l_gameLayer :jm_setRotation_1 @l_adjustedAngle)))
(JR/signature 'GDObject :jm_setAngle_2 "SLorg/allbinary/game/layer/GDGameLayer;" 'jm_setAngle_2)

    
(defn jm_Angle_1 [this p_gameLayer]
  (let [ l_gameLayer p_gameLayer]
        (JR/fget this :angleP)))
(JR/signature 'GDObject :jm_Angle_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_Angle_1)

    
(defn jm_Angle_0 [this]
  (let []
        (JR/fget this :angleP)))

    
(defn jm_Variable_1_oI [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDObject :jm_Variable_1 "I" 'jm_Variable_1_oI)

(declare jm_Variable_1_oI jm_Variable_1_oF)
(defn jm_Variable_1 [& jargs]
  (JR/overload "jm_Variable_1" [["I" jm_Variable_1_oI]["F" jm_Variable_1_oF]] (rest jargs) jargs))

    
(defn jm_Variable_1_oF [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDObject :jm_Variable_1 "F" 'jm_Variable_1_oF)

    
(defn jm_VariableChildCount_1_oAI [this p_array]
  (let [ l_array p_array]
        (JR/alen l_array)))
(JR/signature 'GDObject :jm_VariableChildCount_1 "[I" 'jm_VariableChildCount_1_oAI)

(declare jm_VariableChildCount_1_oAI jm_VariableChildCount_1_oALjava_lang_String_)
(defn jm_VariableChildCount_1 [& jargs]
  (JR/overload "jm_VariableChildCount_1" [["[I" jm_VariableChildCount_1_oAI]["[Ljava/lang/String;" jm_VariableChildCount_1_oALjava_lang_String_]] (rest jargs) jargs))

    
(defn jm_VariableChildCount_1_oALjava_lang_String_ [this p_array]
  (let [ l_array p_array]
        (JR/alen l_array)))
(JR/signature 'GDObject :jm_VariableChildCount_1 "[Ljava/lang/String;" 'jm_VariableChildCount_1_oALjava_lang_String_)

    
(defn jm_ObjectName_0 [this]
  (let []
        (JR/fget this :name)))

    
(defn jm_reset_0 [this]
  (let []
        nil))

    
(defn jm_getBehavior_1 [this p_index]
  (let [ l_index p_index]
        (JR/aget* (JR/fget this :behaviorArray) l_index)))
(JR/signature 'GDObject :jm_getBehavior_1 "I" 'jm_getBehavior_1)

    
(defn jm_toShortString_0 [this]
  (let [ l_commonSeps (volatile! nil) l_gdObjectStrings (volatile! nil) l_positionStrings (volatile! nil) l_commonLabels (volatile! nil) l_stringBuilder (volatile! nil)]
        (vreset! l_commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
        (vreset! l_gdObjectStrings (JR/scall 'GDObjectStrings :jm_getInstance_0))
        (vreset! l_positionStrings (JR/scall 'PositionStrings :jm_getInstance_0))
        (vreset! l_commonLabels (JR/scall 'CommonLabels :jm_getInstance_0))
        (vreset! l_stringBuilder (StringMaker/jnew_0))
        (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget @l_gdObjectStrings :GDOBJECT)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :COLON)) :jm_append_1 (JR/fget this :name)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_positionStrings :X_LABEL)) :jm_appendint_1 (JR/fget this :xP)) :jm_append_1 (JR/fget @l_positionStrings :Y_LABEL)) :jm_appendint_1 (JR/fget this :yP)) :jm_append_1 (JR/fget @l_commonLabels :WIDTH_LABEL)) :jm_appendint_1 (JR/fget this :width)) :jm_append_1 (JR/fget @l_commonLabels :HEIGHT_LABEL)) :jm_appendint_1 (JR/fget this :height)))))

    
(defn jm_toString_0 [this]
  (let [ l_commonSeps (volatile! nil) l_graphicsStrings (volatile! nil) l_positionStrings (volatile! nil) l_commonLabels (volatile! nil) l_gdObjectStrings (volatile! nil) l_stringBuilder (volatile! nil)]
        (vreset! l_commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
        (vreset! l_graphicsStrings (JR/scall 'GraphicsStrings :jm_getInstance_0))
        (vreset! l_positionStrings (JR/scall 'PositionStrings :jm_getInstance_0))
        (vreset! l_commonLabels (JR/scall 'CommonLabels :jm_getInstance_0))
        (vreset! l_gdObjectStrings (JR/scall 'GDObjectStrings :jm_getInstance_0))
        (vreset! l_stringBuilder (StringMaker/jnew_0))
        (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget @l_gdObjectStrings :GDOBJECT)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :COLON)) :jm_append_1 (JR/fget this :name)) :jm_appendint_1 (JR/invoke this :jm_hashCode_0)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_positionStrings :X_LABEL)) :jm_appendint_1 (JR/fget this :xP)) :jm_append_1 (JR/fget @l_positionStrings :Y_LABEL)) :jm_appendint_1 (JR/fget this :yP)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_positionStrings :Z_LABEL)) :jm_appendint_1 (JR/fget this :zOrder)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_commonLabels :WIDTH_LABEL)) :jm_appendint_1 (JR/fget this :width)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_commonLabels :HEIGHT_LABEL)) :jm_appendint_1 (JR/fget this :height)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_commonLabels :WIDTH_LABEL)) :jm_appendint_1 (JR/fget this :halfWidth)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_commonLabels :HEIGHT_LABEL)) :jm_appendint_1 (JR/fget this :halfHeight)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_graphicsStrings :ANIMATION)) :jm_appendint_1 (JR/fget this :animation)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_graphicsStrings :ANGLE)) :jm_append_1 (JR/fget @l_commonSeps :COLON)) :jm_appendint_1 (JR/fget this :angleP)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_graphicsStrings :MOVEMENT_ANGLE)) :jm_append_1 (JR/fget @l_commonSeps :COLON)) :jm_appendint_1 (JR/fget this :movement_angle)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_graphicsStrings :ROTATION)) :jm_append_1 (JR/fget @l_commonSeps :COLON)) :jm_appendfloat_1 (JR/fget this :rotationP)) :jm_append_1 (JR/fget @l_commonSeps :SPACE)) :jm_append_1 (JR/fget @l_graphicsStrings :OPACITY)) :jm_append_1 (JR/fget @l_commonSeps :COLON)) :jm_appendfloat_1 (JR/fget this :opacity)))))



