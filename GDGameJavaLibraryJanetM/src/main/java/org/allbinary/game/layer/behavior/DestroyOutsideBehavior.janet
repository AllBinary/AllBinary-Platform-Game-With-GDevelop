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
(defn- GameTickDisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(import ./GDBehavior :as GDBehavior)

# Java class DestroyOutsideBehavior
(var jproto nil)
(var jnew_0 nil)
(var jm_process nil)
(var jm_SceneWindowWidth nil)
(var jm_SceneWindowHeight nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DestroyOutsideBehavior" :jname "org.allbinary.game.layer.behavior.DestroyOutsideBehavior" :f_gameTickDisplayInfoSingleton nil} jproto))
    (JR/initReceiver this GDBehavior/jproto GDBehavior/jnew_0)
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    this))

    
(set jm_process (fn jm_process [this _gameLayerList _index _graphics]
        (var _gameLayer (JR/invoke _gameLayerList :jm_get _index))
        (var _gdObject (_gameLayer :f_gdObject))
        (if (nil? _gdObject)
            (do
            (break false)))
        (if (> (_gdObject :f_xP) (JR/add (JR/invoke this :jm_SceneWindowWidth) (JR/invoke _gdObject :jm_Width _graphics) true))
            (do
            (break true)))
        (if (> (_gdObject :f_yP) (JR/add (JR/invoke this :jm_SceneWindowHeight) (JR/invoke _gdObject :jm_Width _graphics) true))
            (do
            (break true)))
        (if (< (_gdObject :f_yP) (JR/i32 (- (JR/invoke _gdObject :jm_Width _graphics))))
            (do
            (break true)))
        (if (< (_gdObject :f_xP) (JR/i32 (- (JR/invoke _gdObject :jm_Height _graphics))))
            (do
            (break true)))
        (break false)))
    
(set jm_SceneWindowWidth (fn jm_SceneWindowWidth [this]
        (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_getLastWidth)))
    
(set jm_SceneWindowHeight (fn jm_SceneWindowHeight [this]
        (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_getLastHeight)))

(set jproto (table/setproto @{:java-type "DestroyOutsideBehavior" :java-interfaces [] :jm_process jm_process :types_jm_process_3 ["Any" "BasicArrayList" "INT" "Graphics" ]  :jm_process_3 jm_process :jm_SceneWindowWidth jm_SceneWindowWidth :jm_SceneWindowWidth_0 jm_SceneWindowWidth :jm_SceneWindowHeight jm_SceneWindowHeight :jm_SceneWindowHeight_0 jm_SceneWindowHeight} GDBehavior/jproto))


