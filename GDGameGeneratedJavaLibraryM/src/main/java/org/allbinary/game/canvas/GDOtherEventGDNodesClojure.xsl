<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/><xsl:template match="/"><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:choose>
<xsl:when test="$index = 0 and $partition = 0"><xsl:text>;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.builtin

;;selectedNodeIdSet=1
(ns GD0BuiltIn0GDNodes)

(JR/register 'GD0BuiltIn0GDNodes nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :imageResources nil)
  (JR/fdefault this :NODE_17091 nil)
  (JR/fdefault this :NODE_17114 nil)
  (JR/fdefault this :NODE_17461 nil)
  (JR/fdefault this :NODE_17551 nil)
  (JR/fdefault this :NODE_17722 nil)
  (JR/fdefault this :NODE_17773 nil)
  (JR/fdefault this :NODE_17801 nil)
  (JR/fdefault this :NODE_17831 nil)
  (JR/fdefault this :NODE_17910 nil)
  (JR/fdefault this :NODE_18211 nil)
  (JR/fdefault this :NODE_18241 nil)
  (JR/fdefault this :NODE_18301 nil)
  (JR/fdefault this :NODE_18551 nil)
  (JR/fdefault this :NODE_18610 nil)
  (JR/fdefault this :NODE_18701 nil)
  (JR/fdefault this :NODE_18711 nil)
  (JR/fdefault this :NODE_18770 nil)
  (JR/fdefault this :NODE_18890 nil)
  (JR/fdefault this :NODE_18970 nil)
  (JR/fdefault this :NODE_19072 nil)
  (JR/fdefault this :NODE_19652 nil)
  (JR/fdefault this :NODE_19743 nil)
  (JR/fdefault this :NODE_19810 nil)
  (JR/fdefault this :NODE_19883 nil)
  (JR/fdefault this :NODE_20030 nil)
  (JR/fdefault this :NODE_20121 nil)
  (JR/fdefault this :NODE_20144 nil)
  (JR/fdefault this :NODE_20354 nil)
  (JR/fdefault this :NODE_20432 nil)
  (JR/fdefault this :NODE_20520 nil)
  (JR/fdefault this :NODE_20543 nil)
  (JR/fdefault this :NODE_20603 nil)
  (JR/fdefault this :NODE_20722 nil)
  (JR/fdefault this :NODE_20744 nil)
  (JR/fdefault this :NODE_20991 nil)
  (JR/fdefault this :NODE_21014 nil)
  (JR/fdefault this :NODE_21072 nil)
  (JR/fdefault this :NODE_21142 nil)
  (JR/fdefault this :NODE_21172 nil)
  (JR/fdefault this :NODE_21241 nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD0GDObjectsFactory :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :imageResources (JR/scall 'GD0SpecialAnimationImageResources :jm_getInstance_0))
    (JR/fset this :NODE_17091 (GD0BuiltIn0GDNodes_GD17091GDNode/jnew_0 this))
    (JR/fset this :NODE_17114 (GD0BuiltIn0GDNodes_GD17114GDNode/jnew_0 this))
    (JR/fset this :NODE_17461 (GD0BuiltIn0GDNodes_GD17461GDNode/jnew_0 this))
    (JR/fset this :NODE_17551 (GD0BuiltIn0GDNodes_GD17551GDNode/jnew_0 this))
    (JR/fset this :NODE_17722 (GD0BuiltIn0GDNodes_GD17722GDNode/jnew_0 this))
    (JR/fset this :NODE_17773 (GD0BuiltIn0GDNodes_GD17773GDNode/jnew_0 this))
    (JR/fset this :NODE_17801 (GD0BuiltIn0GDNodes_GD17801GDNode/jnew_0 this))
    (JR/fset this :NODE_17831 (GD0BuiltIn0GDNodes_GD17831GDNode/jnew_0 this))
    (JR/fset this :NODE_17910 (GD0BuiltIn0GDNodes_GD17910GDNode/jnew_0 this))
    (JR/fset this :NODE_18211 (GD0BuiltIn0GDNodes_GD18211GDNode/jnew_0 this))
    (JR/fset this :NODE_18241 (GD0BuiltIn0GDNodes_GD18241GDNode/jnew_0 this))
    (JR/fset this :NODE_18301 (GD0BuiltIn0GDNodes_GD18301GDNode/jnew_0 this))
    (JR/fset this :NODE_18551 (GD0BuiltIn0GDNodes_GD18551GDNode/jnew_0 this))
    (JR/fset this :NODE_18610 (GD0BuiltIn0GDNodes_GD18610GDNode/jnew_0 this))
    (JR/fset this :NODE_18701 (GD0BuiltIn0GDNodes_GD18701GDNode/jnew_0 this))
    (JR/fset this :NODE_18711 (GD0BuiltIn0GDNodes_GD18711GDNode/jnew_0 this))
    (JR/fset this :NODE_18770 (GD0BuiltIn0GDNodes_GD18770GDNode/jnew_0 this))
    (JR/fset this :NODE_18890 (GD0BuiltIn0GDNodes_GD18890GDNode/jnew_0 this))
    (JR/fset this :NODE_18970 (GD0BuiltIn0GDNodes_GD18970GDNode/jnew_0 this))
    (JR/fset this :NODE_19072 (GD0BuiltIn0GDNodes_GD19072GDNode/jnew_0 this))
    (JR/fset this :NODE_19652 (GD0BuiltIn0GDNodes_GD19652GDNode/jnew_0 this))
    (JR/fset this :NODE_19743 (GD0BuiltIn0GDNodes_GD19743GDNode/jnew_0 this))
    (JR/fset this :NODE_19810 (GD0BuiltIn0GDNodes_GD19810GDNode/jnew_0 this))
    (JR/fset this :NODE_19883 (GD0BuiltIn0GDNodes_GD19883GDNode/jnew_0 this))
    (JR/fset this :NODE_20030 (GD0BuiltIn0GDNodes_GD20030GDNode/jnew_0 this))
    (JR/fset this :NODE_20121 (GD0BuiltIn0GDNodes_GD20121GDNode/jnew_0 this))
    (JR/fset this :NODE_20144 (GD0BuiltIn0GDNodes_GD20144GDNode/jnew_0 this))
    (JR/fset this :NODE_20354 (GD0BuiltIn0GDNodes_GD20354GDNode/jnew_0 this))
    (JR/fset this :NODE_20432 (GD0BuiltIn0GDNodes_GD20432GDNode/jnew_0 this))
    (JR/fset this :NODE_20520 (GD0BuiltIn0GDNodes_GD20520GDNode/jnew_0 this))
    (JR/fset this :NODE_20543 (GD0BuiltIn0GDNodes_GD20543GDNode/jnew_0 this))
    (JR/fset this :NODE_20603 (GD0BuiltIn0GDNodes_GD20603GDNode/jnew_0 this))
    (JR/fset this :NODE_20722 (GD0BuiltIn0GDNodes_GD20722GDNode/jnew_0 this))
    (JR/fset this :NODE_20744 (GD0BuiltIn0GDNodes_GD20744GDNode/jnew_0 this))
    (JR/fset this :NODE_20991 (GD0BuiltIn0GDNodes_GD20991GDNode/jnew_0 this))
    (JR/fset this :NODE_21014 (GD0BuiltIn0GDNodes_GD21014GDNode/jnew_0 this))
    (JR/fset this :NODE_21072 (GD0BuiltIn0GDNodes_GD21072GDNode/jnew_0 this))
    (JR/fset this :NODE_21142 (GD0BuiltIn0GDNodes_GD21142GDNode/jnew_0 this))
    (JR/fset this :NODE_21172 (GD0BuiltIn0GDNodes_GD21172GDNode/jnew_0 this))
    (JR/fset this :NODE_21241 (GD0BuiltIn0GDNodes_GD21241GDNode/jnew_0 this))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD0BuiltIn0GDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0BuiltIn0GDNodes/jstatic_set_instance (GD0BuiltIn0GDNodes/jnew_0))))
        (GD0BuiltIn0GDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes)] (jinit_0 o) o))


