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
  (JR/fdefault this :gdUtil nil)
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
  this)

(defn jinit_0 [this]
  (GDBehavior/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'DestroyOutsideBehavior)] (jinit_0 o) o))

    
(defn jm_process_3 [this p_gameLayerList p_index p_graphics]
  (let [ l_gameLayerList p_gameLayerList l_index p_index l_graphics p_graphics]
        (JR/invoke this :jm_process_4 l_gameLayerList l_index l_graphics 0)))
(JR/signature 'DestroyOutsideBehavior :jm_process_3 "Lorg/allbinary/util/BasicArrayList;ILjavax/microedition/lcdui/Graphics;" 'jm_process_3)

    
(defn jm_process_4 [this p_gameLayerList p_index p_graphics p_border]
  (let [ l_gameLayerList p_gameLayerList l_index p_index l_graphics p_graphics l_border p_border]
        (JR/invoke this :jm_process_6 l_gameLayerList l_index l_graphics l_border (JR/invoke this :jm_SceneWindowWidth_0) (JR/invoke this :jm_SceneWindowHeight_0))))
(JR/signature 'DestroyOutsideBehavior :jm_process_4 "Lorg/allbinary/util/BasicArrayList;ILjavax/microedition/lcdui/Graphics;D" 'jm_process_4)

    
(defn jm_process_6 [this p_gameLayerList p_index p_graphics p_border p_sceneWidth p_sceneHeight]
  (let [ l_gameLayerList p_gameLayerList l_index p_index l_graphics p_graphics l_border p_border l_sceneWidth p_sceneWidth l_sceneHeight p_sceneHeight l_gameLayer (volatile! nil) l_gdObject (volatile! nil)](JR/method
        (vreset! l_gameLayer (JR/invoke l_gameLayerList :jm_get_1 l_index))
        (vreset! l_gdObject (JR/fget @l_gameLayer :gdObject))
        (if (nil? @l_gdObject)
            (do
            (JR/jreturn false)))
        (if (> (double (JR/c2i (JR/fget @l_gdObject :xP))) (JR/add (double (JR/c2i (unchecked-int (unchecked-add l_sceneWidth (JR/invoke @l_gdObject :jm_Width_1 l_graphics))))) l_border))
            (do
            (JR/jreturn true)))
        (if (> (double (JR/c2i (JR/fget @l_gdObject :yP))) (JR/add (double (JR/c2i (unchecked-int (unchecked-add l_sceneHeight (JR/invoke @l_gdObject :jm_Height_1 l_graphics))))) l_border))
            (do
            (JR/jreturn true)))
        (if (< (double (JR/c2i (unchecked-int (unchecked-add (JR/fget @l_gdObject :yP) (JR/invoke @l_gdObject :jm_Height_1 l_graphics))))) (- l_border))
            (do
            (JR/jreturn true)))
        (if (< (double (JR/c2i (unchecked-int (unchecked-add (JR/fget @l_gdObject :xP) (JR/invoke @l_gdObject :jm_Width_1 l_graphics))))) (- l_border))
            (do
            (JR/jreturn true)))
        false)))
(JR/signature 'DestroyOutsideBehavior :jm_process_6 "Lorg/allbinary/util/BasicArrayList;ILjavax/microedition/lcdui/Graphics;DII" 'jm_process_6)

    
(defn jm_SceneWindowWidth_0 [this]
  (let []
        (JR/invoke (JR/fget this :gdUtil) :jm_SceneWindowWidth_0)))

    
(defn jm_SceneWindowHeight_0 [this]
  (let []
        (JR/invoke (JR/fget this :gdUtil) :jm_SceneWindowHeight_0)))



