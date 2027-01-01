#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.layer.behavior

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(import ./GDBehavior :as GDBehavior)

# Java class DestroyOutsideBehavior
(var jproto nil)
(var jnew_0 nil)
(var jm_process_3 nil)
(var jm_process_4 nil)
(var jm_process_6 nil)
(var jm_SceneWindowWidth nil)
(var jm_SceneWindowHeight nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DestroyOutsideBehavior" :jname "org.allbinary.game.layer.behavior.DestroyOutsideBehavior" :f_gdUtil nil} jproto))
    (JR/initReceiver this GDBehavior/jproto GDBehavior/jnew_0)
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    this))

    
(set jm_process_3 (fn jm_process_3 [this _gameLayerList _index _graphics]
        (JR/invoke this :jm_process _gameLayerList _index _graphics 0)))
    
(set jm_process_4 (fn jm_process_4 [this _gameLayerList _index _graphics _border]
        (JR/invoke this :jm_process _gameLayerList _index _graphics _border (JR/invoke this :jm_SceneWindowWidth) (JR/invoke this :jm_SceneWindowHeight))))
    
(set jm_process_6 (fn jm_process_6 [this _gameLayerList _index _graphics _border _sceneWidth _sceneHeight]
        (var _gameLayer (JR/invoke _gameLayerList :jm_get _index))
        (var _gdObject (_gameLayer :f_gdObject))
        (if (nil? _gdObject)
            (do
            (break false)))
        (if (> (_gdObject :f_xP) (+ (JR/i32 (+ _sceneWidth (JR/invoke _gdObject :jm_Width _graphics))) _border))
            (do
            (break true)))
        (if (> (_gdObject :f_yP) (+ (JR/i32 (+ _sceneHeight (JR/invoke _gdObject :jm_Height _graphics))) _border))
            (do
            (break true)))
        (if (< (JR/i32 (+ (_gdObject :f_yP) (JR/invoke _gdObject :jm_Height _graphics))) (- _border))
            (do
            (break true)))
        (if (< (JR/i32 (+ (_gdObject :f_xP) (JR/invoke _gdObject :jm_Width _graphics))) (- _border))
            (do
            (break true)))
        (break false)))
    
(set jm_SceneWindowWidth (fn jm_SceneWindowWidth [this]
        (JR/invoke (this :f_gdUtil) :jm_SceneWindowWidth)))
    
(set jm_SceneWindowHeight (fn jm_SceneWindowHeight [this]
        (JR/invoke (this :f_gdUtil) :jm_SceneWindowHeight)))

(set jproto (table/setproto @{:java-type "DestroyOutsideBehavior" :java-interfaces [] :jm_process_3 jm_process_3 :types_jm_process_3 ["Any" "BasicArrayList" "INT" "Graphics" ]  :jm_process_4 jm_process_4 :types_jm_process_4 ["Any" "BasicArrayList" "INT" "Graphics" "DOUBLE" ]  :jm_process_6 jm_process_6 :types_jm_process_6 ["Any" "BasicArrayList" "INT" "Graphics" "DOUBLE" "INT" "INT" ]  :jm_SceneWindowWidth jm_SceneWindowWidth :jm_SceneWindowWidth_0 jm_SceneWindowWidth :jm_SceneWindowHeight jm_SceneWindowHeight :jm_SceneWindowHeight_0 jm_SceneWindowHeight} GDBehavior/jproto))


