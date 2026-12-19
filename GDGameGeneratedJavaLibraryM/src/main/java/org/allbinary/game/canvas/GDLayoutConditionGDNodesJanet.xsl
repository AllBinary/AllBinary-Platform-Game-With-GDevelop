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
<xsl:variable name="id0" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($conditions[6]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($conditions[7]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($conditions[8]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($conditions[9]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($conditions[10]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($conditions[11]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($conditions[12]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($conditions[13]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($conditions[14]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($conditions[15]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($conditions[17]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($conditions[18]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($conditions[19]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($conditions[20]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($conditions[21]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($conditions[22]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($conditions[23]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($conditions[24]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($conditions[26]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($conditions[28]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($conditions[30]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($conditions[31]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($conditions[33]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($conditions[34]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($conditions[35]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($conditions[36]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($conditions[37]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($conditions[38]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($conditions[39]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($conditions[41]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($conditions[43]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($conditions[44]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($conditions[45]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($conditions[46]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($conditions[47]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($conditions[48]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($conditions[49]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($conditions[50]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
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
(defn- Canvas/jstatic_LEFT [&amp; args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_LEFT" args))
(defn- Canvas/jstatic_RIGHT [&amp; args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_RIGHT" args))
(defn- Canvas/jstatic_KEY_NUM0 [&amp; args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM0" args))
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GDRGameInputProcessor/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/GDRGameInputProcessor" "jnew_0" args))
(defn- GameInputProcessor/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/GameInputProcessor" "jnew_0" args))
(defn- InputFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/InputFactory" "jm_getInstance" args))
(defn- GDNode/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNode" "jnew_1" args))
(defn- GDNodeUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeUtil" "jm_getInstance" args))
(defn- GDNodeStatsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeStatsFactory" "jm_getInstance" args))
(defn- GroupLayerManagerListener/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" "jm_getInstance" args))
(defn- GDObjectStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDObjectStrings" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- TouchScreenFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/button/TouchScreenFactory" "jm_getInstance" args))
(defn- RectangleCollisionUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/math/RectangleCollisionUtil" "jm_getInstance" args))
(defn- NullRunnable/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/thread/NullRunnable" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- GDBehaviorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- ABRunnable/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/thread/ABRunnable" "jnew_0" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Runnable :as Runnable)
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))
(defn- GD0SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GD0SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD0GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "./GD0GDObjectsFactory" "jm_getInstance" args))
(defn- GD0SpecialAnimationImageResources/jm_getInstance [&amp; args] (JR/call jfile "./GD0SpecialAnimationImageResources" "jm_getInstance" args))
(defn- GD0SpecialAnimationGDResources/jm_getInstance [&amp; args] (JR/call jfile "./GD0SpecialAnimationGDResources" "jm_getInstance" args))
(defn- GD0LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD0LayoutUtil" "jm_getInstance" args))

#LayoutCondition name=Phase1
# Java class GD0SpecialAnimationConditionGDNodes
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
    (var this (JR/constructorTable @{:jclass "GD0SpecialAnimationConditionGDNodes" :jname "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes" :f_nullUtil nil :f_arrayUtil nil :f_stringUtil nil :f_EMPTY_STRING nil :f_touchScreenFactory nil :f_touchMotionGestureFactory nil :f_rectangleCollisionUtil nil :f_smallIntegerSingletonFactory nil :f_groupLayerManagerListener nil :f_gameGlobalsFactory nil :f_gdNodes nil :f_objectStrings nil :f_gdNodeStatsFactory nil :f_gameTickTimeDelayHelper nil :f_gameTickDisplayInfoSingleton nil :f_gdBehaviorUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_gdObjectsFactory nil :f_imageResources nil :f_resources nil} jproto))
    (label jreturn
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_EMPTY_STRING ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_touchScreenFactory (TouchScreenFactory/jm_getInstance))
    (put this :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
    (put this :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_groupLayerManagerListener (GroupLayerManagerListener/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gdNodes (JR/invoke (GDNodeUtil/jm_getInstance) :jm_getOrCreateInstance 0))
    (put this :f_objectStrings (GDObjectStrings/jm_getInstance))
    (put this :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_gdBehaviorUtil (GDBehaviorUtil/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_globals (GD0SpecialAnimationGlobals/jm_getInstance))
    (put this :f_gdObjectsFactory (GD0GDObjectsFactory/jm_getInstance))
    (put this :f_imageResources (GD0SpecialAnimationImageResources/jm_getInstance))
    (put this :f_resources (GD0SpecialAnimationGDResources/jm_getInstance))
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (var _scale ((GD0LayoutUtil/jm_getInstance) :f_scale))
            (var _scaleLayout 1)
            (var _scaleTouchButtons 1.0)
            (var _NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id0"/><xsl:text>)] (put janonymousThis :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if ((this :f_gameGlobalsFactory) :f_newCanvas)
                        (do
                        (JR/invoke (this :f_logUtil) :jm_putF (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>) this ((this :f_commonStrings) :f_PROCESS))
                        (return jreturn true)))
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id1"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_invader1Count) 9)
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (if (&lt; ((this :f_globals) :f_invader1Count) 9)
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id2"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_invader1Count) 9)
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (if (&lt; ((this :f_globals) :f_invader1Count) 9)
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id3"/><xsl:text>)] (put janonymousThis :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[4])"/><xsl:text> - </xsl:text><xsl:value-of select="$id3"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,=,-1,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (if (= ((this :f_gameGlobals) :f_controlsTimeoutTime) (- 1))
                        (do
                        (set _result true))
                        (do
                        nil))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processIndex_1 (fn [janonymousThis _index]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processIndexStats _index)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processIndex (get janonymousThis :jm_processIndex_1)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id3"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id4"/><xsl:text>)] (put janonymousThis :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[5])"/><xsl:text> - </xsl:text><xsl:value-of select="$id4"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (if (&lt; ((this :f_gameGlobals) :f_controlsTimeoutTime) (JR/i32 (- ((janonymousThis :f_gameTickTimeDelayHelper) :f_startTime) 3000)))
                        (do
                        (set _result true))
                        (do
                        nil))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processIndex_1 (fn [janonymousThis _index]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processIndexStats _index)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processIndex (get janonymousThis :jm_processIndex_1)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id4"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id5"/><xsl:text>)] (put janonymousThis :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_resources (GD0SpecialAnimationGDResources/jm_getInstance)) (put janonymousThis :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id6"/><xsl:text> position=7 type=BuiltinCommonInstructions::Standard disable=") (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[6])"/><xsl:text> - </xsl:text><xsl:value-of select="$id5"/><xsl:text> type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (set (((this :f_globals) :f_InvaderTimerTimeDelayHelper) :f_delay) (JR/idiv (JR/i32 (* 1000 (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_delayNominator)))) (JR/invoke (this :f_gdUtil) :jm_GlobalVariable ((this :f_gameGlobals) :f_defaultDenominator))))
                    (if (JR/invoke ((this :f_globals) :f_InvaderTimerTimeDelayHelper) :jm_isTime ((this :f_gameTickTimeDelayHelper) :f_startTime))
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id5"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id7"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[7])"/><xsl:text> - </xsl:text><xsl:value-of select="$id7"/><xsl:text> type=BuiltinCommonInstructions::And parameters=") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result true)
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) :jm_process))
                        (do
                        (set _result false)))
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>)) :jm_process))
                        (do
                        (set _result false)))
                    (if _result
                        (do
                        (JR/invoke this :jm_processSub)))
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (var _result true)
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput))
                        (do
                        (set _result false)))
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput))
                        (do
                        (set _result false)))
                    (if _result
                        (do
                        (JR/invoke this :jm_processMotionSub _motionGestureEvent _lastMotionGestureInput)))
                    (return jreturn _result)))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (var _result true)
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) :jm_processGD _gameLayerArray))
                        (do
                        (set _result false)))
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>)) :jm_processGD _gameLayerArray))
                        (do
                        (set _result false)))
                    (if _result
                        (do
                        (JR/invoke this :jm_processArraySub _gameLayerArray)))
                    (return jreturn _result)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processSub_0 (fn [janonymousThis ]
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)) :jm_processCreate)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)) :jm_process)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)) :jm_processEnd))) (put janonymousThis :jm_processSub (get janonymousThis :jm_processSub_0)) (put janonymousThis :jm_processMotionSub_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)) :jm_processCreate)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)) :jm_processEnd))) (put janonymousThis :jm_processMotionSub (get janonymousThis :jm_processMotionSub_2)) (put janonymousThis :jm_processArraySub_1 (fn [janonymousThis _gameLayerArray]
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)) :jm_processGD _gameLayerArray)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)) :jm_processEnd))) (put janonymousThis :jm_processArraySub (get janonymousThis :jm_processArraySub_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id7"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id8"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[8])"/><xsl:text> - </xsl:text><xsl:value-of select="$id8"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_bombCount) (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_BOMB_MAX)))
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (var _Invader1GDGameLayer (_gameLayerArray 4))
                        (var _Invader1 (_Invader1GDGameLayer :f_gdObject))
                        (if (&lt; ((this :f_globals) :f_bombCount) (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_BOMB_MAX)))
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id8"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id9"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[9])"/><xsl:text> - </xsl:text><xsl:value-of select="$id9"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_randomValue) (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_bombFrequency)))
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (var _Invader1GDGameLayer (_gameLayerArray 4))
                        (var _Invader1 (_Invader1GDGameLayer :f_gdObject))
                        (if (&lt; ((this :f_globals) :f_randomValue) (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_bombFrequency)))
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id9"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id12"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[10])"/><xsl:text> - </xsl:text><xsl:value-of select="$id12"/><xsl:text> type=BuiltinCommonInstructions::And parameters=") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result true)
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)) :jm_process))
                        (do
                        (set _result false)))
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)) :jm_process))
                        (do
                        (set _result false)))
                    (if _result
                        (do
                        (JR/invoke this :jm_processSub)))
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (var _result true)
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput))
                        (do
                        (set _result false)))
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput))
                        (do
                        (set _result false)))
                    (if _result
                        (do
                        (JR/invoke this :jm_processMotionSub _motionGestureEvent _lastMotionGestureInput)))
                    (return jreturn _result)))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (var _result true)
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)) :jm_processGD _gameLayerArray))
                        (do
                        (set _result false)))
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)) :jm_processGD _gameLayerArray))
                        (do
                        (set _result false)))
                    (if _result
                        (do
                        (JR/invoke this :jm_processArraySub _gameLayerArray)))
                    (return jreturn _result)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processSub_0 (fn [janonymousThis ]
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) :jm_processCreate)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)) :jm_process)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) :jm_processEnd))) (put janonymousThis :jm_processSub (get janonymousThis :jm_processSub_0)) (put janonymousThis :jm_processMotionSub_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) :jm_processCreate)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) :jm_processEnd))) (put janonymousThis :jm_processMotionSub (get janonymousThis :jm_processMotionSub_2)) (put janonymousThis :jm_processArraySub_1 (fn [janonymousThis _gameLayerArray]
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)) :jm_processGD _gameLayerArray)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) :jm_processEnd))) (put janonymousThis :jm_processArraySub (get janonymousThis :jm_processArraySub_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id12"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id13"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[11])"/><xsl:text> - </xsl:text><xsl:value-of select="$id13"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_bombCount) (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_BOMB_MAX)))
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (var _Invader2GDGameLayer (_gameLayerArray 5))
                        (var _Invader2 (_Invader2GDGameLayer :f_gdObject))
                        (if (&lt; ((this :f_globals) :f_bombCount) (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_BOMB_MAX)))
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id13"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id14"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[12])"/><xsl:text> - </xsl:text><xsl:value-of select="$id14"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_randomValue) (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_bombFrequency)))
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (var _Invader2GDGameLayer (_gameLayerArray 5))
                        (var _Invader2 (_Invader2GDGameLayer :f_gdObject))
                        (if (&lt; ((this :f_globals) :f_randomValue) (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_bombFrequency)))
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id14"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id17"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[13])"/><xsl:text> - </xsl:text><xsl:value-of select="$id17"/><xsl:text> type=BuiltinCommonInstructions::And parameters=") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result true)
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)) :jm_process))
                        (do
                        (set _result false)))
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)) :jm_process))
                        (do
                        (set _result false)))
                    (if _result
                        (do
                        (JR/invoke this :jm_processSub)))
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (var _result true)
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput))
                        (do
                        (set _result false)))
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput))
                        (do
                        (set _result false)))
                    (if _result
                        (do
                        (JR/invoke this :jm_processMotionSub _motionGestureEvent _lastMotionGestureInput)))
                    (return jreturn _result)))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (var _result true)
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)) :jm_processGD _gameLayerArray))
                        (do
                        (set _result false)))
                    (if (not (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)) :jm_processGD _gameLayerArray))
                        (do
                        (set _result false)))
                    (if _result
                        (do
                        (JR/invoke this :jm_processArraySub _gameLayerArray)))
                    (return jreturn _result)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processSub_0 (fn [janonymousThis ]
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) :jm_processCreate)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)) :jm_process)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)) :jm_process)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) :jm_processEnd))) (put janonymousThis :jm_processSub (get janonymousThis :jm_processSub_0)) (put janonymousThis :jm_processMotionSub_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) :jm_processCreate)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) :jm_processEnd))) (put janonymousThis :jm_processMotionSub (get janonymousThis :jm_processMotionSub_2)) (put janonymousThis :jm_processArraySub_1 (fn [janonymousThis _gameLayerArray]
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) :jm_processGD ((this :f_gameGlobals) :f_tempGameLayerArray))
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)) :jm_processGD _gameLayerArray)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)) :jm_processGD _gameLayerArray)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) :jm_processEnd))) (put janonymousThis :jm_processArraySub (get janonymousThis :jm_processArraySub_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id17"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id18"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[14])"/><xsl:text> - </xsl:text><xsl:value-of select="$id18"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_bombCount) (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_BOMB_MAX)))
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (var _Invader3GDGameLayer (_gameLayerArray 6))
                        (var _Invader3 (_Invader3GDGameLayer :f_gdObject))
                        (if (&lt; ((this :f_globals) :f_bombCount) (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_BOMB_MAX)))
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id18"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id19"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[15])"/><xsl:text> - </xsl:text><xsl:value-of select="$id19"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_randomValue) (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_bombFrequency)))
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (var _Invader3GDGameLayer (_gameLayerArray 6))
                        (var _Invader3 (_Invader3GDGameLayer :f_gdObject))
                        (if (&lt; ((this :f_globals) :f_randomValue) (JR/invoke (this :f_gdUtil) :jm_Variable ((this :f_globals) :f_bombFrequency)))
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id19"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id23"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[16])"/><xsl:text> - </xsl:text><xsl:value-of select="$id23"/><xsl:text> type=PosX parameters=Enemy,&lt;,60,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (var _EnemyGDGameLayer (_gameLayerArray 0))
                        (var _Enemy (_EnemyGDGameLayer :f_gdObject))
                        (if (&lt; (JR/invoke _EnemyGDGameLayer :jm_getXP) 60)
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id23"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id24"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[17])"/><xsl:text> - </xsl:text><xsl:value-of select="$id24"/><xsl:text> type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&gt; ((this :f_globals) :f_delayNominator) 0.1)
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (var _EnemyGDGameLayer (_gameLayerArray 0))
                        (var _Enemy (_EnemyGDGameLayer :f_gdObject))
                        (if (&gt; ((this :f_globals) :f_delayNominator) 0.1)
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id24"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id25"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[18])"/><xsl:text> - </xsl:text><xsl:value-of select="$id25"/><xsl:text> type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (var _EnemyGDGameLayer (_gameLayerArray 0))
                        (var _Enemy (_EnemyGDGameLayer :f_gdObject))
                        (if (&gt; (JR/invoke _EnemyGDGameLayer :jm_getXP) (JR/invoke (this :f_gdUtil) :jm_SceneWindowWidth))
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id25"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id26"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[19])"/><xsl:text> - </xsl:text><xsl:value-of select="$id26"/><xsl:text> type=CollisionNP parameters=Enemy,Base,,,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _EnemySize2 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_size))
                    (do
                        (var _EnemyIndex2 0)
                        (while (&lt; _EnemyIndex2 _EnemySize2)
                            (do
                        (var _gdGameLayerList2 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_get _EnemyIndex2))
                        (var _gdGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
                        (var _index2 0)
                        (do
                            (while (&lt; _index2 (JR/invoke _gdGameLayerList2 :jm_size))
                                (do
                            (var _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index2))
                            (var _index 0)
                            (do
                                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                                    (do
                                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                                (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                                    (do
                                    (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                        (do
                                        (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                        (return jreturn _result)))
                                    (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                    (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                                    (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                    (set (((this :f_gameGlobals) :f_tempGameLayerArray) 44) _gameLayer)
                                    (set _result true)))
                                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                    (do
                                    (set _index (JR/i32 (- _index 1)))))
                                (set _index (JR/i32 (+ _index 1))))))
                            (if (&gt; _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                                (do
                                (set _index2 (JR/i32 (- _index2 1)))))
                            (set _index2 (JR/i32 (+ _index2 1)))))))
                            (do (set _EnemyIndex2 (JR/i32 (+ _EnemyIndex2 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processIndex_1 (fn [janonymousThis _index3]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _EnemySize2 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_size))
                    (do
                        (var _EnemyIndex2 0)
                        (while (&lt; _EnemyIndex2 _EnemySize2)
                            (do
                        (var _gdGameLayerList2 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_get _EnemyIndex2))
                        (var _gdGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
                        (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index3))
                        (var _index 0)
                        (do
                            (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                                (do
                            (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                            (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                                (do
                                (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                    (do
                                    (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                    (return jreturn _result)))
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 44) _gameLayer)
                                (set _result true)))
                            (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                (do
                                (set _index (JR/i32 (- _index 1)))))
                            (set _index (JR/i32 (+ _index 1)))))))
                            (do (set _EnemyIndex2 (JR/i32 (+ _EnemyIndex2 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_processIndex (get janonymousThis :jm_processIndex_1)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (var _result false)
                    (try
                        (do
                        (var _BaseGDGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
                        (if (= (JR/invoke _BaseGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _BaseGDGameLayer25 (JR/invoke _BaseGDGameLayerList :jm_get 0))
                        (var _Base25 (_BaseGDGameLayer25 :f_gdObject))
                        (var _sizeG (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_size))
                        (do
                            (var _indexG 0)
                            (while (&lt; _indexG _sizeG)
                                (do
                            (var _EnemyGDGameLayerList (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_get _indexG))
                            (if (= (JR/invoke _EnemyGDGameLayerList :jm_size) 0)
                                (do
                                (return jreturn false)))
                            (var _EnemyGDGameLayer (JR/invoke _EnemyGDGameLayerList :jm_get 0))
                            (var _Enemy (_EnemyGDGameLayer :f_gdObject))
                            (if (JR/invoke (JR/invoke _BaseGDGameLayer25 :jm_getCollidableInferface) :jm_isCollision _BaseGDGameLayer25 _EnemyGDGameLayer)
                                (do
                                (if (JR/invoke _BaseGDGameLayer25 :jm_isDestroyed)
                                    (do
                                    (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>) " GD Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                    (return jreturn _result)))
                                (set (_gameLayerArray 0) _EnemyGDGameLayer)
                                (set (_gameLayerArray 44) _BaseGDGameLayer25)
                                (set _result true))))
                                (do (set _indexG (JR/i32 (+ _indexG 1)))))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn _result)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id26"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id27"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[20])"/><xsl:text> - </xsl:text><xsl:value-of select="$id27"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,3,: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_enemyCount) 3)
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (if (&lt; ((this :f_globals) :f_enemyCount) 3)
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id27"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id28"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[21])"/><xsl:text> - </xsl:text><xsl:value-of select="$id28"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,7,: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_enemyCount) 7)
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (if (&lt; ((this :f_globals) :f_enemyCount) 7)
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id28"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id29"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[22])"/><xsl:text> - </xsl:text><xsl:value-of select="$id29"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,12,: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_enemyCount) 12)
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (if (&lt; ((this :f_globals) :f_enemyCount) 12)
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id29"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id30"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[23])"/><xsl:text> - </xsl:text><xsl:value-of select="$id30"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,18,: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_enemyCount) 18)
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (if (&lt; ((this :f_globals) :f_enemyCount) 18)
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id30"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id31"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[24])"/><xsl:text> - </xsl:text><xsl:value-of select="$id31"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,23,: ") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if (&lt; ((this :f_globals) :f_enemyCount) 23)
                        (do
                        (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                        (return jreturn true)))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (if (&lt; ((this :f_globals) :f_enemyCount) 23)
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id31"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id32"/><xsl:text>)] (put janonymousThis :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[25])"/><xsl:text> - </xsl:text><xsl:value-of select="$id32"/><xsl:text> type=SourisBouton parameters=,Left,") (put janonymousThis :f_released true) (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) :jm_process)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>)) :jm_process)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)) :jm_process)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>)) :jm_process)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>)) :jm_process)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>)) :jm_process)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>)) :jm_process)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>)) :jm_process)
                    (return jreturn true)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (if (= (JR/invoke _motionGestureEvent :jm_getMotionGesture) ((this :f_touchMotionGestureFactory) :f_RELEASED))
                        (do
                        (set (this :f_released) true)
                        (return jreturn false)))
                    (if (= (JR/invoke _motionGestureEvent :jm_getMotionGesture) ((this :f_touchMotionGestureFactory) :f_PRESSED))
                        (do
                        (set (this :f_released) false)))
                    (if (this :f_released)
                        (do
                        (return jreturn false)))
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (return jreturn true)))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processReleased_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invoke this :jm_processReleasedStats)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) :jm_processReleased)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>)) :jm_processReleased)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)) :jm_processReleased)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>)) :jm_processReleased)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>)) :jm_processReleased)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>)) :jm_processReleased)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>)) :jm_processReleased)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>)) :jm_processReleased)
                    (return jreturn true)))) (put janonymousThis :jm_processReleased (get janonymousThis :jm_processReleased_0)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id32"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id41"/><xsl:text>)] (put janonymousThis :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance)) (put janonymousThis :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id41"/><xsl:text> type=SourisSurObjet parameters=Left,,yes,,") (put janonymousThis :f_runnable (let [janonymousThis (ABRunnable/jnew_0)] (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_logUtil (LogUtil/jm_getInstance)) (put janonymousThis :f_commonStrings (CommonStrings/jm_getInstance)) (put janonymousThis :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :jm_run_0 (fn [janonymousThis ]
                        (try
                            (do
                            (JR/invoke (this :f_gdNodeStatsFactory) :jm_push 0 </xsl:text><xsl:value-of select="$id41"/><xsl:text>)
                            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)) :jm_process)
                            (JR/invoke (this :f_gdNodeStatsFactory) :jm_push 1 </xsl:text><xsl:value-of select="$id41"/><xsl:text>))
                            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                            (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) "Runnable") this ((this :f_commonStrings) :f_RUN) _e)))))) (put janonymousThis :jm_run (get janonymousThis :jm_run_0)) janonymousThis)) (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (set (this :f_currentRunnable) (this :f_runnable))
                    (return jreturn true)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (var _size (JR/invoke ((this :f_globals) :f_LeftGDGameLayerList) :jm_size))
                    (var _gameLayer nil)
                    (do
                        (var _index 0)
                        (while (&lt; _index _size)
                            (do
                        (set _gameLayer (JR/invoke ((this :f_globals) :f_LeftGDGameLayerList) :jm_get _index))
                        (var _point (JR/invoke _motionGestureEvent :jm_getCurrentPoint))
                        (if (JR/invoke (this :f_rectangleCollisionUtil) :jm_isInside (JR/invoke _gameLayer :jm_getXP) (JR/i32 (- (JR/invoke _gameLayer :jm_getYP) 2)) (JR/invoke _gameLayer :jm_getX2) (JR/add (JR/invoke _gameLayer :jm_getY2) 2 true) (JR/invoke _point :jm_getX) (JR/invoke _point :jm_getY))
                            (do
                            (if (= _lastMotionGestureInput ((this :f_touchMotionGestureFactory) :f_PRESSED))
                                (do
                                (return jreturn (JR/invoke this :jm_process)))
                                (if (= _lastMotionGestureInput ((this :f_touchMotionGestureFactory) :f_RELEASED))
                                (do
                                (JR/invoke this :jm_processReleased)))))
                            (do
                            (JR/invoke this :jm_processReleased))))
                            (do (set _index (JR/i32 (+ _index 1))))))
                    (return jreturn false)))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processReleased_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processReleasedStats)
                    (if (not= (this :f_currentRunnable) (NullRunnable/jm_getInstance))
                        (do
                        (set (this :f_currentRunnable) (NullRunnable/jm_getInstance))
                        (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)) :jm_processReleased))
                        (do
                        nil))
                    (return jreturn true)))) (put janonymousThis :jm_processReleased (get janonymousThis :jm_processReleased_0)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id41"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)
            (JR/invoke ((this :f_gdNodes) :f_runnableList) :jm_add (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)))
            (var _NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id43"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[27])"/><xsl:text> - </xsl:text><xsl:value-of select="$id43"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _size (JR/invoke ((this :f_globals) :f_ShipGDGameLayerList) :jm_size))
                    (var _ShipGDGameLayer nil)
                    (var _Ship nil)
                    (do
                        (var _index 0)
                        (while (&lt; _index _size)
                            (do
                        (set _ShipGDGameLayer (JR/invoke ((this :f_globals) :f_ShipGDGameLayerList) :jm_get _index))
                        (set _Ship (_ShipGDGameLayer :f_gdObject))
                        (if (&gt; (JR/invoke _ShipGDGameLayer :jm_getXP) 50)
                            (do
                            (return jreturn true))))
                            (do (set _index (JR/i32 (+ _index 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (if true
                            (do
                            (error (JR/newException "RuntimeException")))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id43"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id44"/><xsl:text>)] (put janonymousThis :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance)) (put janonymousThis :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[28])"/><xsl:text> - </xsl:text><xsl:value-of select="$id44"/><xsl:text> type=SourisSurObjet parameters=Right,,yes,,") (put janonymousThis :f_runnable (let [janonymousThis (ABRunnable/jnew_0)] (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_logUtil (LogUtil/jm_getInstance)) (put janonymousThis :f_commonStrings (CommonStrings/jm_getInstance)) (put janonymousThis :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :jm_run_0 (fn [janonymousThis ]
                        (try
                            (do
                            (JR/invoke (this :f_gdNodeStatsFactory) :jm_push 0 </xsl:text><xsl:value-of select="$id44"/><xsl:text>)
                            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)) :jm_process)
                            (JR/invoke (this :f_gdNodeStatsFactory) :jm_push 1 </xsl:text><xsl:value-of select="$id44"/><xsl:text>))
                            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                            (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) "Runnable") this ((this :f_commonStrings) :f_RUN) _e)))))) (put janonymousThis :jm_run (get janonymousThis :jm_run_0)) janonymousThis)) (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (set (this :f_currentRunnable) (this :f_runnable))
                    (return jreturn true)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (var _size (JR/invoke ((this :f_globals) :f_RightGDGameLayerList) :jm_size))
                    (var _gameLayer nil)
                    (do
                        (var _index 0)
                        (while (&lt; _index _size)
                            (do
                        (set _gameLayer (JR/invoke ((this :f_globals) :f_RightGDGameLayerList) :jm_get _index))
                        (var _point (JR/invoke _motionGestureEvent :jm_getCurrentPoint))
                        (if (JR/invoke (this :f_rectangleCollisionUtil) :jm_isInside (JR/invoke _gameLayer :jm_getXP) (JR/i32 (- (JR/invoke _gameLayer :jm_getYP) 2)) (JR/invoke _gameLayer :jm_getX2) (JR/add (JR/invoke _gameLayer :jm_getY2) 2 true) (JR/invoke _point :jm_getX) (JR/invoke _point :jm_getY))
                            (do
                            (if (= _lastMotionGestureInput ((this :f_touchMotionGestureFactory) :f_PRESSED))
                                (do
                                (return jreturn (JR/invoke this :jm_process)))
                                (if (= _lastMotionGestureInput ((this :f_touchMotionGestureFactory) :f_RELEASED))
                                (do
                                (JR/invoke this :jm_processReleased)))))
                            (do
                            (JR/invoke this :jm_processReleased))))
                            (do (set _index (JR/i32 (+ _index 1))))))
                    (return jreturn false)))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processReleased_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processReleasedStats)
                    (if (not= (this :f_currentRunnable) (NullRunnable/jm_getInstance))
                        (do
                        (set (this :f_currentRunnable) (NullRunnable/jm_getInstance))
                        (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)) :jm_processReleased))
                        (do
                        nil))
                    (return jreturn true)))) (put janonymousThis :jm_processReleased (get janonymousThis :jm_processReleased_0)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id44"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)
            (JR/invoke ((this :f_gdNodes) :f_runnableList) :jm_add (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)))
            (var _NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id46"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[29])"/><xsl:text> - </xsl:text><xsl:value-of select="$id46"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _size (JR/invoke ((this :f_globals) :f_ShipGDGameLayerList) :jm_size))
                    (var _ShipGDGameLayer nil)
                    (var _Ship nil)
                    (do
                        (var _index 0)
                        (while (&lt; _index _size)
                            (do
                        (set _ShipGDGameLayer (JR/invoke ((this :f_globals) :f_ShipGDGameLayerList) :jm_get _index))
                        (set _Ship (_ShipGDGameLayer :f_gdObject))
                        (if (&lt; (JR/invoke _ShipGDGameLayer :jm_getXP) (JR/invoke (this :f_gdUtil) :jm_SceneWindowWidth))
                            (do
                            (return jreturn true))))
                            (do (set _index (JR/i32 (+ _index 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (if true
                            (do
                            (error (JR/newException "RuntimeException")))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id46"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id47"/><xsl:text>)] (put janonymousThis :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance)) (put janonymousThis :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[30])"/><xsl:text> - </xsl:text><xsl:value-of select="$id47"/><xsl:text> type=SourisSurObjet parameters=Fire,,yes,,") (put janonymousThis :f_runnable (let [janonymousThis (ABRunnable/jnew_0)] (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_logUtil (LogUtil/jm_getInstance)) (put janonymousThis :f_commonStrings (CommonStrings/jm_getInstance)) (put janonymousThis :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :jm_run_0 (fn [janonymousThis ]
                        (try
                            (do
                            (JR/invoke (this :f_gdNodeStatsFactory) :jm_push 0 </xsl:text><xsl:value-of select="$id47"/><xsl:text>)
                            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)) :jm_process)
                            (JR/invoke (this :f_gdNodeStatsFactory) :jm_push 1 </xsl:text><xsl:value-of select="$id47"/><xsl:text>))
                            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                            (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) "Runnable") this ((this :f_commonStrings) :f_RUN) _e)))))) (put janonymousThis :jm_run (get janonymousThis :jm_run_0)) janonymousThis)) (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (set (this :f_currentRunnable) (this :f_runnable))
                    (return jreturn true)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (var _size (JR/invoke ((this :f_globals) :f_FireGDGameLayerList) :jm_size))
                    (var _gameLayer nil)
                    (do
                        (var _index 0)
                        (while (&lt; _index _size)
                            (do
                        (set _gameLayer (JR/invoke ((this :f_globals) :f_FireGDGameLayerList) :jm_get _index))
                        (var _point (JR/invoke _motionGestureEvent :jm_getCurrentPoint))
                        (if (JR/invoke (this :f_rectangleCollisionUtil) :jm_isInside (JR/invoke _gameLayer :jm_getXP) (JR/i32 (- (JR/invoke _gameLayer :jm_getYP) 2)) (JR/invoke _gameLayer :jm_getX2) (JR/add (JR/invoke _gameLayer :jm_getY2) 2 true) (JR/invoke _point :jm_getX) (JR/invoke _point :jm_getY))
                            (do
                            (if (= _lastMotionGestureInput ((this :f_touchMotionGestureFactory) :f_PRESSED))
                                (do
                                (return jreturn (JR/invoke this :jm_process)))
                                (if (= _lastMotionGestureInput ((this :f_touchMotionGestureFactory) :f_RELEASED))
                                (do
                                (JR/invoke this :jm_processReleased)))))
                            (do
                            (JR/invoke this :jm_processReleased))))
                            (do (set _index (JR/i32 (+ _index 1))))))
                    (return jreturn false)))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processReleased_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processReleasedStats)
                    (if (not= (this :f_currentRunnable) (NullRunnable/jm_getInstance))
                        (do
                        (set (this :f_currentRunnable) (NullRunnable/jm_getInstance))
                        (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)) :jm_processReleased))
                        (do
                        nil))
                    (return jreturn true)))) (put janonymousThis :jm_processReleased (get janonymousThis :jm_processReleased_0)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id47"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)
            (JR/invoke ((this :f_gdNodes) :f_runnableList) :jm_add (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)))
            (var _NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id49"/><xsl:text>)] (put janonymousThis :f_groupLayerManagerListener (GroupLayerManagerListener/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[31])"/><xsl:text> - </xsl:text><xsl:value-of select="$id49"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result (JR/invoke this :jm_processC))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processC_0 (fn [janonymousThis ]
    (label jreturn
                    (var _size (JR/invoke (this :f_groupLayerManagerListener) :jm_getGroupSize ((this :f_globals) :f_BulletGroupInterface)))
                    (if (&lt; _size 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))) (put janonymousThis :jm_processC (get janonymousThis :jm_processC_0)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id49"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id50"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[32])"/><xsl:text> - </xsl:text><xsl:value-of select="$id50"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (JR/invoke (this :f_logUtil) :jm_putF (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) this ((this :f_commonStrings) :f_PROCESS))
                    (set (((this :f_globals) :f_inputProcessorArray) (Canvas/jstatic_LEFT)) (let [janonymousThis (GDRGameInputProcessor/jnew_0)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_hasPressed false) (put janonymousThis :jm_processEvent_2 (fn [janonymousThis _allbinaryLayerManager _gameKeyEvent]
                            (JR/invoke (this :f_releasedGameInputProcessor) :jm_processEvent _allbinaryLayerManager _gameKeyEvent)
                            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>)) :jm_process))) (put janonymousThis :jm_processEvent (get janonymousThis :jm_processEvent_2)) (put janonymousThis :jm_processReleasedEvent_2 (fn [janonymousThis _allbinaryLayerManager _gameKeyEvent]
                            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>)) :jm_processReleased)
                            (JR/invoke (this :f_releasedGameInputProcessor) :jm_processReleasedEvent _allbinaryLayerManager _gameKeyEvent))) (put janonymousThis :jm_processReleasedEvent (get janonymousThis :jm_processReleasedEvent_2)) janonymousThis))
                    (var _size ((InputFactory/jm_getInstance) :f_MAX))
                    (do
                        (var _index 0)
                        (while (&lt; _index _size)
                            (do
                        (if (not= _index (Canvas/jstatic_LEFT))
                            (do
                            (set (((this :f_globals) :f_unmappedInputProcessorArray) _index) (let [janonymousThis (GameInputProcessor/jnew_0)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_hasPressed false) (put janonymousThis :jm_processEvent_2 (fn [janonymousThis _allbinaryLayerManager _gameKeyEvent]
    nil)) (put janonymousThis :jm_processEvent (get janonymousThis :jm_processEvent_2)) (put janonymousThis :jm_processReleasedEvent_2 (fn [janonymousThis _allbinaryLayerManager _gameKeyEvent]
    nil)) (put janonymousThis :jm_processReleasedEvent (get janonymousThis :jm_processReleasedEvent_2)) (put janonymousThis :jm_process_2 (fn [janonymousThis _allbinaryLayerManager _keyAsInteger]
    nil)) (put janonymousThis :jm_process (get janonymousThis :jm_process_2)) (put janonymousThis :jm_processReleased_2 (fn [janonymousThis _allbinaryLayerManager _keyAsInteger]
    nil)) (put janonymousThis :jm_processReleased (get janonymousThis :jm_processReleased_2)) janonymousThis)))))
                            (do (set _index (JR/i32 (+ _index 1))))))
                    (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)) (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id50"/><xsl:text>))
                    (return jreturn true)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id50"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id52"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id52"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[33])"/><xsl:text> - </xsl:text><xsl:value-of select="$id52"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _size (JR/invoke ((this :f_globals) :f_ShipGDGameLayerList) :jm_size))
                    (var _ShipGDGameLayer nil)
                    (var _Ship nil)
                    (do
                        (var _index 0)
                        (while (&lt; _index _size)
                            (do
                        (set _ShipGDGameLayer (JR/invoke ((this :f_globals) :f_ShipGDGameLayerList) :jm_get _index))
                        (set _Ship (_ShipGDGameLayer :f_gdObject))
                        (if (&gt; (JR/invoke _ShipGDGameLayer :jm_getXP) 50)
                            (do
                            (return jreturn true))))
                            (do (set _index (JR/i32 (+ _index 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (if true
                            (do
                            (error (JR/newException "RuntimeException")))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id52"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id53"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id53"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[34])"/><xsl:text> - </xsl:text><xsl:value-of select="$id53"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (JR/invoke (this :f_logUtil) :jm_putF (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id53"/><xsl:text>) this ((this :f_commonStrings) :f_PROCESS))
                    (set (((this :f_globals) :f_inputProcessorArray) (Canvas/jstatic_RIGHT)) (let [janonymousThis (GDRGameInputProcessor/jnew_0)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_hasPressed false) (put janonymousThis :jm_processEvent_2 (fn [janonymousThis _allbinaryLayerManager _gameKeyEvent]
                            (JR/invoke (this :f_releasedGameInputProcessor) :jm_processEvent _allbinaryLayerManager _gameKeyEvent)
                            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)) :jm_process))) (put janonymousThis :jm_processEvent (get janonymousThis :jm_processEvent_2)) (put janonymousThis :jm_processReleasedEvent_2 (fn [janonymousThis _allbinaryLayerManager _gameKeyEvent]
                            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)) :jm_processReleased)
                            (JR/invoke (this :f_releasedGameInputProcessor) :jm_processReleasedEvent _allbinaryLayerManager _gameKeyEvent))) (put janonymousThis :jm_processReleasedEvent (get janonymousThis :jm_processReleasedEvent_2)) janonymousThis))
                    (var _size ((InputFactory/jm_getInstance) :f_MAX))
                    (do
                        (var _index 0)
                        (while (&lt; _index _size)
                            (do
                        (if (not= _index (Canvas/jstatic_RIGHT))
                            (do
                            (set (((this :f_globals) :f_unmappedInputProcessorArray) _index) (let [janonymousThis (GameInputProcessor/jnew_0)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_hasPressed false) (put janonymousThis :jm_processEvent_2 (fn [janonymousThis _allbinaryLayerManager _gameKeyEvent]
    nil)) (put janonymousThis :jm_processEvent (get janonymousThis :jm_processEvent_2)) (put janonymousThis :jm_processReleasedEvent_2 (fn [janonymousThis _allbinaryLayerManager _gameKeyEvent]
    nil)) (put janonymousThis :jm_processReleasedEvent (get janonymousThis :jm_processReleasedEvent_2)) (put janonymousThis :jm_process_2 (fn [janonymousThis _allbinaryLayerManager _keyAsInteger]
    nil)) (put janonymousThis :jm_process (get janonymousThis :jm_process_2)) (put janonymousThis :jm_processReleased_2 (fn [janonymousThis _allbinaryLayerManager _keyAsInteger]
    nil)) (put janonymousThis :jm_processReleased (get janonymousThis :jm_processReleased_2)) janonymousThis)))))
                            (do (set _index (JR/i32 (+ _index 1))))))
                    (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>)) (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id53"/><xsl:text>))
                    (return jreturn true)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id53"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id53"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id55"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id55"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[35])"/><xsl:text> - </xsl:text><xsl:value-of select="$id55"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _size (JR/invoke ((this :f_globals) :f_ShipGDGameLayerList) :jm_size))
                    (var _ShipGDGameLayer nil)
                    (var _Ship nil)
                    (do
                        (var _index 0)
                        (while (&lt; _index _size)
                            (do
                        (set _ShipGDGameLayer (JR/invoke ((this :f_globals) :f_ShipGDGameLayerList) :jm_get _index))
                        (set _Ship (_ShipGDGameLayer :f_gdObject))
                        (if (&lt; (JR/invoke _ShipGDGameLayer :jm_getXP) (JR/i32 (- (JR/invoke (this :f_gdUtil) :jm_SceneWindowWidth) 50)))
                            (do
                            (return jreturn true))))
                            (do (set _index (JR/i32 (+ _index 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (if true
                            (do
                            (error (JR/newException "RuntimeException")))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id55"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id55"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id56"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id56"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[36])"/><xsl:text> - </xsl:text><xsl:value-of select="$id56"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (JR/invoke (this :f_logUtil) :jm_putF (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id56"/><xsl:text>) this ((this :f_commonStrings) :f_PROCESS))
                    (set (((this :f_globals) :f_inputProcessorArray) (Canvas/jstatic_KEY_NUM0)) (let [janonymousThis (GDRGameInputProcessor/jnew_0)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_hasPressed false) (put janonymousThis :jm_processEvent_2 (fn [janonymousThis _allbinaryLayerManager _gameKeyEvent]
                            (JR/invoke (this :f_releasedGameInputProcessor) :jm_processEvent _allbinaryLayerManager _gameKeyEvent)
                            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)) :jm_process))) (put janonymousThis :jm_processEvent (get janonymousThis :jm_processEvent_2)) (put janonymousThis :jm_processReleasedEvent_2 (fn [janonymousThis _allbinaryLayerManager _gameKeyEvent]
                            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)) :jm_processReleased)
                            (JR/invoke (this :f_releasedGameInputProcessor) :jm_processReleasedEvent _allbinaryLayerManager _gameKeyEvent))) (put janonymousThis :jm_processReleasedEvent (get janonymousThis :jm_processReleasedEvent_2)) janonymousThis))
                    (var _size ((InputFactory/jm_getInstance) :f_MAX))
                    (do
                        (var _index 0)
                        (while (&lt; _index _size)
                            (do
                        (if (not= _index (Canvas/jstatic_KEY_NUM0))
                            (do
                            (set (((this :f_globals) :f_unmappedInputProcessorArray) _index) (let [janonymousThis (GameInputProcessor/jnew_0)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_hasPressed false) (put janonymousThis :jm_processEvent_2 (fn [janonymousThis _allbinaryLayerManager _gameKeyEvent]
    nil)) (put janonymousThis :jm_processEvent (get janonymousThis :jm_processEvent_2)) (put janonymousThis :jm_processReleasedEvent_2 (fn [janonymousThis _allbinaryLayerManager _gameKeyEvent]
    nil)) (put janonymousThis :jm_processReleasedEvent (get janonymousThis :jm_processReleasedEvent_2)) (put janonymousThis :jm_process_2 (fn [janonymousThis _allbinaryLayerManager _keyAsInteger]
    nil)) (put janonymousThis :jm_process (get janonymousThis :jm_process_2)) (put janonymousThis :jm_processReleased_2 (fn [janonymousThis _allbinaryLayerManager _keyAsInteger]
    nil)) (put janonymousThis :jm_processReleased (get janonymousThis :jm_processReleased_2)) janonymousThis)))))
                            (do (set _index (JR/i32 (+ _index 1))))))
                    (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)) (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id56"/><xsl:text>))
                    (return jreturn true)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id56"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id58"/><xsl:text>)] (put janonymousThis :f_groupLayerManagerListener (GroupLayerManagerListener/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id58"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[37])"/><xsl:text> - </xsl:text><xsl:value-of select="$id58"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result (JR/invoke this :jm_processC))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processC_0 (fn [janonymousThis ]
    (label jreturn
                    (var _size (JR/invoke (this :f_groupLayerManagerListener) :jm_getGroupSize ((this :f_globals) :f_BulletGroupInterface)))
                    (if (&lt; _size 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))) (put janonymousThis :jm_processC (get janonymousThis :jm_processC_0)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id58"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id59"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id59"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[38])"/><xsl:text> - </xsl:text><xsl:value-of select="$id59"/><xsl:text> type=CollisionNP parameters=Bullet,Enemy,,,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_BulletGDGameLayerList))
                    (var _EnemySize3 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_size))
                    (do
                        (var _EnemyIndex3 0)
                        (while (&lt; _EnemyIndex3 _EnemySize3)
                            (do
                        (var _gdGameLayerList (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_get _EnemyIndex3))
                        (var _index2 0)
                        (do
                            (while (&lt; _index2 (JR/invoke _gdGameLayerList2 :jm_size))
                                (do
                            (var _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index2))
                            (var _index 0)
                            (do
                                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                                    (do
                                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                                (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                                    (do
                                    (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                        (do
                                        (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id59"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                        (return jreturn _result)))
                                    (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                    (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                                    (set (((this :f_gameGlobals) :f_tempGameLayerArray) 9) _gameLayer2)
                                    (set (((this :f_gameGlobals) :f_tempGameLayerArray) 25) _gameLayer)
                                    (set _result true)))
                                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                    (do
                                    (set _index (JR/i32 (- _index 1)))))
                                (set _index (JR/i32 (+ _index 1))))))
                            (if (&gt; _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                                (do
                                (set _index2 (JR/i32 (- _index2 1)))))
                            (set _index2 (JR/i32 (+ _index2 1)))))))
                            (do (set _EnemyIndex3 (JR/i32 (+ _EnemyIndex3 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processIndex_1 (fn [janonymousThis _index3]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_BulletGDGameLayerList))
                    (var _EnemySize3 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_size))
                    (do
                        (var _EnemyIndex3 0)
                        (while (&lt; _EnemyIndex3 _EnemySize3)
                            (do
                        (var _gdGameLayerList (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_get _EnemyIndex3))
                        (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index3))
                        (var _index 0)
                        (do
                            (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                                (do
                            (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                            (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                                (do
                                (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                    (do
                                    (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id59"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                    (return jreturn _result)))
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 9) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 25) _gameLayer)
                                (set _result true)))
                            (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                (do
                                (set _index (JR/i32 (- _index 1)))))
                            (set _index (JR/i32 (+ _index 1)))))))
                            (do (set _EnemyIndex3 (JR/i32 (+ _EnemyIndex3 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_processIndex (get janonymousThis :jm_processIndex_1)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (var _result false)
                    (try
                        (do
                        (var _BulletGDGameLayerList ((this :f_globals) :f_BulletGDGameLayerList))
                        (if (= (JR/invoke _BulletGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _BulletGDGameLayer (JR/invoke _BulletGDGameLayerList :jm_get 0))
                        (var _Bullet (_BulletGDGameLayer :f_gdObject))
                        (var _sizeG25 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_size))
                        (do
                            (var _indexG25 0)
                            (while (&lt; _indexG25 _sizeG25)
                                (do
                            (var _EnemyGDGameLayerList25 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_get _indexG25))
                            (if (= (JR/invoke _EnemyGDGameLayerList25 :jm_size) 0)
                                (do
                                (return jreturn false)))
                            (var _EnemyGDGameLayer25 (JR/invoke _EnemyGDGameLayerList25 :jm_get 0))
                            (var _Enemy25 (_EnemyGDGameLayer25 :f_gdObject))
                            (if (JR/invoke (JR/invoke _EnemyGDGameLayer25 :jm_getCollidableInferface) :jm_isCollision _EnemyGDGameLayer25 _BulletGDGameLayer)
                                (do
                                (if (JR/invoke _EnemyGDGameLayer25 :jm_isDestroyed)
                                    (do
                                    (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id59"/><xsl:text>) " GD Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                    (return jreturn _result)))
                                (set (_gameLayerArray 9) _BulletGDGameLayer)
                                (set (_gameLayerArray 25) _EnemyGDGameLayer25)
                                (set _result true))))
                                (do (set _indexG25 (JR/i32 (+ _indexG25 1)))))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id59"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn _result)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id59"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id60"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id60"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[39])"/><xsl:text> - </xsl:text><xsl:value-of select="$id60"/><xsl:text> type=CollisionNP parameters=Bullet,Bomb,,,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_BulletGDGameLayerList))
                    (var _gdGameLayerList ((this :f_globals) :f_BombGDGameLayerList))
                    (var _index2 0)
                    (do
                        (while (&lt; _index2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (do
                        (var _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                        (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index2))
                        (var _index 0)
                        (do
                            (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                                (do
                            (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                            (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                                (do
                                (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                    (do
                                    (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id60"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                    (return jreturn _result)))
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 9) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 41) _gameLayer)
                                (set _result true)))
                            (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                (do
                                (set _index (JR/i32 (- _index 1)))))
                            (set _index (JR/i32 (+ _index 1))))))
                        (if (&gt; _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (do
                            (set _index2 (JR/i32 (- _index2 1)))))
                        (set _index2 (JR/i32 (+ _index2 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processIndex_1 (fn [janonymousThis _index3]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_BulletGDGameLayerList))
                    (var _gdGameLayerList ((this :f_globals) :f_BombGDGameLayerList))
                    (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index3))
                    (var _index 0)
                    (do
                        (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                            (do
                        (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                        (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                        (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                            (do
                            (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                (do
                                (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id60"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                (return jreturn _result)))
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 9) _gameLayer2)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 41) _gameLayer)
                            (set _result true)))
                        (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (do
                            (set _index (JR/i32 (- _index 1)))))
                        (set _index (JR/i32 (+ _index 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_processIndex (get janonymousThis :jm_processIndex_1)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (var _result false)
                    (try
                        (do
                        (var _BulletGDGameLayerList ((this :f_globals) :f_BulletGDGameLayerList))
                        (if (= (JR/invoke _BulletGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _BulletGDGameLayer (JR/invoke _BulletGDGameLayerList :jm_get 0))
                        (var _Bullet (_BulletGDGameLayer :f_gdObject))
                        (var _BombGDGameLayerList ((this :f_globals) :f_BombGDGameLayerList))
                        (if (= (JR/invoke _BombGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _BombGDGameLayer25 (JR/invoke _BombGDGameLayerList :jm_get 0))
                        (var _Bomb25 (_BombGDGameLayer25 :f_gdObject))
                        (if (JR/invoke (JR/invoke _BombGDGameLayer25 :jm_getCollidableInferface) :jm_isCollision _BombGDGameLayer25 _BulletGDGameLayer)
                            (do
                            (if (JR/invoke _BombGDGameLayer25 :jm_isDestroyed)
                                (do
                                (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id60"/><xsl:text>) " GD Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                (return jreturn _result)))
                            (set (_gameLayerArray 9) _BulletGDGameLayer)
                            (set (_gameLayerArray 41) _BombGDGameLayer25)
                            (set _result true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn _result)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id60"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id61"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id61"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[40])"/><xsl:text> - </xsl:text><xsl:value-of select="$id61"/><xsl:text> type=CollisionNP parameters=Bullet,Base,,,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_BulletGDGameLayerList))
                    (var _gdGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
                    (var _index2 0)
                    (do
                        (while (&lt; _index2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (do
                        (var _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                        (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index2))
                        (var _index 0)
                        (do
                            (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                                (do
                            (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                            (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                                (do
                                (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                    (do
                                    (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id61"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                    (return jreturn _result)))
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 9) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 44) _gameLayer)
                                (set _result true)))
                            (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                (do
                                (set _index (JR/i32 (- _index 1)))))
                            (set _index (JR/i32 (+ _index 1))))))
                        (if (&gt; _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (do
                            (set _index2 (JR/i32 (- _index2 1)))))
                        (set _index2 (JR/i32 (+ _index2 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processIndex_1 (fn [janonymousThis _index3]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_BulletGDGameLayerList))
                    (var _gdGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
                    (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index3))
                    (var _index 0)
                    (do
                        (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                            (do
                        (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                        (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                        (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                            (do
                            (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                (do
                                (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id61"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                (return jreturn _result)))
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 9) _gameLayer2)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 44) _gameLayer)
                            (set _result true)))
                        (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (do
                            (set _index (JR/i32 (- _index 1)))))
                        (set _index (JR/i32 (+ _index 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_processIndex (get janonymousThis :jm_processIndex_1)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (var _result false)
                    (try
                        (do
                        (var _BulletGDGameLayerList ((this :f_globals) :f_BulletGDGameLayerList))
                        (if (= (JR/invoke _BulletGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _BulletGDGameLayer (JR/invoke _BulletGDGameLayerList :jm_get 0))
                        (var _Bullet (_BulletGDGameLayer :f_gdObject))
                        (var _BaseGDGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
                        (if (= (JR/invoke _BaseGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _BaseGDGameLayer25 (JR/invoke _BaseGDGameLayerList :jm_get 0))
                        (var _Base25 (_BaseGDGameLayer25 :f_gdObject))
                        (if (JR/invoke (JR/invoke _BaseGDGameLayer25 :jm_getCollidableInferface) :jm_isCollision _BaseGDGameLayer25 _BulletGDGameLayer)
                            (do
                            (if (JR/invoke _BaseGDGameLayer25 :jm_isDestroyed)
                                (do
                                (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id61"/><xsl:text>) " GD Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                (return jreturn _result)))
                            (set (_gameLayerArray 9) _BulletGDGameLayer)
                            (set (_gameLayerArray 44) _BaseGDGameLayer25)
                            (set _result true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id61"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn _result)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id61"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id62"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id62"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[41])"/><xsl:text> - </xsl:text><xsl:value-of select="$id62"/><xsl:text> type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (var _BulletGDGameLayer (_gameLayerArray 9))
                        (var _Bullet (_BulletGDGameLayer :f_gdObject))
                        (if (&lt; (JR/invoke _BulletGDGameLayer :jm_getYP) (JR/i32 (- (JR/invoke _Bullet :jm_Height nil))))
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id62"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id62"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id63"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id63"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[42])"/><xsl:text> - </xsl:text><xsl:value-of select="$id63"/><xsl:text> type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (var _BombGDGameLayer (_gameLayerArray 16))
                        (var _Bomb (_BombGDGameLayer :f_gdObject))
                        (if (&gt; (JR/invoke _BombGDGameLayer :jm_getYP) (JR/invoke (this :f_gdUtil) :jm_SceneWindowHeight))
                            (do
                            (return jreturn true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id63"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id63"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id64"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id64"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[43])"/><xsl:text> - </xsl:text><xsl:value-of select="$id64"/><xsl:text> type=CollisionNP parameters=Bomb,Base,,,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_BombGDGameLayerList))
                    (var _gdGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
                    (var _index2 0)
                    (do
                        (while (&lt; _index2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (do
                        (var _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                        (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index2))
                        (var _index 0)
                        (do
                            (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                                (do
                            (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                            (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                                (do
                                (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                    (do
                                    (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id64"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                    (return jreturn _result)))
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 16) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 44) _gameLayer)
                                (set _result true)))
                            (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                (do
                                (set _index (JR/i32 (- _index 1)))))
                            (set _index (JR/i32 (+ _index 1))))))
                        (if (&gt; _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (do
                            (set _index2 (JR/i32 (- _index2 1)))))
                        (set _index2 (JR/i32 (+ _index2 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processIndex_1 (fn [janonymousThis _index3]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_BombGDGameLayerList))
                    (var _gdGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
                    (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index3))
                    (var _index 0)
                    (do
                        (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                            (do
                        (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                        (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                        (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                            (do
                            (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                (do
                                (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id64"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                (return jreturn _result)))
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 16) _gameLayer2)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 44) _gameLayer)
                            (set _result true)))
                        (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (do
                            (set _index (JR/i32 (- _index 1)))))
                        (set _index (JR/i32 (+ _index 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_processIndex (get janonymousThis :jm_processIndex_1)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (var _result false)
                    (try
                        (do
                        (var _BombGDGameLayerList ((this :f_globals) :f_BombGDGameLayerList))
                        (if (= (JR/invoke _BombGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _BombGDGameLayer (JR/invoke _BombGDGameLayerList :jm_get 0))
                        (var _Bomb (_BombGDGameLayer :f_gdObject))
                        (var _BaseGDGameLayerList ((this :f_globals) :f_BaseGDGameLayerList))
                        (if (= (JR/invoke _BaseGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _BaseGDGameLayer25 (JR/invoke _BaseGDGameLayerList :jm_get 0))
                        (var _Base25 (_BaseGDGameLayer25 :f_gdObject))
                        (if (JR/invoke (JR/invoke _BaseGDGameLayer25 :jm_getCollidableInferface) :jm_isCollision _BaseGDGameLayer25 _BombGDGameLayer)
                            (do
                            (if (JR/invoke _BaseGDGameLayer25 :jm_isDestroyed)
                                (do
                                (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id64"/><xsl:text>) " GD Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                (return jreturn _result)))
                            (set (_gameLayerArray 16) _BombGDGameLayer)
                            (set (_gameLayerArray 44) _BaseGDGameLayer25)
                            (set _result true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id64"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn _result)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id64"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id65"/><xsl:text>)] (put janonymousThis :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_resources (GD0SpecialAnimationGDResources/jm_getInstance)) (put janonymousThis :f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id66"/><xsl:text> "Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[74])"/><xsl:text> - </xsl:text><xsl:value-of select="$id66"/><xsl:text> position=29 type=BuiltinCommonInstructions::Standard disable=") (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id65"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[44])"/><xsl:text> - </xsl:text><xsl:value-of select="$id65"/><xsl:text> type=Timer parameters=,15,UFOTimer,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (set (((this :f_globals) :f_UFOTimerTimeDelayHelper) :f_delay) (JR/i32 (* 1000 15)))
                    (if (JR/invoke ((this :f_globals) :f_UFOTimerTimeDelayHelper) :jm_isTime ((this :f_gameTickTimeDelayHelper) :f_startTime))
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id65"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id65"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id67"/><xsl:text>)] (put janonymousThis :f_groupLayerManagerListener (GroupLayerManagerListener/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id67"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[45])"/><xsl:text> - </xsl:text><xsl:value-of select="$id67"/><xsl:text> type=NbObjet parameters=UFO,&lt;,1,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result (JR/invoke this :jm_processC))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id67"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processC_0 (fn [janonymousThis ]
    (label jreturn
                    (var _size (JR/invoke (this :f_groupLayerManagerListener) :jm_getGroupSize ((this :f_globals) :f_UFOGroupInterface)))
                    (if (&lt; _size 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))) (put janonymousThis :jm_processC (get janonymousThis :jm_processC_0)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id67"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id68"/><xsl:text>)] (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id68"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[46])"/><xsl:text> - </xsl:text><xsl:value-of select="$id68"/><xsl:text> type=SoundStopped parameters=,5,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (return jreturn true)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id68"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id68"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id69"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id69"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[47])"/><xsl:text> - </xsl:text><xsl:value-of select="$id69"/><xsl:text> type=CollisionNP parameters=UFO,Bullet,,,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_UFOGDGameLayerList))
                    (var _gdGameLayerList ((this :f_globals) :f_BulletGDGameLayerList))
                    (var _index2 0)
                    (do
                        (while (&lt; _index2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (do
                        (var _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                        (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index2))
                        (var _index 0)
                        (do
                            (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                                (do
                            (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                            (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                                (do
                                (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                    (do
                                    (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id69"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                    (return jreturn _result)))
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 15) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 34) _gameLayer)
                                (set _result true)))
                            (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                (do
                                (set _index (JR/i32 (- _index 1)))))
                            (set _index (JR/i32 (+ _index 1))))))
                        (if (&gt; _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (do
                            (set _index2 (JR/i32 (- _index2 1)))))
                        (set _index2 (JR/i32 (+ _index2 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processIndex_1 (fn [janonymousThis _index3]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_UFOGDGameLayerList))
                    (var _gdGameLayerList ((this :f_globals) :f_BulletGDGameLayerList))
                    (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index3))
                    (var _index 0)
                    (do
                        (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                            (do
                        (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                        (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                        (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                            (do
                            (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                (do
                                (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id69"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                (return jreturn _result)))
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 15) _gameLayer2)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 34) _gameLayer)
                            (set _result true)))
                        (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (do
                            (set _index (JR/i32 (- _index 1)))))
                        (set _index (JR/i32 (+ _index 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_processIndex (get janonymousThis :jm_processIndex_1)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (var _result false)
                    (try
                        (do
                        (var _BulletGDGameLayerList ((this :f_globals) :f_BulletGDGameLayerList))
                        (if (= (JR/invoke _BulletGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _BulletGDGameLayer25 (JR/invoke _BulletGDGameLayerList :jm_get 0))
                        (var _Bullet25 (_BulletGDGameLayer25 :f_gdObject))
                        (var _UFOGDGameLayerList ((this :f_globals) :f_UFOGDGameLayerList))
                        (if (= (JR/invoke _UFOGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _UFOGDGameLayer (JR/invoke _UFOGDGameLayerList :jm_get 0))
                        (var _UFO (_UFOGDGameLayer :f_gdObject))
                        (if (JR/invoke (JR/invoke _BulletGDGameLayer25 :jm_getCollidableInferface) :jm_isCollision _BulletGDGameLayer25 _UFOGDGameLayer)
                            (do
                            (if (JR/invoke _BulletGDGameLayer25 :jm_isDestroyed)
                                (do
                                (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id69"/><xsl:text>) " GD Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                (return jreturn _result)))
                            (set (_gameLayerArray 15) _UFOGDGameLayer)
                            (set (_gameLayerArray 34) _BulletGDGameLayer25)
                            (set _result true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id69"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn _result)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id69"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id70"/><xsl:text>)] (put janonymousThis :f_groupLayerManagerListener (GroupLayerManagerListener/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id70"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[48])"/><xsl:text> - </xsl:text><xsl:value-of select="$id70"/><xsl:text> type=NbObjet parameters=Enemy,=,0,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result (JR/invoke this :jm_processC))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id70"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processC_0 (fn [janonymousThis ]
    (label jreturn
                    (var _size (JR/invoke (this :f_groupLayerManagerListener) :jm_getGroupSize ((this :f_globals) :f_EnemyGroupInterface)))
                    (if (= _size 0)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))) (put janonymousThis :jm_processC (get janonymousThis :jm_processC_0)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id70"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id71"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id71"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[49])"/><xsl:text> - </xsl:text><xsl:value-of select="$id71"/><xsl:text> type=BuiltinCommonInstructions::Or parameters=") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>)) :jm_process)
                        (do
                        (set _result true)))
                    (if _result
                        (do
                        (JR/invoke this :jm_processSub)
                        (return jreturn _result)))
                    (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)) :jm_process)
                        (do
                        (set _result true)))
                    (if _result
                        (do
                        (JR/invoke this :jm_processSub)
                        (return jreturn _result)))
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                        (do
                        (JR/invoke this :jm_processMotionSub _motionGestureEvent _lastMotionGestureInput)
                        (return jreturn true)))
                    (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                        (do
                        (JR/invoke this :jm_processMotionSub _motionGestureEvent _lastMotionGestureInput)
                        (return jreturn true)))
                    (return jreturn false)))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>)) :jm_processGD _gameLayerArray)
                        (do
                        (JR/invoke this :jm_processArraySub _gameLayerArray)
                        (return jreturn true)))
                    (if (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)) :jm_processGD _gameLayerArray)
                        (do
                        (JR/invoke this :jm_processArraySub _gameLayerArray)
                        (return jreturn true)))
                    (return jreturn false)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processSub_0 (fn [janonymousThis ]
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>)) :jm_process))) (put janonymousThis :jm_processSub (get janonymousThis :jm_processSub_0)) (put janonymousThis :jm_processMotionSub_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput))) (put janonymousThis :jm_processMotionSub (get janonymousThis :jm_processMotionSub_2)) (put janonymousThis :jm_processArraySub_1 (fn [janonymousThis _gameLayerArray]
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>)) :jm_processGD _gameLayerArray))) (put janonymousThis :jm_processArraySub (get janonymousThis :jm_processArraySub_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id71"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id72"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id72"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[50])"/><xsl:text> - </xsl:text><xsl:value-of select="$id72"/><xsl:text> type=CollisionNP parameters=Ship,Enemy,,,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_ShipGDGameLayerList))
                    (var _EnemySize3 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_size))
                    (do
                        (var _EnemyIndex3 0)
                        (while (&lt; _EnemyIndex3 _EnemySize3)
                            (do
                        (var _gdGameLayerList (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_get _EnemyIndex3))
                        (var _index2 0)
                        (do
                            (while (&lt; _index2 (JR/invoke _gdGameLayerList2 :jm_size))
                                (do
                            (var _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index2))
                            (var _index 0)
                            (do
                                (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                                    (do
                                (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                                (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                                    (do
                                    (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                        (do
                                        (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id72"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                        (return jreturn _result)))
                                    (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                    (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                                    (set (((this :f_gameGlobals) :f_tempGameLayerArray) 7) _gameLayer2)
                                    (set (((this :f_gameGlobals) :f_tempGameLayerArray) 25) _gameLayer)
                                    (set _result true)))
                                (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                    (do
                                    (set _index (JR/i32 (- _index 1)))))
                                (set _index (JR/i32 (+ _index 1))))))
                            (if (&gt; _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                                (do
                                (set _index2 (JR/i32 (- _index2 1)))))
                            (set _index2 (JR/i32 (+ _index2 1)))))))
                            (do (set _EnemyIndex3 (JR/i32 (+ _EnemyIndex3 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processIndex_1 (fn [janonymousThis _index3]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_ShipGDGameLayerList))
                    (var _EnemySize3 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_size))
                    (do
                        (var _EnemyIndex3 0)
                        (while (&lt; _EnemyIndex3 _EnemySize3)
                            (do
                        (var _gdGameLayerList (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_get _EnemyIndex3))
                        (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index3))
                        (var _index 0)
                        (do
                            (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                                (do
                            (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                            (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                                (do
                                (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                    (do
                                    (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id72"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                    (return jreturn _result)))
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 7) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 25) _gameLayer)
                                (set _result true)))
                            (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                (do
                                (set _index (JR/i32 (- _index 1)))))
                            (set _index (JR/i32 (+ _index 1)))))))
                            (do (set _EnemyIndex3 (JR/i32 (+ _EnemyIndex3 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_processIndex (get janonymousThis :jm_processIndex_1)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (var _result false)
                    (try
                        (do
                        (var _ShipGDGameLayerList ((this :f_globals) :f_ShipGDGameLayerList))
                        (if (= (JR/invoke _ShipGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _ShipGDGameLayer (JR/invoke _ShipGDGameLayerList :jm_get 0))
                        (var _Ship (_ShipGDGameLayer :f_gdObject))
                        (var _sizeG25 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_size))
                        (do
                            (var _indexG25 0)
                            (while (&lt; _indexG25 _sizeG25)
                                (do
                            (var _EnemyGDGameLayerList25 (JR/invoke ((this :f_globals) :f_EnemyGDGameLayerListOfList) :jm_get _indexG25))
                            (if (= (JR/invoke _EnemyGDGameLayerList25 :jm_size) 0)
                                (do
                                (return jreturn false)))
                            (var _EnemyGDGameLayer25 (JR/invoke _EnemyGDGameLayerList25 :jm_get 0))
                            (var _Enemy25 (_EnemyGDGameLayer25 :f_gdObject))
                            (if (JR/invoke (JR/invoke _EnemyGDGameLayer25 :jm_getCollidableInferface) :jm_isCollision _EnemyGDGameLayer25 _ShipGDGameLayer)
                                (do
                                (if (JR/invoke _EnemyGDGameLayer25 :jm_isDestroyed)
                                    (do
                                    (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id72"/><xsl:text>) " GD Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                    (return jreturn _result)))
                                (set (_gameLayerArray 7) _ShipGDGameLayer)
                                (set (_gameLayerArray 25) _EnemyGDGameLayer25)
                                (set _result true))))
                                (do (set _indexG25 (JR/i32 (+ _indexG25 1)))))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id72"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn _result)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id72"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id73"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD0SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[51])"/><xsl:text> - </xsl:text><xsl:value-of select="$id73"/><xsl:text> type=CollisionNP parameters=Ship,Bomb,,,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_ShipGDGameLayerList))
                    (var _gdGameLayerList ((this :f_globals) :f_BombGDGameLayerList))
                    (var _index2 0)
                    (do
                        (while (&lt; _index2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (do
                        (var _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                        (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index2))
                        (var _index 0)
                        (do
                            (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                                (do
                            (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                            (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                                (do
                                (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                    (do
                                    (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                    (return jreturn _result)))
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 7) _gameLayer2)
                                (set (((this :f_gameGlobals) :f_tempGameLayerArray) 41) _gameLayer)
                                (set _result true)))
                            (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                                (do
                                (set _index (JR/i32 (- _index 1)))))
                            (set _index (JR/i32 (+ _index 1))))))
                        (if (&gt; _initialSize2 (JR/invoke _gdGameLayerList2 :jm_size))
                            (do
                            (set _index2 (JR/i32 (- _index2 1)))))
                        (set _index2 (JR/i32 (+ _index2 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processIndex_1 (fn [janonymousThis _index3]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (var _result false)
                    (var _gdGameLayerList2 ((this :f_globals) :f_ShipGDGameLayerList))
                    (var _gdGameLayerList ((this :f_globals) :f_BombGDGameLayerList))
                    (var _gameLayer2 (JR/invoke _gdGameLayerList2 :jm_get _index3))
                    (var _index 0)
                    (do
                        (while (&lt; _index (JR/invoke _gdGameLayerList :jm_size))
                            (do
                        (var _initialSize (JR/invoke _gdGameLayerList :jm_size))
                        (var _gameLayer (JR/invoke _gdGameLayerList :jm_get _index))
                        (if (JR/invoke (JR/invoke _gameLayer2 :jm_getCollidableInferface) :jm_isCollision _gameLayer2 _gameLayer)
                            (do
                            (if (JR/invoke _gameLayer2 :jm_isDestroyed)
                                (do
                                (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text>) " Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                (return jreturn _result)))
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 0) _gameLayer2)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 1) _gameLayer)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 7) _gameLayer2)
                            (set (((this :f_gameGlobals) :f_tempGameLayerArray) 41) _gameLayer)
                            (set _result true)))
                        (if (&gt; _initialSize (JR/invoke _gdGameLayerList :jm_size))
                            (do
                            (set _index (JR/i32 (- _index 1)))))
                        (set _index (JR/i32 (+ _index 1))))))
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStatsE)
                    (return jreturn _result)))) (put janonymousThis :jm_processIndex (get janonymousThis :jm_processIndex_1)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (var _result false)
                    (try
                        (do
                        (var _ShipGDGameLayerList ((this :f_globals) :f_ShipGDGameLayerList))
                        (if (= (JR/invoke _ShipGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _ShipGDGameLayer (JR/invoke _ShipGDGameLayerList :jm_get 0))
                        (var _Ship (_ShipGDGameLayer :f_gdObject))
                        (var _BombGDGameLayerList ((this :f_globals) :f_BombGDGameLayerList))
                        (if (= (JR/invoke _BombGDGameLayerList :jm_size) 0)
                            (do
                            (return jreturn false)))
                        (var _BombGDGameLayer25 (JR/invoke _BombGDGameLayerList :jm_get 0))
                        (var _Bomb25 (_BombGDGameLayer25 :f_gdObject))
                        (if (JR/invoke (JR/invoke _BombGDGameLayer25 :jm_getCollidableInferface) :jm_isCollision _BombGDGameLayer25 _ShipGDGameLayer)
                            (do
                            (if (JR/invoke _BombGDGameLayer25 :jm_isDestroyed)
                                (do
                                (JR/invoke (this :f_logUtil) :jm_putF (string (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text>) " GD Collision not allowed is already destroyed") this ((this :f_commonStrings) :f_PROCESS))
                                (return jreturn _result)))
                            (set (_gameLayerArray 7) _ShipGDGameLayer)
                            (set (_gameLayerArray 41) _BombGDGameLayer25)
                            (set _result true))))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn _result)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id73"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e)))))
    this))

(set jproto (table/setproto @{:java-type "GD0SpecialAnimationConditionGDNodes" :java-interfaces [] } SpecialAnimation/jproto))


</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- GameGlobalsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GDRGameInputProcessor/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/GDRGameInputProcessor" "jnew_0" args))
(defn- GDNode/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNode" "jnew_1" args))
(defn- GDNodeUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeUtil" "jm_getInstance" args))
(defn- GDNodeStatsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeStatsFactory" "jm_getInstance" args))
(defn- GroupLayerManagerListener/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" "jm_getInstance" args))
(defn- GDObjectStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDObjectStrings" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- TouchScreenFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/button/TouchScreenFactory" "jm_getInstance" args))
(defn- RectangleCollisionUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/math/RectangleCollisionUtil" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(defn- GDBehaviorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))
(defn- GD1SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GD1SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD1GDObjectsFactory/jm_getInstance [&amp; args] (JR/call jfile "./GD1GDObjectsFactory" "jm_getInstance" args))
(defn- GD1SpecialAnimationImageResources/jm_getInstance [&amp; args] (JR/call jfile "./GD1SpecialAnimationImageResources" "jm_getInstance" args))
(defn- GD1SpecialAnimationGDResources/jm_getInstance [&amp; args] (JR/call jfile "./GD1SpecialAnimationGDResources" "jm_getInstance" args))
(defn- GD1LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD1LayoutUtil" "jm_getInstance" args))

#LayoutCondition name=Title
# Java class GD1SpecialAnimationConditionGDNodes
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
    (var this (JR/constructorTable @{:jclass "GD1SpecialAnimationConditionGDNodes" :jname "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes" :f_nullUtil nil :f_arrayUtil nil :f_stringUtil nil :f_EMPTY_STRING nil :f_touchScreenFactory nil :f_touchMotionGestureFactory nil :f_rectangleCollisionUtil nil :f_smallIntegerSingletonFactory nil :f_groupLayerManagerListener nil :f_gameGlobalsFactory nil :f_gdNodes nil :f_objectStrings nil :f_gdNodeStatsFactory nil :f_gameTickTimeDelayHelper nil :f_gameTickDisplayInfoSingleton nil :f_gdBehaviorUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_gdObjectsFactory nil :f_imageResources nil :f_resources nil} jproto))
    (label jreturn
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_EMPTY_STRING ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_touchScreenFactory (TouchScreenFactory/jm_getInstance))
    (put this :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
    (put this :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_groupLayerManagerListener (GroupLayerManagerListener/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gdNodes (JR/invoke (GDNodeUtil/jm_getInstance) :jm_getOrCreateInstance 1))
    (put this :f_objectStrings (GDObjectStrings/jm_getInstance))
    (put this :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_gdBehaviorUtil (GDBehaviorUtil/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_globals (GD1SpecialAnimationGlobals/jm_getInstance))
    (put this :f_gdObjectsFactory (GD1GDObjectsFactory/jm_getInstance))
    (put this :f_imageResources (GD1SpecialAnimationImageResources/jm_getInstance))
    (put this :f_resources (GD1SpecialAnimationGDResources/jm_getInstance))
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (var _scale ((GD1LayoutUtil/jm_getInstance) :f_scale))
            (var _scaleLayout 1)
            (var _scaleTouchButtons (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale 1.0 1.0 1.0))
            (var _NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id0"/><xsl:text>)] (put janonymousThis :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (if ((this :f_gameGlobalsFactory) :f_newCanvas)
                        (do
                        (JR/invoke (this :f_logUtil) :jm_putF (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>) this ((this :f_commonStrings) :f_PROCESS))
                        (return jreturn true)))
                    (return jreturn false)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id1"/><xsl:text>)] (put janonymousThis :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance)) (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD1SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=SourisBouton parameters=,Left,") (put janonymousThis :f_released true) (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)) :jm_process)
                    (return jreturn true)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (if (= (JR/invoke _motionGestureEvent :jm_getMotionGesture) ((this :f_touchMotionGestureFactory) :f_RELEASED))
                        (do
                        (set (this :f_released) true)
                        (return jreturn false)))
                    (if (= (JR/invoke _motionGestureEvent :jm_getMotionGesture) ((this :f_touchMotionGestureFactory) :f_PRESSED))
                        (do
                        (set (this :f_released) false)))
                    (if (this :f_released)
                        (do
                        (return jreturn false)))
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)) :jm_processMotion _motionGestureEvent _lastMotionGestureInput)
                    (return jreturn true)))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processReleased_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invoke this :jm_processReleasedStats)
                    (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)) :jm_processReleased)
                    (return jreturn true)))) (put janonymousThis :jm_processReleased (get janonymousThis :jm_processReleased_0)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)
            (var _NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> (let [janonymousThis (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id2"/><xsl:text>)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD1SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=AnyKeyPressed parameters=,") (put janonymousThis :jm_process_0 (fn [janonymousThis ]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processStats)
                    (JR/invoke (this :f_logUtil) :jm_putF (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>) this ((this :f_commonStrings) :f_PROCESS))
                    (set (((this :f_globals) :f_anyKeyProcessorArray) 0) (let [janonymousThis (GDRGameInputProcessor/jnew_0)] (put janonymousThis :f_gdUtil (GDUtil/jm_getInstance)) (put janonymousThis :f_gameGlobals (GDGameGlobals/jm_getInstance)) (put janonymousThis :f_globals (GD1SpecialAnimationGlobals/jm_getInstance)) (put janonymousThis :jm_process_2 (fn [janonymousThis _allbinaryLayerManager _keyAsInteger]
                            (JR/invoke (this :f_releasedGameInputProcessor) :jm_process _allbinaryLayerManager _keyAsInteger)
                            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>)) :jm_process))) (put janonymousThis :jm_process (get janonymousThis :jm_process_2)) (put janonymousThis :jm_processReleased_2 (fn [janonymousThis _allbinaryLayerManager _keyAsInteger]
                            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>)) :jm_processReleased)
                            (JR/invoke (this :f_releasedGameInputProcessor) :jm_processReleased _allbinaryLayerManager _keyAsInteger))) (put janonymousThis :jm_processReleased (get janonymousThis :jm_processReleased_2)) janonymousThis))
                    (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) (GDNode/jnew_1 </xsl:text><xsl:value-of select="$id2"/><xsl:text>))
                    (return jreturn true)))) (put janonymousThis :jm_process (get janonymousThis :jm_process_0)) (put janonymousThis :jm_processMotion_2 (fn [janonymousThis _motionGestureEvent _lastMotionGestureInput]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processMotionStats _motionGestureEvent)
                    (return jreturn (JR/invoke this :jm_process))))) (put janonymousThis :jm_processMotion (get janonymousThis :jm_processMotion_2)) (put janonymousThis :jm_processGD_1 (fn [janonymousThis _gameLayerArray]
    (label jreturn
                    (JR/invokeFrom SpecialAnimation/jproto this :jm_processGDStats _gameLayerArray)
                    (try
                        (do
                        (return jreturn (JR/invoke this :jm_process)))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) (this :f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) this ((this :f_commonStrings) :f_PROCESS) _e))))
                    (return jreturn true)))) (put janonymousThis :jm_processGD (get janonymousThis :jm_processGD_1)) (put janonymousThis :jm_processGDGameLayer_3 (fn [janonymousThis _gameLayer _x _y]
                    (var _gdObject (_gameLayer :f_gdObject))
                    (JR/invoke this :jm_processGDObject _gdObject _x _y))) (put janonymousThis :jm_processGDGameLayer (get janonymousThis :jm_processGDGameLayer_3)) (put janonymousThis :jm_processGDObject_3 (fn [janonymousThis _gdObject _x _y]
                    (error (JR/newException "RuntimeException")))) (put janonymousThis :jm_processGDObject (get janonymousThis :jm_processGDObject_3)) janonymousThis))
            (if (not (nil? (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>))))
                (do
                (error (JR/newException "RuntimeException" "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))))
            (set (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e)))))
    this))

(set jproto (table/setproto @{:java-type "GD1SpecialAnimationConditionGDNodes" :java-interfaces [] } SpecialAnimation/jproto))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
