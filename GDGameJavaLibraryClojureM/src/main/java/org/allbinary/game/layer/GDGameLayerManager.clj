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

(ns GDGameLayerManager)

(JR/register 'GDGameLayerManager 'AllBinaryGameLayerManager '[GeographicMapCompositeInterface])

(def jsv_MAX_LEVEL (atom 0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_MAX_LEVEL [] (JR/ensure-init jclinit-state jclinit) @jsv_MAX_LEVEL)
(defn jstatic_set_MAX_LEVEL [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_MAX_LEVEL v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_MAX_LEVEL 7)
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :geographicMapInterfaceArray nil)
  (JR/fdefault this :geographicMapCellTypeArray nil)
  (JR/fdefault this :layout 0)
    (JR/fset this :geographicMapInterfaceArray (JR/sget 'BasicGeographicMap "NULL_BASIC_GEOGRAPHIC_MAP_ARRAY"))
    (JR/fset this :geographicMapCellTypeArray (JR/sget 'GeographicMapCellType "NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY"))
    (JR/fset this :layout 0)
  this)

    
(defn jinit_3 [this p_backgroundBasicColor p_foregroundBasicColor p_gameInfo]
  (let [ l_backgroundBasicColor p_backgroundBasicColor l_foregroundBasicColor p_foregroundBasicColor l_gameInfo p_gameInfo]
        (AllBinaryGameLayerManager/jinit_3 this l_backgroundBasicColor l_foregroundBasicColor l_gameInfo) (jinitfields this))
  this)

(defn jnew_3 [p_backgroundBasicColor p_foregroundBasicColor p_gameInfo ]
  (let [o (JR/alloc 'GDGameLayerManager)] (jinit_3 o p_backgroundBasicColor p_foregroundBasicColor p_gameInfo) o))

    
(defn jm_remove_1 [this p_layerInterface]
  (let [ l_layerInterface p_layerInterface](JR/method
        (if (nil? l_layerInterface)
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "Remove: null" this "remove")
            (JR/jreturn)))
        (JR/invoke-super 'AllBinaryGameLayerManager this :jm_remove_1 l_layerInterface))))
(JR/signature 'GDGameLayerManager :jm_remove_1 "Lorg/allbinary/layer/AllBinaryLayer;" 'jm_remove_1)

    
(defn jm_getGeographicMapInterface_0 [this]
  (let []
        (JR/fget this :geographicMapInterfaceArray)))

    
(defn jm_setGeographicMapInterface_1 [this p_geographicMapInterfaceArray]
  (let [ l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_commonStrings (volatile! nil) l_geographicMapEventHandler (volatile! nil)]
        (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/add (JR/fget @l_commonStrings :START) this) this (JR/fget @l_commonStrings :PROCESS))
        (JR/fset this :geographicMapInterfaceArray l_geographicMapInterfaceArray)
        (JR/fset this :geographicMapCellTypeArray (JR/anew "Object" 1 (JR/alen (JR/fget this :geographicMapInterfaceArray))))
        (vreset! l_geographicMapEventHandler (JR/scall 'GeographicMapEventHandler :jm_getInstance_0))
        (JR/invoke @l_geographicMapEventHandler :jm_fireEvent_0)
        (JR/invoke @l_geographicMapEventHandler :jm_removeAllListeners_0)))
(JR/signature 'GDGameLayerManager :jm_setGeographicMapInterface_1 "[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;" 'jm_setGeographicMapInterface_1)

    
(defn jm_geographicMapCellTypeArray_0 [this]
  (let []
        (JR/fget this :geographicMapCellTypeArray)))