;;BuiltinCommonInstructions::Group - //nodeId=17091 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD17091GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD17091GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17091 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17091 "Event - nodeId=N82627 - 17091 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17091) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD17091GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17091GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17091GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17091GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)</xsl:text>
<xsl:text>
            true))


;;BuiltinCommonInstructions::Standard - //nodeId=17114 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD17114GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD17114GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17114 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17114 "Event - nodeId=N82650 - 17114 position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17114) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD17114GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17119)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17130)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17144)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17158)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17176)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17194)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17212)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17230)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17248)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17266)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17284)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17302)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17320)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17338)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17416)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17461)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17506)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17551)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17626)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17688)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17831)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17956)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18127)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17119)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17130)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17144)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17158)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17176)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17194)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17212)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17230)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17248)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17266)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17284)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17302)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17320)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17338)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17416)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17461)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17506)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17551)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17626)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17688)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17831)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17956)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18127)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17114GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17119)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17130)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17144)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)</xsl:text>
<xsl:text>
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17158)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17176)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17194)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17212)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17230)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17248)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17266)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17284)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17302)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17320)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17338)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17416)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17461)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17506)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17551)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17626)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17688)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17831)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17956)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18127)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17114GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17119)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17130)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17144)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17158)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17176)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17194)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17212)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17230)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17248)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17266)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17284)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17302)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17320)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17338)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17416)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17461)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17506)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17551)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17626)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17688)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17831)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17956)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18127)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17114GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17119)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17130)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17144)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17158)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17176)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17194)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17212)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17230)) :jm_processReleased_0)</xsl:text>
<xsl:text>
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17248)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17266)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17284)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17302)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17320)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17338)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17416)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17461)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17506)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17551)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17626)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17688)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17831)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17956)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18127)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::ForEach - //nodeId=17461 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD17461GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD17461GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17461 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17461 "Event - nodeId=N82997 - 17461 position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17461) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD17461GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :RightGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn0GDNodes_GD17461GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :RightGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17461GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_RightGDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_RightGDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_RightGDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 11 @l_RightGDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17466)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17484)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn0GDNodes_GD17461GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::ForEach - //nodeId=17551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD17551GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD17551GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17551 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17551 "Event - nodeId=N83087 - 17551 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17551) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD17551GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :ShipGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn0GDNodes_GD17551GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :ShipGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17551GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_ShipGDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_ShipGDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_ShipGDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 7 @l_ShipGDGameLayer)</xsl:text>
<xsl:text>
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17556)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17574)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn0GDNodes_GD17551GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD17722GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD17722GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17722 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17722 "Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17722) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD17722GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn0GDNodes_GD17722GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17722GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_BackgroundGDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_BackgroundGDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_BackgroundGDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 8 @l_BackgroundGDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17727)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17748)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn0GDNodes_GD17722GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD17773GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD17773GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17773 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17773 "Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17773) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD17773GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :BaseGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn0GDNodes_GD17773GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :BaseGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17773GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_BaseGDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_BaseGDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_BaseGDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 19 @l_BaseGDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17778)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn0GDNodes_GD17773GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD17801GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD17801GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17801) (jinitfields this))</xsl:text>
<xsl:text>
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD17801GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))


;;BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD17831GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD17831GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17831 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17831 "Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17831) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD17831GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17836)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17859)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17910)) :jm_process_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17836)) :jm_processIndex_1 l_index3)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17859)) :jm_processIndex_1 l_index3)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17910)) :jm_processIndex_1 l_index3)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17831GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17836)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17859)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17910)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17831GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17836)) :jm_processGD_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17859)) :jm_processGD_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17910)) :jm_processGD_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17831GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17836)) :jm_processReleased_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17859)) :jm_processReleased_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17910)) :jm_processReleased_0)
            false))


;;BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD17910GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD17910GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17910 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17910 "Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17910) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD17910GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :BaseGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn0GDNodes_GD17910GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :BaseGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD17910GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_BaseGDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_BaseGDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_BaseGDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 19 @l_BaseGDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17915)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17933)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn0GDNodes_GD17910GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD18211GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD18211GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)</xsl:text>
<xsl:text>
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18211) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD18211GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))


;;BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD18241GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD18241GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18241 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18241 "Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18241) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD18241GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18246)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18264)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18282)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18246)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18264)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18282)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18241GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18246)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18264)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18282)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18241GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18246)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18264)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18282)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18241GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18246)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18264)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18282)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD18301GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD18301GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18301 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18301 "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18301) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD18301GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18306)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18324)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18338)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18350)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18362)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18306)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18324)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18338)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18350)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18362)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18301GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18306)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)</xsl:text>
<xsl:text>
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18324)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18338)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18350)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18362)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18301GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18306)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18324)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18338)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18350)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18362)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18301GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18306)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18324)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18338)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18350)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18362)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD18551GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD18551GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18551 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18551 "Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18551) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD18551GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :Invader2GDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn0GDNodes_GD18551GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :Invader2GDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18551GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_Invader2GDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_Invader2GDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_Invader2GDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 5 @l_Invader2GDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18556)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18574)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18592)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18610)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18701)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn0GDNodes_GD18551GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD18610GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD18610GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18610 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18610 "Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18610) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD18610GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18615)) :jm_process_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18615)) :jm_processIndex_1 l_index3)</xsl:text>
<xsl:text>
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18610GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18615)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18610GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18615)) :jm_processGD_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18610GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18615)) :jm_processReleased_0)
            false))


