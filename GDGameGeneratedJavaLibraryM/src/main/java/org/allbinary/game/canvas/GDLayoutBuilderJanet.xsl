<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>#objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GameInputProcessorUtil/jm_init [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/GameInputProcessorUtil" "jm_init" args))
(defn- GameInputProcessor/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/GameInputProcessor" "jm_getInstance" args))
(defn- GDNode/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNode" "jnew_1" args))
(defn- TempGameLayerUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/special/TempGameLayerUtil" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- GDNodeStatsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeStatsFactory" "jm_getInstance" args))
(defn- GDObjectStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDObjectStrings" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener :as GDMotionGestureEventListener)
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GDGlobalsGDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "./GDGlobalsGDObjectsFactory" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources" "jm_getInstanceOrCreate" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources" "jm_getInstanceOrCreate" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" "jm_getInstanceOrCreate" args))
(defn- GDGlobalSpecialAnimationImageResources/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GDGlobalSpecialAnimationImageResources" "jm_getInstanceOrCreate" args))
(defn- GDGlobalsGDResources/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GDGlobalsGDResources" "jm_getInstanceOrCreate" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance" "jm_getInstance" args))

#LayoutBuilder name=Phase1
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
(var jproto nil)
(var jnew_0 nil)
(var jm_createSpecialAnimationImageResources nil)
(var jm_createSpecialAnimationTouchImageResources nil)
(var jm_createSpecialAnimationGDResources nil)
(var jm_createGlobalSpecialAnimationImageResources nil)
(var jm_createGlobalsSpecialAnimationGDResources nil)
(var jm_build nil)
(JR/aliasClass (curenv) "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder/")
(var MouseBaseMotionGestureEventListener/jproto nil)
(var MouseBaseMotionGestureEventListener/jnew_0 nil)
(var MouseBaseMotionGestureEventListener/jm_onMotionGestureEvent nil)
(var MouseBaseMotionGestureEventListener/jm_onScrolledMotionGestureEvent nil)

# Java member class MouseBaseMotionGestureEventListener
(def- jenv_MouseBaseMotionGestureEventListener (make-env (curenv)))
(each jform '[
# Java class MouseBaseMotionGestureEventListener
(var jproto nil)
(var jnew_0 nil)
(var jm_onMotionGestureEvent nil)
(var jm_onScrolledMotionGestureEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "MouseBaseMotionGestureEventListener" :jname "org.allbinary.game.canvas.MouseBaseMotionGestureEventListener" :f_gameGlobalsFactory nil :f_globals nil} jproto))
    (JR/initReceiver this GDMotionGestureEventListener/jproto GDMotionGestureEventListener/jnew_0)
            (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
            (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
    this))

            
(set jm_onMotionGestureEvent (fn jm_onMotionGestureEvent [this _motionGestureEvent]
    (label jreturn
                (try
                    (do
                    (if (not (this :f_initialized))
                        (do
                        (return jreturn)))
                    (set ((this :f_gameGlobalsFactory) :f_point) (JR/invoke _motionGestureEvent :jm_getCurrentPoint))
                    (JR/invoke (((this :f_globals) :f_motionEventListOfList) ((this :f_globals) :f_inUseMotionEventListIndex)) :jm_add _motionGestureEvent))
                    ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                    (var _logUtil (LogUtil/jm_getInstance))
                    (var _commonStrings (CommonStrings/jm_getInstance))
                    (JR/invoke _logUtil :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_PROCESS) _e)))))))
            
(set jm_onScrolledMotionGestureEvent (fn jm_onScrolledMotionGestureEvent [this _motionGestureEvent]
                (JR/invoke (((this :f_globals) :f_scrollingMotionEventListOfList) ((this :f_globals) :f_inUseScrollingMotionEventListIndex)) :jm_add _motionGestureEvent)))

