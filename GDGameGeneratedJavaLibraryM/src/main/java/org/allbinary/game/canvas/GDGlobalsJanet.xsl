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
(defn- GDGameLayerStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/GDGameLayerStrings" "jm_getInstance" args))
(defn- HighScoresHelper2/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/score/HighScoresHelper2" "jnew_0" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- GDMotionGestureEventListener/jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener" "jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER" args))
(defn- LayerManagerEventHandler/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/layer/event/LayerManagerEventHandler" "jm_getInstance" args))
(import ../../../../org/allbinary/layer/event/LayerManagerEventListener :as LayerManagerEventListener)
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ./GDGlobals :as GDGlobals)

#GameGlobals name=Mini Space invaders
# Java class GDGameGlobals
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_layerManagerEventListenerRemove nil)
(var jm_reset nil)
(var jm_VariableString nil)
(JR/aliasClass (curenv) "GDGameGlobals/")
(var GlobalsLayerManagerEventListener/jproto nil)
(var GlobalsLayerManagerEventListener/jnew_1 nil)
(var GlobalsLayerManagerEventListener/jm_onDeleteLayerManagerEvent nil)

# Java member class GlobalsLayerManagerEventListener
(def- jenv_GlobalsLayerManagerEventListener (make-env (curenv)))
(each jform '[
# Java class GlobalsLayerManagerEventListener
(var jproto nil)
(var jnew_1 nil)
(var jm_onDeleteLayerManagerEvent nil)

            
(set jnew_1 (fn jnew_1 [_gdGameGlobals]
    (var this (JR/constructorTable @{:jclass "GlobalsLayerManagerEventListener" :jname "org.allbinary.game.canvas.GlobalsLayerManagerEventListener" :f_gdGameGlobals nil} jproto))
    (JR/initReceiver this LayerManagerEventListener/jproto LayerManagerEventListener/jnew_0)
            
                (set (this :f_gdGameGlobals) _gdGameGlobals)
    this))
            
(set jm_onDeleteLayerManagerEvent (fn jm_onDeleteLayerManagerEvent [this _layerManagerEvent]
                (var _layerInterface (JR/invoke _layerManagerEvent :jm_getLayerInterface))
                (JR/invoke (this :f_gdGameGlobals) :jm_layerManagerEventListenerRemove _layerInterface)))

(set jproto (table/setproto @{:java-type "GlobalsLayerManagerEventListener" :java-interfaces [] :jm_onDeleteLayerManagerEvent jm_onDeleteLayerManagerEvent :types_jm_onDeleteLayerManagerEvent_1 ["Any" "LayerManagerEvent" ]  :jm_onDeleteLayerManagerEvent_1 jm_onDeleteLayerManagerEvent} LayerManagerEventListener/jproto))

] (eval jform jenv_GlobalsLayerManagerEventListener))
(JR/mergeClass (curenv) jenv_GlobalsLayerManagerEventListener "GlobalsLayerManagerEventListener/")

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameGlobals" :jname "org.allbinary.game.canvas.GDGameGlobals" :f_logUtil nil :f_stringUtil nil :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_gameLayerStrings nil :f_highScoresHelper nil</xsl:text>
<xsl:for-each select="$nodes"><xsl:text> :f_</xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> 0</xsl:text></xsl:for-each>
<xsl:text> :f_MAX_NODES 0 :f_nodeArray nil :f_channelSoundArray nil :f_SPRITE nil :f_TEXTOBJECT__TEXT nil :f_eventListenerInterfaceLastPoint nil :f_scoreLong 0 :f_difficultyNominator 0 :f_defaultDenominator 0 :f_controlsTimeoutTime 0 :f_player_hold_num0_key nil :f_player_turnright_key nil :f_player_turnleft_key nil :f_tempGameLayerArray nil :f_creationIndex nil :f_layerManagerEventListener nil} jproto))
    (JR/initReceiver this GDGlobals/jproto GDGlobals/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_gameLayerStrings (GDGameLayerStrings/jm_getInstance))
    (put this :f_highScoresHelper (HighScoresHelper2/jnew_0))
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>    (put this :f_</xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> </xsl:text><xsl:value-of select="position()-1"/><xsl:text>)
</xsl:text></xsl:for-each>
<xsl:text>    (put this :f_MAX_NODES </xsl:text><xsl:value-of select="count($nodes)"/><xsl:text>)
    (put this :f_nodeArray (array/new-filled (this :f_MAX_NODES) nil))
    (put this :f_channelSoundArray (array/new-filled 16 nil))
    (put this :f_SPRITE "Sprite")
    (put this :f_TEXTOBJECT__TEXT "TextObject::Text")
    (put this :f_eventListenerInterfaceLastPoint (GDMotionGestureEventListener/jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER))
    (put this :f_scoreLong 0)
    (put this :f_difficultyNominator 1000)
    (put this :f_defaultDenominator 1000)
    (put this :f_controlsTimeoutTime (JR/i32 (- 1)))
    (put this :f_player_hold_num0_key ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_player_turnright_key ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_player_turnleft_key ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_tempGameLayerArray (array/new-filled 51 nil))
    (put this :f_creationIndex (JR/tagArray "I" (array/new-filled 26 0)))
    
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (var _size (length (this :f_channelSoundArray)))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set ((this :f_channelSoundArray) _index) (BasicArrayListD/jnew_0)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _layerManagerEventHandler (LayerManagerEventHandler/jm_getInstance))
        nil
        (set (this :f_layerManagerEventListener) (GlobalsLayerManagerEventListener/jnew_1 this))
        (JR/invoke _layerManagerEventHandler :jm_addListener (this :f_layerManagerEventListener))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR))
    this))
    
(set jm_layerManagerEventListenerRemove (fn jm_layerManagerEventListenerRemove [this _layerInterface]
    nil))
    
(set jm_reset (fn jm_reset [this]
    nil))
    
(set jm_VariableString (fn jm_VariableString [this _string]
        _string))

(set jproto (table/setproto @{:java-type "GDGameGlobals" :java-interfaces [] :jm_layerManagerEventListenerRemove jm_layerManagerEventListenerRemove :types_jm_layerManagerEventListenerRemove_1 ["Any" "AllBinaryLayer" ]  :jm_layerManagerEventListenerRemove_1 jm_layerManagerEventListenerRemove :jm_reset jm_reset :jm_reset_0 jm_reset :jm_VariableString jm_VariableString :types_jm_VariableString_1 ["Any" "String" ]  :jm_VariableString_1 jm_VariableString} GDGlobals/jproto))


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