;;BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD18701GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD18701GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18701 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18701 "Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18701) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD18701GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18701GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18701GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18701GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            false))


;;BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD18711GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD18711GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18711 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18711 "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18711) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD18711GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :Invader3GDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn0GDNodes_GD18711GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :Invader3GDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18711GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_Invader3GDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_Invader3GDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_Invader3GDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 6 @l_Invader3GDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18716)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18734)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18752)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18770)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn0GDNodes_GD18711GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD18770GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD18770GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18770 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))</xsl:text>
<xsl:text>
        (JR/fset this :EVENT_AS_STRING_18770 "Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18770) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD18770GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18775)) :jm_process_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18775)) :jm_processIndex_1 l_index3)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18770GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18775)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18770GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18775)) :jm_processGD_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18770GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18775)) :jm_processReleased_0)
            false))


;;BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD18890GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD18890GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18890 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18890 "Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18890) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD18890GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18895)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18909)) :jm_process_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18895)) :jm_processIndex_1 l_index3)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18909)) :jm_processIndex_1 l_index3)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18890GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18895)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18909)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18890GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18895)) :jm_processGD_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18909)) :jm_processGD_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18890GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18895)) :jm_processReleased_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18909)) :jm_processReleased_0)
            false))


;;BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD18970GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD18970GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18970 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18970 "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18970) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD18970GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18975)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18993)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19011)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19029)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18975)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18993)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19011)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19029)) :jm_processIndex_1 l_index3)))
            true))</xsl:text>
<xsl:text>
(JR/signature 'GD0BuiltIn0GDNodes_GD18970GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18975)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18993)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19011)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19029)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18970GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18975)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18993)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19011)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19029)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD18970GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18975)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18993)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19011)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19029)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD19072GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD19072GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19072 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19072 "Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19072) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD19072GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19077)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19095)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19113)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19077)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19095)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19113)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19072GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19077)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19095)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19113)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19072GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19077)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19095)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19113)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19072GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19077)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19095)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19113)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD19652GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD19652GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19652 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19652 "Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []</xsl:text>
<xsl:text>
            (GDNode/jinit_1 this 19652) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD19652GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19652GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19657)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19676)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19652GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19657)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19676)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19652GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19657)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19676)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD19743GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD19743GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19743 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19743 "Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19743) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD19743GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19748)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19766)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19748)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19766)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19743GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19748)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19766)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19743GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19748)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19766)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19743GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19748)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19766)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD19810GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD19810GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19810 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19810 "Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19810) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD19810GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19815)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19833)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19855)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19833)) :jm_processEnd_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19815)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19833)) :jm_processCreate_0)</xsl:text>
<xsl:text>
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19855)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19833)) :jm_processEnd_0)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19810GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19815)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19833)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19855)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19833)) :jm_processEnd_0)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19810GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19815)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19833)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19855)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19833)) :jm_processEnd_0)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19810GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19815)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19855)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19833)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD19883GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD19883GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19883 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19883 "Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19883) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD19883GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19883GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19883GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD19883GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            true))


;;BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD20030GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD20030GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20030 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20030 "Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20030) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD20030GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20030GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20035)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20049)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20030GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20035)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20049)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20030GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20035)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20049)) :jm_processReleased_0)</xsl:text>
<xsl:text>
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD20121GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD20121GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20121 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20121 "Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20121) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD20121GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20121GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20121GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20121GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            true))


;;BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD20144GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD20144GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20144 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20144 "Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20144) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD20144GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20149)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20168)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20182)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20196)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20214)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20232)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20149)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20168)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20182)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20196)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20214)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20232)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20144GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20149)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20168)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20182)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20196)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20214)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20232)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20144GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20149)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20168)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20182)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20196)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20214)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20232)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20144GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]</xsl:text>
<xsl:text>
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20149)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20168)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20182)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20196)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20214)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20232)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD20354GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD20354GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20354 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20354 "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20354) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD20354GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20359)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20378)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20392)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20406)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20359)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20378)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20392)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20406)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20354GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20359)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20378)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20392)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20406)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20354GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20359)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20378)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20392)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20406)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20354GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20359)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20378)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20392)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20406)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD20432GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD20432GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20432 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20432 "Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20432) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD20432GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :BulletGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn0GDNodes_GD20432GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]</xsl:text>
<xsl:text>
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :BulletGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20432GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_BulletGDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_BulletGDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_BulletGDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 9 @l_BulletGDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20437)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20455)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn0GDNodes_GD20432GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD20520GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD20520GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20520 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20520 "Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20520) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD20520GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :BombGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn0GDNodes_GD20520GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :BombGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20520GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_BombGDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_BombGDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_BombGDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 16 @l_BombGDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20525)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20543)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn0GDNodes_GD20520GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD20543GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD20543GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20543 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20543 "Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20543) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD20543GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20548)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20566)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20580)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20548)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20566)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20580)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20543GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20548)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20566)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20580)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20543GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)</xsl:text>
<xsl:text>
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20548)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20566)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20580)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20543GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20548)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20566)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20580)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD20603GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD20603GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20603 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20603 "Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20603) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD20603GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20608)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20627)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20641)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20655)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20673)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20608)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20627)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20641)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20655)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20673)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20603GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20608)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20627)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20641)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20655)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20673)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20603GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20608)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20627)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20641)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20655)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20673)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20603GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20608)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20627)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20641)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20655)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20673)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD20722GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD20722GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20722 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20722 "Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []</xsl:text>
<xsl:text>
            (GDNode/jinit_1 this 20722) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD20722GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20727)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20744)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20727)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20744)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20722GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20727)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20744)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20722GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20727)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20744)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20722GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20727)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20744)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD20744GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD20744GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20744 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20744 "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20744) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD20744GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20749)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20767)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20789)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20767)) :jm_processEnd_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20749)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20767)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20789)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20767)) :jm_processEnd_0)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20744GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20749)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20767)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20789)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20767)) :jm_processEnd_0)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20744GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20749)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20767)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20789)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20767)) :jm_processEnd_0)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20744GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20749)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20789)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20767)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD20991GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD20991GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)</xsl:text>
<xsl:text>
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20991 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20991 "Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20991) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD20991GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20991GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20991GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD20991GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            true))