(set jproto (table/setproto @{:java-type "MouseBaseMotionGestureEventListener" :java-interfaces [] :jm_onMotionGestureEvent jm_onMotionGestureEvent :types_jm_onMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onMotionGestureEvent_1 jm_onMotionGestureEvent :jm_onScrolledMotionGestureEvent jm_onScrolledMotionGestureEvent :types_jm_onScrolledMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onScrolledMotionGestureEvent_1 jm_onScrolledMotionGestureEvent} GDMotionGestureEventListener/jproto))

] (eval jform jenv_MouseBaseMotionGestureEventListener))
(JR/mergeClass (curenv) jenv_MouseBaseMotionGestureEventListener "MouseBaseMotionGestureEventListener/")

    
(set jm_createSpecialAnimationImageResources (fn jm_createSpecialAnimationImageResources [this]
    (label jreturn
        (try
            (do
            (return jreturn (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources/jm_getInstanceOrCreate)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources") this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (return jreturn nil))))
    
(set jm_createSpecialAnimationTouchImageResources (fn jm_createSpecialAnimationTouchImageResources [this]
    (label jreturn
        (try
            (do
            (return jreturn (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources/jm_getInstanceOrCreate)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources") this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (return jreturn nil))))
    
(set jm_createSpecialAnimationGDResources (fn jm_createSpecialAnimationGDResources [this]
    (label jreturn
        (try
            (do
            (return jreturn (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources/jm_getInstanceOrCreate)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (return jreturn nil))))
    
(set jm_createGlobalSpecialAnimationImageResources (fn jm_createGlobalSpecialAnimationImageResources [this]
    (label jreturn
        (try
            (do
            (return jreturn (GDGlobalSpecialAnimationImageResources/jm_getInstanceOrCreate)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) "GDGlobalSpecialAnimationImageResources") this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (return jreturn nil))))
    
(set jm_createGlobalsSpecialAnimationGDResources (fn jm_createGlobalsSpecialAnimationGDResources [this]
    (label jreturn
        (try
            (do
            (return jreturn (GDGlobalsGDResources/jm_getInstanceOrCreate)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (return jreturn nil))))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder" :f_nullUtil nil :f_arrayUtil nil :f_pointFactory nil :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_gameTickDisplayInfoSingleton nil :f_smallIntegerSingletonFactory nil :f_gameGlobalsFactory nil :f_objectStrings nil :f_gdNodeStatsFactory nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_gdGlobalsObjectsFactory nil :f_gdObjectsFactory nil} jproto))
    (label jreturn
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_objectStrings (GDObjectStrings/jm_getInstance))
    (put this :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
    (put this :f_gdGlobalsObjectsFactory (GDGlobalsGDObjectsFactory/jm_getInstance))
    (put this :f_gdObjectsFactory (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory/jm_getInstance))
        (var _scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
        (var _scaleLayout 1)
        (var _scaleTouchButtons 1.0)
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonStrings) :f_START)) :jm_append ":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ") :jm_appendfloat _scale) :jm_toString) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        nil
        (set ((this :f_globals) :f_eventListenerInterfaceLastPoint) (MouseBaseMotionGestureEventListener/jnew_0))
        (set ((this :f_globals) :f_lastPointGDNode) (let [janonymousThis (GDNode/jnew_1 (JR/i32 (- 14489)))] (put janonymousThis :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                (return jreturn true)))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) janonymousThis))
        (set ((this :f_globals) :f_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>) (let [janonymousThis (GDNode/jnew_1 (JR/i32 (- 19564)))] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                (return jreturn (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processReleased_0 (fn [janonymousThis ]
    (label jreturn
                (return jreturn (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>)) :jm_processReleased))))) (put janonymousThis :jm_processReleased (get janonymousThis :jm_processReleased_0)) janonymousThis))
        (var _externalEventNodes nil)
        (var _externalLayoutNodes nil)
        (var _externalActionNodes nil)
        (var _externalConditionNodes nil)
        (var _externalOtherEventNodes nil)
        (var _externalObjectEventNodes nil)
        (var _actionNodes nil)
        (var _conditionNodes nil)
        (var _otherEventNodes nil)
        (var _objectEventNodes nil)
        (var _nodeArray ((this :f_gameGlobals) :f_nodeArray))
        (var _size (length _nodeArray))
        (var _globalImageResources (JR/invoke this :jm_createGlobalSpecialAnimationImageResources))
        (var _imageResources (JR/invoke this :jm_createSpecialAnimationImageResources))
        (var _touchImageResources (JR/invoke this :jm_createSpecialAnimationTouchImageResources))
        (var _globalResources (JR/invoke this :jm_createGlobalsSpecialAnimationGDResources))
        (var _resources (JR/invoke this :jm_createSpecialAnimationGDResources))
        (set _externalEventNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes/jm_getInstance))
        (set _externalLayoutNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes/jm_getInstance))
        (set _externalActionNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes/jm_getInstance))
        (set _externalConditionNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes/jm_getInstance))
        (set _externalOtherEventNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes/jm_getInstance))
        (set _externalObjectEventNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes/jm_getInstance))
        (set _actionNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes/jm_getInstance))
        (set _conditionNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes/jm_getInstance))
        (set _otherEventNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes/jm_getInstance))
        (set _objectEventNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes/jm_getInstance))
        (try
            (do
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance/jm_getInstance) :jm_init _imageResources _resources))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (JR/invoke this :jm_build)
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR)))
    this))
    
