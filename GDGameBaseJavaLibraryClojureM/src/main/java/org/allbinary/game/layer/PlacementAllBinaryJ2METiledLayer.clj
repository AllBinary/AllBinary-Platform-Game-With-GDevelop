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

(ns PlacementAllBinaryJ2METiledLayer)

(JR/register 'PlacementAllBinaryJ2METiledLayer 'AllBinaryJ2METiledLayer '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :colorArray nil)
    (JR/fset this :colorArray (JR/afrom "INT" 1 [(JR/invoke (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :RED) :jm_intValue_0) (JR/invoke (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :GREEN) :jm_intValue_0) (JR/invoke (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :YELLOW) :jm_intValue_0) (JR/invoke (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :BLUE) :jm_intValue_0)]))
  this)

    
(defn jinit_4 [this p_dataId p_tiledLayer p_i_Map2DArray p_debugColor]
  (let [ l_dataId p_dataId l_tiledLayer p_tiledLayer l_i_Map2DArray p_i_Map2DArray l_debugColor p_debugColor]
        (AllBinaryJ2METiledLayer/jinit_4 this l_dataId l_tiledLayer l_i_Map2DArray l_debugColor) (jinitfields this))
  this)

(defn jnew_4 [p_dataId p_tiledLayer p_i_Map2DArray p_debugColor ]
  (let [o (JR/alloc 'PlacementAllBinaryJ2METiledLayer)] (jinit_4 o p_dataId p_tiledLayer p_i_Map2DArray p_debugColor) o))

    
(defn jm_setPosition_3 [this p_x p_y p_z]
  (let [ l_x p_x l_y p_y l_z p_z]
        (JR/invoke-super 'AllBinaryJ2METiledLayer this :jm_setPosition_3 l_x l_y l_z)))
(JR/signature 'PlacementAllBinaryJ2METiledLayer :jm_setPosition_3 "III" 'jm_setPosition_3)

    
(defn jm_paint_1 [this p_graphics]
  (let [ l_graphics p_graphics]
        (JR/invoke-super 'AllBinaryJ2METiledLayer this :jm_paint_1 l_graphics)))
(JR/signature 'PlacementAllBinaryJ2METiledLayer :jm_paint_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_paint_1)

    
(defn jm_paintPlacementDebug_1 [this p_graphics]
  (let [ l_graphics p_graphics]
        nil))
(JR/signature 'PlacementAllBinaryJ2METiledLayer :jm_paintPlacementDebug_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_paintPlacementDebug_1)