;;BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD21014GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD21014GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_21014 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_21014 "Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 21014) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD21014GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21019)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21037)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21053)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21019)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21037)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21053)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD21014GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21019)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21037)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21053)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD21014GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21019)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21037)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21053)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD21014GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21019)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21037)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21053)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD21072GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD21072GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_21072 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_21072 "Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 21072) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD21072GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD21072GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD21072GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)</xsl:text>
<xsl:text>

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD21072GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            true))


;;BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD21142GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD21142GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 21142) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD21142GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))


;;BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD21172GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD21172GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_21172 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_21172 "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 21172) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD21172GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21177)) :jm_process_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21177)) :jm_processIndex_1 l_index3)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD21172GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21177)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD21172GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21177)) :jm_processGD_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn0GDNodes_GD21172GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21177)) :jm_processReleased_0)
            false))


;;BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn0GDNodes_GD21241GDNode)

(JR/register 'GD0BuiltIn0GDNodes_GD21241GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_21241 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_21241 "Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 21241) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn0GDNodes_GD21241GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:text>;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.builtin

;;selectedNodeIdSet=7
(ns GD0BuiltIn1GDNodes)

(JR/register 'GD0BuiltIn1GDNodes nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :imageResources nil)
  (JR/fdefault this :NODE_17356 nil)
  (JR/fdefault this :NODE_17386 nil)
  (JR/fdefault this :NODE_17416 nil)
  (JR/fdefault this :NODE_17506 nil)
  (JR/fdefault this :NODE_17596 nil)
  (JR/fdefault this :NODE_17626 nil)
  (JR/fdefault this :NODE_17658 nil)
  (JR/fdefault this :NODE_17688 nil)
  (JR/fdefault this :NODE_17859 nil)
  (JR/fdefault this :NODE_17956 nil)
  (JR/fdefault this :NODE_17979 nil)
  (JR/fdefault this :NODE_18127 nil)
  (JR/fdefault this :NODE_18188 nil)
  (JR/fdefault this :NODE_18375 nil)
  (JR/fdefault this :NODE_18397 nil)
  (JR/fdefault this :NODE_18456 nil)
  (JR/fdefault this :NODE_18935 nil)
  (JR/fdefault this :NODE_18965 nil)
  (JR/fdefault this :NODE_19029 nil)
  (JR/fdefault this :NODE_19136 nil)
  (JR/fdefault this :NODE_19166 nil)
  (JR/fdefault this :NODE_19206 nil)
  (JR/fdefault this :NODE_19236 nil)
  (JR/fdefault this :NODE_19296 nil)
  (JR/fdefault this :NODE_19356 nil)
  (JR/fdefault this :NODE_19416 nil)
  (JR/fdefault this :NODE_19476 nil)
  (JR/fdefault this :NODE_19536 nil)
  (JR/fdefault this :NODE_19559 nil)
  (JR/fdefault this :NODE_19676 nil)
  (JR/fdefault this :NODE_19719 nil)
  (JR/fdefault this :NODE_19786 nil)
  (JR/fdefault this :NODE_19906 nil)
  (JR/fdefault this :NODE_19925 nil)
  (JR/fdefault this :NODE_19968 nil)
  (JR/fdefault this :NODE_19987 nil)
  (JR/fdefault this :NODE_20049 nil)
  (JR/fdefault this :NODE_20258 nil)
  (JR/fdefault this :NODE_20455 nil)
  (JR/fdefault this :NODE_20497 nil)
  (JR/fdefault this :NODE_20699 nil)
  (JR/fdefault this :NODE_20805 nil)
  (JR/fdefault this :NODE_20828 nil)
  (JR/fdefault this :NODE_20877 nil)
  (JR/fdefault this :NODE_21095 nil)
  (JR/fdefault this :NODE_21119 nil)
  (JR/fdefault this :NODE_21267 nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD0GDObjectsFactory :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :imageResources (JR/scall 'GD0SpecialAnimationImageResources :jm_getInstance_0))
    (JR/fset this :NODE_17356 (GD0BuiltIn1GDNodes_GD17356GDNode/jnew_0 this))
    (JR/fset this :NODE_17386 (GD0BuiltIn1GDNodes_GD17386GDNode/jnew_0 this))
    (JR/fset this :NODE_17416 (GD0BuiltIn1GDNodes_GD17416GDNode/jnew_0 this))
    (JR/fset this :NODE_17506 (GD0BuiltIn1GDNodes_GD17506GDNode/jnew_0 this))
    (JR/fset this :NODE_17596 (GD0BuiltIn1GDNodes_GD17596GDNode/jnew_0 this))
    (JR/fset this :NODE_17626 (GD0BuiltIn1GDNodes_GD17626GDNode/jnew_0 this))
    (JR/fset this :NODE_17658 (GD0BuiltIn1GDNodes_GD17658GDNode/jnew_0 this))
    (JR/fset this :NODE_17688 (GD0BuiltIn1GDNodes_GD17688GDNode/jnew_0 this))
    (JR/fset this :NODE_17859 (GD0BuiltIn1GDNodes_GD17859GDNode/jnew_0 this))
    (JR/fset this :NODE_17956 (GD0BuiltIn1GDNodes_GD17956GDNode/jnew_0 this))
    (JR/fset this :NODE_17979 (GD0BuiltIn1GDNodes_GD17979GDNode/jnew_0 this))
    (JR/fset this :NODE_18127 (GD0BuiltIn1GDNodes_GD18127GDNode/jnew_0 this))
    (JR/fset this :NODE_18188 (GD0BuiltIn1GDNodes_GD18188GDNode/jnew_0 this))
    (JR/fset this :NODE_18375 (GD0BuiltIn1GDNodes_GD18375GDNode/jnew_0 this))
    (JR/fset this :NODE_18397 (GD0BuiltIn1GDNodes_GD18397GDNode/jnew_0 this))
    (JR/fset this :NODE_18456 (GD0BuiltIn1GDNodes_GD18456GDNode/jnew_0 this))
    (JR/fset this :NODE_18935 (GD0BuiltIn1GDNodes_GD18935GDNode/jnew_0 this))
    (JR/fset this :NODE_18965 (GD0BuiltIn1GDNodes_GD18965GDNode/jnew_0 this))
    (JR/fset this :NODE_19029 (GD0BuiltIn1GDNodes_GD19029GDNode/jnew_0 this))
    (JR/fset this :NODE_19136 (GD0BuiltIn1GDNodes_GD19136GDNode/jnew_0 this))
    (JR/fset this :NODE_19166 (GD0BuiltIn1GDNodes_GD19166GDNode/jnew_0 this))
    (JR/fset this :NODE_19206 (GD0BuiltIn1GDNodes_GD19206GDNode/jnew_0 this))
    (JR/fset this :NODE_19236 (GD0BuiltIn1GDNodes_GD19236GDNode/jnew_0 this))
    (JR/fset this :NODE_19296 (GD0BuiltIn1GDNodes_GD19296GDNode/jnew_0 this))
    (JR/fset this :NODE_19356 (GD0BuiltIn1GDNodes_GD19356GDNode/jnew_0 this))
    (JR/fset this :NODE_19416 (GD0BuiltIn1GDNodes_GD19416GDNode/jnew_0 this))
    (JR/fset this :NODE_19476 (GD0BuiltIn1GDNodes_GD19476GDNode/jnew_0 this))
    (JR/fset this :NODE_19536 (GD0BuiltIn1GDNodes_GD19536GDNode/jnew_0 this))
    (JR/fset this :NODE_19559 (GD0BuiltIn1GDNodes_GD19559GDNode/jnew_0 this))
    (JR/fset this :NODE_19676 (GD0BuiltIn1GDNodes_GD19676GDNode/jnew_0 this))
    (JR/fset this :NODE_19719 (GD0BuiltIn1GDNodes_GD19719GDNode/jnew_0 this))
    (JR/fset this :NODE_19786 (GD0BuiltIn1GDNodes_GD19786GDNode/jnew_0 this))
    (JR/fset this :NODE_19906 (GD0BuiltIn1GDNodes_GD19906GDNode/jnew_0 this))
    (JR/fset this :NODE_19925 (GD0BuiltIn1GDNodes_GD19925GDNode/jnew_0 this))
    (JR/fset this :NODE_19968 (GD0BuiltIn1GDNodes_GD19968GDNode/jnew_0 this))
    (JR/fset this :NODE_19987 (GD0BuiltIn1GDNodes_GD19987GDNode/jnew_0 this))
    (JR/fset this :NODE_20049 (GD0BuiltIn1GDNodes_GD20049GDNode/jnew_0 this))
    (JR/fset this :NODE_20258 (GD0BuiltIn1GDNodes_GD20258GDNode/jnew_0 this))
    (JR/fset this :NODE_20455 (GD0BuiltIn1GDNodes_GD20455GDNode/jnew_0 this))
    (JR/fset this :NODE_20497 (GD0BuiltIn1GDNodes_GD20497GDNode/jnew_0 this))
    (JR/fset this :NODE_20699 (GD0BuiltIn1GDNodes_GD20699GDNode/jnew_0 this))
    (JR/fset this :NODE_20805 (GD0BuiltIn1GDNodes_GD20805GDNode/jnew_0 this))
    (JR/fset this :NODE_20828 (GD0BuiltIn1GDNodes_GD20828GDNode/jnew_0 this))
    (JR/fset this :NODE_20877 (GD0BuiltIn1GDNodes_GD20877GDNode/jnew_0 this))
    (JR/fset this :NODE_21095 (GD0BuiltIn1GDNodes_GD21095GDNode/jnew_0 this))
    (JR/fset this :NODE_21119 (GD0BuiltIn1GDNodes_GD21119GDNode/jnew_0 this))
    (JR/fset this :NODE_21267 (GD0BuiltIn1GDNodes_GD21267GDNode/jnew_0 this))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD0BuiltIn1GDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0BuiltIn1GDNodes/jstatic_set_instance (GD0BuiltIn1GDNodes/jnew_0))))
        (GD0BuiltIn1GDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes)] (jinit_0 o) o))


