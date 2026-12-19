<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>#game
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Graphics/jnew_0 [&amp; args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jnew_0" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GroupFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/identification/GroupFactory" "jm_getInstance" args))
(defn- DestroyOutsideBehavior/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/behavior/DestroyOutsideBehavior" "jnew_0" args))
(defn- GDNodeUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeUtil" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- GDMotionGestureEventListener/jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener" "jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER" args))
(defn- LayerManagerEventHandler/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/layer/event/LayerManagerEventHandler" "jm_getInstance" args))
(import ../../../../org/allbinary/layer/event/LayerManagerEventListener :as LayerManagerEventListener)
(defn- TouchMotionGestureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- BasicArrayList/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayList" "jnew_1" args))
(defn- BasicArrayListD/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(import ./GDSceneGlobals :as GDSceneGlobals)
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance" args))

#LayoutGlobals name=Phase1
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstanceOrCreate nil)
(var jm_getInstance nil)
(var jm_reset nil)
(var jm_layerManagerEventListenerRemove nil)
(JR/aliasClass (curenv) "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/")
(var LayoutSceneLayerManagerEventListener/jproto nil)
(var LayoutSceneLayerManagerEventListener/jnew_1 nil)
(var LayoutSceneLayerManagerEventListener/jm_onDeleteLayerManagerEvent nil)

# Java member class LayoutSceneLayerManagerEventListener
(def- jenv_LayoutSceneLayerManagerEventListener (make-env (curenv)))
(each jform '[
# Java class LayoutSceneLayerManagerEventListener
(var jproto nil)
(var jnew_1 nil)
(var jm_onDeleteLayerManagerEvent nil)

            
(set jnew_1 (fn jnew_1 [_gdGameGlobals]
    (var this (JR/constructorTable @{:jclass "LayoutSceneLayerManagerEventListener" :jname "org.allbinary.game.canvas.LayoutSceneLayerManagerEventListener" :f_gdGameGlobals nil} jproto))
    (JR/initReceiver this LayerManagerEventListener/jproto LayerManagerEventListener/jnew_0)
            
                (set (this :f_gdGameGlobals) _gdGameGlobals)
    this))
            
(set jm_onDeleteLayerManagerEvent (fn jm_onDeleteLayerManagerEvent [this _layerManagerEvent]
                (var _layerInterface (JR/invoke _layerManagerEvent :jm_getLayerInterface))
                (JR/invoke (this :f_gdGameGlobals) :jm_layerManagerEventListenerRemove _layerInterface)))

(set jproto (table/setproto @{:java-type "LayoutSceneLayerManagerEventListener" :java-interfaces [] :jm_onDeleteLayerManagerEvent jm_onDeleteLayerManagerEvent :types_jm_onDeleteLayerManagerEvent_1 ["Any" "LayerManagerEvent" ]  :jm_onDeleteLayerManagerEvent_1 jm_onDeleteLayerManagerEvent} LayerManagerEventListener/jproto))

] (eval jform jenv_LayoutSceneLayerManagerEventListener))
(JR/mergeClass (curenv) jenv_LayoutSceneLayerManagerEventListener "LayoutSceneLayerManagerEventListener/")

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstanceOrCreate (fn jm_getInstanceOrCreate []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_reset (fn jm_reset [this]
        (set (this :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>) </xsl:text><xsl:value-of select="$name1"/><xsl:text>)
        (set (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>) </xsl:text><xsl:value-of select="$name3"/><xsl:text>)
        (set (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>) </xsl:text><xsl:value-of select="$name5"/><xsl:text>)
        (set (this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>) </xsl:text><xsl:value-of select="$name7"/><xsl:text>)
        (set (this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>) </xsl:text><xsl:value-of select="$name9"/><xsl:text>)
        (set (this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>) </xsl:text><xsl:value-of select="$name11"/><xsl:text>)
        (set (this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>) </xsl:text><xsl:value-of select="$name13"/><xsl:text>)
        (set (this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>) </xsl:text><xsl:value-of select="$name15"/><xsl:text>)
        (set (this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>) </xsl:text><xsl:value-of select="$name17"/><xsl:text>)
        (set (this :f_</xsl:text><xsl:value-of select="$name18"/><xsl:text>) </xsl:text><xsl:value-of select="$name19"/><xsl:text>)
        (set (this :f_</xsl:text><xsl:value-of select="$name20"/><xsl:text>) </xsl:text><xsl:value-of select="$name21"/><xsl:text>)
        (set (this :f_</xsl:text><xsl:value-of select="$name22"/><xsl:text>) </xsl:text><xsl:value-of select="$name23"/><xsl:text>)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" :f_logUtil nil :f_commonStrings nil :f_stringUtil nil :f_EMPTY_STRING nil :f_nullUtil nil :f_arrayUtil nil :f_groupFactory nil :f_gameTickDisplayInfoSingleton nil :f_smallIntegerSingletonFactory nil :f_pointFactory nil :f_gdNodeUtil nil :f_touchMotionGestureFactory nil :f_PROCESS_RELEASE nil :f_highscoreSubmissionComplete false :f_LandscapeBasesGDNode nil :f_PortraitBasesGDNode nil :f_graphics nil :f_ENEMY_OBJECT_GROUPS_NAME nil :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDGameLayerListOfList nil :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDGameLayerRemoveListOfList nil :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>CacheGDGameLayerListOfList nil :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDConditionWithGroupActionsList nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>RectangleList nil :f_INVADER nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>RectangleList nil :f_SHIP nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>GDInstanceGDGameLayerList nil :f_destroyOutsideBehavior nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>CacheGDGameLayerList nil :f_INVADER1_OBJECT_NAME nil :f_INVADER2_OBJECT_NAME nil :f_INVADER3_OBJECT_NAME nil :f_SHIP_OBJECT_NAME nil :f_BACKGROUND_OBJECT_NAME nil :f_BULLET_OBJECT_NAME nil :f_LEFT_OBJECT_NAME nil :f_RIGHT_OBJECT_NAME nil :f_FIRE_OBJECT_NAME nil :f_SCORETEXT_OBJECT_NAME nil :f_SCORENUM_OBJECT_NAME nil :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>_OBJECT_NAME nil :f_BOMB_OBJECT_NAME nil :f_COUNT_OBJECT_NAME nil :f_BOMBTEXTNUM_OBJECT_NAME nil :f_BASE_OBJECT_NAME nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_SPRITE nil :f_TEXTOBJECT__TEXT nil :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text> 0 :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text> 0 :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text> 0 :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text> 0 :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text> 0 :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text> 0 :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text> 0 :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text> 0 :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text> 0 :f_</xsl:text><xsl:value-of select="$name18"/><xsl:text> 0 :f_</xsl:text><xsl:value-of select="$name20"/><xsl:text> 0 :f_</xsl:text><xsl:value-of select="$name22"/><xsl:text> 0 :f_InvaderTimerTimeDelayHelper nil :f_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> nil :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>TimerTimeDelayHelper nil :f_eventListenerInterfaceLastPoint nil :f_lastPointGDNode nil :f_inUseMotionEventListIndex 0 :f_processingMotionEventListIndex 0 :f_motionEventListOfList nil :f_inUseScrollingMotionEventListIndex 0 :f_processingScrollingMotionEventListIndex 0 :f_scrollingMotionEventListOfList nil :f_lastMotionGestureInput nil :f_lastScrollingMotionGestureInput nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>GDGameLayerDestroyedList nil :f_layerManagerEventListener nil} jproto))
    (JR/initReceiver this GDSceneGlobals/jproto GDSceneGlobals/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_EMPTY_STRING ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_groupFactory (GroupFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_gdNodeUtil (GDNodeUtil/jm_getInstance))
    (put this :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
    (put this :f_PROCESS_RELEASE "processReleased")
    (put this :f_highscoreSubmissionComplete false)
    (put this :f_LandscapeBasesGDNode ((this :f_gdNodeUtil) :f_NULL_GDNODE))
    (put this :f_PortraitBasesGDNode ((this :f_gdNodeUtil) :f_NULL_GDNODE))
    (put this :f_graphics (Graphics/jnew_0))
    (put this :f_ENEMY_OBJECT_GROUPS_NAME "</xsl:text><xsl:value-of select="$name24"/><xsl:text>")
    (put this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GroupInterface (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_ENEMY_OBJECT_GROUPS_NAME)))
    (put this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDGameLayerListOfList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDGameLayerRemoveListOfList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>CacheGDGameLayerListOfList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDConditionWithGroupActionsList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_INVADER "Invader")
    (put this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_SHIP "</xsl:text><xsl:value-of select="$name28"/><xsl:text>")
    (put this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_destroyOutsideBehavior (DestroyOutsideBehavior/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_INVADER1_OBJECT_NAME "</xsl:text><xsl:value-of select="$name25"/><xsl:text>")
    (put this :f_INVADER2_OBJECT_NAME "</xsl:text><xsl:value-of select="$name26"/><xsl:text>")
    (put this :f_INVADER3_OBJECT_NAME "</xsl:text><xsl:value-of select="$name27"/><xsl:text>")
    (put this :f_SHIP_OBJECT_NAME "</xsl:text><xsl:value-of select="$name28"/><xsl:text>")
    (put this :f_BACKGROUND_OBJECT_NAME "</xsl:text><xsl:value-of select="$name29"/><xsl:text>")
    (put this :f_BULLET_OBJECT_NAME "</xsl:text><xsl:value-of select="$name30"/><xsl:text>")
    (put this :f_LEFT_OBJECT_NAME "</xsl:text><xsl:value-of select="$name31"/><xsl:text>")
    (put this :f_RIGHT_OBJECT_NAME "</xsl:text><xsl:value-of select="$name32"/><xsl:text>")
    (put this :f_FIRE_OBJECT_NAME "</xsl:text><xsl:value-of select="$name33"/><xsl:text>")
    (put this :f_SCORETEXT_OBJECT_NAME "</xsl:text><xsl:value-of select="$name34"/><xsl:text>")
    (put this :f_SCORENUM_OBJECT_NAME "</xsl:text><xsl:value-of select="$name35"/><xsl:text>")
    (put this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>_OBJECT_NAME "</xsl:text><xsl:value-of select="$name36"/><xsl:text>")
    (put this :f_BOMB_OBJECT_NAME "</xsl:text><xsl:value-of select="$name37"/><xsl:text>")
    (put this :f_COUNT_OBJECT_NAME "</xsl:text><xsl:value-of select="$name38"/><xsl:text>")
    (put this :f_BOMBTEXTNUM_OBJECT_NAME "</xsl:text><xsl:value-of select="$name39"/><xsl:text>")
    (put this :f_BASE_OBJECT_NAME "</xsl:text><xsl:value-of select="$name40"/><xsl:text>")
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_SPRITE ((this :f_gameGlobals) :f_SPRITE))
    (put this :f_TEXTOBJECT__TEXT ((this :f_gameGlobals) :f_TEXTOBJECT__TEXT))
    (put this :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text> </xsl:text><xsl:value-of select="$name1"/><xsl:text>)
    (put this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text> </xsl:text><xsl:value-of select="$name3"/><xsl:text>)
    (put this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text> </xsl:text><xsl:value-of select="$name5"/><xsl:text>)
    (put this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text> </xsl:text><xsl:value-of select="$name7"/><xsl:text>)
    (put this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text> </xsl:text><xsl:value-of select="$name9"/><xsl:text>)
    (put this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text> </xsl:text><xsl:value-of select="$name11"/><xsl:text>)
    (put this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text> </xsl:text><xsl:value-of select="$name13"/><xsl:text>)
    (put this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text> </xsl:text><xsl:value-of select="$name15"/><xsl:text>)
    (put this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text> </xsl:text><xsl:value-of select="$name17"/><xsl:text>)
    (put this :f_</xsl:text><xsl:value-of select="$name18"/><xsl:text> </xsl:text><xsl:value-of select="$name19"/><xsl:text>)
    (put this :f_</xsl:text><xsl:value-of select="$name20"/><xsl:text> </xsl:text><xsl:value-of select="$name21"/><xsl:text>)
    (put this :f_</xsl:text><xsl:value-of select="$name22"/><xsl:text> </xsl:text><xsl:value-of select="$name23"/><xsl:text>)
    (put this :f_InvaderTimerTimeDelayHelper (TimeDelayHelper/jnew_1 (JR/idiv (JR/i32 (* 1000 (JR/invoke (this :f_gdUtil) :jm_Variable (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>)))) (JR/invoke (this :f_gdUtil) :jm_GlobalVariable ((this :f_gameGlobals) :f_defaultDenominator)))))
    (put this :f_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> ((this :f_gdNodeUtil) :f_NULL_GDNODE))
    (put this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>TimerTimeDelayHelper (TimeDelayHelper/jnew_1 (JR/i32 (* 1000 15))))
    (put this :f_eventListenerInterfaceLastPoint (GDMotionGestureEventListener/jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER))
    (put this :f_lastPointGDNode ((this :f_gdNodeUtil) :f_NULL_GDNODE))
    (put this :f_inUseMotionEventListIndex 0)
    (put this :f_processingMotionEventListIndex 0)
    (put this :f_motionEventListOfList @[(BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0)])
    (put this :f_inUseScrollingMotionEventListIndex 0)
    (put this :f_processingScrollingMotionEventListIndex 0)
    (put this :f_scrollingMotionEventListOfList @[(BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0)])
    (put this :f_lastMotionGestureInput ((this :f_touchMotionGestureFactory) :f_NO_MOTION))
    (put this :f_lastScrollingMotionGestureInput ((this :f_touchMotionGestureFactory) :f_NO_MOTION))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (put this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    
        (var _scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
        (var _scaleLayout 1)
        (var _scaleTouchButtons 1.0)
        (set (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_INVADER1_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_INVADER2_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_INVADER3_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_SHIP_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_BACKGROUND_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_BULLET_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_LEFT_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_RIGHT_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_FIRE_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name34"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_SCORETEXT_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name35"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_SCORENUM_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_BOMB_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name38"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_COUNT_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name39"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_BOMBTEXTNUM_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_BASE_OBJECT_NAME)))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDGameLayerListOfList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerList))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDGameLayerRemoveListOfList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>RemoveList))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>CacheGDGameLayerListOfList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>CacheGDGameLayerList))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDGameLayerListOfList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDGameLayerList))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDGameLayerRemoveListOfList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>RemoveList))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>CacheGDGameLayerListOfList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>CacheGDGameLayerList))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDGameLayerListOfList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDGameLayerList))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDGameLayerRemoveListOfList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>RemoveList))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name24"/><xsl:text>CacheGDGameLayerListOfList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>CacheGDGameLayerList))
        (var _layerManagerEventHandler (LayerManagerEventHandler/jm_getInstance))
        nil
        (set (this :f_layerManagerEventListener) (LayoutSceneLayerManagerEventListener/jnew_1 this))
        (JR/invoke _layerManagerEventHandler :jm_addListener (this :f_layerManagerEventListener))
    this))
    