(set jm_build (fn jm_build [this]
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_PROCESS))
            (var _scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
            (var _scaleLayout 1)
            (var _scaleTouchButtons 1.0)
            (var _tempGameLayerUtil (TempGameLayerUtil/jm_getInstance))
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>)) :jm_process)
            (var _nodeList19171 (BasicArrayListD/jnew_0))
            (var _nodeList20149 (BasicArrayListD/jnew_0))
            (var _nodeList20263 (BasicArrayListD/jnew_0))
            (var _nodeList20359 (BasicArrayListD/jnew_0))
            (var _nodeList20608 (BasicArrayListD/jnew_0))
            (var _nodeList20882 (BasicArrayListD/jnew_0))
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[465]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[473]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[481]),2)) - 65536"/><xsl:text>)) :jm_process)
            (if (nil? (((this :f_globals) :f_anyKeyProcessorArray) 0))
                (do
                (set (((this :f_globals) :f_anyKeyProcessorArray) 0) (GameInputProcessor/jm_getInstance))))
            (GameInputProcessorUtil/jm_init ((this :f_globals) :f_inputProcessorArray))
            (GameInputProcessorUtil/jm_init ((this :f_globals) :f_unmappedInputProcessorArray))
            (JR/invoke (this :f_logUtil) :jm_putF "DepartScene - completed newCanvas is now false" this ((this :f_commonStrings) :f_PROCESS))
            (set ((this :f_gameGlobalsFactory) :f_newCanvas) false)
            (set (((this :f_globals) :f_eventListenerInterfaceLastPoint) :f_initialized) true))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_PROCESS) _e))))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_PROCESS))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder" :java-interfaces [] :jm_createSpecialAnimationImageResources jm_createSpecialAnimationImageResources :jm_createSpecialAnimationImageResources_0 jm_createSpecialAnimationImageResources :jm_createSpecialAnimationTouchImageResources jm_createSpecialAnimationTouchImageResources :jm_createSpecialAnimationTouchImageResources_0 jm_createSpecialAnimationTouchImageResources :jm_createSpecialAnimationGDResources jm_createSpecialAnimationGDResources :jm_createSpecialAnimationGDResources_0 jm_createSpecialAnimationGDResources :jm_createGlobalSpecialAnimationImageResources jm_createGlobalSpecialAnimationImageResources :jm_createGlobalSpecialAnimationImageResources_0 jm_createGlobalSpecialAnimationImageResources :jm_createGlobalsSpecialAnimationGDResources jm_createGlobalsSpecialAnimationGDResources :jm_createGlobalsSpecialAnimationGDResources_0 jm_createGlobalsSpecialAnimationGDResources :jm_build jm_build :jm_build_0 jm_build} SpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GameInputProcessorUtil/jm_init [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/GameInputProcessorUtil" "jm_init" args))