;;BuiltinCommonInstructions::Comment - //nodeId=17356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD17356GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD17356GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17356) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD17356GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))


;;BuiltinCommonInstructions::Comment - //nodeId=17386 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD17386GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD17386GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))</xsl:text>
<xsl:text>
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17386) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD17386GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))


;;BuiltinCommonInstructions::ForEach - //nodeId=17416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD17416GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD17416GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17416 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17416 "Event - nodeId=N82952 - 17416 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17416) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD17416GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :LeftGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn1GDNodes_GD17416GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :LeftGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD17416GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_LeftGDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_LeftGDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_LeftGDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 10 @l_LeftGDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17421)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17439)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn1GDNodes_GD17416GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::ForEach - //nodeId=17506 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD17506GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD17506GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17506 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17506 "Event - nodeId=N83042 - 17506 position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17506) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD17506GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :FireGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn1GDNodes_GD17506GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :FireGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD17506GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_FireGDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_FireGDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_FireGDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 12 @l_FireGDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17511)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17529)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn1GDNodes_GD17506GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::Comment - //nodeId=17596 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD17596GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD17596GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17596) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD17596GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))</xsl:text>
<xsl:text>


;;BuiltinCommonInstructions::Standard - //nodeId=17626 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD17626GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD17626GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17626 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17626 "Event - nodeId=N83162 - 17626 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17626) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD17626GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))


;;BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD17658GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD17658GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17658) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD17658GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))


;;BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD17688GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD17688GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17688 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17688 "Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17688) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD17688GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))


;;BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD17859GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD17859GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17859 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17859 "Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17859) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD17859GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn1GDNodes_GD17859GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD17859GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_BackgroundGDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_BackgroundGDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_BackgroundGDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 8 @l_BackgroundGDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17864)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17885)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn1GDNodes_GD17859GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD17956GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD17956GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_17956 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17956 "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17956) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD17956GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17961)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17979)) :jm_process_0)))</xsl:text>
<xsl:text>
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17961)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17979)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD17956GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17961)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17979)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD17956GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17961)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17979)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD17956GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17961)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17979)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD17979GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD17979GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdStrings nil)
  (JR/fdefault this :EVENT_AS_STRING_17979 nil)
  (JR/fdefault this :iterationTotal 0)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :gdStrings (JR/scall 'GDStrings :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_17979 "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 17979) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD17979GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/fset this :iterationTotal 0)
            (JR/jwhile false false (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17981)) :jm_process_0)
                (JR/finc this :iterationTotal 1 :long false)
                (if (== (rem (JR/fget this :iterationTotal) 10000) 0)
                    (do
                    (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (str (JR/s (str (JR/s (JR/fget this :EVENT_AS_STRING_17979)) (JR/s (JR/fget (JR/fget this :gdStrings) :LONG_RUNNING_WHILE_LOOP)))) (JR/s (JR/fget this :iterationTotal))) this (JR/fget (JR/fget this :commonStrings) :PROCESS))))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18005)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18027)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18045)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18067)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18085)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18107)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18005)) :jm_processEnd_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18045)) :jm_processEnd_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18085)) :jm_processEnd_0))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/fset this :iterationTotal 0)
            (JR/jwhile false false (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17981)) :jm_processIndex_1 l_index3)
                (JR/finc this :iterationTotal 1 :long false)
                (if (== (rem (JR/fget this :iterationTotal) 10000) 0)
                    (do
                    (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (str (JR/s (str (JR/s (JR/fget this :EVENT_AS_STRING_17979)) (JR/s (JR/fget (JR/fget this :gdStrings) :LONG_RUNNING_WHILE_LOOP)))) (JR/s (JR/fget this :iterationTotal))) this (JR/fget (JR/fget this :commonStrings) :PROCESS))))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18005)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18027)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18045)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18067)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18085)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18107)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18005)) :jm_processEnd_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18045)) :jm_processEnd_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18085)) :jm_processEnd_0))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD17979GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/fset this :iterationTotal 0)
            (JR/jwhile false false (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17981)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/finc this :iterationTotal 1 :long false)
                (if (== (rem (JR/fget this :iterationTotal) 10000) 0)
                    (do
                    (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (str (JR/s (str (JR/s (JR/fget this :EVENT_AS_STRING_17979)) (JR/s (JR/fget (JR/fget this :gdStrings) :LONG_RUNNING_WHILE_LOOP)))) (JR/s (JR/fget this :iterationTotal))) this (JR/fget (JR/fget this :commonStrings) :PROCESS))))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18005)) :jm_processCreate_0)</xsl:text>
