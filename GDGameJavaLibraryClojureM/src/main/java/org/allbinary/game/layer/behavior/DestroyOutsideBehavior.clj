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
;; package org.allbinary.game.layer.behavior

(ns DestroyOutsideBehavior)

(JR/register 'DestroyOutsideBehavior 'GDBehavior '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
  this)

(defn jinit_0 [this]
  (GDBehavior/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'DestroyOutsideBehavior)] (jinit_0 o) o))

    
(defn jm_process_3 [this p_gameLayerList p_index p_graphics]
  (let [ l_gameLayerList p_gameLayerList l_index p_index l_graphics p_graphics l_gameLayer (volatile! nil) l_gdObject (volatile! nil)](JR/method
        (vreset! l_gameLayer (JR/invoke l_gameLayerList :jm_get_1 l_index))
        (vreset! l_gdObject (JR/fget @l_gameLayer :gdObject))
        (if (nil? @l_gdObject)
            (do
            (JR/jreturn false)))
        (if (> (JR/fget @l_gdObject :xP) (unchecked-int (unchecked-add (JR/invoke this :jm_SceneWindowWidth_0) (JR/invoke @l_gdObject :jm_Width_1 l_graphics))))
            (do
            (JR/jreturn true)))
        (if (> (JR/fget @l_gdObject :yP) (unchecked-int (unchecked-add (JR/invoke this :jm_SceneWindowHeight_0) (JR/invoke @l_gdObject :jm_Width_1 l_graphics))))
            (do
            (JR/jreturn true)))
        (if (< (JR/fget @l_gdObject :yP) (unchecked-int (unchecked-negate (JR/c2i (JR/invoke @l_gdObject :jm_Width_1 l_graphics)))))
            (do
            (JR/jreturn true)))
        (if (< (JR/fget @l_gdObject :xP) (unchecked-int (unchecked-negate (JR/c2i (JR/invoke @l_gdObject :jm_Height_1 l_graphics)))))
            (do
            (JR/jreturn true)))
        false)))
(JR/signature 'DestroyOutsideBehavior :jm_process_3 "Lorg/allbinary/util/BasicArrayList;ILjavax/microedition/lcdui/Graphics;" 'jm_process_3)

    
(defn jm_SceneWindowWidth_0 [this]
  (let []
        (JR/invoke (JR/fget this :gameTickDisplayInfoSingleton) :jm_getLastWidth_0)))

    
(defn jm_SceneWindowHeight_0 [this]
  (let []
        (JR/invoke (JR/fget this :gameTickDisplayInfoSingleton) :jm_getLastHeight_0)))