(defn- GameInputProcessor/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/GameInputProcessor" "jm_getInstance" args))
(defn- GDNode/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNode" "jnew_1" args))
(defn- TempGameLayerUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/special/TempGameLayerUtil" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- GDNodeStatsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeStatsFactory" "jm_getInstance" args))
(defn- GDObjectStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDObjectStrings" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener :as GDMotionGestureEventListener)
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GDGlobalsGDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "./GDGlobalsGDObjectsFactory" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources" "jm_getInstanceOrCreate" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources" "jm_getInstanceOrCreate" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" "jm_getInstanceOrCreate" args))
(defn- GDGlobalSpecialAnimationImageResources/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GDGlobalSpecialAnimationImageResources" "jm_getInstanceOrCreate" args))
(defn- GDGlobalsGDResources/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GDGlobalsGDResources" "jm_getInstanceOrCreate" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance" "jm_getInstance" args))

#LayoutBuilder name=</xsl:text><xsl:value-of select="$name1"/><xsl:text>
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
(var jproto nil)
(var jnew_0 nil)
(var jm_createSpecialAnimationImageResources nil)
(var jm_createSpecialAnimationTouchImageResources nil)
(var jm_createSpecialAnimationGDResources nil)
(var jm_createGlobalSpecialAnimationImageResources nil)
(var jm_createGlobalsSpecialAnimationGDResources nil)
(var jm_build nil)
(JR/aliasClass (curenv) "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder/")
(var MouseBaseMotionGestureEventListener/jproto nil)
(var MouseBaseMotionGestureEventListener/jnew_0 nil)
(var MouseBaseMotionGestureEventListener/jm_onMotionGestureEvent nil)
(var MouseBaseMotionGestureEventListener/jm_onScrolledMotionGestureEvent nil)

# Java member class MouseBaseMotionGestureEventListener
(def- jenv_MouseBaseMotionGestureEventListener (make-env (curenv)))
(each jform '[
# Java class MouseBaseMotionGestureEventListener
(var jproto nil)
(var jnew_0 nil)
(var jm_onMotionGestureEvent nil)
(var jm_onScrolledMotionGestureEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "MouseBaseMotionGestureEventListener" :jname "org.allbinary.game.canvas.MouseBaseMotionGestureEventListener" :f_gameGlobalsFactory nil :f_globals nil} jproto))
    (JR/initReceiver this GDMotionGestureEventListener/jproto GDMotionGestureEventListener/jnew_0)
            (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
            (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
    this))

            
(set jm_onMotionGestureEvent (fn jm_onMotionGestureEvent [this _motionGestureEvent]
    (label jreturn
                (try
                    (do
                    (if (not (this :f_initialized))
                        (do
                        (return jreturn)))
                    (set ((this :f_gameGlobalsFactory) :f_point) (JR/invoke _motionGestureEvent :jm_getCurrentPoint))
                    (JR/invoke (((this :f_globals) :f_motionEventListOfList) ((this :f_globals) :f_inUseMotionEventListIndex)) :jm_add _motionGestureEvent))
                    ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                    (var _logUtil (LogUtil/jm_getInstance))
                    (var _commonStrings (CommonStrings/jm_getInstance))
                    (JR/invoke _logUtil :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_PROCESS) _e)))))))
            
(set jm_onScrolledMotionGestureEvent (fn jm_onScrolledMotionGestureEvent [this _motionGestureEvent]
                (JR/invoke (((this :f_globals) :f_scrollingMotionEventListOfList) ((this :f_globals) :f_inUseScrollingMotionEventListIndex)) :jm_add _motionGestureEvent)))