<xsl:text>
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18027)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18045)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18067)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18085)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18107)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18005)) :jm_processEnd_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18045)) :jm_processEnd_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18085)) :jm_processEnd_0))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD17979GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (JR/fset this :iterationTotal 0)
            (JR/jwhile false false (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17981)) :jm_processGD_1 l_gameLayerArray)
                (JR/finc this :iterationTotal 1 :long false)
                (if (== (rem (JR/fget this :iterationTotal) 10000) 0)
                    (do
                    (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (str (JR/s (str (JR/s (JR/fget this :EVENT_AS_STRING_17979)) (JR/s (JR/fget (JR/fget this :gdStrings) :LONG_RUNNING_WHILE_LOOP)))) (JR/s (JR/fget this :iterationTotal))) this (JR/fget (JR/fget this :commonStrings) :PROCESS))))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18005)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18027)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18045)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18067)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18085)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18107)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18005)) :jm_processEnd_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18045)) :jm_processEnd_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18085)) :jm_processEnd_0))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD17979GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)


;;BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD18127GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD18127GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18127 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18127 "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18127) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD18127GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18132)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18150)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18168)) :jm_process_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18132)) :jm_processIndex_1 l_index3)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18150)) :jm_processIndex_1 l_index3)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18168)) :jm_processIndex_1 l_index3)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18127GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18132)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18150)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18168)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18127GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18132)) :jm_processGD_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18150)) :jm_processGD_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18168)) :jm_processGD_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18127GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18132)) :jm_processReleased_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18150)) :jm_processReleased_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18168)) :jm_processReleased_0)
            false))


;;BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD18188GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD18188GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)</xsl:text>
<xsl:text>
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18188 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18188 "Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18188) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD18188GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18188GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18188GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18188GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            true))


;;BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD18375GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD18375GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18375 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18375 "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18375) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD18375GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18380)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18397)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18551)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18711)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18890)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18965)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19166)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18380)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18397)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18551)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18711)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18890)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18965)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19166)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18375GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18380)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18397)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18551)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18711)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18890)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18965)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19166)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18375GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18380)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18397)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18551)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18711)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18890)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18965)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19166)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18375GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18380)) :jm_processReleased_0)</xsl:text>
<xsl:text>
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18397)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18551)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18711)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18890)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18965)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19166)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD18397GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD18397GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18397 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18397 "Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18397) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD18397GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :Invader1GDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn1GDNodes_GD18397GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :Invader1GDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18397GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_Invader1GDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_Invader1GDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_Invader1GDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 4 @l_Invader1GDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18402)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18420)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18438)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18456)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn1GDNodes_GD18397GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD18456GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD18456GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18456 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18456 "Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18456) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD18456GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18461)) :jm_process_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18461)) :jm_processIndex_1 l_index3)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18456GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18461)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18456GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18461)) :jm_processGD_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18456GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18461)) :jm_processReleased_0)
            false))


;;BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD18935GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD18935GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))</xsl:text>
<xsl:text>
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18935) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD18935GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))


;;BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD18965GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD18965GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_18965 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_18965 "Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 18965) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD18965GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_size3 (volatile! nil) l_gdGameLayerList (volatile! nil) l_index3 (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_size3 (JR/invoke (JR/fget (JR/fget this :globals) :EnemyGDGameLayerListOfList) :jm_size_0))
            (do (vreset! l_index3 0)
                (JR/jfor false false (&lt; @l_index3 @l_size3) (do (JR/vinc l_index3 1 :int false))
                (vreset! l_gdGameLayerList (JR/invoke (JR/fget (JR/fget this :globals) :EnemyGDGameLayerListOfList) :jm_get_1 @l_index3))
                (JR/invoke this :jm_processList_1 @l_gdGameLayerList)))
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn1GDNodes_GD18965GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_size3 (volatile! nil) l_gdGameLayerList (volatile! nil) l_index3 (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (vreset! l_size3 (JR/invoke (JR/fget (JR/fget this :globals) :EnemyGDGameLayerListOfList) :jm_size_0))
            (do (vreset! l_index3 0)
                (JR/jfor false false (&lt; @l_index3 @l_size3) (do (JR/vinc l_index3 1 :int false))
                (vreset! l_gdGameLayerList (JR/invoke (JR/fget (JR/fget this :globals) :EnemyGDGameLayerListOfList) :jm_get_1 @l_index3))
                (JR/invoke this :jm_processList_1 @l_gdGameLayerList)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD18965GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_EnemyGDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_EnemyGDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_EnemyGDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 0 @l_EnemyGDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18970)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19072)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn1GDNodes_GD18965GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19029GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19029GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19029 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19029 "Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19029) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19029GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19034)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19052)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19034)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19052)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19029GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19034)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19052)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19029GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19034)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19052)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19029GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19034)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19052)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=</xsl:text>
<xsl:text>
(ns GD0BuiltIn1GDNodes_GD19136GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19136GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19136) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19136GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))


;;BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19166GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19166GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19166 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19166 "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19166) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19166GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19171)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19190)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19171)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19190)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19166GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19171)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19190)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19166GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19171)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19190)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19166GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19171)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19190)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19206GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19206GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19206) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19206GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))


