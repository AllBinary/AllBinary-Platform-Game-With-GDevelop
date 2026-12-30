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
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutCondition name=Phase1
defmodule GD0SpecialAnimationConditionGDNodes do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SpecialAnimation
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :touchScreenFactory, nil)
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :groupLayerManagerListener, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :gdNodes, nil)
    JR.put(this, :objectStrings, nil)
    JR.put(this, :gdNodeStatsFactory, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :gdBehaviorUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    JR.put(this, :imageResources, nil)
    JR.put(this, :resources, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :EMPTY_STRING, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :touchScreenFactory, TouchScreenFactory.jm_getInstance())
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :groupLayerManagerListener, GroupLayerManagerListener.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :gdNodes, JR.call(GDNodeUtil.jm_getInstance(), :jm_getOrCreateInstance, [0]))
        JR.rput(this, :objectStrings, GDObjectStrings.jm_getInstance())
        JR.rput(this, :gdNodeStatsFactory, GDNodeStatsFactory.jm_getInstance())
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :gdBehaviorUtil, GDBehaviorUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
        JR.rput(this, :imageResources, GD0SpecialAnimationImageResources.jm_getInstance())
        JR.rput(this, :resources, GD0SpecialAnimationGDResources.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0SpecialAnimationConditionGDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0SpecialAnimationConditionGDNodes.jstatic_set_instance(GD0SpecialAnimationConditionGDNodes.jnew())
        end
        throw({:jreturn, GD0SpecialAnimationConditionGDNodes.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        SpecialAnimation.jinit(this, AnimationBehavior.jm_getInstance())
        GD0SpecialAnimationConditionGDNodes.jinitfields(this)
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_Anon_init_1.jnew(</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>), l_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)
            l_NODE_17961 = GD0SpecialAnimationConditionGDNodes_Anon_init_2.jnew(17961)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17961)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17961")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17961), l_NODE_17961)
            l_NODE_17981 = GD0SpecialAnimationConditionGDNodes_Anon_init_3.jnew(17981)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17981)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17981")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17981), l_NODE_17981)
            l_NODE_18246 = GD0SpecialAnimationConditionGDNodes_Anon_init_4.jnew(18246)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18246)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18246")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18246), l_NODE_18246)
            l_NODE_18306 = GD0SpecialAnimationConditionGDNodes_Anon_init_5.jnew(18306)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18306)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18306")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18306), l_NODE_18306)
            l_NODE_18380 = GD0SpecialAnimationConditionGDNodes_Anon_init_6.jnew(18380)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18380)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18380")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18380), l_NODE_18380)
            l_NODE_18461 = GD0SpecialAnimationConditionGDNodes_Anon_init_7.jnew(18461)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18461)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18461")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18461), l_NODE_18461)
            l_NODE_18463 = GD0SpecialAnimationConditionGDNodes_Anon_init_8.jnew(18463)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18463)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18463")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18463), l_NODE_18463)
            l_NODE_18481 = GD0SpecialAnimationConditionGDNodes_Anon_init_9.jnew(18481)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18481)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18481")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18481), l_NODE_18481)
            l_NODE_18615 = GD0SpecialAnimationConditionGDNodes_Anon_init_10.jnew(18615)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18615)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18615")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18615), l_NODE_18615)
            l_NODE_18617 = GD0SpecialAnimationConditionGDNodes_Anon_init_11.jnew(18617)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18617)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18617")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18617), l_NODE_18617)
            l_NODE_18635 = GD0SpecialAnimationConditionGDNodes_Anon_init_12.jnew(18635)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18635)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18635")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18635), l_NODE_18635)
            l_NODE_18775 = GD0SpecialAnimationConditionGDNodes_Anon_init_13.jnew(18775)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18775)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18775")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18775), l_NODE_18775)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            l_NODE_18777 = GD0SpecialAnimationConditionGDNodes_Anon_init_14.jnew(18777)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18777)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18777")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18777), l_NODE_18777)
            l_NODE_18795 = GD0SpecialAnimationConditionGDNodes_Anon_init_15.jnew(18795)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18795)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18795")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18795), l_NODE_18795)
            l_NODE_18975 = GD0SpecialAnimationConditionGDNodes_Anon_init_16.jnew(18975)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18975)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18975")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18975), l_NODE_18975)
            l_NODE_19034 = GD0SpecialAnimationConditionGDNodes_Anon_init_17.jnew(19034)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19034)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19034")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19034), l_NODE_19034)
            l_NODE_19077 = GD0SpecialAnimationConditionGDNodes_Anon_init_18.jnew(19077)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19077)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19077")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19077), l_NODE_19077)
            l_NODE_19171 = GD0SpecialAnimationConditionGDNodes_Anon_init_19.jnew(19171)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19171)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19171")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19171), l_NODE_19171)
            l_NODE_19241 = GD0SpecialAnimationConditionGDNodes_Anon_init_20.jnew(19241)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19241)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19241")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19241), l_NODE_19241)
            l_NODE_19301 = GD0SpecialAnimationConditionGDNodes_Anon_init_21.jnew(19301)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19301)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19301")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19301), l_NODE_19301)
            l_NODE_19361 = GD0SpecialAnimationConditionGDNodes_Anon_init_22.jnew(19361)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19361)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19361")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19361), l_NODE_19361)
            l_NODE_19421 = GD0SpecialAnimationConditionGDNodes_Anon_init_23.jnew(19421)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19421)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19421")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19421), l_NODE_19421)
            l_NODE_19481 = GD0SpecialAnimationConditionGDNodes_Anon_init_24.jnew(19481)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19481)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19481")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19481), l_NODE_19481)
            l_NODE_19564 = GD0SpecialAnimationConditionGDNodes_Anon_init_25.jnew(19564)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19564)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19564")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19564), l_NODE_19564)
            l_NODE_19657 = GD0SpecialAnimationConditionGDNodes_Anon_init_26.jnew(19657)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19657)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19657")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19657), l_NODE_19657)
            JR.call(JR.get(JR.get(this, :gdNodes), :runnableList), :jm_add, [JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19657))])
            l_NODE_19681 = GD0SpecialAnimationConditionGDNodes_Anon_init_27.jnew(19681)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19681)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19681")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19681), l_NODE_19681)
            l_NODE_19724 = GD0SpecialAnimationConditionGDNodes_Anon_init_28.jnew(19724)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19724)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19724")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19724), l_NODE_19724)
            JR.call(JR.get(JR.get(this, :gdNodes), :runnableList), :jm_add, [JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19724))])
            l_NODE_19748 = GD0SpecialAnimationConditionGDNodes_Anon_init_29.jnew(19748)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19748)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19748")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19748), l_NODE_19748)
            l_NODE_19791 = GD0SpecialAnimationConditionGDNodes_Anon_init_30.jnew(19791)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19791)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19791")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19791), l_NODE_19791)
            JR.call(JR.get(JR.get(this, :gdNodes), :runnableList), :jm_add, [JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19791))])
            l_NODE_19815 = GD0SpecialAnimationConditionGDNodes_Anon_init_31.jnew(19815)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19815)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19815")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19815), l_NODE_19815)
            l_NODE_19911 = GD0SpecialAnimationConditionGDNodes_Anon_init_32.jnew(19911)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19911)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19911")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19911), l_NODE_19911)
            l_NODE_19930 = GD0SpecialAnimationConditionGDNodes_Anon_init_33.jnew(19930)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19930)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19930")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19930), l_NODE_19930)
            l_NODE_19973 = GD0SpecialAnimationConditionGDNodes_Anon_init_34.jnew(19973)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19973)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19973")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19973), l_NODE_19973)
            l_NODE_19992 = GD0SpecialAnimationConditionGDNodes_Anon_init_35.jnew(19992)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19992)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19992")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19992), l_NODE_19992)
            l_NODE_20035 = GD0SpecialAnimationConditionGDNodes_Anon_init_36.jnew(20035)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20035)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20035")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20035), l_NODE_20035)
            l_NODE_20054 = GD0SpecialAnimationConditionGDNodes_Anon_init_37.jnew(20054)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20054)) != nil) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                throw({:jexception, JR.exception("RuntimeException", "20054")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20054), l_NODE_20054)
            l_NODE_20149 = GD0SpecialAnimationConditionGDNodes_Anon_init_38.jnew(20149)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20149)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20149")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20149), l_NODE_20149)
            l_NODE_20263 = GD0SpecialAnimationConditionGDNodes_Anon_init_39.jnew(20263)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20263)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20263")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20263), l_NODE_20263)
            l_NODE_20359 = GD0SpecialAnimationConditionGDNodes_Anon_init_40.jnew(20359)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20359)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20359")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20359), l_NODE_20359)
            l_NODE_20460 = GD0SpecialAnimationConditionGDNodes_Anon_init_41.jnew(20460)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20460)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20460")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20460), l_NODE_20460)
            l_NODE_20548 = GD0SpecialAnimationConditionGDNodes_Anon_init_42.jnew(20548)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20548)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20548")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20548), l_NODE_20548)
            l_NODE_20608 = GD0SpecialAnimationConditionGDNodes_Anon_init_43.jnew(20608)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20608)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20608")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20608), l_NODE_20608)
            l_NODE_20727 = GD0SpecialAnimationConditionGDNodes_Anon_init_44.jnew(20727)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20727)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20727")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20727), l_NODE_20727)
            l_NODE_20749 = GD0SpecialAnimationConditionGDNodes_Anon_init_45.jnew(20749)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20749)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20749")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20749), l_NODE_20749)
            l_NODE_20833 = GD0SpecialAnimationConditionGDNodes_Anon_init_46.jnew(20833)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20833)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20833")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20833), l_NODE_20833)
            l_NODE_20882 = GD0SpecialAnimationConditionGDNodes_Anon_init_47.jnew(20882)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20882)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20882")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20882), l_NODE_20882)
            l_NODE_21019 = GD0SpecialAnimationConditionGDNodes_Anon_init_48.jnew(21019)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21019)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21019")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21019), l_NODE_21019)
            l_NODE_21177 = GD0SpecialAnimationConditionGDNodes_Anon_init_49.jnew(21177)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21177)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21177")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21177), l_NODE_21177)
            l_NODE_21179 = GD0SpecialAnimationConditionGDNodes_Anon_init_50.jnew(21179)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21179)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21179")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21179), l_NODE_21179)
            l_NODE_21198 = GD0SpecialAnimationConditionGDNodes_Anon_init_51.jnew(21198)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21198)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21198")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21198), l_NODE_21198)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_1.jinitfields(this)
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, "Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.get(JR.get(this, :gameGlobalsFactory), :newCanvas) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_10 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_18615, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_10.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_18615, "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, true)
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18617)), :jm_process, []) do
            JR.lset(f, :result, false)
        end
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18635)), :jm_process, []) do
            JR.lset(f, :result, false)
        end
        if JR.lget(f, :result) do
            JR.call(this, :jm_processSub, [])
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        JR.lset(f, :result, true)
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18617)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.lset(f, :result, false)
        end
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18635)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.lset(f, :result, false)
        end
        if JR.lget(f, :result) do
            JR.call(this, :jm_processMotionSub, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.lset(f, :result, true)
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18617)), :jm_processGD, [p_gameLayerArray]) do
            JR.lset(f, :result, false)
        end
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18635)), :jm_processGD, [p_gameLayerArray]) do
            JR.lset(f, :result, false)
        end
        if JR.lget(f, :result) do
            JR.call(this, :jm_processArraySub, [p_gameLayerArray])
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processSub(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18660)), :jm_processCreate, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18682)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18660)), :jm_processEnd, [])
    end)
  end


  def jm_processMotionSub(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18660)), :jm_processCreate, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18682)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18660)), :jm_processEnd, [])
    end)
  end


  def jm_processArraySub(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18660)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18682)), :jm_processGD, [p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18660)), :jm_processEnd, [])
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_11 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_18617, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_11.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_18617, "Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :bombCount) &lt; JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :BOMB_MAX)])) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            l_Invader2GDGameLayer = JR.aget(p_gameLayerArray, 5)
            l_Invader2 = JR.get(l_Invader2GDGameLayer, :gdObject)
            if (JR.get(JR.get(this, :globals), :bombCount) &lt; JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :BOMB_MAX)])) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_18617)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_12 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>

  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_18635, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_12.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_18635, "Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :randomValue) &lt; JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :bombFrequency)])) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            l_Invader2GDGameLayer = JR.aget(p_gameLayerArray, 5)
            l_Invader2 = JR.get(l_Invader2GDGameLayer, :gdObject)
            if (JR.get(JR.get(this, :globals), :randomValue) &lt; JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :bombFrequency)])) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_18635)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_13 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_18775, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_13.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_18775, "Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, true)
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18777)), :jm_process, []) do
            JR.lset(f, :result, false)
        end
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18795)), :jm_process, []) do
            JR.lset(f, :result, false)
        end
        if JR.lget(f, :result) do
            JR.call(this, :jm_processSub, [])
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        JR.lset(f, :result, true)
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18777)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.lset(f, :result, false)
        end
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18795)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.lset(f, :result, false)
        end
        if JR.lget(f, :result) do
            JR.call(this, :jm_processMotionSub, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.lset(f, :result, true)
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18777)), :jm_processGD, [p_gameLayerArray]) do
            JR.lset(f, :result, false)
        end
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18795)), :jm_processGD, [p_gameLayerArray]) do
            JR.lset(f, :result, false)
        end
        if JR.lget(f, :result) do
            JR.call(this, :jm_processArraySub, [p_gameLayerArray])
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processSub(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)), :jm_processCreate, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18842)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18860)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)), :jm_processEnd, [])
    end)
  end


  def jm_processMotionSub(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)), :jm_processCreate, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18842)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18860)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)), :jm_processEnd, [])
    end)
  end


  def jm_processArraySub(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18842)), :jm_processGD, [p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18860)), :jm_processGD, [p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)), :jm_processEnd, [])
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_14 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_18777, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_14.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_18777, "Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :bombCount) &lt; JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :BOMB_MAX)])) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            l_Invader3GDGameLayer = JR.aget(p_gameLayerArray, 6)
            l_Invader3 = JR.get(l_Invader3GDGameLayer, :gdObject)
            if (JR.get(JR.get(this, :globals), :bombCount) &lt; JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :BOMB_MAX)])) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_18777)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_15 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_18795, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_15.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_18795, "Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :randomValue) &lt; JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :bombFrequency)])) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            l_Invader3GDGameLayer = JR.aget(p_gameLayerArray, 6)
            l_Invader3 = JR.get(l_Invader3GDGameLayer, :gdObject)
            if (JR.get(JR.get(this, :globals), :randomValue) &lt; JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :bombFrequency)])) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_18795)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_16 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_18975, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_16.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_18975, "Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            l_EnemyGDGameLayer = JR.aget(p_gameLayerArray, 0)
            l_Enemy = JR.get(l_EnemyGDGameLayer, :gdObject)
            if (JR.call(l_EnemyGDGameLayer, :jm_getXP, []) &lt; 60) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_18975)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_17 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19034, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_17.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19034, "Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if ((JR.get(JR.get(this, :globals), :delayNominator) * 1.0) &gt; 0.1) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            l_EnemyGDGameLayer = JR.aget(p_gameLayerArray, 0)
            l_Enemy = JR.get(l_EnemyGDGameLayer, :gdObject)
            if ((JR.get(JR.get(this, :globals), :delayNominator) * 1.0) &gt; 0.1) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19034)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_18 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19077, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_18.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19077, "Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            l_EnemyGDGameLayer = JR.aget(p_gameLayerArray, 0)
            l_Enemy = JR.get(l_EnemyGDGameLayer, :gdObject)
            if (JR.call(l_EnemyGDGameLayer, :jm_getXP, []) &gt; JR.call(JR.get(this, :gdUtil), :jm_SceneWindowWidth, [])) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19077)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_19 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19171, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_19.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19171, "Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_EnemySize2 = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_size, [])
        (jloop_n86198 = fn jloop_n86198, l_EnemyIndex2 -&gt;
          if (l_EnemyIndex2 &lt; l_EnemySize2) do
            l_gdGameLayerList2 = (JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_get, [l_EnemyIndex2]))
            l_gdGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            JR.lset(f, :index2, 0)
            unless JR.LayerBounds.disjoint(l_gdGameLayerList2, l_gdGameLayerList) do
            JR.jwhile(fn -&gt; (JR.lget(f, :index2) &lt; JR.call(l_gdGameLayerList2, :jm_size, [])) end, fn -&gt;
                l_initialSize2 = JR.call(l_gdGameLayerList2, :jm_size, [])
                l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [JR.lget(f, :index2)])
                JR.lset(f, :index, 0)
                JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
                    l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
                    l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
                    if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                        if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_19171)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                            throw({:jreturn, JR.lget(f, :result)})
                        end
                        JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                        JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                        JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                        JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 44, l_gameLayer)
                        JR.lset(f, :result, true)
                    end
                    if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                        JR.lpostinc(f, :index, -1, :int32)
                    end
                    JR.lpostinc(f, :index, 1, :int32)
                end)
                if (l_initialSize2 &gt; JR.call(l_gdGameLayerList2, :jm_size, [])) do
                    JR.lpostinc(f, :index2, -1, :int32)
                end
                JR.lpostinc(f, :index2, 1, :int32)
            end)
            end
            jloop_n86198.(jloop_n86198, JR.int32(l_EnemyIndex2 + 1))
          end
        end
        jloop_n86198.(jloop_n86198, 0))
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_EnemySize2 = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_size, [])
        (jloop_n87504 = fn jloop_n87504, l_EnemyIndex2 -&gt;
          if (l_EnemyIndex2 &lt; l_EnemySize2) do
            l_gdGameLayerList2 = (JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_get, [l_EnemyIndex2]))
            l_gdGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
            l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [p_index3])
            JR.lset(f, :index, 0)
            JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
                l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
                l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
                if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                    if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_19171)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                        throw({:jreturn, JR.lget(f, :result)})
                    end
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 44, l_gameLayer)
                    JR.lset(f, :result, true)
                end
                if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                    JR.lpostinc(f, :index, -1, :int32)
                end
                JR.lpostinc(f, :index, 1, :int32)
            end)
            jloop_n87504.(jloop_n87504, JR.int32(l_EnemyIndex2 + 1))
          end
        end
        jloop_n87504.(jloop_n87504, 0))
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :result, false)
        try do
            l_BaseGDGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
            if (JR.call(l_BaseGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_BaseGDGameLayer25 = JR.call(l_BaseGDGameLayerList, :jm_get, [0])
            l_Base25 = JR.get(l_BaseGDGameLayer25, :gdObject)
            l_sizeG = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_size, [])
            (jloop_n89032 = fn jloop_n89032, l_indexG -&gt;
              if (l_indexG &lt; l_sizeG) do
                l_EnemyGDGameLayerList = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_get, [l_indexG])
                if (JR.call(l_EnemyGDGameLayerList, :jm_size, []) == 0) do
                    throw({:jreturn, false})
                end
                l_EnemyGDGameLayer = JR.call(l_EnemyGDGameLayerList, :jm_get, [0])
                l_Enemy = JR.get(l_EnemyGDGameLayer, :gdObject)
                if JR.call(JR.call(l_BaseGDGameLayer25, :jm_getCollidableInferface, []), :jm_isCollision, [l_BaseGDGameLayer25, l_EnemyGDGameLayer]) do
                    if JR.call(l_BaseGDGameLayer25, :jm_isDestroyed, []) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_19171)) &lt;&gt; " GD Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                        throw({:jreturn, JR.lget(f, :result)})
                    end
                    JR.aset(p_gameLayerArray, 0, l_EnemyGDGameLayer)
                    JR.aset(p_gameLayerArray, 44, l_BaseGDGameLayer25)
                    JR.lset(f, :result, true)
                end
                jloop_n89032.(jloop_n89032, JR.int32(l_indexG + 1))
              end
            end
            jloop_n89032.(jloop_n89032, 0))
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19171)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_17961, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_2.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_17961, "Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :invader1Count) &lt; 9) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            if (JR.get(JR.get(this, :globals), :invader1Count) &lt; 9) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_17961)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_20 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19241, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_20.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19241, "Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :enemyCount) &lt; 3) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            if (JR.get(JR.get(this, :globals), :enemyCount) &lt; 3) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19241)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_21 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19301, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_21.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19301, "Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :enemyCount) &lt; 7) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            if (JR.get(JR.get(this, :globals), :enemyCount) &lt; 7) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19301)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_22 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19361, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_22.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19361, "Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :enemyCount) &lt; 12) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            if (JR.get(JR.get(this, :globals), :enemyCount) &lt; 12) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19361)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_23 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19421, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_23.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19421, "Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :enemyCount) &lt; 18) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            if (JR.get(JR.get(this, :globals), :enemyCount) &lt; 18) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19421)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_24 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19481, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_24.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19481, "Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :enemyCount) &lt; 23) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            if (JR.get(JR.get(this, :globals), :enemyCount) &lt; 23) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19481)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_25 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19564, nil)
    JR.put(this, :released, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_25.jinitfields(this)
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19564, "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,")
        JR.put(this, :released, true)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19578)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19592)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19606)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19620)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19634)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19652)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19719)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19786)), :jm_process, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if (JR.call(p_motionGestureEvent, :jm_getMotionGesture, []) == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
            JR.put(this, :released, true)
            throw({:jreturn, false})
        end
        if (JR.call(p_motionGestureEvent, :jm_getMotionGesture, []) == JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED)) do
            JR.put(this, :released, false)
        end
        if JR.get(this, :released) do
            throw({:jreturn, false})
        end
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19578)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19592)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19606)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19620)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19634)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19652)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19719)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19786)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(this, :jm_processReleasedStats, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19578)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19592)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19606)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19620)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19634)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19652)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19719)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19786)), :jm_processReleased, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19564)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_26 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19657, nil)
    JR.put(this, :runnable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_26.jinitfields(this)
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19657, "Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,")
        JR.rput(this, :runnable, GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1.jnew())
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.rput(this, :currentRunnable, JR.get(this, :runnable))
        throw({:jreturn, true})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        l_size = JR.call(JR.get(JR.get(this, :globals), :LeftGDGameLayerList), :jm_size, [])
        JR.lset(f, :gameLayer, nil)
        (jloop_n86391 = fn jloop_n86391, l_index -&gt;
          if (l_index &lt; l_size) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :LeftGDGameLayerList), :jm_get, [l_index]))
            l_point = JR.call(p_motionGestureEvent, :jm_getCurrentPoint, [])
            if JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isInside, [JR.call(JR.lget(f, :gameLayer), :jm_getXP, []), (JR.call(JR.lget(f, :gameLayer), :jm_getYP, []) - 2), JR.call(JR.lget(f, :gameLayer), :jm_getX2, []), JR.add(JR.call(JR.lget(f, :gameLayer), :jm_getY2, []), 2), JR.call(l_point, :jm_getX, []), JR.call(l_point, :jm_getY, [])]) do
                if (p_lastMotionGestureInput == JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED)) do
                    throw({:jreturn, JR.call(this, :jm_process, [])})
                else
                    if (p_lastMotionGestureInput == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
                    JR.call(this, :jm_processReleased, [])
                end
                end
            else
                JR.call(this, :jm_processReleased, [])
            end
            jloop_n86391.(jloop_n86391, JR.int32(l_index + 1))
          end
        end
        jloop_n86391.(jloop_n86391, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if (JR.get(this, :currentRunnable) != NullRunnable.jm_getInstance()) do
            JR.rput(this, :currentRunnable, NullRunnable.jm_getInstance())
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19676)), :jm_processReleased, [])
        else
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            nil
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19657)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_26

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABRunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :globals, nil)
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :gdNodeStatsFactory, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        ABRunnable.jinit(this)
        GD0SpecialAnimationConditionGDNodes_Anon_init_26_Anon_init_1.jinitfields(this)
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :gdNodeStatsFactory, GDNodeStatsFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
    end)
  end


  def jm_run(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :gdNodeStatsFactory), :jm_push, [0, 19657])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19676)), :jm_process, [])
            JR.call(JR.get(this, :gdNodeStatsFactory), :jm_push, [1, 19657])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; "Runnable", this, JR.get(JR.get(this, :commonStrings), :RUN), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_27 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19681, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_27.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19681, "Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        l_size = JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_size, [])
        JR.lset(f, :ShipGDGameLayer, nil)
        JR.lset(f, :Ship, nil)
        (jloop_n86201 = fn jloop_n86201, l_index -&gt;
          if (l_index &lt; l_size) do
            JR.lset(f, :ShipGDGameLayer, JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_get, [l_index]))
            JR.lset(f, :Ship, JR.get(JR.lget(f, :ShipGDGameLayer), :gdObject))
            if (JR.call(JR.lget(f, :ShipGDGameLayer), :jm_getXP, []) &gt; 50) do
                throw({:jreturn, true})
            end
            jloop_n86201.(jloop_n86201, JR.int32(l_index + 1))
          end
        end
        jloop_n86201.(jloop_n86201, 0))
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            if true do
                throw({:jexception, JR.exception("RuntimeException", "")})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19681)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_28 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19724, nil)
    JR.put(this, :runnable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_28.jinitfields(this)
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19724, "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,")
        JR.rput(this, :runnable, GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1.jnew())
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.rput(this, :currentRunnable, JR.get(this, :runnable))
        throw({:jreturn, true})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        l_size = JR.call(JR.get(JR.get(this, :globals), :RightGDGameLayerList), :jm_size, [])
        JR.lset(f, :gameLayer, nil)
        (jloop_n86391 = fn jloop_n86391, l_index -&gt;
          if (l_index &lt; l_size) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :RightGDGameLayerList), :jm_get, [l_index]))
            l_point = JR.call(p_motionGestureEvent, :jm_getCurrentPoint, [])
            if JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isInside, [JR.call(JR.lget(f, :gameLayer), :jm_getXP, []), (JR.call(JR.lget(f, :gameLayer), :jm_getYP, []) - 2), JR.call(JR.lget(f, :gameLayer), :jm_getX2, []), JR.add(JR.call(JR.lget(f, :gameLayer), :jm_getY2, []), 2), JR.call(l_point, :jm_getX, []), JR.call(l_point, :jm_getY, [])]) do
                if (p_lastMotionGestureInput == JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED)) do
                    throw({:jreturn, JR.call(this, :jm_process, [])})
                else
                    if (p_lastMotionGestureInput == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
                    JR.call(this, :jm_processReleased, [])
                end
                end
            else
                JR.call(this, :jm_processReleased, [])
            end
            jloop_n86391.(jloop_n86391, JR.int32(l_index + 1))
          end
        end
        jloop_n86391.(jloop_n86391, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if (JR.get(this, :currentRunnable) != NullRunnable.jm_getInstance()) do
            JR.rput(this, :currentRunnable, NullRunnable.jm_getInstance())
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19743)), :jm_processReleased, [])
        else
            nil
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19724)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_28

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABRunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :globals, nil)
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :gdNodeStatsFactory, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        ABRunnable.jinit(this)
        GD0SpecialAnimationConditionGDNodes_Anon_init_28_Anon_init_1.jinitfields(this)
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :gdNodeStatsFactory, GDNodeStatsFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
    end)
  end


  def jm_run(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :gdNodeStatsFactory), :jm_push, [0, 19724])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19743)), :jm_process, [])
            JR.call(JR.get(this, :gdNodeStatsFactory), :jm_push, [1, 19724])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; "Runnable", this, JR.get(JR.get(this, :commonStrings), :RUN), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_29 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19748, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_29.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19748, "Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        l_size = JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_size, [])
        JR.lset(f, :ShipGDGameLayer, nil)
        JR.lset(f, :Ship, nil)
        (jloop_n86201 = fn jloop_n86201, l_index -&gt;
          if (l_index &lt; l_size) do
            JR.lset(f, :ShipGDGameLayer, JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_get, [l_index]))
            JR.lset(f, :Ship, JR.get(JR.lget(f, :ShipGDGameLayer), :gdObject))
            if (JR.call(JR.lget(f, :ShipGDGameLayer), :jm_getXP, []) &lt; JR.call(JR.get(this, :gdUtil), :jm_SceneWindowWidth, [])) do
                throw({:jreturn, true})
            end
            jloop_n86201.(jloop_n86201, JR.int32(l_index + 1))
          end
        end
        jloop_n86201.(jloop_n86201, 0))
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            if true do
                throw({:jexception, JR.exception("RuntimeException", "")})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19748)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text># package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_3 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_17981, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_3.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_17981, "Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :invader1Count) &lt; 9) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            if (JR.get(JR.get(this, :globals), :invader1Count) &lt; 9) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_17981)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_30 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19791, nil)
    JR.put(this, :runnable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_30.jinitfields(this)
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19791, "Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,")
        JR.rput(this, :runnable, GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1.jnew())
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.rput(this, :currentRunnable, JR.get(this, :runnable))
        throw({:jreturn, true})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        l_size = JR.call(JR.get(JR.get(this, :globals), :FireGDGameLayerList), :jm_size, [])
        JR.lset(f, :gameLayer, nil)
        (jloop_n86391 = fn jloop_n86391, l_index -&gt;
          if (l_index &lt; l_size) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :FireGDGameLayerList), :jm_get, [l_index]))
            l_point = JR.call(p_motionGestureEvent, :jm_getCurrentPoint, [])
            if JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isInside, [JR.call(JR.lget(f, :gameLayer), :jm_getXP, []), (JR.call(JR.lget(f, :gameLayer), :jm_getYP, []) - 2), JR.call(JR.lget(f, :gameLayer), :jm_getX2, []), JR.add(JR.call(JR.lget(f, :gameLayer), :jm_getY2, []), 2), JR.call(l_point, :jm_getX, []), JR.call(l_point, :jm_getY, [])]) do
                if (p_lastMotionGestureInput == JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED)) do
                    throw({:jreturn, JR.call(this, :jm_process, [])})
                else
                    if (p_lastMotionGestureInput == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
                    JR.call(this, :jm_processReleased, [])
                end
                end
            else
                JR.call(this, :jm_processReleased, [])
            end
            jloop_n86391.(jloop_n86391, JR.int32(l_index + 1))
          end
        end
        jloop_n86391.(jloop_n86391, 0))
        throw({:jreturn, false})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if (JR.get(this, :currentRunnable) != NullRunnable.jm_getInstance()) do
            JR.rput(this, :currentRunnable, NullRunnable.jm_getInstance())
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19810)), :jm_processReleased, [])
        else
            nil
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19791)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_30

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ABRunnable
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :globals, nil)
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :gdNodeStatsFactory, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        ABRunnable.jinit(this)
        GD0SpecialAnimationConditionGDNodes_Anon_init_30_Anon_init_1.jinitfields(this)
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :gdNodeStatsFactory, GDNodeStatsFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
    end)
  end


  def jm_run(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :gdNodeStatsFactory), :jm_push, [0, 19791])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19810)), :jm_process, [])
            JR.call(JR.get(this, :gdNodeStatsFactory), :jm_push, [1, 19791])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; "Runnable", this, JR.get(JR.get(this, :commonStrings), :RUN), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_31 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :groupLayerManagerListener, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19815, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_31.jinitfields(this)
        JR.rput(this, :groupLayerManagerListener, GroupLayerManagerListener.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19815, "Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_result = JR.call(this, :jm_processC, [])
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, l_result})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19815)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processC(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :groupLayerManagerListener), :jm_getGroupSize, [JR.get(JR.get(this, :globals), :BulletGroupInterface)])
        if (l_size &lt; 1) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_32 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19911, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_32.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19911, "Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :CONDITION_AS_STRING_19911), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        JR.aset(JR.get(JR.get(this, :globals), :inputProcessorArray), MidpCanvas.jstatic_LEFT(), GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1.jnew())
        l_size = JR.get(InputFactory.jm_getInstance(), :MAX)
        (jloop_n86198 = fn jloop_n86198, l_index -&gt;
          if (l_index &lt; l_size) do
            if (l_index != MidpCanvas.jstatic_LEFT()) do
                JR.aset(JR.get(JR.get(this, :globals), :unmappedInputProcessorArray), l_index, GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2.jnew())
            end
            jloop_n86198.(jloop_n86198, JR.int32(l_index + 1))
          end
        end
        jloop_n86198.(jloop_n86198, 0))
        JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19911), GDNode.jnew(19911))
        throw({:jreturn, true})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19911)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_32

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDRGameInputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :hasPressed, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDRGameInputProcessor.jinit(this)
        GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_1.jinitfields(this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.put(this, :hasPressed, false)
    end)
  end


  def jm_processEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :releasedGameInputProcessor), :jm_processEvent, [p_allbinaryLayerManager, p_gameKeyEvent])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19925)), :jm_process, [])
    end)
  end


  def jm_processReleasedEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19925)), :jm_processReleased, [])
        JR.call(JR.get(this, :releasedGameInputProcessor), :jm_processReleasedEvent, [p_allbinaryLayerManager, p_gameKeyEvent])
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_32

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameInputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :hasPressed, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GameInputProcessor.jinit(this)
        GD0SpecialAnimationConditionGDNodes_Anon_init_32_Anon_process_2.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.put(this, :hasPressed, false)
    end)
  end


  def jm_processEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processReleasedEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_process(this, p_allbinaryLayerManager, p_keyAsInteger) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processReleased(this, p_allbinaryLayerManager, p_keyAsInteger) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_33 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19930, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_33.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19930, "Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        l_size = JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_size, [])
        JR.lset(f, :ShipGDGameLayer, nil)
        JR.lset(f, :Ship, nil)
        (jloop_n86201 = fn jloop_n86201, l_index -&gt;
          if (l_index &lt; l_size) do
            JR.lset(f, :ShipGDGameLayer, JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_get, [l_index]))
            JR.lset(f, :Ship, JR.get(JR.lget(f, :ShipGDGameLayer), :gdObject))
            if (JR.call(JR.lget(f, :ShipGDGameLayer), :jm_getXP, []) &gt; 50) do
                throw({:jreturn, true})
            end
            jloop_n86201.(jloop_n86201, JR.int32(l_index + 1))
          end
        end
        jloop_n86201.(jloop_n86201, 0))
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            if true do
                throw({:jexception, JR.exception("RuntimeException", "")})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19930)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_34 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19973, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_34.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19973, "Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :CONDITION_AS_STRING_19973), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        JR.aset(JR.get(JR.get(this, :globals), :inputProcessorArray), MidpCanvas.jstatic_RIGHT(), GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1.jnew())
        l_size = JR.get(InputFactory.jm_getInstance(), :MAX)
        (jloop_n86198 = fn jloop_n86198, l_index -&gt;
          if (l_index &lt; l_size) do
            if (l_index != MidpCanvas.jstatic_RIGHT()) do
                JR.aset(JR.get(JR.get(this, :globals), :unmappedInputProcessorArray), l_index, GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2.jnew())
            end
            jloop_n86198.(jloop_n86198, JR.int32(l_index + 1))
          end
        end
        jloop_n86198.(jloop_n86198, 0))
        JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19973), GDNode.jnew(19973))
        throw({:jreturn, true})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19973)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_34

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDRGameInputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :hasPressed, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDRGameInputProcessor.jinit(this)
        GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_1.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.put(this, :hasPressed, false)
    end)
  end


  def jm_processEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :releasedGameInputProcessor), :jm_processEvent, [p_allbinaryLayerManager, p_gameKeyEvent])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19987)), :jm_process, [])
    end)
  end


  def jm_processReleasedEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19987)), :jm_processReleased, [])
        JR.call(JR.get(this, :releasedGameInputProcessor), :jm_processReleasedEvent, [p_allbinaryLayerManager, p_gameKeyEvent])
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_34

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameInputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :hasPressed, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GameInputProcessor.jinit(this)
        GD0SpecialAnimationConditionGDNodes_Anon_init_34_Anon_process_2.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.put(this, :hasPressed, false)
    end)
  end


  def jm_processEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processReleasedEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_process(this, p_allbinaryLayerManager, p_keyAsInteger) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processReleased(this, p_allbinaryLayerManager, p_keyAsInteger) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_35 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_19992, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_35.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_19992, "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        l_size = JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_size, [])
        JR.lset(f, :ShipGDGameLayer, nil)
        JR.lset(f, :Ship, nil)
        (jloop_n86201 = fn jloop_n86201, l_index -&gt;
          if (l_index &lt; l_size) do
            JR.lset(f, :ShipGDGameLayer, JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_get, [l_index]))
            JR.lset(f, :Ship, JR.get(JR.lget(f, :ShipGDGameLayer), :gdObject))
            if (JR.call(JR.lget(f, :ShipGDGameLayer), :jm_getXP, []) &lt; JR.int32(JR.call(JR.get(this, :gdUtil), :jm_SceneWindowWidth, []) - 50)) do
                throw({:jreturn, true})
            end
            jloop_n86201.(jloop_n86201, JR.int32(l_index + 1))
          end
        end
        jloop_n86201.(jloop_n86201, 0))
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            if true do
                throw({:jexception, JR.exception("RuntimeException", "")})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_19992)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_36 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_20035, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_36.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_20035, "Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :CONDITION_AS_STRING_20035), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        JR.aset(JR.get(JR.get(this, :globals), :inputProcessorArray), MidpCanvas.jstatic_KEY_NUM0(), GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1.jnew())
        l_size = JR.get(InputFactory.jm_getInstance(), :MAX)
        (jloop_n86198 = fn jloop_n86198, l_index -&gt;
          if (l_index &lt; l_size) do
            if (l_index != MidpCanvas.jstatic_KEY_NUM0()) do
                JR.aset(JR.get(JR.get(this, :globals), :unmappedInputProcessorArray), l_index, GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2.jnew())
            end
            jloop_n86198.(jloop_n86198, JR.int32(l_index + 1))
          end
        end
        jloop_n86198.(jloop_n86198, 0))
        JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20035), GDNode.jnew(20035))
        throw({:jreturn, true})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_20035)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_36

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDRGameInputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :hasPressed, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDRGameInputProcessor.jinit(this)
        GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_1.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.put(this, :hasPressed, false)
    end)
  end


  def jm_processEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :releasedGameInputProcessor), :jm_processEvent, [p_allbinaryLayerManager, p_gameKeyEvent])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20049)), :jm_process, [])
    end)
  end


  def jm_processReleasedEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20049)), :jm_processReleased, [])
        JR.call(JR.get(this, :releasedGameInputProcessor), :jm_processReleasedEvent, [p_allbinaryLayerManager, p_gameKeyEvent])
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes.GD0SpecialAnimationConditionGDNodes_Anon_init_36

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameInputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :hasPressed, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GameInputProcessor.jinit(this)
        GD0SpecialAnimationConditionGDNodes_Anon_init_36_Anon_process_2.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.put(this, :hasPressed, false)
    end)
  end


  def jm_processEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processReleasedEvent(this, p_allbinaryLayerManager, p_gameKeyEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_process(this, p_allbinaryLayerManager, p_keyAsInteger) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processReleased(this, p_allbinaryLayerManager, p_keyAsInteger) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_37 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :groupLayerManagerListener, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_20054, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_37.jinitfields(this)
        JR.rput(this, :groupLayerManagerListener, GroupLayerManagerListener.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_20054, "Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_result = JR.call(this, :jm_processC, [])
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, l_result})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_20054)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processC(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :groupLayerManagerListener), :jm_getGroupSize, [JR.get(JR.get(this, :globals), :BulletGroupInterface)])
        if (l_size &lt; 1) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_38 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_20149, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_38.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_20149, "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
        l_EnemySize3 = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_size, [])
        (jloop_n86283 = fn jloop_n86283, l_EnemyIndex3 -&gt;
          if (l_EnemyIndex3 &lt; l_EnemySize3) do
            l_gdGameLayerList = (JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_get, [l_EnemyIndex3]))
            JR.lset(f, :index2, 0)
            unless JR.LayerBounds.disjoint(l_gdGameLayerList2, l_gdGameLayerList) do
            JR.jwhile(fn -&gt; (JR.lget(f, :index2) &lt; JR.call(l_gdGameLayerList2, :jm_size, [])) end, fn -&gt;
                l_initialSize2 = JR.call(l_gdGameLayerList2, :jm_size, [])
                l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [JR.lget(f, :index2)])
                JR.lset(f, :index, 0)
                JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
                    l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
                    l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
                    if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                        if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20149)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                            throw({:jreturn, JR.lget(f, :result)})
                        end
                        JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                        JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                        JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 9, l_gameLayer2)
                        JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 25, l_gameLayer)
                        JR.lset(f, :result, true)
                    end
                    if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                        JR.lpostinc(f, :index, -1, :int32)
                    end
                    JR.lpostinc(f, :index, 1, :int32)
                end)
                if (l_initialSize2 &gt; JR.call(l_gdGameLayerList2, :jm_size, [])) do
                    JR.lpostinc(f, :index2, -1, :int32)
                end
                JR.lpostinc(f, :index2, 1, :int32)
            end)
            end
            jloop_n86283.(jloop_n86283, JR.int32(l_EnemyIndex3 + 1))
          end
        end
        jloop_n86283.(jloop_n86283, 0))
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
        l_EnemySize3 = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_size, [])
        (jloop_n87589 = fn jloop_n87589, l_EnemyIndex3 -&gt;
          if (l_EnemyIndex3 &lt; l_EnemySize3) do
            l_gdGameLayerList = (JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_get, [l_EnemyIndex3]))
            l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [p_index3])
            JR.lset(f, :index, 0)
            JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
                l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
                l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
                if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                    if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20149)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                        throw({:jreturn, JR.lget(f, :result)})
                    end
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 9, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 25, l_gameLayer)
                    JR.lset(f, :result, true)
                end
                if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                    JR.lpostinc(f, :index, -1, :int32)
                end
                JR.lpostinc(f, :index, 1, :int32)
            end)
            jloop_n87589.(jloop_n87589, JR.int32(l_EnemyIndex3 + 1))
          end
        end
        jloop_n87589.(jloop_n87589, 0))
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :result, false)
        try do
            l_BulletGDGameLayerList = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
            if (JR.call(l_BulletGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_BulletGDGameLayer = JR.call(l_BulletGDGameLayerList, :jm_get, [0])
            l_Bullet = JR.get(l_BulletGDGameLayer, :gdObject)
            l_sizeG25 = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_size, [])
            (jloop_n89060 = fn jloop_n89060, l_indexG25 -&gt;
              if (l_indexG25 &lt; l_sizeG25) do
                l_EnemyGDGameLayerList25 = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_get, [l_indexG25])
                if (JR.call(l_EnemyGDGameLayerList25, :jm_size, []) == 0) do
                    throw({:jreturn, false})
                end
                l_EnemyGDGameLayer25 = JR.call(l_EnemyGDGameLayerList25, :jm_get, [0])
                l_Enemy25 = JR.get(l_EnemyGDGameLayer25, :gdObject)
                if JR.call(JR.call(l_EnemyGDGameLayer25, :jm_getCollidableInferface, []), :jm_isCollision, [l_EnemyGDGameLayer25, l_BulletGDGameLayer]) do
                    if JR.call(l_EnemyGDGameLayer25, :jm_isDestroyed, []) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20149)) &lt;&gt; " GD Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                        throw({:jreturn, JR.lget(f, :result)})
                    end
                    JR.aset(p_gameLayerArray, 9, l_BulletGDGameLayer)
                    JR.aset(p_gameLayerArray, 25, l_EnemyGDGameLayer25)
                    JR.lset(f, :result, true)
                end
                jloop_n89060.(jloop_n89060, JR.int32(l_indexG25 + 1))
              end
            end
            jloop_n89060.(jloop_n89060, 0))
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_20149)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_39 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_20263, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_39.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_20263, "Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BombGDGameLayerList)
        JR.lset(f, :index2, 0)
        unless JR.LayerBounds.disjoint(l_gdGameLayerList2, l_gdGameLayerList) do
        JR.jwhile(fn -&gt; (JR.lget(f, :index2) &lt; JR.call(l_gdGameLayerList2, :jm_size, [])) end, fn -&gt;
            l_initialSize2 = JR.call(l_gdGameLayerList2, :jm_size, [])
            l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [JR.lget(f, :index2)])
            JR.lset(f, :index, 0)
            JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
                l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
                l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
                if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                    if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20263)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                        throw({:jreturn, JR.lget(f, :result)})
                    end
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 9, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 41, l_gameLayer)
                    JR.lset(f, :result, true)
                end
                if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                    JR.lpostinc(f, :index, -1, :int32)
                end
                JR.lpostinc(f, :index, 1, :int32)
            end)
            if (l_initialSize2 &gt; JR.call(l_gdGameLayerList2, :jm_size, [])) do
                JR.lpostinc(f, :index2, -1, :int32)
            end
            JR.lpostinc(f, :index2, 1, :int32)
        end)
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BombGDGameLayerList)
        l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [p_index3])
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
            l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
            if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20263)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                    throw({:jreturn, JR.lget(f, :result)})
                end
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 9, l_gameLayer2)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 41, l_gameLayer)
                JR.lset(f, :result, true)
            end
            if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :result, false)
        try do
            l_BulletGDGameLayerList = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
            if (JR.call(l_BulletGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_BulletGDGameLayer = JR.call(l_BulletGDGameLayerList, :jm_get, [0])
            l_Bullet = JR.get(l_BulletGDGameLayer, :gdObject)
            l_BombGDGameLayerList = JR.get(JR.get(this, :globals), :BombGDGameLayerList)
            if (JR.call(l_BombGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_BombGDGameLayer25 = JR.call(l_BombGDGameLayerList, :jm_get, [0])
            l_Bomb25 = JR.get(l_BombGDGameLayer25, :gdObject)
            if JR.call(JR.call(l_BombGDGameLayer25, :jm_getCollidableInferface, []), :jm_isCollision, [l_BombGDGameLayer25, l_BulletGDGameLayer]) do
                if JR.call(l_BombGDGameLayer25, :jm_isDestroyed, []) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20263)) &lt;&gt; " GD Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                    throw({:jreturn, JR.lget(f, :result)})
                end
                JR.aset(p_gameLayerArray, 9, l_BulletGDGameLayer)
                JR.aset(p_gameLayerArray, 41, l_BombGDGameLayer25)
                JR.lset(f, :result, true)
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_20263)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_4 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_18246, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_4.jinitfields(this)
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_18246, "Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,")
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        if (JR.get(JR.get(this, :gameGlobals), :controlsTimeoutTime) == -1) do
            JR.lset(f, :result, true)
        else
            nil
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processIndex(this, p_index) when is_integer(p_index) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processIndexStats, [this, p_index])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_18246)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_40 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_20359, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_40.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_20359, "Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
        JR.lset(f, :index2, 0)
        unless JR.LayerBounds.disjoint(l_gdGameLayerList2, l_gdGameLayerList) do
        JR.jwhile(fn -&gt; (JR.lget(f, :index2) &lt; JR.call(l_gdGameLayerList2, :jm_size, [])) end, fn -&gt;
            l_initialSize2 = JR.call(l_gdGameLayerList2, :jm_size, [])
            l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [JR.lget(f, :index2)])
            JR.lset(f, :index, 0)
            JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
                l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
                l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
                if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                    if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20359)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                        throw({:jreturn, JR.lget(f, :result)})
                    end
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 9, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 44, l_gameLayer)
                    JR.lset(f, :result, true)
                end
                if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                    JR.lpostinc(f, :index, -1, :int32)
                end
                JR.lpostinc(f, :index, 1, :int32)
            end)
            if (l_initialSize2 &gt; JR.call(l_gdGameLayerList2, :jm_size, [])) do
                JR.lpostinc(f, :index2, -1, :int32)
            end
            JR.lpostinc(f, :index2, 1, :int32)
        end)
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
        l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [p_index3])
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
            l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
            if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20359)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                    throw({:jreturn, JR.lget(f, :result)})
                end
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 9, l_gameLayer2)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 44, l_gameLayer)
                JR.lset(f, :result, true)
            end
            if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :result, false)
        try do
            l_BulletGDGameLayerList = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
            if (JR.call(l_BulletGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_BulletGDGameLayer = JR.call(l_BulletGDGameLayerList, :jm_get, [0])
            l_Bullet = JR.get(l_BulletGDGameLayer, :gdObject)
            l_BaseGDGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
            if (JR.call(l_BaseGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_BaseGDGameLayer25 = JR.call(l_BaseGDGameLayerList, :jm_get, [0])
            l_Base25 = JR.get(l_BaseGDGameLayer25, :gdObject)
            if JR.call(JR.call(l_BaseGDGameLayer25, :jm_getCollidableInferface, []), :jm_isCollision, [l_BaseGDGameLayer25, l_BulletGDGameLayer]) do
                if JR.call(l_BaseGDGameLayer25, :jm_isDestroyed, []) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20359)) &lt;&gt; " GD Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                    throw({:jreturn, JR.lget(f, :result)})
                end
                JR.aset(p_gameLayerArray, 9, l_BulletGDGameLayer)
                JR.aset(p_gameLayerArray, 44, l_BaseGDGameLayer25)
                JR.lset(f, :result, true)
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_20359)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_41 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_20460, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_41.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_20460, "Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            l_BulletGDGameLayer = JR.aget(p_gameLayerArray, 9)
            l_Bullet = JR.get(l_BulletGDGameLayer, :gdObject)
            if (JR.call(l_BulletGDGameLayer, :jm_getYP, []) &lt; JR.int32(-JR.call(l_Bullet, :jm_Height, [nil]))) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_20460)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_42 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_20548, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_42.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_20548, "Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            l_BombGDGameLayer = JR.aget(p_gameLayerArray, 16)
            l_Bomb = JR.get(l_BombGDGameLayer, :gdObject)
            if (JR.call(l_BombGDGameLayer, :jm_getYP, []) &gt; JR.call(JR.get(this, :gdUtil), :jm_SceneWindowHeight, [])) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_20548)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_43 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_20608, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_43.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_20608, "Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :BombGDGameLayerList)
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
        JR.lset(f, :index2, 0)
        unless JR.LayerBounds.disjoint(l_gdGameLayerList2, l_gdGameLayerList) do
        JR.jwhile(fn -&gt; (JR.lget(f, :index2) &lt; JR.call(l_gdGameLayerList2, :jm_size, [])) end, fn -&gt;
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>            l_initialSize2 = JR.call(l_gdGameLayerList2, :jm_size, [])
            l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [JR.lget(f, :index2)])
            JR.lset(f, :index, 0)
            JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
                l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
                l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
                if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                    if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20608)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                        throw({:jreturn, JR.lget(f, :result)})
                    end
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 16, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 44, l_gameLayer)
                    JR.lset(f, :result, true)
                end
                if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                    JR.lpostinc(f, :index, -1, :int32)
                end
                JR.lpostinc(f, :index, 1, :int32)
            end)
            if (l_initialSize2 &gt; JR.call(l_gdGameLayerList2, :jm_size, [])) do
                JR.lpostinc(f, :index2, -1, :int32)
            end
            JR.lpostinc(f, :index2, 1, :int32)
        end)
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :BombGDGameLayerList)
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
        l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [p_index3])
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
            l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
            if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20608)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                    throw({:jreturn, JR.lget(f, :result)})
                end
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 16, l_gameLayer2)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 44, l_gameLayer)
                JR.lset(f, :result, true)
            end
            if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :result, false)
        try do
            l_BombGDGameLayerList = JR.get(JR.get(this, :globals), :BombGDGameLayerList)
            if (JR.call(l_BombGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_BombGDGameLayer = JR.call(l_BombGDGameLayerList, :jm_get, [0])
            l_Bomb = JR.get(l_BombGDGameLayer, :gdObject)
            l_BaseGDGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
            if (JR.call(l_BaseGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_BaseGDGameLayer25 = JR.call(l_BaseGDGameLayerList, :jm_get, [0])
            l_Base25 = JR.get(l_BaseGDGameLayer25, :gdObject)
            if JR.call(JR.call(l_BaseGDGameLayer25, :jm_getCollidableInferface, []), :jm_isCollision, [l_BaseGDGameLayer25, l_BombGDGameLayer]) do
                if JR.call(l_BaseGDGameLayer25, :jm_isDestroyed, []) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20608)) &lt;&gt; " GD Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                    throw({:jreturn, JR.lget(f, :result)})
                end
                JR.aset(p_gameLayerArray, 16, l_BombGDGameLayer)
                JR.aset(p_gameLayerArray, 44, l_BaseGDGameLayer25)
                JR.lset(f, :result, true)
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_20608)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_44 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :resources, nil)
    JR.put(this, :EVENT_AS_STRING_20722, nil)
    JR.put(this, :CONDITION_AS_STRING_20727, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_44.jinitfields(this)
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :resources, GD0SpecialAnimationGDResources.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20722, "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=")
        JR.rput(this, :CONDITION_AS_STRING_20727, "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.rput(JR.get(JR.get(this, :globals), :UFOTimerTimeDelayHelper), :delay, (JR.int32(1000 * 15)))
        if JR.call(JR.get(JR.get(this, :globals), :UFOTimerTimeDelayHelper), :jm_isTime, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_20727)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_45 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :groupLayerManagerListener, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_20749, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_45.jinitfields(this)
        JR.rput(this, :groupLayerManagerListener, GroupLayerManagerListener.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_20749, "Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_result = JR.call(this, :jm_processC, [])
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, l_result})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_20749)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processC(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :groupLayerManagerListener), :jm_getGroupSize, [JR.get(JR.get(this, :globals), :UFOGroupInterface)])
        if (l_size &lt; 1) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_46 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :CONDITION_AS_STRING_20833, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_46.jinitfields(this)
        JR.rput(this, :CONDITION_AS_STRING_20833, "Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_20833)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_47 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_20882, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_47.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_20882, "Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :UFOGDGameLayerList)
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
        JR.lset(f, :index2, 0)
        unless JR.LayerBounds.disjoint(l_gdGameLayerList2, l_gdGameLayerList) do
        JR.jwhile(fn -&gt; (JR.lget(f, :index2) &lt; JR.call(l_gdGameLayerList2, :jm_size, [])) end, fn -&gt;
            l_initialSize2 = JR.call(l_gdGameLayerList2, :jm_size, [])
            l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [JR.lget(f, :index2)])
            JR.lset(f, :index, 0)
            JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
                l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
                l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
                if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                    if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20882)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                        throw({:jreturn, JR.lget(f, :result)})
                    end
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 15, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 34, l_gameLayer)
                    JR.lset(f, :result, true)
                end
                if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                    JR.lpostinc(f, :index, -1, :int32)
                end
                JR.lpostinc(f, :index, 1, :int32)
            end)
            if (l_initialSize2 &gt; JR.call(l_gdGameLayerList2, :jm_size, [])) do
                JR.lpostinc(f, :index2, -1, :int32)
            end
            JR.lpostinc(f, :index2, 1, :int32)
        end)
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :UFOGDGameLayerList)
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
        l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [p_index3])
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
            l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
            if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20882)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                    throw({:jreturn, JR.lget(f, :result)})
                end
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 15, l_gameLayer2)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 34, l_gameLayer)
                JR.lset(f, :result, true)
            end
            if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :result, false)
        try do
            l_BulletGDGameLayerList = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
            if (JR.call(l_BulletGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_BulletGDGameLayer25 = JR.call(l_BulletGDGameLayerList, :jm_get, [0])
            l_Bullet25 = JR.get(l_BulletGDGameLayer25, :gdObject)
            l_UFOGDGameLayerList = JR.get(JR.get(this, :globals), :UFOGDGameLayerList)
            if (JR.call(l_UFOGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_UFOGDGameLayer = JR.call(l_UFOGDGameLayerList, :jm_get, [0])
            l_UFO = JR.get(l_UFOGDGameLayer, :gdObject)
            if JR.call(JR.call(l_BulletGDGameLayer25, :jm_getCollidableInferface, []), :jm_isCollision, [l_BulletGDGameLayer25, l_UFOGDGameLayer]) do
                if JR.call(l_BulletGDGameLayer25, :jm_isDestroyed, []) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_20882)) &lt;&gt; " GD Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                    throw({:jreturn, JR.lget(f, :result)})
                end
                JR.aset(p_gameLayerArray, 15, l_UFOGDGameLayer)
                JR.aset(p_gameLayerArray, 34, l_BulletGDGameLayer25)
                JR.lset(f, :result, true)
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_20882)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_48 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :groupLayerManagerListener, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_21019, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_48.jinitfields(this)
        JR.rput(this, :groupLayerManagerListener, GroupLayerManagerListener.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_21019, "Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_result = JR.call(this, :jm_processC, [])
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, l_result})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_21019)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processC(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.call(JR.get(this, :groupLayerManagerListener), :jm_getGroupSize, [JR.get(JR.get(this, :globals), :EnemyGroupInterface)])
        if (l_size == 0) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_49 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_21177, nil)
    nil
  end
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>
  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_49.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_21177, "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21179)), :jm_process, []) do
            JR.lset(f, :result, true)
        end
        if JR.lget(f, :result) do
            JR.call(this, :jm_processSub, [])
            throw({:jreturn, JR.lget(f, :result)})
        end
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21198)), :jm_process, []) do
            JR.lset(f, :result, true)
        end
        if JR.lget(f, :result) do
            JR.call(this, :jm_processSub, [])
            throw({:jreturn, JR.lget(f, :result)})
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21179)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(this, :jm_processMotionSub, [p_motionGestureEvent, p_lastMotionGestureInput])
            throw({:jreturn, true})
        end
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21198)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(this, :jm_processMotionSub, [p_motionGestureEvent, p_lastMotionGestureInput])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21179)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(this, :jm_processArraySub, [p_gameLayerArray])
            throw({:jreturn, true})
        end
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21198)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(this, :jm_processArraySub, [p_gameLayerArray])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processSub(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21224)), :jm_process, [])
    end)
  end


  def jm_processMotionSub(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21224)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
    end)
  end


  def jm_processArraySub(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21224)), :jm_processGD, [p_gameLayerArray])
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_5 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_18306, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_5.jinitfields(this)
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_18306, "Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        if (JR.get(JR.get(this, :gameGlobals), :controlsTimeoutTime) &lt; (JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime) - 3000)) do
            JR.lset(f, :result, true)
        else
            nil
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processIndex(this, p_index) when is_integer(p_index) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processIndexStats, [this, p_index])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_18306)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_50 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_21179, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_50.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_21179, "Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :ShipGDGameLayerList)
        l_EnemySize3 = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_size, [])
        (jloop_n86282 = fn jloop_n86282, l_EnemyIndex3 -&gt;
          if (l_EnemyIndex3 &lt; l_EnemySize3) do
            l_gdGameLayerList = (JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_get, [l_EnemyIndex3]))
            JR.lset(f, :index2, 0)
            unless JR.LayerBounds.disjoint(l_gdGameLayerList2, l_gdGameLayerList) do
            JR.jwhile(fn -&gt; (JR.lget(f, :index2) &lt; JR.call(l_gdGameLayerList2, :jm_size, [])) end, fn -&gt;
                l_initialSize2 = JR.call(l_gdGameLayerList2, :jm_size, [])
                l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [JR.lget(f, :index2)])
                JR.lset(f, :index, 0)
                JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
                    l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
                    l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
                    if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                        if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_21179)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                            throw({:jreturn, JR.lget(f, :result)})
                        end
                        JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                        JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                        JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 7, l_gameLayer2)
                        JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 25, l_gameLayer)
                        JR.lset(f, :result, true)
                    end
                    if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                        JR.lpostinc(f, :index, -1, :int32)
                    end
                    JR.lpostinc(f, :index, 1, :int32)
                end)
                if (l_initialSize2 &gt; JR.call(l_gdGameLayerList2, :jm_size, [])) do
                    JR.lpostinc(f, :index2, -1, :int32)
                end
                JR.lpostinc(f, :index2, 1, :int32)
            end)
            end
            jloop_n86282.(jloop_n86282, JR.int32(l_EnemyIndex3 + 1))
          end
        end
        jloop_n86282.(jloop_n86282, 0))
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :ShipGDGameLayerList)
        l_EnemySize3 = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_size, [])
        (jloop_n87588 = fn jloop_n87588, l_EnemyIndex3 -&gt;
          if (l_EnemyIndex3 &lt; l_EnemySize3) do
            l_gdGameLayerList = (JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_get, [l_EnemyIndex3]))
            l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [p_index3])
            JR.lset(f, :index, 0)
            JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
                l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
                l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
                if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                    if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_21179)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                        throw({:jreturn, JR.lget(f, :result)})
                    end
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 7, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 25, l_gameLayer)
                    JR.lset(f, :result, true)
                end
                if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                    JR.lpostinc(f, :index, -1, :int32)
                end
                JR.lpostinc(f, :index, 1, :int32)
            end)
            jloop_n87588.(jloop_n87588, JR.int32(l_EnemyIndex3 + 1))
          end
        end
        jloop_n87588.(jloop_n87588, 0))
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :result, false)
        try do
            l_ShipGDGameLayerList = JR.get(JR.get(this, :globals), :ShipGDGameLayerList)
            if (JR.call(l_ShipGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_ShipGDGameLayer = JR.call(l_ShipGDGameLayerList, :jm_get, [0])
            l_Ship = JR.get(l_ShipGDGameLayer, :gdObject)
            l_sizeG25 = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_size, [])
            (jloop_n89057 = fn jloop_n89057, l_indexG25 -&gt;
              if (l_indexG25 &lt; l_sizeG25) do
                l_EnemyGDGameLayerList25 = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_get, [l_indexG25])
                if (JR.call(l_EnemyGDGameLayerList25, :jm_size, []) == 0) do
                    throw({:jreturn, false})
                end
                l_EnemyGDGameLayer25 = JR.call(l_EnemyGDGameLayerList25, :jm_get, [0])
                l_Enemy25 = JR.get(l_EnemyGDGameLayer25, :gdObject)
                if JR.call(JR.call(l_EnemyGDGameLayer25, :jm_getCollidableInferface, []), :jm_isCollision, [l_EnemyGDGameLayer25, l_ShipGDGameLayer]) do
                    if JR.call(l_EnemyGDGameLayer25, :jm_isDestroyed, []) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_21179)) &lt;&gt; " GD Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                        throw({:jreturn, JR.lget(f, :result)})
                    end
                    JR.aset(p_gameLayerArray, 7, l_ShipGDGameLayer)
                    JR.aset(p_gameLayerArray, 25, l_EnemyGDGameLayer25)
                    JR.lset(f, :result, true)
                end
                jloop_n89057.(jloop_n89057, JR.int32(l_indexG25 + 1))
              end
            end
            jloop_n89057.(jloop_n89057, 0))
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_21179)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_51 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_21198, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_51.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_21198, "Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :ShipGDGameLayerList)
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BombGDGameLayerList)
        JR.lset(f, :index2, 0)
        unless JR.LayerBounds.disjoint(l_gdGameLayerList2, l_gdGameLayerList) do
        JR.jwhile(fn -&gt; (JR.lget(f, :index2) &lt; JR.call(l_gdGameLayerList2, :jm_size, [])) end, fn -&gt;
            l_initialSize2 = JR.call(l_gdGameLayerList2, :jm_size, [])
            l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [JR.lget(f, :index2)])
            JR.lset(f, :index, 0)
            JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
                l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
                l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
                if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                    if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_21198)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                        throw({:jreturn, JR.lget(f, :result)})
                    end
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 7, l_gameLayer2)
                    JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 41, l_gameLayer)
                    JR.lset(f, :result, true)
                end
                if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                    JR.lpostinc(f, :index, -1, :int32)
                end
                JR.lpostinc(f, :index, 1, :int32)
            end)
            if (l_initialSize2 &gt; JR.call(l_gdGameLayerList2, :jm_size, [])) do
                JR.lpostinc(f, :index2, -1, :int32)
            end
            JR.lpostinc(f, :index2, 1, :int32)
        end)
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, false)
        l_gdGameLayerList2 = JR.get(JR.get(this, :globals), :ShipGDGameLayerList)
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BombGDGameLayerList)
        l_gameLayer2 = JR.call(l_gdGameLayerList2, :jm_get, [p_index3])
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(l_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(l_gdGameLayerList, :jm_size, [])
            l_gameLayer = JR.call(l_gdGameLayerList, :jm_get, [JR.lget(f, :index)])
            if JR.call(JR.call(l_gameLayer2, :jm_getCollidableInferface, []), :jm_isCollision, [l_gameLayer2, l_gameLayer]) do
                if JR.call(l_gameLayer2, :jm_isDestroyed, []) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_21198)) &lt;&gt; " Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                    throw({:jreturn, JR.lget(f, :result)})
                end
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, l_gameLayer2)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 1, l_gameLayer)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 7, l_gameLayer2)
                JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 41, l_gameLayer)
                JR.lset(f, :result, true)
            end
            if (l_initialSize &gt; JR.call(l_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :result, false)
        try do
            l_ShipGDGameLayerList = JR.get(JR.get(this, :globals), :ShipGDGameLayerList)
            if (JR.call(l_ShipGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_ShipGDGameLayer = JR.call(l_ShipGDGameLayerList, :jm_get, [0])
            l_Ship = JR.get(l_ShipGDGameLayer, :gdObject)
            l_BombGDGameLayerList = JR.get(JR.get(this, :globals), :BombGDGameLayerList)
            if (JR.call(l_BombGDGameLayerList, :jm_size, []) == 0) do
                throw({:jreturn, false})
            end
            l_BombGDGameLayer25 = JR.call(l_BombGDGameLayerList, :jm_get, [0])
            l_Bomb25 = JR.get(l_BombGDGameLayer25, :gdObject)
            if JR.call(JR.call(l_BombGDGameLayer25, :jm_getCollidableInferface, []), :jm_isCollision, [l_BombGDGameLayer25, l_ShipGDGameLayer]) do
                if JR.call(l_BombGDGameLayer25, :jm_isDestroyed, []) do
                    JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :CONDITION_AS_STRING_21198)) &lt;&gt; " GD Collision not allowed is already destroyed", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
                    throw({:jreturn, JR.lget(f, :result)})
                end
                JR.aset(p_gameLayerArray, 7, l_ShipGDGameLayer)
                JR.aset(p_gameLayerArray, 41, l_BombGDGameLayer25)
                JR.lset(f, :result, true)
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_21198)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_6 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :resources, nil)
    JR.put(this, :EVENT_AS_STRING_18375, nil)
    JR.put(this, :CONDITION_AS_STRING_18380, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_6.jinitfields(this)
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :resources, GD0SpecialAnimationGDResources.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18375, "Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=")
        JR.rput(this, :CONDITION_AS_STRING_18380, "Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.rput(JR.get(JR.get(this, :globals), :InvaderTimerTimeDelayHelper), :delay, JR.int32((JR.divide((1000 * JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :delayNominator)])), JR.call(JR.get(this, :gdUtil), :jm_GlobalVariable, [JR.get(JR.get(this, :gameGlobals), :defaultDenominator)])))))
        if JR.call(JR.get(JR.get(this, :globals), :InvaderTimerTimeDelayHelper), :jm_isTime, [JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime)]) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_18380)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_7 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_18461, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_7.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_18461, "Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processStats, [this])
        JR.lset(f, :result, true)
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18463)), :jm_process, []) do
            JR.lset(f, :result, false)
        end
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18481)), :jm_process, []) do
            JR.lset(f, :result, false)
        end
        if JR.lget(f, :result) do
            JR.call(this, :jm_processSub, [])
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        JR.lset(f, :result, true)
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18463)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.lset(f, :result, false)
        end
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18481)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.lset(f, :result, false)
        end
        if JR.lget(f, :result) do
            JR.call(this, :jm_processMotionSub, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.lset(f, :result, true)
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18463)), :jm_processGD, [p_gameLayerArray]) do
            JR.lset(f, :result, false)
        end
        if !JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18481)), :jm_processGD, [p_gameLayerArray]) do
            JR.lset(f, :result, false)
        end
        if JR.lget(f, :result) do
            JR.call(this, :jm_processArraySub, [p_gameLayerArray])
        end
        throw({:jreturn, JR.lget(f, :result)})
    end)
  end


  def jm_processSub(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18506)), :jm_processCreate, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18528)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18506)), :jm_processEnd, [])
    end)
  end


  def jm_processMotionSub(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18506)), :jm_processCreate, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18528)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18506)), :jm_processEnd, [])
    end)
  end


  def jm_processArraySub(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18506)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18528)), :jm_processGD, [p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18506)), :jm_processEnd, [])
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_8 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_18463, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_8.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_18463, "Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :bombCount) &lt; JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :BOMB_MAX)])) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            l_Invader1GDGameLayer = JR.aget(p_gameLayerArray, 4)
            l_Invader1 = JR.get(l_Invader1GDGameLayer, :gdObject)
            if (JR.get(JR.get(this, :globals), :bombCount) &lt; JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :BOMB_MAX)])) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_18463)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes

