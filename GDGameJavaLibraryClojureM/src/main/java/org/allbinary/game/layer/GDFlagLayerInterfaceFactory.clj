;; 
;; To change this template, choose Tools | Templates 
;; and open the template in the editor.  
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(ns GDFlagLayerInterfaceFactory)

(JR/register 'GDFlagLayerInterfaceFactory nil '[LayerInterfaceFactoryInterface])

(def jsv_instance (atom nil))
(def jsv_NAME (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))
(defn jstatic_NAME [] (JR/ensure-init jclinit-state jclinit) @jsv_NAME)
(defn jstatic_set_NAME [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NAME v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDFlagLayerInterfaceFactory/jnew_0))
    (reset! jsv_NAME "GDFlagLayerInterfaceFactory")
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :index 0)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :index 0)
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDFlagLayerInterfaceFactory/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDFlagLayerInterfaceFactory)] (jinit_0 o) o))

    
(defn jm_getNextInstance_4 [this p_hashtable p_x p_y p_z]
  (let [ l_hashtable p_hashtable l_x p_x l_y p_y l_z p_z l_gameLayerList (volatile! nil) l_gameLayerDestroyedList (volatile! nil) l_behaviorList (volatile! nil) l_groupInterface (volatile! nil) l_animationInterfaceFactoryInterfaceArray (volatile! nil) l_proceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_layerInfo (volatile! nil) l_rectangleArrayOfArrays (volatile! nil) l_gameLayerFactory (volatile! nil) l_gdObject (volatile! nil) l_layer (volatile! nil)]
        (vreset! l_gameLayerList (BasicArrayListD/jnew_0))
        (vreset! l_gameLayerDestroyedList (BasicArrayListD/jnew_0))
        (vreset! l_behaviorList (BasicArrayListD/jnew_0))
        (vreset! l_groupInterface (JR/afrom "Object" 1 []))
        (vreset! l_animationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(JR/scall 'NullRotationAnimationFactory :jm_getFactoryInstance_0)]))
        (vreset! l_proceduralAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(JR/scall 'NullRotationAnimationFactory :jm_getFactoryInstance_0)]))
        (vreset! l_layerInfo (JR/sget 'RectangleFactory "SINGLETON"))
        (vreset! l_rectangleArrayOfArrays (JR/sget 'RectangleFactory "ARRAY_OF_ARRAYS"))
        (vreset! l_gameLayerFactory (GDGameLayerFactory/jnew_10 @l_gameLayerList @l_gameLayerDestroyedList @l_groupInterface @l_behaviorList @l_animationInterfaceFactoryInterfaceArray @l_proceduralAnimationInterfaceFactoryInterfaceArray @l_layerInfo @l_rectangleArrayOfArrays (JR/scall 'GDRotationBehaviorFactory :jm_getInstance_0) false))
        (vreset! l_gdObject (GDObject/jnew_4 0 0 (GDFlagLayerInterfaceFactory/jstatic_NAME) (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)))
        (JR/invoke @l_gdObject :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) l_x l_y l_z)
        (vreset! l_layer (JR/invoke @l_gameLayerFactory :jm_create_6 (unchecked-int (unchecked-negate (JR/c2i 1))) (GDFlagLayerInterfaceFactory/jstatic_NAME) @l_gdObject 0.0 0.0 (GDConditionWithGroupActions/jnew_0)))
        (JR/invoke @l_layer :jm_setAllBinaryGameLayerManager_1 (JR/invoke l_hashtable :jm_get_1 (JR/sget 'AllBinaryGameLayerManager "ID")))
        @l_layer))
(JR/signature 'GDFlagLayerInterfaceFactory :jm_getNextInstance_4 "Lorg/allbinary/util/ABHashtable;III" 'jm_getNextInstance_4)