;;BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19236GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19236GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19236 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19236 "Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19236) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19236GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19241)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19259)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19277)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19241)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19259)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19277)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19236GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)</xsl:text>
<xsl:text>
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19241)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19259)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19277)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19236GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19241)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19259)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19277)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19236GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19241)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19259)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19277)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19296GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19296GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19296 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19296 "Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19296) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19296GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19301)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19319)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19337)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19301)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19319)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19337)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19296GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19301)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19319)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19337)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19296GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19301)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19319)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19337)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19296GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19301)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19319)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19337)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19356GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19356GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19356 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19356 "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19356) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19356GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19361)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19379)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19397)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)</xsl:text>
<xsl:text>
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19361)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19379)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19397)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19356GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19361)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19379)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19397)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19356GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19361)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19379)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19397)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19356GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19361)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19379)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19397)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19416GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19416GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19416 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19416 "Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19416) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19416GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19421)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19439)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19457)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19421)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19439)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19457)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19416GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19421)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19439)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19457)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19416GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19421)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19439)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19457)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19416GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19421)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19439)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19457)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19476GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19476GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19476 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19476 "Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]</xsl:text>
<xsl:text>
  (let []
            (GDNode/jinit_1 this 19476) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19476GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19481)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19499)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19517)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19481)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19499)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19517)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19476GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19481)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19499)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19517)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19476GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19481)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19499)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19517)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19476GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19481)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19499)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19517)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Group - //nodeId=19536 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19536GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19536GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19536 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19536 "Event - nodeId=N85072 - 19536 position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19536) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19536GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19536GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19536GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19536GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            true))


;;BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19559GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19559GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19559 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19559 "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19559) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19559GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19559GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19564)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19578)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19592)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19606)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19620)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)</xsl:text>
<xsl:text>
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19634)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19652)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19719)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19786)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19559GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19564)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19578)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19592)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19606)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19620)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19634)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19652)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19719)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19786)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19559GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19564)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19578)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19592)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19606)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19620)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19634)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19652)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19719)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19786)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19676GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19676GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19676 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19676 "Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19676) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19676GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19681)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19699)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19681)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19699)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19676GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19681)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19699)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19676GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19681)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19699)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19676GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19681)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19699)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19719GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19719GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19719 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))</xsl:text>
<xsl:text>
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19719 "Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19719) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19719GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19719GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19724)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19743)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19719GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19724)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19743)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19719GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19724)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19743)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19786GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19786GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19786 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19786 "Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19786) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19786GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19786GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19791)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19810)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19786GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19791)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19810)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19786GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19791)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19810)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19906GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19906GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19906 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19906 "Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19906) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19906GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19906GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19911)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19925)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19906GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19911)) :jm_processGD_1 l_gameLayerArray)</xsl:text>
<xsl:text>
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19925)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19906GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19911)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19925)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19925GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19925GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19925 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19925 "Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19925) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19925GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19930)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19948)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19930)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19948)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19925GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19930)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19948)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19925GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19930)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19948)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19925GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19930)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19948)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19968GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19968GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19968 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19968 "Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19968) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19968GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19968GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19973)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19987)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19968GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19973)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19987)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19968GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19973)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19987)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD19987GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD19987GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_19987 nil)</xsl:text>
<xsl:text>
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_19987 "Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 19987) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD19987GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19992)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20010)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19992)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20010)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19987GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19992)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20010)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19987GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19992)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20010)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD19987GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19992)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20010)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD20049GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD20049GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20049 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20049 "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20049) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD20049GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20054)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20072)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20094)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20072)) :jm_processEnd_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20054)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20072)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20094)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20072)) :jm_processEnd_0)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20049GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20054)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20072)) :jm_processCreate_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20094)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20072)) :jm_processEnd_0)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20049GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20054)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20072)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20094)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20072)) :jm_processEnd_0)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20049GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20054)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20094)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20072)) :jm_processReleased_0)</xsl:text>
<xsl:text>
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD20258GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD20258GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20258 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20258 "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20258) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD20258GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20263)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20282)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20296)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20310)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20328)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20263)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20282)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20296)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20310)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20328)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20258GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20263)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20282)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20296)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20310)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20328)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20258GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20263)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20282)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20296)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20310)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20328)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20258GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20263)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20282)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20296)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20310)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20328)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD20455GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD20455GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20455 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20455 "Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20455) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD20455GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20460)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20478)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20460)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20478)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20455GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]</xsl:text>
<xsl:text>
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20460)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20478)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20455GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20460)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20478)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20455GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20460)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20478)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD20497GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD20497GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20497 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20497 "Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20497) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD20497GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20497GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20497GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20497GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            true))


;;BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD20699GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD20699GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20699 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20699 "Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20699) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD20699GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20699GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20699GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20699GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            true))


;;BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD20805GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD20805GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20805 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20805 "Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20805) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD20805GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let [ l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :UFOGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke this :jm_process_0)))
(JR/signature 'GD0BuiltIn1GDNodes_GD20805GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray l_gdGameLayerList (volatile! nil)]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)</xsl:text>
<xsl:text>
            (vreset! l_gdGameLayerList (JR/fget (JR/fget this :globals) :UFOGDGameLayerList))
            (JR/invoke this :jm_processList_1 @l_gdGameLayerList)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20805GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processList_1 [this p_gdGameLayerList]
  (let [ l_gdGameLayerList p_gdGameLayerList l_UFOGDGameLayer (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil)]
            (vreset! l_UFOGDGameLayer nil)
            (vreset! l_index 0)
            (JR/jwhile false false (&lt; @l_index (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                (vreset! l_UFOGDGameLayer (JR/invoke l_gdGameLayerList :jm_get_1 @l_index))
                (JR/aset* (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray) 15 @l_UFOGDGameLayer)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20810)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20828)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (if (&gt; @l_initialSize (JR/invoke l_gdGameLayerList :jm_size_0))
                    (do
                    (JR/vinc l_index -1 :int false)))
                (JR/vinc l_index 1 :int false))))
(JR/signature 'GD0BuiltIn1GDNodes_GD20805GDNode :jm_processList_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_processList_1)


;;BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD20828GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD20828GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20828 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20828 "Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20828) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD20828GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20833)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20847)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20833)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20847)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20828GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20833)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20847)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20828GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20833)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20847)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20828GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20833)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20847)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD20877GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD20877GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_20877 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_20877 "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 20877) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD20877GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20882)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20901)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20915)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20929)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20947)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20965)) :jm_processGD_1 (JR/fget (JR/fget this :gameGlobals) :tempGameLayerArray))))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20882)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20901)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20915)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20929)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20947)) :jm_processIndex_1 l_index3)</xsl:text>
<xsl:text>
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20965)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20877GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20882)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20901)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20915)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20929)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20947)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20965)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20877GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20882)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20901)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20915)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20929)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20947)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20965)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD20877GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20882)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20901)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20915)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20929)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20947)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20965)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD21095GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD21095GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_21095 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_21095 "Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 21095) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD21095GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21100)) :jm_process_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21100)) :jm_processIndex_1 l_index3)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD21095GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21100)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD21095GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21100)) :jm_processGD_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD21095GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21100)) :jm_processReleased_0)
            false))