(set jm_layerManagerEventListenerRemove (fn jm_layerManagerEventListenerRemove [this _layerInterface]
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name30"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name31"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name32"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name33"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name36"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name37"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name40"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_layerManagerEventListenerRemove jm_layerManagerEventListenerRemove :types_jm_layerManagerEventListenerRemove_1 ["Any" "AllBinaryLayer" ]  :jm_layerManagerEventListenerRemove_1 jm_layerManagerEventListenerRemove} GDSceneGlobals/jproto))


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>#game
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Graphics/jnew_0 [&amp; args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jnew_0" args))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GroupFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/identification/GroupFactory" "jm_getInstance" args))
(defn- GDNodeUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeUtil" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- GDMotionGestureEventListener/jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener" "jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER" args))
(defn- LayerManagerEventHandler/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/layer/event/LayerManagerEventHandler" "jm_getInstance" args))
(import ../../../../org/allbinary/layer/event/LayerManagerEventListener :as LayerManagerEventListener)
(defn- TouchMotionGestureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- BasicArrayList/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayList" "jnew_1" args))
(defn- BasicArrayListD/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(import ./GDSceneGlobals :as GDSceneGlobals)
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance" args))

#LayoutGlobals name=</xsl:text><xsl:value-of select="$name26"/><xsl:text>
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstanceOrCreate nil)
(var jm_getInstance nil)
(var jm_reset nil)
(var jm_layerManagerEventListenerRemove nil)
(JR/aliasClass (curenv) "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/")
(var LayoutSceneLayerManagerEventListener/jproto nil)
(var LayoutSceneLayerManagerEventListener/jnew_1 nil)
(var LayoutSceneLayerManagerEventListener/jm_onDeleteLayerManagerEvent nil)

# Java member class LayoutSceneLayerManagerEventListener
(def- jenv_LayoutSceneLayerManagerEventListener (make-env (curenv)))
(each jform '[
# Java class LayoutSceneLayerManagerEventListener
(var jproto nil)
(var jnew_1 nil)
(var jm_onDeleteLayerManagerEvent nil)

            
(set jnew_1 (fn jnew_1 [_gdGameGlobals]
    (var this (JR/constructorTable @{:jclass "LayoutSceneLayerManagerEventListener" :jname "org.allbinary.game.canvas.LayoutSceneLayerManagerEventListener" :f_gdGameGlobals nil} jproto))
    (JR/initReceiver this LayerManagerEventListener/jproto LayerManagerEventListener/jnew_0)
            
                (set (this :f_gdGameGlobals) _gdGameGlobals)
    this))
            
(set jm_onDeleteLayerManagerEvent (fn jm_onDeleteLayerManagerEvent [this _layerManagerEvent]
                (var _layerInterface (JR/invoke _layerManagerEvent :jm_getLayerInterface))
                (JR/invoke (this :f_gdGameGlobals) :jm_layerManagerEventListenerRemove _layerInterface)))

(set jproto (table/setproto @{:java-type "LayoutSceneLayerManagerEventListener" :java-interfaces [] :jm_onDeleteLayerManagerEvent jm_onDeleteLayerManagerEvent :types_jm_onDeleteLayerManagerEvent_1 ["Any" "LayerManagerEvent" ]  :jm_onDeleteLayerManagerEvent_1 jm_onDeleteLayerManagerEvent} LayerManagerEventListener/jproto))

] (eval jform jenv_LayoutSceneLayerManagerEventListener))
(JR/mergeClass (curenv) jenv_LayoutSceneLayerManagerEventListener "LayoutSceneLayerManagerEventListener/")

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstanceOrCreate (fn jm_getInstanceOrCreate []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_reset (fn jm_reset [this]
    nil))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" :f_logUtil nil :f_commonStrings nil :f_stringUtil nil :f_EMPTY_STRING nil :f_nullUtil nil :f_arrayUtil nil :f_groupFactory nil :f_gameTickDisplayInfoSingleton nil :f_smallIntegerSingletonFactory nil :f_pointFactory nil :f_gdNodeUtil nil :f_touchMotionGestureFactory nil :f_PROCESS_RELEASE nil :f_highscoreSubmissionComplete false :f_graphics nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>RemoveList nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>RectangleList nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDInstanceGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>CacheGDGameLayerList nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>CacheGDGameLayerList nil :f_BACKGROUND_OBJECT_NAME nil :f_TITLE_OBJECT_NAME nil :f_INSTRUCTION1_OBJECT_NAME nil :f_INSTRUCTION2_OBJECT_NAME nil :f_INSTRUCTION1B_OBJECT_NAME nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_SPRITE nil :f_TEXTOBJECT__TEXT nil :f_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> nil :f_eventListenerInterfaceLastPoint nil :f_lastPointGDNode nil :f_inUseMotionEventListIndex 0 :f_processingMotionEventListIndex 0 :f_motionEventListOfList nil :f_inUseScrollingMotionEventListIndex 0 :f_processingScrollingMotionEventListIndex 0 :f_scrollingMotionEventListOfList nil :f_lastMotionGestureInput nil :f_lastScrollingMotionGestureInput nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GroupInterface nil :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDGameLayerDestroyedList nil :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDGameLayerDestroyedList nil :f_layerManagerEventListener nil} jproto))
    (JR/initReceiver this GDSceneGlobals/jproto GDSceneGlobals/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_EMPTY_STRING ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_groupFactory (GroupFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_gdNodeUtil (GDNodeUtil/jm_getInstance))
    (put this :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
    (put this :f_PROCESS_RELEASE "processReleased")
    (put this :f_highscoreSubmissionComplete false)
    (put this :f_graphics (Graphics/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDGameLayerList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>RemoveList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>RectangleList (BasicArrayListD/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDInstanceGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>CacheGDGameLayerList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_BACKGROUND_OBJECT_NAME "</xsl:text><xsl:value-of select="$name25"/><xsl:text>")
    (put this :f_TITLE_OBJECT_NAME "</xsl:text><xsl:value-of select="$name26"/><xsl:text>")
    (put this :f_INSTRUCTION1_OBJECT_NAME "</xsl:text><xsl:value-of select="$name27"/><xsl:text>")
    (put this :f_INSTRUCTION2_OBJECT_NAME "</xsl:text><xsl:value-of select="$name28"/><xsl:text>")
    (put this :f_INSTRUCTION1B_OBJECT_NAME "</xsl:text><xsl:value-of select="$name29"/><xsl:text>")
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_SPRITE ((this :f_gameGlobals) :f_SPRITE))
    (put this :f_TEXTOBJECT__TEXT ((this :f_gameGlobals) :f_TEXTOBJECT__TEXT))
    (put this :f_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> ((this :f_gdNodeUtil) :f_NULL_GDNODE))
    (put this :f_eventListenerInterfaceLastPoint (GDMotionGestureEventListener/jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER))
    (put this :f_lastPointGDNode ((this :f_gdNodeUtil) :f_NULL_GDNODE))
    (put this :f_inUseMotionEventListIndex 0)
    (put this :f_processingMotionEventListIndex 0)
    (put this :f_motionEventListOfList @[(BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0)])
    (put this :f_inUseScrollingMotionEventListIndex 0)
    (put this :f_processingScrollingMotionEventListIndex 0)
    (put this :f_scrollingMotionEventListOfList @[(BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0)])
    (put this :f_lastMotionGestureInput ((this :f_touchMotionGestureFactory) :f_NO_MOTION))
    (put this :f_lastScrollingMotionGestureInput ((this :f_touchMotionGestureFactory) :f_NO_MOTION))
    
    
    
    
    
    (put this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    (put this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDGameLayerDestroyedList (BasicArrayList/jnew_1 ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY)))
    
        (var _scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
        (var _scaleLayout 1)
        (var _scaleTouchButtons (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale 1.0 1.0 1.0))
        (set (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_BACKGROUND_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name26"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_TITLE_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name27"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_INSTRUCTION1_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name28"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_INSTRUCTION2_OBJECT_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name29"/><xsl:text>GroupInterface) (JR/invoke (this :f_groupFactory) :jm_getNextGroupByName (this :f_INSTRUCTION1B_OBJECT_NAME)))
        (var _layerManagerEventHandler (LayerManagerEventHandler/jm_getInstance))
        nil
        (set (this :f_layerManagerEventListener) (LayoutSceneLayerManagerEventListener/jnew_1 this))
        (JR/invoke _layerManagerEventHandler :jm_addListener (this :f_layerManagerEventListener))
    this))
    
(set jm_layerManagerEventListenerRemove (fn jm_layerManagerEventListenerRemove [this _layerInterface]
        (if (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerDestroyedList) :jm_contains _layerInterface)
            (do
            (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDGameLayerDestroyedList) :jm_remove _layerInterface)
            (if (not (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>CacheGDGameLayerList) :jm_contains _layerInterface))
                (do
                (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name25"/><xsl:text>CacheGDGameLayerList) :jm_add _layerInterface))
                (do
                nil))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_layerManagerEventListenerRemove jm_layerManagerEventListenerRemove :types_jm_layerManagerEventListenerRemove_1 ["Any" "AllBinaryLayer" ]  :jm_layerManagerEventListenerRemove_1 jm_layerManagerEventListenerRemove} GDSceneGlobals/jproto))


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/variables[1]/name"/>
<xsl:variable name="name1" select="$scene/variables[1]/value"/>
<xsl:variable name="name2" select="$scene/variables[2]/name"/>
<xsl:variable name="name3" select="$scene/variables[2]/value"/>
<xsl:variable name="name4" select="$scene/variables[3]/name"/>
<xsl:variable name="name5" select="$scene/variables[3]/value"/>
<xsl:variable name="name6" select="$scene/variables[4]/name"/>
<xsl:variable name="name7" select="$scene/variables[4]/value"/>
<xsl:variable name="name8" select="$scene/variables[5]/name"/>
<xsl:variable name="name9" select="$scene/variables[5]/value"/>
<xsl:variable name="name10" select="$scene/variables[6]/name"/>
<xsl:variable name="name11" select="$scene/variables[6]/value"/>
<xsl:variable name="name12" select="$scene/variables[7]/name"/>
<xsl:variable name="name13" select="$scene/variables[7]/value"/>
<xsl:variable name="name14" select="$scene/variables[8]/name"/>
<xsl:variable name="name15" select="$scene/variables[8]/value"/>
<xsl:variable name="name16" select="$scene/variables[9]/name"/>
<xsl:variable name="name17" select="$scene/variables[9]/value"/>
<xsl:variable name="name18" select="$scene/variables[10]/name"/>
<xsl:variable name="name19" select="$scene/variables[10]/value"/>
<xsl:variable name="name20" select="$scene/variables[11]/name"/>
<xsl:variable name="name21" select="$scene/variables[11]/value"/>
<xsl:variable name="name22" select="$scene/variables[12]/name"/>
<xsl:variable name="name23" select="$scene/variables[12]/value"/>
<xsl:variable name="name24" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name25" select="$scene/objects[1]/name"/>
<xsl:variable name="name26" select="$scene/objects[2]/name"/>
<xsl:variable name="name27" select="$scene/objects[3]/name"/>
<xsl:variable name="name28" select="$scene/objects[4]/name"/>
<xsl:variable name="name29" select="$scene/objects[5]/name"/>
<xsl:variable name="name30" select="$scene/objects[6]/name"/>
<xsl:variable name="name31" select="$scene/objects[7]/name"/>
<xsl:variable name="name32" select="$scene/objects[8]/name"/>
<xsl:variable name="name33" select="$scene/objects[9]/name"/>
<xsl:variable name="name34" select="$scene/objects[10]/name"/>
<xsl:variable name="name35" select="$scene/objects[11]/name"/>
<xsl:variable name="name36" select="$scene/objects[12]/name"/>
<xsl:variable name="name37" select="$scene/objects[13]/name"/>
<xsl:variable name="name38" select="$scene/objects[14]/name"/>
<xsl:variable name="name39" select="$scene/objects[15]/name"/>
<xsl:variable name="name40" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
