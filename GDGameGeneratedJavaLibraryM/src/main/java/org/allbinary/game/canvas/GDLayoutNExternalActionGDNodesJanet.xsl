<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0 and $partition = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:call-template name="layout0part1"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:call-template name="layout1part1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>#objectsGroupsAsString=,,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GD0LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0LayoutUtil" "jm_getInstance" args))
(defn- GD0GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0GDObjectsFactory" "jm_getInstance" args))
(defn- GD0SpecialAnimationGDResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGDResources" "jm_getInstance" args))
(defn- GD0SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD0SpecialAnimationImageResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationImageResources" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameGlobals" "jm_getInstance" args))
(defn- GDGameSoftwareInfo/jstatic_TEMP_HACK_CLIENT_INFORMATION [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo" "jstatic_TEMP_HACK_CLIENT_INFORMATION" args))
(defn- GDBehaviorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))

#LayoutExternalAction name=Phase1
# Java class GD0ExternalAction0GDNodes
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD0ExternalAction0GDNodes" :jname "org.allbinary.game.canvas.node.action.GD0ExternalAction0GDNodes" :f_stringUtil nil :f_EMPTY_STRING nil :f_nullUtil nil :f_arrayUtil nil :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_pointFactory nil :f_gameTickTimeDelayHelper nil :f_gameTickDisplayInfoSingleton nil :f_smallIntegerSingletonFactory nil :f_gameGlobalsFactory nil :f_gdBehaviorUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_gdObjectsFactory nil :f_imageResources nil :f_resources nil :f_abeClientInformation nil :f_scale 0.0 :f_halfScale 0.0 :f_scaleTouchButtons 0.0} jproto))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_EMPTY_STRING ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gdBehaviorUtil (GDBehaviorUtil/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
    (put this :f_gdObjectsFactory (GD0GDObjectsFactory/jm_getInstance))
    (put this :f_imageResources (GD0SpecialAnimationImageResources/jm_getInstance))
    (put this :f_resources (GD0SpecialAnimationGDResources/jm_getInstance))
    (put this :f_abeClientInformation (GDGameSoftwareInfo/jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (put this :f_scale ((GD0LayoutUtil/jm_getInstance) :f_scale))
    (put this :f_halfScale (/ (this :f_scale) 2))
    (put this :f_scaleTouchButtons 1)
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))

(set jproto @{:java-type "GD0ExternalAction0GDNodes" :java-interfaces [] })


</xsl:text>
</xsl:template>

<xsl:template name="layout0part1">
<xsl:text>#objectsGroupsAsString=,,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GD0LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0LayoutUtil" "jm_getInstance" args))
(defn- GD0GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0GDObjectsFactory" "jm_getInstance" args))
(defn- GD0SpecialAnimationGDResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGDResources" "jm_getInstance" args))
(defn- GD0SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD0SpecialAnimationImageResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationImageResources" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameGlobals" "jm_getInstance" args))
(defn- GDGameSoftwareInfo/jstatic_TEMP_HACK_CLIENT_INFORMATION [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo" "jstatic_TEMP_HACK_CLIENT_INFORMATION" args))
(defn- GDBehaviorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))

#LayoutExternalAction name=Phase1
# Java class GD0ExternalAction1GDNodes
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD0ExternalAction1GDNodes" :jname "org.allbinary.game.canvas.node.action.GD0ExternalAction1GDNodes" :f_stringUtil nil :f_EMPTY_STRING nil :f_nullUtil nil :f_arrayUtil nil :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_pointFactory nil :f_gameTickTimeDelayHelper nil :f_gameTickDisplayInfoSingleton nil :f_smallIntegerSingletonFactory nil :f_gameGlobalsFactory nil :f_gdBehaviorUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_gdObjectsFactory nil :f_imageResources nil :f_resources nil :f_abeClientInformation nil :f_scale 0.0 :f_halfScale 0.0 :f_scaleTouchButtons 0.0} jproto))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_EMPTY_STRING ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gdBehaviorUtil (GDBehaviorUtil/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
    (put this :f_gdObjectsFactory (GD0GDObjectsFactory/jm_getInstance))
    (put this :f_imageResources (GD0SpecialAnimationImageResources/jm_getInstance))
    (put this :f_resources (GD0SpecialAnimationGDResources/jm_getInstance))
    (put this :f_abeClientInformation (GDGameSoftwareInfo/jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (put this :f_scale ((GD0LayoutUtil/jm_getInstance) :f_scale))
    (put this :f_halfScale (/ (this :f_scale) 2))
    (put this :f_scaleTouchButtons 1)
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))

(set jproto @{:java-type "GD0ExternalAction1GDNodes" :java-interfaces [] })


</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>#objectsGroupsAsString=,,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GD1LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1LayoutUtil" "jm_getInstance" args))
(defn- GD1GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1GDObjectsFactory" "jm_getInstance" args))
(defn- GD1SpecialAnimationGDResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGDResources" "jm_getInstance" args))
(defn- GD1SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD1SpecialAnimationImageResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationImageResources" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameGlobals" "jm_getInstance" args))
(defn- GDGameSoftwareInfo/jstatic_TEMP_HACK_CLIENT_INFORMATION [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo" "jstatic_TEMP_HACK_CLIENT_INFORMATION" args))
(defn- GDBehaviorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))

#LayoutExternalAction name=Title
# Java class GD1ExternalAction0GDNodes
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD1ExternalAction0GDNodes" :jname "org.allbinary.game.canvas.node.action.GD1ExternalAction0GDNodes" :f_stringUtil nil :f_EMPTY_STRING nil :f_nullUtil nil :f_arrayUtil nil :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_pointFactory nil :f_gameTickTimeDelayHelper nil :f_gameTickDisplayInfoSingleton nil :f_smallIntegerSingletonFactory nil :f_gameGlobalsFactory nil :f_gdBehaviorUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_gdObjectsFactory nil :f_imageResources nil :f_resources nil :f_abeClientInformation nil :f_scale 0.0 :f_halfScale 0.0 :f_scaleTouchButtons 0.0} jproto))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_EMPTY_STRING ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gdBehaviorUtil (GDBehaviorUtil/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_globals (GD1SpecialAnimationGlobals/jm_getInstance))
    (put this :f_gdObjectsFactory (GD1GDObjectsFactory/jm_getInstance))
    (put this :f_imageResources (GD1SpecialAnimationImageResources/jm_getInstance))
    (put this :f_resources (GD1SpecialAnimationGDResources/jm_getInstance))
    (put this :f_abeClientInformation (GDGameSoftwareInfo/jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (put this :f_scale ((GD1LayoutUtil/jm_getInstance) :f_scale))
    (put this :f_halfScale (/ (this :f_scale) 2))
    (put this :f_scaleTouchButtons (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale 1.0 1.0 1.0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))

(set jproto @{:java-type "GD1ExternalAction0GDNodes" :java-interfaces [] })


</xsl:text>
</xsl:template>

<xsl:template name="layout1part1">
<xsl:text>#objectsGroupsAsString=,,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GD1LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1LayoutUtil" "jm_getInstance" args))
(defn- GD1GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1GDObjectsFactory" "jm_getInstance" args))
(defn- GD1SpecialAnimationGDResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGDResources" "jm_getInstance" args))
(defn- GD1SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD1SpecialAnimationImageResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationImageResources" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameGlobals" "jm_getInstance" args))
(defn- GDGameSoftwareInfo/jstatic_TEMP_HACK_CLIENT_INFORMATION [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo" "jstatic_TEMP_HACK_CLIENT_INFORMATION" args))
(defn- GDBehaviorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))

#LayoutExternalAction name=Title
# Java class GD1ExternalAction1GDNodes
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD1ExternalAction1GDNodes" :jname "org.allbinary.game.canvas.node.action.GD1ExternalAction1GDNodes" :f_stringUtil nil :f_EMPTY_STRING nil :f_nullUtil nil :f_arrayUtil nil :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_pointFactory nil :f_gameTickTimeDelayHelper nil :f_gameTickDisplayInfoSingleton nil :f_smallIntegerSingletonFactory nil :f_gameGlobalsFactory nil :f_gdBehaviorUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_gdObjectsFactory nil :f_imageResources nil :f_resources nil :f_abeClientInformation nil :f_scale 0.0 :f_halfScale 0.0 :f_scaleTouchButtons 0.0} jproto))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_EMPTY_STRING ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gdBehaviorUtil (GDBehaviorUtil/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_globals (GD1SpecialAnimationGlobals/jm_getInstance))
    (put this :f_gdObjectsFactory (GD1GDObjectsFactory/jm_getInstance))
    (put this :f_imageResources (GD1SpecialAnimationImageResources/jm_getInstance))
    (put this :f_resources (GD1SpecialAnimationGDResources/jm_getInstance))
    (put this :f_abeClientInformation (GDGameSoftwareInfo/jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (put this :f_scale ((GD1LayoutUtil/jm_getInstance) :f_scale))
    (put this :f_halfScale (/ (this :f_scale) 2))
    (put this :f_scaleTouchButtons (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale 1.0 1.0 1.0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))

(set jproto @{:java-type "GD1ExternalAction1GDNodes" :java-interfaces [] })


</xsl:text>
</xsl:template>
</xsl:stylesheet>
