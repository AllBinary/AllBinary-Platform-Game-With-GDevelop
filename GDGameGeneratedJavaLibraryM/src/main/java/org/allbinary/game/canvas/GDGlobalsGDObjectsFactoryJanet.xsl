<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GDBehaviorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" "jm_getInstance" args))
(import ../../../../org/allbinary/game/layout/GDObject :as GDObject)
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- TsUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))

# Java class GDGlobalsGDObjectsFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstanceOrCreate nil)
(var jm_getInstance nil)
(JR/aliasClass (curenv) "GDGlobalsGDObjectsFactory/")
(var Enemy/jproto nil)
(var Enemy/jnew_4 nil)
(var Enemy/jm_reset nil)

# Java member class Enemy
(def- jenv_Enemy (make-env (curenv)))
(each jform '[
#ObjectsGroups - GDObject
# Java class Enemy
(var jproto nil)
(var jnew_4 nil)
(var jm_reset nil)

        
(set jnew_4 (fn jnew_4 [_width _height _name _type]
    (var this (JR/constructorTable @{:jclass "Enemy" :jname "org.allbinary.game.canvas.Enemy" :f_stringUtil nil :f_tsUtil nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name _type)
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))
        
(set jm_reset (fn jm_reset [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))

(set jproto (table/setproto @{:java-type "Enemy" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset} GDObject/jproto))

] (eval jform jenv_Enemy))
(JR/mergeClass (curenv) jenv_Enemy "Enemy/")

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstanceOrCreate (fn jm_getInstanceOrCreate []
        (jstatic_instance)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGlobalsGDObjectsFactory" :jname "org.allbinary.game.canvas.GDGlobalsGDObjectsFactory" :f_logUtil nil :f_stringUtil nil :f_gdBehaviorUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_gdBehaviorUtil (GDBehaviorUtil/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    this))

(set jproto @{:java-type "GDGlobalsGDObjectsFactory" :java-interfaces [] })


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