(set jproto (table/setproto @{:java-type "MouseBaseMotionGestureEventListener" :java-interfaces [] :jm_onMotionGestureEvent jm_onMotionGestureEvent :types_jm_onMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onMotionGestureEvent_1 jm_onMotionGestureEvent :jm_onScrolledMotionGestureEvent jm_onScrolledMotionGestureEvent :types_jm_onScrolledMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onScrolledMotionGestureEvent_1 jm_onScrolledMotionGestureEvent} GDMotionGestureEventListener/jproto))

] (eval jform jenv_MouseBaseMotionGestureEventListener))
(JR/mergeClass (curenv) jenv_MouseBaseMotionGestureEventListener "MouseBaseMotionGestureEventListener/")

    
(set jm_createSpecialAnimationImageResources (fn jm_createSpecialAnimationImageResources [this]
    (label jreturn
        (try
            (do
            (return jreturn (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources/jm_getInstanceOrCreate)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources") this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (return jreturn nil))))
    
(set jm_createSpecialAnimationTouchImageResources (fn jm_createSpecialAnimationTouchImageResources [this]
    (label jreturn
        (try
            (do
            (return jreturn (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources/jm_getInstanceOrCreate)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources") this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (return jreturn nil))))
    
(set jm_createSpecialAnimationGDResources (fn jm_createSpecialAnimationGDResources [this]
    (label jreturn
        (try
            (do
            (return jreturn (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources/jm_getInstanceOrCreate)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (return jreturn nil))))
    
(set jm_createGlobalSpecialAnimationImageResources (fn jm_createGlobalSpecialAnimationImageResources [this]
    (label jreturn
        (try
            (do
            (return jreturn (GDGlobalSpecialAnimationImageResources/jm_getInstanceOrCreate)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) "GDGlobalSpecialAnimationImageResources") this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (return jreturn nil))))
    
(set jm_createGlobalsSpecialAnimationGDResources (fn jm_createGlobalsSpecialAnimationGDResources [this]
    (label jreturn
        (try
            (do
            (return jreturn (GDGlobalsGDResources/jm_getInstanceOrCreate)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (return jreturn nil))))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder" :f_nullUtil nil :f_arrayUtil nil :f_pointFactory nil :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_gameTickDisplayInfoSingleton nil :f_smallIntegerSingletonFactory nil :f_gameGlobalsFactory nil :f_objectStrings nil :f_gdNodeStatsFactory nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_gdGlobalsObjectsFactory nil :f_gdObjectsFactory nil} jproto))
    (label jreturn
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_objectStrings (GDObjectStrings/jm_getInstance))
    (put this :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
    (put this :f_gdGlobalsObjectsFactory (GDGlobalsGDObjectsFactory/jm_getInstance))
    (put this :f_gdObjectsFactory (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory/jm_getInstance))
        (var _scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
        (var _scaleLayout 1)
        (var _scaleTouchButtons (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale 1.0 1.0 1.0))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonStrings) :f_START)) :jm_append ":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ") :jm_appendfloat _scale) :jm_toString) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        nil
        (set ((this :f_globals) :f_eventListenerInterfaceLastPoint) (MouseBaseMotionGestureEventListener/jnew_0))
        (set ((this :f_globals) :f_lastPointGDNode) (let [janonymousThis (GDNode/jnew_1 (JR/i32 (- 21310)))] (put janonymousThis :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                (return jreturn true)))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) janonymousThis))
        (set ((this :f_globals) :f_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>) (let [janonymousThis (GDNode/jnew_1 (JR/i32 (- 22392)))] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                (return jreturn (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processReleased_0 (fn [janonymousThis ]
    (label jreturn
                (return jreturn (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>)) :jm_processReleased))))) (put janonymousThis :jm_processReleased (get janonymousThis :jm_processReleased_0)) janonymousThis))
        (var _externalEventNodes nil)
        (var _externalLayoutNodes nil)
        (var _externalActionNodes nil)
        (var _externalConditionNodes nil)
        (var _externalOtherEventNodes nil)
        (var _externalObjectEventNodes nil)
        (var _actionNodes nil)
        (var _conditionNodes nil)
        (var _otherEventNodes nil)
        (var _objectEventNodes nil)
        (var _nodeArray ((this :f_gameGlobals) :f_nodeArray))
        (var _size (length _nodeArray))
        (var _globalImageResources (JR/invoke this :jm_createGlobalSpecialAnimationImageResources))
        (var _imageResources (JR/invoke this :jm_createSpecialAnimationImageResources))
        (var _touchImageResources (JR/invoke this :jm_createSpecialAnimationTouchImageResources))
        (var _globalResources (JR/invoke this :jm_createGlobalsSpecialAnimationGDResources))
        (var _resources (JR/invoke this :jm_createSpecialAnimationGDResources))
        (set _externalEventNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes/jm_getInstance))
        (set _externalLayoutNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes/jm_getInstance))
        (set _externalActionNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes/jm_getInstance))
        (set _externalConditionNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes/jm_getInstance))
        (set _externalOtherEventNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes/jm_getInstance))
        (set _externalObjectEventNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes/jm_getInstance))
        (set _actionNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes/jm_getInstance))
        (set _conditionNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes/jm_getInstance))
        (set _otherEventNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes/jm_getInstance))
        (set _objectEventNodes (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes/jm_getInstance))
        (try
            (do
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance/jm_getInstance) :jm_init _imageResources _resources))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (JR/invoke this :jm_build)
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR)))
    this))
    
