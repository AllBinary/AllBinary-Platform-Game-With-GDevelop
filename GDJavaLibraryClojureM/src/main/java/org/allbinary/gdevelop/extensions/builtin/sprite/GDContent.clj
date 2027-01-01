;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.sprite

(ns GDContent)

(JR/register 'GDContent nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :tilemapJsonFile nil)
  (JR/fdefault this :tilesetJsonFile nil)
  (JR/fdefault this :tilemapAtlasImage nil)
  (JR/fdefault this :displayMode nil)
  (JR/fdefault this :layerIndex 0)
  (JR/fdefault this :levelIndex 0)
  (JR/fdefault this :animationSpeedScale nil)
  (JR/fdefault this :animationFps nil)
  (JR/fdefault this :directionList nil)
    (JR/fset this :directionList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_1 [this p_jsonObject]
  (let [ l_jsonObject p_jsonObject l_projectStrings (volatile! nil) l_levelIndex (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_projectStrings (JR/scall 'GDProjectStrings :jm_getInstance_0))
        (JR/fset this :tilemapJsonFile (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_projectStrings :TILEMAP_JSON_FILE)))
        (JR/fset this :tilesetJsonFile (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_projectStrings :TILESET_JSON_FILE)))
        (JR/fset this :tilemapAtlasImage (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_projectStrings :TILEMAP_ATLAS_IMAGE)))
        (JR/fset this :displayMode (JR/invoke l_jsonObject :jm_getString_1 (JR/fget @l_projectStrings :DISPLAY_MODE)))
        (JR/fset this :layerIndex (JR/invoke l_jsonObject :jm_getInt_1 (JR/fget @l_projectStrings :LAYER_INDEX)))
        (vreset! l_levelIndex 0)
        (if (JR/invoke l_jsonObject :jm_has_1 (JR/fget @l_projectStrings :LEVEL_INDEX))
            (do
            (vreset! l_levelIndex (JR/invoke l_jsonObject :jm_getInt_1 (JR/fget @l_projectStrings :LEVEL_INDEX)))))
        (JR/fset this :levelIndex @l_levelIndex)
        (JR/fset this :animationSpeedScale (JR/s (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_projectStrings :ANIMATION_SPEED_SCALE))))
        (JR/fset this :animationFps (JR/s (JR/invoke l_jsonObject :jm_getDouble_1 (JR/fget @l_projectStrings :ANIMATION_FPS)))))
  this)

(defn jnew_1 [p_jsonObject ]
  (let [o (JR/alloc 'GDContent)] (jinit_1 o p_jsonObject) o))



