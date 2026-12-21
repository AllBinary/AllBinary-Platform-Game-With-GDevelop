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
;; package org.allbinary.game.layer

(ns GDGameLayerFactory)

(JR/register 'GDGameLayerFactory nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :behaviorList nil)
  (JR/fdefault this :groupInterface nil)
  (JR/fdefault this :animationInterfaceFactoryInterfaceArray nil)
  (JR/fdefault this :proceduralAnimationInterfaceFactoryInterfaceArray nil)
  (JR/fdefault this :layerInfo nil)
  (JR/fdefault this :rectangleArrayOfArrays nil)
  (JR/fdefault this :animationBehaviorFactory nil)
  (JR/fdefault this :gameLayerList nil)
  (JR/fdefault this :gameLayerDestroyedList nil)
  (JR/fdefault this :resetAnimationBehavior false)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
  this)

    
(defn jinit_10 [this p_gameLayerList p_gameLayerDestroyedList p_groupInterface p_behaviorList p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_animationBehaviorFactory p_resetAnimationBehavior]
  (let [ l_gameLayerList p_gameLayerList l_gameLayerDestroyedList p_gameLayerDestroyedList l_groupInterface p_groupInterface l_behaviorList p_behaviorList l_animationInterfaceFactoryInterfaceArray p_animationInterfaceFactoryInterfaceArray l_proceduralAnimationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray l_layerInfo p_layerInfo l_rectangleArrayOfArrays p_rectangleArrayOfArrays l_animationBehaviorFactory p_animationBehaviorFactory l_resetAnimationBehavior p_resetAnimationBehavior]
    nil (jinitfields this)
        (JR/fset this :groupInterface l_groupInterface)
        (JR/fset this :behaviorList l_behaviorList)
        (JR/fset this :animationInterfaceFactoryInterfaceArray l_animationInterfaceFactoryInterfaceArray)
        (JR/fset this :proceduralAnimationInterfaceFactoryInterfaceArray l_proceduralAnimationInterfaceFactoryInterfaceArray)
        (JR/fset this :layerInfo l_layerInfo)
        (JR/fset this :rectangleArrayOfArrays l_rectangleArrayOfArrays)
        (JR/fset this :animationBehaviorFactory l_animationBehaviorFactory)
        (JR/fset this :gameLayerList l_gameLayerList)
        (JR/fset this :gameLayerDestroyedList l_gameLayerDestroyedList)
        (JR/fset this :resetAnimationBehavior l_resetAnimationBehavior))
  this)

(defn jnew_10 [p_gameLayerList p_gameLayerDestroyedList p_groupInterface p_behaviorList p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_animationBehaviorFactory p_resetAnimationBehavior ]
  (let [o (JR/alloc 'GDGameLayerFactory)] (jinit_10 o p_gameLayerList p_gameLayerDestroyedList p_groupInterface p_behaviorList p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_animationBehaviorFactory p_resetAnimationBehavior) o))

    
(defn jm_create_6 [this p_layoutIndex p_name p_gdObject p_scaleX p_scaleY p_collidableBehavior]
  (let [ l_layoutIndex p_layoutIndex l_name p_name l_gdObject p_gdObject l_scaleX p_scaleX l_scaleY p_scaleY l_collidableBehavior p_collidableBehavior l_animationName (volatile! nil) l_rectangle (volatile! nil) l_gameLayer (volatile! nil)]
        (if (not (JR/invoke l_name :jm_startsWith_1 (JR/fget l_gdObject :name)))
            (do
            (vreset! l_animationName (if (> (JR/alen (JR/fget this :animationInterfaceFactoryInterfaceArray)) 0) (JR/to-string-of (JR/aget* (JR/fget this :animationInterfaceFactoryInterfaceArray) 0)) "empty"))
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append_1 l_name) :jm_append_1 " GDObject name: ") :jm_append_1 (JR/fget l_gdObject :name)) :jm_append_1 " animationInterfaceFactoryInterfaceArray size: ") :jm_appendint_1 (JR/alen (JR/fget this :animationInterfaceFactoryInterfaceArray))) :jm_append_1 " animationInterfaceFactoryInterfaceArray[0]: ") :jm_append_1 @l_animationName)) this "create" (JR/jvm-new java.lang.Exception))))
        (vreset! l_rectangle (Rectangle/jnew_3 (JR/fget (JR/scall 'PointFactory :jm_getInstance_0) :ZERO_ZERO) (JR/i32 (* (JR/invoke (JR/fget this :layerInfo) :jm_getWidth_0) l_scaleX)) (JR/i32 (* (JR/invoke (JR/fget this :layerInfo) :jm_getHeight_0) l_scaleY))))
        (JR/invoke l_gdObject :jm_updateScale_2 l_scaleX l_scaleY)
        (vreset! l_gameLayer (GDGameLayer/jnew_16 (JR/invoke (JR/scall 'NullAnimationFactory :jm_getFactoryInstance_0) :jm_getInstance_1 0) (JR/fget this :gameLayerList) (JR/fget this :gameLayerDestroyedList) (JR/fget this :behaviorList) (VelocityProperties/jnew_2 9600 9600) (JR/sget 'RemoteInfo "REMOTE_INFO") (JR/fget this :groupInterface) l_name (JR/fget this :animationInterfaceFactoryInterfaceArray) (JR/fget this :proceduralAnimationInterfaceFactoryInterfaceArray) @l_rectangle (JR/fget this :rectangleArrayOfArrays) (JR/scall 'ViewPosition :jm_getInstanceD_0) l_gdObject (JR/invoke (JR/fget this :animationBehaviorFactory) :jm_create_0) (JR/fget this :resetAnimationBehavior)))
        @l_gameLayer))
(JR/signature 'GDGameLayerFactory :jm_create_6 "ILjava/lang/String;Lorg/allbinary/game/layout/GDObject;FFLorg/allbinary/game/layer/special/GDConditionWithGroupActions;" 'jm_create_6)