(set jm_build (fn jm_build [this]
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_PROCESS))
            (var _scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
            (var _scaleLayout 1)
            (var _scaleTouchButtons (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale 1.0 1.0 1.0))
            (var _tempGameLayerUtil (TempGameLayerUtil/jm_getInstance))
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[717]),2)) - 65536"/><xsl:text>)) :jm_process)
            (if (nil? (((this :f_globals) :f_anyKeyProcessorArray) 0))
                (do
                (set (((this :f_globals) :f_anyKeyProcessorArray) 0) (GameInputProcessor/jm_getInstance))))
            (GameInputProcessorUtil/jm_init ((this :f_globals) :f_inputProcessorArray))
            (GameInputProcessorUtil/jm_init ((this :f_globals) :f_unmappedInputProcessorArray))
            (JR/invoke (this :f_logUtil) :jm_putF "DepartScene - completed newCanvas is now false" this ((this :f_commonStrings) :f_PROCESS))
            (set ((this :f_gameGlobalsFactory) :f_newCanvas) false)
            (set (((this :f_globals) :f_eventListenerInterfaceLastPoint) :f_initialized) true))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_PROCESS) _e))))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_PROCESS))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder" :java-interfaces [] :jm_createSpecialAnimationImageResources jm_createSpecialAnimationImageResources :jm_createSpecialAnimationImageResources_0 jm_createSpecialAnimationImageResources :jm_createSpecialAnimationTouchImageResources jm_createSpecialAnimationTouchImageResources :jm_createSpecialAnimationTouchImageResources_0 jm_createSpecialAnimationTouchImageResources :jm_createSpecialAnimationGDResources jm_createSpecialAnimationGDResources :jm_createSpecialAnimationGDResources_0 jm_createSpecialAnimationGDResources :jm_createGlobalSpecialAnimationImageResources jm_createGlobalSpecialAnimationImageResources :jm_createGlobalSpecialAnimationImageResources_0 jm_createGlobalSpecialAnimationImageResources :jm_createGlobalsSpecialAnimationGDResources jm_createGlobalsSpecialAnimationGDResources :jm_createGlobalsSpecialAnimationGDResources_0 jm_createGlobalsSpecialAnimationGDResources :jm_build jm_build :jm_build_0 jm_build} SpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[2]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
