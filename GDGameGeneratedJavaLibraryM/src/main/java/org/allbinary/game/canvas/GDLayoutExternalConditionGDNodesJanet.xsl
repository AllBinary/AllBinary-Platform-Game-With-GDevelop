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
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GroupLayerManagerListener/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" "jm_getInstance" args))
(defn- GDNodeStatsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeStatsFactory" "jm_getInstance" args))
(defn- GDNodeUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeUtil" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- TouchScreenFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/button/TouchScreenFactory" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- RectangleCollisionUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/math/RectangleCollisionUtil" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))
(defn- GD0SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GD0SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD0GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "./GD0GDObjectsFactory" "jm_getInstance" args))
(defn- GD0SpecialAnimationImageResources/jm_getInstance [&amp; args] (JR/call jfile "./GD0SpecialAnimationImageResources" "jm_getInstance" args))
(defn- GD0LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD0LayoutUtil" "jm_getInstance" args))

#LayoutExternalCondition name=Phase1
# Java class GD0SpecialAnimationExternalConditionGDNodes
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

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD0SpecialAnimationExternalConditionGDNodes" :jname "org.allbinary.game.canvas.GD0SpecialAnimationExternalConditionGDNodes" :f_stringUtil nil :f_nullUtil nil :f_arrayUtil nil :f_rectangleCollisionUtil nil :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_touchScreenFactory nil :f_touchMotionGestureFactory nil :f_gameTickDisplayInfoSingleton nil :f_gameTickTimeDelayHelper nil :f_smallIntegerSingletonFactory nil :f_groupLayerManagerListener nil :f_gameGlobalsFactory nil :f_gdNodes nil :f_gdNodeStatsFactory nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_gdObjectsFactory nil :f_imageResources nil} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_touchScreenFactory (TouchScreenFactory/jm_getInstance))
    (put this :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_groupLayerManagerListener (GroupLayerManagerListener/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gdNodes (JR/invoke (GDNodeUtil/jm_getInstance) :jm_getOrCreateInstance 0))
    (put this :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
    (put this :f_gdObjectsFactory (GD0GDObjectsFactory/jm_getInstance))
    (put this :f_imageResources (GD0SpecialAnimationImageResources/jm_getInstance))
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (var _scale ((GD0LayoutUtil/jm_getInstance) :f_scale))
            (var _scaleLayout 1)
            (var _scaleTouchButtons 1.0)
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
    this))

(set jproto (table/setproto @{:java-type "GD0SpecialAnimationExternalConditionGDNodes" :java-interfaces [] } SpecialAnimation/jproto))


</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GroupLayerManagerListener/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" "jm_getInstance" args))
(defn- GDNodeStatsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeStatsFactory" "jm_getInstance" args))
(defn- GDNodeUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeUtil" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- TouchScreenFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/button/TouchScreenFactory" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- RectangleCollisionUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/math/RectangleCollisionUtil" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))
(defn- GD1SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GD1SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD1GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "./GD1GDObjectsFactory" "jm_getInstance" args))
(defn- GD1SpecialAnimationImageResources/jm_getInstance [&amp; args] (JR/call jfile "./GD1SpecialAnimationImageResources" "jm_getInstance" args))
(defn- GD1LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD1LayoutUtil" "jm_getInstance" args))

#LayoutExternalCondition name=Title
# Java class GD1SpecialAnimationExternalConditionGDNodes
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

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD1SpecialAnimationExternalConditionGDNodes" :jname "org.allbinary.game.canvas.GD1SpecialAnimationExternalConditionGDNodes" :f_stringUtil nil :f_nullUtil nil :f_arrayUtil nil :f_rectangleCollisionUtil nil :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_touchScreenFactory nil :f_touchMotionGestureFactory nil :f_gameTickDisplayInfoSingleton nil :f_gameTickTimeDelayHelper nil :f_smallIntegerSingletonFactory nil :f_groupLayerManagerListener nil :f_gameGlobalsFactory nil :f_gdNodes nil :f_gdNodeStatsFactory nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_gdObjectsFactory nil :f_imageResources nil} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_touchScreenFactory (TouchScreenFactory/jm_getInstance))
    (put this :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_groupLayerManagerListener (GroupLayerManagerListener/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gdNodes (JR/invoke (GDNodeUtil/jm_getInstance) :jm_getOrCreateInstance 1))
    (put this :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_globals (GD1SpecialAnimationGlobals/jm_getInstance))
    (put this :f_gdObjectsFactory (GD1GDObjectsFactory/jm_getInstance))
    (put this :f_imageResources (GD1SpecialAnimationImageResources/jm_getInstance))
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (var _scale ((GD1LayoutUtil/jm_getInstance) :f_scale))
            (var _scaleLayout 1)
            (var _scaleTouchButtons (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale 1.0 1.0 1.0))
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
    this))

(set jproto (table/setproto @{:java-type "GD1SpecialAnimationExternalConditionGDNodes" :java-interfaces [] } SpecialAnimation/jproto))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