;;BuiltinCommonInstructions::Group - //nodeId=21119 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD21119GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD21119GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_21119 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_21119 "Event - nodeId=N86655 - 21119 position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 21119) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD21119GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD21119GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]</xsl:text>
<xsl:text>
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD21119GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD21119GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            true))


;;BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD0BuiltIn1GDNodes_GD21267GDNode)

(JR/register 'GD0BuiltIn1GDNodes_GD21267GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_21267 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_21267 "Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 21267) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0BuiltIn1GDNodes_GD21267GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21272)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21290)) :jm_process_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21272)) :jm_processIndex_1 l_index3)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21290)) :jm_processIndex_1 l_index3)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD21267GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21272)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21290)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD21267GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21272)) :jm_processGD_1 l_gameLayerArray)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21290)) :jm_processGD_1 l_gameLayerArray)
            true))
(JR/signature 'GD0BuiltIn1GDNodes_GD21267GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21272)) :jm_processReleased_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21290)) :jm_processReleased_0)
            false))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:text>;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.builtin

;;selectedNodeIdSet=4
(ns GD1BuiltIn0GDNodes)

(JR/register 'GD1BuiltIn0GDNodes nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :imageResources nil)
  (JR/fdefault this :NODE_22250 nil)
  (JR/fdefault this :NODE_22424 nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD1GDObjectsFactory :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :imageResources (JR/scall 'GD1SpecialAnimationImageResources :jm_getInstance_0))
    (JR/fset this :NODE_22250 (GD1BuiltIn0GDNodes_GD22250GDNode/jnew_0 this))
    (JR/fset this :NODE_22424 (GD1BuiltIn0GDNodes_GD22424GDNode/jnew_0 this))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD1BuiltIn0GDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1BuiltIn0GDNodes/jstatic_set_instance (GD1BuiltIn0GDNodes/jnew_0))))
        (GD1BuiltIn0GDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1BuiltIn0GDNodes)] (jinit_0 o) o))


;;BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD1BuiltIn0GDNodes_GD22250GDNode)

(JR/register 'GD1BuiltIn0GDNodes_GD22250GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_22250 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_22250 "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 22250) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD1BuiltIn0GDNodes_GD22250GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22255)) :jm_process_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22266)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22284)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22302)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22320)) :jm_process_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22338)) :jm_process_0)))
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22255)) :jm_processIndex_1 l_index3)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22266)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22284)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22302)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22320)) :jm_processIndex_1 l_index3)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22338)) :jm_processIndex_1 l_index3)))
            true))
(JR/signature 'GD1BuiltIn0GDNodes_GD22250GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22255)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22266)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22284)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22302)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22320)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22338)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD1BuiltIn0GDNodes_GD22250GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22255)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22266)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22284)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22302)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22320)) :jm_processGD_1 l_gameLayerArray)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22338)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD1BuiltIn0GDNodes_GD22250GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22255)) :jm_processReleased_0)</xsl:text>
<xsl:text>
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22266)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22284)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22302)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22320)) :jm_processReleased_0)
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22338)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))


;;BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD1BuiltIn0GDNodes_GD22424GDNode)

(JR/register 'GD1BuiltIn0GDNodes_GD22424GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_22424 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_22424 "Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 22424) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD1BuiltIn0GDNodes_GD22424GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD1BuiltIn0GDNodes_GD22424GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22429)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22440)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD1BuiltIn0GDNodes_GD22424GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22429)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22440)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD1BuiltIn0GDNodes_GD22424GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22429)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22440)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:text>;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.builtin

;;selectedNodeIdSet=7
(ns GD1BuiltIn1GDNodes)

(JR/register 'GD1BuiltIn1GDNodes nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :imageResources nil)
  (JR/fdefault this :NODE_22357 nil)
  (JR/fdefault this :NODE_22387 nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD1GDObjectsFactory :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :imageResources (JR/scall 'GD1SpecialAnimationImageResources :jm_getInstance_0))
    (JR/fset this :NODE_22357 (GD1BuiltIn1GDNodes_GD22357GDNode/jnew_0 this))
    (JR/fset this :NODE_22387 (GD1BuiltIn1GDNodes_GD22387GDNode/jnew_0 this))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD1BuiltIn1GDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1BuiltIn1GDNodes/jstatic_set_instance (GD1BuiltIn1GDNodes/jnew_0))))
        (GD1BuiltIn1GDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1BuiltIn1GDNodes)] (jinit_0 o) o))


;;BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD1BuiltIn1GDNodes_GD22357GDNode)

(JR/register 'GD1BuiltIn1GDNodes_GD22357GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 22357) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD1BuiltIn1GDNodes_GD22357GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))


;;BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(ns GD1BuiltIn1GDNodes_GD22387GDNode)

(JR/register 'GD1BuiltIn1GDNodes_GD22387GDNode 'GDNode '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :EVENT_AS_STRING_22387 nil)
        (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
        (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
        (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
        (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
        (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :EVENT_AS_STRING_22387 "Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
  this)

        
(defn jinit_0 [this]
  (let []
            (GDNode/jinit_1 this 22387) (jinitfields this))
  this)

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD1BuiltIn1GDNodes_GD22387GDNode)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_process_0 [this]
  (let []
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))

        
(defn jm_processIndex_1 [this p_index3]
  (let [ l_index3 p_index3]
            (JR/invoke-super 'GDNode this :jm_processStats_0)
            true))
(JR/signature 'GD1BuiltIn1GDNodes_GD22387GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

        
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
            (JR/invoke-super 'GDNode this :jm_processMotionStats_1 l_motionGestureEvent)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22392)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22406)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            true))
(JR/signature 'GD1BuiltIn1GDNodes_GD22387GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

        
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
            (JR/invoke-super 'GDNode this :jm_processGDStats_1 l_gameLayerArray)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22392)) :jm_processGD_1 l_gameLayerArray)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22406)) :jm_processGD_1 l_gameLayerArray)))
            true))
(JR/signature 'GD1BuiltIn1GDNodes_GD22387GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

        
(defn jm_processReleased_0 [this]
  (let [](JR/method
            (JR/invoke-super 'GDNode this :jm_processReleasedStats_0)
            (if (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22392)) :jm_processReleased_0)
                (do
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22406)) :jm_processReleased_0)
                (JR/jreturn true)))
            false)))



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