defmodule GD0SpecialAnimationConditionGDNodes_Anon_init_9 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_18481, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0SpecialAnimationConditionGDNodes_Anon_init_9.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_18481, "Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if (JR.get(JR.get(this, :globals), :randomValue) &lt; JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :bombFrequency)])) do
            JR.scall(GDNode, :jm_processStatsE, [this])
            throw({:jreturn, true})
        end
        JR.scall(GDNode, :jm_processStatsE, [this])
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            l_Invader1GDGameLayer = JR.aget(p_gameLayerArray, 4)
            l_Invader1 = JR.get(l_Invader1GDGameLayer, :gdObject)
            if (JR.get(JR.get(this, :globals), :randomValue) &lt; JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(JR.get(this, :globals), :bombFrequency)])) do
                throw({:jreturn, true})
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_18481)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutCondition name=Title
defmodule GD1SpecialAnimationConditionGDNodes do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SpecialAnimation
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :touchScreenFactory, nil)
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :groupLayerManagerListener, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :gdNodes, nil)
    JR.put(this, :objectStrings, nil)
    JR.put(this, :gdNodeStatsFactory, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :gdBehaviorUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    JR.put(this, :imageResources, nil)
    JR.put(this, :resources, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :EMPTY_STRING, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :touchScreenFactory, TouchScreenFactory.jm_getInstance())
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :groupLayerManagerListener, GroupLayerManagerListener.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :gdNodes, JR.call(GDNodeUtil.jm_getInstance(), :jm_getOrCreateInstance, [1]))
        JR.rput(this, :objectStrings, GDObjectStrings.jm_getInstance())
        JR.rput(this, :gdNodeStatsFactory, GDNodeStatsFactory.jm_getInstance())
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :gdBehaviorUtil, GDBehaviorUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD1GDObjectsFactory.jm_getInstance())
        JR.rput(this, :imageResources, GD1SpecialAnimationImageResources.jm_getInstance())
        JR.rput(this, :resources, GD1SpecialAnimationGDResources.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1SpecialAnimationConditionGDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1SpecialAnimationConditionGDNodes.jstatic_set_instance(GD1SpecialAnimationConditionGDNodes.jnew())
        end
        throw({:jreturn, GD1SpecialAnimationConditionGDNodes.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        SpecialAnimation.jinit(this, AnimationBehavior.jm_getInstance())
        GD1SpecialAnimationConditionGDNodes.jinitfields(this)
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
            l_NODE_22255 = GD1SpecialAnimationConditionGDNodes_Anon_init_1.jnew(22255)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22255)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22255")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22255), l_NODE_22255)
            l_NODE_22392 = GD1SpecialAnimationConditionGDNodes_Anon_init_2.jnew(22392)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22392)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22392")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22392), l_NODE_22392)
            l_NODE_22429 = GD1SpecialAnimationConditionGDNodes_Anon_init_3.jnew(22429)
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22429)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22429")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22429), l_NODE_22429)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes

defmodule GD1SpecialAnimationConditionGDNodes_Anon_init_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :CONDITION_AS_STRING_22255, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD1SpecialAnimationConditionGDNodes_Anon_init_1.jinitfields(this)
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_22255, "Condition nodeId=N87791 - 22255 type=DepartScene parameters=,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.get(JR.get(this, :gameGlobalsFactory), :newCanvas) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :CONDITION_AS_STRING_22255), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_22255)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes

defmodule GD1SpecialAnimationConditionGDNodes_Anon_init_2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>

  def jdefaults(this) do
    _ = this
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_22392, nil)
    JR.put(this, :released, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD1SpecialAnimationConditionGDNodes_Anon_init_2.jinitfields(this)
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_22392, "Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,")
        JR.put(this, :released, true)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22406)), :jm_process, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if (JR.call(p_motionGestureEvent, :jm_getMotionGesture, []) == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
            JR.put(this, :released, true)
            throw({:jreturn, false})
        end
        if (JR.call(p_motionGestureEvent, :jm_getMotionGesture, []) == JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED)) do
            JR.put(this, :released, false)
        end
        if JR.get(this, :released) do
            throw({:jreturn, false})
        end
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22406)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(this, :jm_processReleasedStats, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22406)), :jm_processReleased, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_22392)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes

defmodule GD1SpecialAnimationConditionGDNodes_Anon_init_3 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :CONDITION_AS_STRING_22429, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD1SpecialAnimationConditionGDNodes_Anon_init_3.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :CONDITION_AS_STRING_22429, "Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :CONDITION_AS_STRING_22429), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        JR.aset(JR.get(JR.get(this, :globals), :anyKeyProcessorArray), 0, GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1.jnew())
        JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22429), GDNode.jnew(22429))
        throw({:jreturn, true})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        try do
            throw({:jreturn, JR.call(this, :jm_process, [])})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; JR.str(JR.get(this, :CONDITION_AS_STRING_22429)), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGDGameLayer(this, p_gameLayer, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gdObject = JR.get(p_gameLayer, :gdObject)
        JR.call(this, :jm_processGDObject, [l_gdObject, p_x, p_y])
    end)
  end

  def jm_processGDGameLayer(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDGameLayer, [this, a1, a2, a3])


  def jm_processGDObject(this, p_gdObject, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_processGDObject(this, a1, a2, a3), do: JR.scall(GDNode, :jm_processGDObject, [this, a1, a2, a3])
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes.GD1SpecialAnimationConditionGDNodes_Anon_init_3

defmodule GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDRGameInputProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDRGameInputProcessor.jinit(this)
        GD1SpecialAnimationConditionGDNodes_Anon_init_3_Anon_process_1.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
    end)
  end


  def jm_process(this, p_allbinaryLayerManager, p_keyAsInteger) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :releasedGameInputProcessor), :jm_process, [p_allbinaryLayerManager, p_keyAsInteger])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22440)), :jm_process, [])
    end)
  end


  def jm_processReleased(this, p_allbinaryLayerManager, p_keyAsInteger) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22440)), :jm_processReleased, [])
        JR.call(JR.get(this, :releasedGameInputProcessor), :jm_processReleased, [p_allbinaryLayerManager, p_keyAsInteger])
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
