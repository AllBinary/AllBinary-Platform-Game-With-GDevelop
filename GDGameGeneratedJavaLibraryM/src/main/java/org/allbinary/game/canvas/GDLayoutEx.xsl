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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#layoutName=Phase1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#Layout name=Phase1
defmodule GD0SpecialAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDSpecialAnimation
  def jstatic_method?(:jm_getInstance, 2), do: true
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
    JR.put(this, :pointFactory, nil)
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gdNodeStatsFactory, nil)
    JR.put(this, :stringBuilder, nil)
    JR.put(this, :gdNodes, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :gdGlobalsSpecialAnimation, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :builder, nil)
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :clear, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gdNodeStatsFactory, GDNodeStatsFactory.jm_getInstance())
        JR.rput(this, :stringBuilder, StringMaker.jnew())
        JR.rput(this, :gdNodes, JR.call(GDNodeUtil.jm_getInstance(), :jm_getOrCreateInstance, [0]))
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :gdGlobalsSpecialAnimation, GDGlobalsSpecialAnimation.jm_getInstance())
        
        
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.put(this, :clear, false)
    nil
  end


  def jm_getInstance(p_abCanvas, p_allBinaryGameLayerManager) do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        l_abToGBUtil = ABToGBUtil.jm_getInstance()
        JR.rput(l_abToGBUtil, :abCanvas, p_abCanvas)
        JR.rput(l_abToGBUtil, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        if (GD0SpecialAnimation.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0SpecialAnimation.jstatic_set_instance(GD0SpecialAnimation.jnew())
        else
            l_myInstance = GD0SpecialAnimation.jstatic_instance()
            JR.call(l_myInstance, :jm_reinitInstances, [])
        end
        throw({:jreturn, GD0SpecialAnimation.jstatic_instance()})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD0SpecialAnimation.jstatic_instance()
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
      GDSpecialAnimation.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
        l_scaleLayout = 1
        l_scaleTouchButtons = 1.0
        JR.call(JR.get(this, :gdNodeStatsFactory), :jm_reset, [])
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstanceOrCreate())
        GD0GDObjectsFactory.jm_getInstanceOrCreate()
        JR.rput(this, :builder, GD0SpecialAnimationBuilder.jnew())
        JR.call(JR.get(this, :gdNodeStatsFactory), :jm_log, [JR.get(this, :stringBuilder), this])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end


  def jm_processMotionEvents(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        l_motionEventList = JR.aget(JR.get(JR.get(this, :globals), :motionEventListOfList), JR.get(JR.get(this, :globals), :processingMotionEventListIndex))
        JR.lset(f, :motionEventSize, JR.call(l_motionEventList, :jm_size, []))
        JR.lset(f, :motionGestureEvent, nil)
        JR.lset(f, :motionGestureInput, nil)
        JR.lset(f, :pressedAlready, false)
        JR.lset(f, :index, 0)
        JR.jfor(fn -&gt; (JR.lget(f, :index) &lt; JR.lget(f, :motionEventSize)) end, fn -&gt; JR.lpostinc(f, :index, 1, :int32) end, fn -&gt;
            JR.lset(f, :motionGestureEvent, JR.call(l_motionEventList, :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :motionGestureInput, JR.call(JR.lget(f, :motionGestureEvent), :jm_getMotionGesture, []))
            if (JR.lget(f, :motionGestureInput) == JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED)) do
                JR.rput(JR.get(this, :globals), :lastMotionGestureInput, JR.lget(f, :motionGestureInput))
                JR.lset(f, :pressedAlready, true)
            else
                if (JR.lget(f, :motionGestureInput) == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
                if JR.lget(f, :pressedAlready) do
                    JR.lset(f, :motionEventSize, JR.lget(f, :index))
                    throw(:jbreak)
                end
                JR.rput(JR.get(this, :globals), :lastMotionGestureInput, JR.lget(f, :motionGestureInput))
            end
            end
            JR.call(JR.get(JR.get(this, :globals), :lastPointGDNode), :jm_processMotion, [JR.lget(f, :motionGestureEvent), JR.get(JR.get(this, :globals), :lastMotionGestureInput)])
            JR.call(JR.get(JR.get(this, :globals), :mouseButtonGDNode_19564), :jm_processMotion, [JR.lget(f, :motionGestureEvent), JR.get(JR.get(this, :globals), :lastMotionGestureInput)])
            if (JR.lget(f, :motionGestureInput) == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
                JR.call(JR.get(JR.get(this, :globals), :mouseButtonGDNode_19564), :jm_processReleased, [])
            end
        end)
        (jloop_n88237 = fn jloop_n88237, l_index -&gt;
          if (l_index &lt; JR.lget(f, :motionEventSize)) do
            JR.call(l_motionEventList, :jm_removeAt, [0])
            jloop_n88237.(jloop_n88237, JR.int32(l_index + 1))
          end
        end
        jloop_n88237.(jloop_n88237, 0))
        l_scrollingMotionEventList = JR.aget(JR.get(JR.get(this, :globals), :scrollingMotionEventListOfList), JR.get(JR.get(this, :globals), :processingMotionEventListIndex))
        JR.lset(f, :motionEventSize, JR.call(l_scrollingMotionEventList, :jm_size, []))
        JR.lset(f, :pressedAlready, false)
        JR.lset(f, :index, 0)
        JR.jfor(fn -&gt; (JR.lget(f, :index) &lt; JR.lget(f, :motionEventSize)) end, fn -&gt; JR.lpostinc(f, :index, 1, :int32) end, fn -&gt;
            JR.lset(f, :motionGestureEvent, JR.call(l_scrollingMotionEventList, :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :motionGestureInput, JR.call(JR.lget(f, :motionGestureEvent), :jm_getMotionGesture, []))
            if (JR.lget(f, :motionGestureInput) == JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED)) do
                JR.rput(JR.get(this, :globals), :lastMotionGestureInput, JR.lget(f, :motionGestureInput))
                JR.lset(f, :pressedAlready, true)
            else
                if (JR.lget(f, :motionGestureInput) == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
                if JR.lget(f, :pressedAlready) do
                    JR.lset(f, :motionEventSize, JR.lget(f, :index))
                    throw(:jbreak)
                end
                JR.rput(JR.get(this, :globals), :lastScrollingMotionGestureInput, JR.lget(f, :motionGestureInput))
            end
            end
        end)
        (jloop_n88873 = fn jloop_n88873, l_index -&gt;
          if (l_index &lt; JR.lget(f, :motionEventSize)) do
            JR.call(l_scrollingMotionEventList, :jm_removeAt, [0])
            jloop_n88873.(jloop_n88873, JR.int32(l_index + 1))
          end
        end
        jloop_n88873.(jloop_n88873, 0))
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :jm_loop, [])
            if (JR.get(JR.get(this, :globals), :processingMotionEventListIndex) == 0) do
                JR.put(JR.get(this, :globals), :processingMotionEventListIndex, 1)
                JR.put(JR.get(this, :globals), :inUseMotionEventListIndex, 0)
            else
                JR.put(JR.get(this, :globals), :processingMotionEventListIndex, 0)
                JR.put(JR.get(this, :globals), :inUseMotionEventListIndex, 1)
            end
            if (JR.get(JR.get(this, :globals), :processingScrollingMotionEventListIndex) == 0) do
                JR.put(JR.get(this, :globals), :processingScrollingMotionEventListIndex, 1)
                JR.put(JR.get(this, :globals), :inUseScrollingMotionEventListIndex, 0)
            else
                JR.put(JR.get(this, :globals), :processingScrollingMotionEventListIndex, 0)
                JR.put(JR.get(this, :globals), :inUseScrollingMotionEventListIndex, 1)
            end
            __MODULE__.jm_processMotionEvents(this)
            JR.call(JR.get(this, :gdNodes), :jm_process, [])
            JR.call(JR.get(this, :gdGlobalsSpecialAnimation), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18188)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18241)), :jm_process, [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18301)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18375)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19236)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19296)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19356)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19416)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19476)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19559)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19883)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19906)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19968)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20030)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20121)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20144)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20258)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20354)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20432)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20497)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20520)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20603)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20699)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20722)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20805)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20877)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20991)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21014)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21072)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21095)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21172)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21241)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21267)), :jm_process, [])
            JR.lset(f, :size, 0)
            if (JR.get(JR.get(JR.get(this, :globals), :Invader1GDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :Invader1GDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n91799 = fn jloop_n91799, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :Invader1GDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n91799.(jloop_n91799, JR.int32(l_index + 1))
                  end
                end
                jloop_n91799.(jloop_n91799, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :Invader2GDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :Invader2GDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n92181 = fn jloop_n92181, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :Invader2GDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n92181.(jloop_n92181, JR.int32(l_index + 1))
                  end
                end
                jloop_n92181.(jloop_n92181, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :Invader3GDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :Invader3GDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n92563 = fn jloop_n92563, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :Invader3GDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n92563.(jloop_n92563, JR.int32(l_index + 1))
                  end
                end
                jloop_n92563.(jloop_n92563, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n92945 = fn jloop_n92945, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n92945.(jloop_n92945, JR.int32(l_index + 1))
                  end
                end
                jloop_n92945.(jloop_n92945, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n93327 = fn jloop_n93327, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n93327.(jloop_n93327, JR.int32(l_index + 1))
                  end
                end
                jloop_n93327.(jloop_n93327, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :BulletGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :removeList, BasicArrayListD.jnew())
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :BulletGDGameLayerList), :jm_size, []))
                (jloop_n93728 = fn jloop_n93728, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    if JR.call(JR.get(JR.get(this, :globals), :destroyOutsideBehavior), :jm_process, [JR.get(JR.get(this, :globals), :BulletGDGameLayerList), l_index, JR.get(JR.get(this, :globals), :graphics)]) do
                        JR.call(JR.lget(f, :removeList), :jm_add, [JR.call(JR.get(JR.get(this, :globals), :BulletGDGameLayerList), :jm_get, [l_index])])
                    end
                    jloop_n93728.(jloop_n93728, JR.int32(l_index + 1))
                  end
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                end
                jloop_n93728.(jloop_n93728, 0))
                JR.lset(f, :gdGameLayer, nil)
                (jloop_n93985 = fn jloop_n93985, l_index -&gt;
                  if (l_index &lt; JR.call(JR.lget(f, :removeList), :jm_size, [])) do
                    JR.lset(f, :gdGameLayer, JR.call(JR.lget(f, :removeList), :jm_get, [l_index]))
                    JR.call(JR.lget(f, :gdGameLayer), :jm_setDestroyed, [true])
                    jloop_n93985.(jloop_n93985, JR.int32(l_index + 1))
                  end
                end
                jloop_n93985.(jloop_n93985, 0))
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :BulletGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n94225 = fn jloop_n94225, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :BulletGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n94225.(jloop_n94225, JR.int32(l_index + 1))
                  end
                end
                jloop_n94225.(jloop_n94225, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :LeftGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :LeftGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n94607 = fn jloop_n94607, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :LeftGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n94607.(jloop_n94607, JR.int32(l_index + 1))
                  end
                end
                jloop_n94607.(jloop_n94607, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :RightGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :RightGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n94989 = fn jloop_n94989, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :RightGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n94989.(jloop_n94989, JR.int32(l_index + 1))
                  end
                end
                jloop_n94989.(jloop_n94989, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :FireGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :FireGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n95371 = fn jloop_n95371, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :FireGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n95371.(jloop_n95371, JR.int32(l_index + 1))
                  end
                end
                jloop_n95371.(jloop_n95371, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :ScoreTEXTGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n95753 = fn jloop_n95753, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n95753.(jloop_n95753, JR.int32(l_index + 1))
                  end
                end
                jloop_n95753.(jloop_n95753, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :ScoreNUMGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :ScoreNUMGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n96135 = fn jloop_n96135, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :ScoreNUMGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n96135.(jloop_n96135, JR.int32(l_index + 1))
                  end
                end
                jloop_n96135.(jloop_n96135, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :UFOGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :removeList, BasicArrayListD.jnew())
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :UFOGDGameLayerList), :jm_size, []))
                (jloop_n96536 = fn jloop_n96536, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    if JR.call(JR.get(JR.get(this, :globals), :destroyOutsideBehavior), :jm_process, [JR.get(JR.get(this, :globals), :UFOGDGameLayerList), l_index, JR.get(JR.get(this, :globals), :graphics)]) do
                        JR.call(JR.lget(f, :removeList), :jm_add, [JR.call(JR.get(JR.get(this, :globals), :UFOGDGameLayerList), :jm_get, [l_index])])
                    end
                    jloop_n96536.(jloop_n96536, JR.int32(l_index + 1))
                  end
                end
                jloop_n96536.(jloop_n96536, 0))
                JR.lset(f, :gdGameLayer, nil)
                (jloop_n96793 = fn jloop_n96793, l_index -&gt;
                  if (l_index &lt; JR.call(JR.lget(f, :removeList), :jm_size, [])) do
                    JR.lset(f, :gdGameLayer, JR.call(JR.lget(f, :removeList), :jm_get, [l_index]))
                    JR.call(JR.lget(f, :gdGameLayer), :jm_setDestroyed, [true])
                    jloop_n96793.(jloop_n96793, JR.int32(l_index + 1))
                  end
                end
                jloop_n96793.(jloop_n96793, 0))
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :UFOGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n97033 = fn jloop_n97033, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :UFOGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n97033.(jloop_n97033, JR.int32(l_index + 1))
                  end
                end
                jloop_n97033.(jloop_n97033, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :BombGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :BombGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n97415 = fn jloop_n97415, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :BombGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n97415.(jloop_n97415, JR.int32(l_index + 1))
                  end
                end
                jloop_n97415.(jloop_n97415, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :CountGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :CountGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n97797 = fn jloop_n97797, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :CountGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n97797.(jloop_n97797, JR.int32(l_index + 1))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                  end
                end
                jloop_n97797.(jloop_n97797, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :BombTextNUMGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :BombTextNUMGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n98179 = fn jloop_n98179, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :BombTextNUMGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n98179.(jloop_n98179, JR.int32(l_index + 1))
                  end
                end
                jloop_n98179.(jloop_n98179, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :BaseGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :BaseGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n98561 = fn jloop_n98561, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :BaseGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n98561.(jloop_n98561, JR.int32(l_index + 1))
                  end
                end
                jloop_n98561.(jloop_n98561, 0))
            end
            JR.rput(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :lastStartTime, JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime))
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_basicColorUtil = BasicColorSetUtil.jm_getInstance()
        JR.call(l_basicColorUtil, :jm_setBasicColorP3, [p_graphics, JR.get(BasicColorFactory.jm_getInstance(), :RED), JR.call(JR.get(BasicColorFactory.jm_getInstance(), :RED), :jm_intValue, [])])
        __MODULE__.jm_textObjectText5(this, p_x, p_y)
        __MODULE__.jm_textObjectText6(this, p_x, p_y)
        __MODULE__.jm_textObjectText7(this, p_x, p_y)
        __MODULE__.jm_textObjectText8(this, p_x, p_y)
    end)
  end

  def jm_paint(this, a1, a2, a3), do: JR.scall(GDSpecialAnimation, :jm_paint, [this, a1, a2, a3])


  def jm_textObjectText5(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_CountSize = JR.call(JR.get(JR.get(this, :globals), :CountRectangleList), :jm_size, [])
        if (l_CountSize != 0) do
            l_CountGDGameLayer = JR.call(JR.get(JR.get(this, :globals), :CountGDGameLayerList), :jm_get, [0])
            l_CountGDobject = JR.get(l_CountGDGameLayer, :gdObject)
            l_CountX = JR.int32(p_x + JR.get(l_CountGDobject, :xP))
            l_CountY = JR.int32(p_y + JR.get(l_CountGDobject, :yP))
            l_CountRectangle = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [l_CountX, l_CountY]), JR.call(l_CountGDobject, :jm_Width, [JR.get(JR.get(this, :globals), :graphics)]), JR.call(l_CountGDobject, :jm_Height, [JR.get(JR.get(this, :globals), :graphics)]))
            JR.call(JR.get(JR.get(this, :globals), :CountRectangleList), :jm_add, [l_CountRectangle])
        end
    end)
  end

  def jm_textObjectText5(this, a1, a2), do: JR.scall(GDSpecialAnimation, :jm_textObjectText5, [this, a1, a2])


  def jm_textObjectText6(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_ScoreNUMSize = JR.call(JR.get(JR.get(this, :globals), :ScoreNUMRectangleList), :jm_size, [])
        if (l_ScoreNUMSize != 0) do
            l_ScoreNUMGDGameLayer = JR.call(JR.get(JR.get(this, :globals), :ScoreNUMGDGameLayerList), :jm_get, [0])
            l_ScoreNUMGDobject = JR.get(l_ScoreNUMGDGameLayer, :gdObject)
            l_ScoreNUMX = JR.int32(p_x + JR.get(l_ScoreNUMGDobject, :xP))
            l_ScoreNUMY = JR.int32(p_y + JR.get(l_ScoreNUMGDobject, :yP))
            l_ScoreNUMRectangle = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [l_ScoreNUMX, l_ScoreNUMY]), JR.call(l_ScoreNUMGDobject, :jm_Width, [JR.get(JR.get(this, :globals), :graphics)]), JR.call(l_ScoreNUMGDobject, :jm_Height, [JR.get(JR.get(this, :globals), :graphics)]))
            JR.call(JR.get(JR.get(this, :globals), :ScoreNUMRectangleList), :jm_add, [l_ScoreNUMRectangle])
        end
    end)
  end

  def jm_textObjectText6(this, a1, a2), do: JR.scall(GDSpecialAnimation, :jm_textObjectText6, [this, a1, a2])


  def jm_textObjectText7(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_ScoreTEXTSize = JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTRectangleList), :jm_size, [])
        if (l_ScoreTEXTSize != 0) do
            l_ScoreTEXTGDGameLayer = JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTGDGameLayerList), :jm_get, [0])
            l_ScoreTEXTGDobject = JR.get(l_ScoreTEXTGDGameLayer, :gdObject)
            l_ScoreTEXTX = JR.int32(p_x + JR.get(l_ScoreTEXTGDobject, :xP))
            l_ScoreTEXTY = JR.int32(p_y + JR.get(l_ScoreTEXTGDobject, :yP))
            l_ScoreTEXTRectangle = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [l_ScoreTEXTX, l_ScoreTEXTY]), JR.call(l_ScoreTEXTGDobject, :jm_Width, [JR.get(JR.get(this, :globals), :graphics)]), JR.call(l_ScoreTEXTGDobject, :jm_Height, [JR.get(JR.get(this, :globals), :graphics)]))
            JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTRectangleList), :jm_add, [l_ScoreTEXTRectangle])
        end
    end)
  end

  def jm_textObjectText7(this, a1, a2), do: JR.scall(GDSpecialAnimation, :jm_textObjectText7, [this, a1, a2])


  def jm_textObjectText8(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_BombTextNUMSize = JR.call(JR.get(JR.get(this, :globals), :BombTextNUMRectangleList), :jm_size, [])
        if (l_BombTextNUMSize != 0) do
            l_BombTextNUMGDGameLayer = JR.call(JR.get(JR.get(this, :globals), :BombTextNUMGDGameLayerList), :jm_get, [0])
            l_BombTextNUMGDobject = JR.get(l_BombTextNUMGDGameLayer, :gdObject)
            l_BombTextNUMX = JR.int32(p_x + JR.get(l_BombTextNUMGDobject, :xP))
            l_BombTextNUMY = JR.int32(p_y + JR.get(l_BombTextNUMGDobject, :yP))
            l_BombTextNUMRectangle = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [l_BombTextNUMX, l_BombTextNUMY]), JR.call(l_BombTextNUMGDobject, :jm_Width, [JR.get(JR.get(this, :globals), :graphics)]), JR.call(l_BombTextNUMGDobject, :jm_Height, [JR.get(JR.get(this, :globals), :graphics)]))
            JR.call(JR.get(JR.get(this, :globals), :BombTextNUMRectangleList), :jm_add, [l_BombTextNUMRectangle])
        end
    end)
  end

  def jm_textObjectText8(this, a1, a2), do: JR.scall(GDSpecialAnimation, :jm_textObjectText8, [this, a1, a2])


  def jm_open(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(BasicMotionGesturesHandler.jm_getInstance(), :jm_addListenerInterface, [JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint)])
        JR.call(MovedMotionGesturesHandler.jm_getInstance(), :jm_addListenerInterface, [JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint)])
        JR.call(ScrolledMotionGesturesHandler.jm_getInstance(), :jm_addListenerInterface, [JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint)])
        JR.call(GDFormInputProcessor.jm_getInstance(), :jm_open, [])
    end)
  end


  def jm_close(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(GDFormInputProcessor.jm_getInstance(), :jm_close, [])
        JR.call(MovedMotionGesturesHandler.jm_getInstance(), :jm_removeListener, [JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint)])
        JR.call(BasicMotionGesturesHandler.jm_getInstance(), :jm_removeListener, [JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint)])
        JR.call(ScrolledMotionGesturesHandler.jm_getInstance(), :jm_removeListener, [JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint)])
        l_motionEventListOfList = JR.get(JR.get(this, :globals), :motionEventListOfList)
        l_size = JR.alength(l_motionEventListOfList)
        (jloop_n102457 = fn jloop_n102457, l_index -&gt;
          if (l_index &lt; l_size) do
            l_motionEventList = JR.aget(l_motionEventListOfList, l_index)
            JR.call(l_motionEventList, :jm_clear, [])
            jloop_n102457.(jloop_n102457, JR.int32(l_index + 1))
          end
        end
        jloop_n102457.(jloop_n102457, 0))
        JR.rput(JR.get(this, :globals), :lastMotionGestureInput, JR.get(JR.get(this, :touchMotionGestureFactory), :NO_MOTION))
    end)
  end


  def jm_reinitInstances(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        if !JR.get(this, :clear) do
            throw({:jreturn, nil})
        end
        JR.call(JR.get(this, :globals), :jm_reset, [])
        l_abToGBUtil = ABToGBUtil.jm_getInstance()
        l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
        JR.lset(f, :size, 0)
        JR.lset(f, :gameLayer, nil)
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :ShipGDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n102948 = fn jloop_n102948, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :ShipGDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n102948.(jloop_n102948, JR.int32(l_index + 1))
          end
        end
        jloop_n102948.(jloop_n102948, 0))
        JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :ShipGDInstanceGDGameLayerList)])
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :BackgroundGDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n103327 = fn jloop_n103327, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :BackgroundGDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n103327.(jloop_n103327, JR.int32(l_index + 1))
          end
        end
        jloop_n103327.(jloop_n103327, 0))
        JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :BackgroundGDInstanceGDGameLayerList)])
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :LeftGDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n103706 = fn jloop_n103706, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :LeftGDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n103706.(jloop_n103706, JR.int32(l_index + 1))
          end
        end
        jloop_n103706.(jloop_n103706, 0))
        JR.call(JR.get(JR.get(this, :globals), :LeftGDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :LeftGDInstanceGDGameLayerList)])
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :RightGDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n104085 = fn jloop_n104085, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :RightGDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n104085.(jloop_n104085, JR.int32(l_index + 1))
          end
        end
        jloop_n104085.(jloop_n104085, 0))
        JR.call(JR.get(JR.get(this, :globals), :RightGDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :RightGDInstanceGDGameLayerList)])
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :FireGDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n104464 = fn jloop_n104464, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :FireGDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n104464.(jloop_n104464, JR.int32(l_index + 1))
          end
        end
        jloop_n104464.(jloop_n104464, 0))
        JR.call(JR.get(JR.get(this, :globals), :FireGDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :FireGDInstanceGDGameLayerList)])
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTGDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n104843 = fn jloop_n104843, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTGDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n104843.(jloop_n104843, JR.int32(l_index + 1))
          end
        end
        jloop_n104843.(jloop_n104843, 0))
        JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTGDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :ScoreTEXTGDInstanceGDGameLayerList)])
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :ScoreNUMGDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n105222 = fn jloop_n105222, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :ScoreNUMGDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n105222.(jloop_n105222, JR.int32(l_index + 1))
          end
        end
        jloop_n105222.(jloop_n105222, 0))
        JR.call(JR.get(JR.get(this, :globals), :ScoreNUMGDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :ScoreNUMGDInstanceGDGameLayerList)])
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :CountGDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n105601 = fn jloop_n105601, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :CountGDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n105601.(jloop_n105601, JR.int32(l_index + 1))
          end
        end
        jloop_n105601.(jloop_n105601, 0))
        JR.call(JR.get(JR.get(this, :globals), :CountGDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :CountGDInstanceGDGameLayerList)])
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :BombTextNUMGDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n105980 = fn jloop_n105980, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :BombTextNUMGDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n105980.(jloop_n105980, JR.int32(l_index + 1))
          end
        end
        jloop_n105980.(jloop_n105980, 0))
        JR.call(JR.get(JR.get(this, :globals), :BombTextNUMGDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :BombTextNUMGDInstanceGDGameLayerList)])
        JR.call(JR.get(this, :builder), :jm_build, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["This layout should not be the highscore layout", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        JR.put(JR.get(this, :globals), :highscoreSubmissionComplete, false)
        JR.put(this, :clear, false)
    end)
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.put(this, :clear, true)
        JR.call(GDFormInputProcessor.jm_getInstance(), :jm_reset, [])
        JR.call(JR.get(JR.get(this, :globals), :Invader1GDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Invader1CacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Invader2GDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Invader2CacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Invader3GDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Invader3CacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :ShipCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :BackgroundCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :BulletGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :BulletCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :LeftGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :LeftCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :RightGDGameLayerList), :jm_clear, [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        JR.call(JR.get(JR.get(this, :globals), :RightCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :FireGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :FireCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTRectangleList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :ScoreNUMGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :ScoreNUMRectangleList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :ScoreNUMCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :UFOGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :UFOCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :BombGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :BombCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :CountGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :CountRectangleList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :CountCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :BombTextNUMGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :BombTextNUMRectangleList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :BombTextNUMCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :BaseGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :BaseCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(this, :gdNodes), :jm_clear, [])
    end)
  end


  def jm_getGlobals(this) do
    _ = this
    JR.get(this, :globals)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#layoutName=Title
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#Layout name=Title
defmodule GD1SpecialAnimation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDSpecialAnimation
  def jstatic_method?(:jm_getInstance, 2), do: true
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
    JR.put(this, :pointFactory, nil)
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gdNodeStatsFactory, nil)
    JR.put(this, :stringBuilder, nil)
    JR.put(this, :gdNodes, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :gdGlobalsSpecialAnimation, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :builder, nil)
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :clear, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gdNodeStatsFactory, GDNodeStatsFactory.jm_getInstance())
        JR.rput(this, :stringBuilder, StringMaker.jnew())
        JR.rput(this, :gdNodes, JR.call(GDNodeUtil.jm_getInstance(), :jm_getOrCreateInstance, [1]))
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :gdGlobalsSpecialAnimation, GDGlobalsSpecialAnimation.jm_getInstance())
        
        
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.put(this, :clear, false)
    nil
  end


  def jm_getInstance(p_abCanvas, p_allBinaryGameLayerManager) do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        l_abToGBUtil = ABToGBUtil.jm_getInstance()
        JR.rput(l_abToGBUtil, :abCanvas, p_abCanvas)
        JR.rput(l_abToGBUtil, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        if (GD1SpecialAnimation.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1SpecialAnimation.jstatic_set_instance(GD1SpecialAnimation.jnew())
        else
            l_myInstance = GD1SpecialAnimation.jstatic_instance()
            JR.call(l_myInstance, :jm_reinitInstances, [])
        end
        throw({:jreturn, GD1SpecialAnimation.jstatic_instance()})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD1SpecialAnimation.jstatic_instance()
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
      GDSpecialAnimation.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
        l_scaleLayout = 1
        l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
        JR.call(JR.get(this, :gdNodeStatsFactory), :jm_reset, [])
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstanceOrCreate())
        GD1GDObjectsFactory.jm_getInstanceOrCreate()
        JR.rput(this, :builder, GD1SpecialAnimationBuilder.jnew())
        JR.call(JR.get(this, :gdNodeStatsFactory), :jm_log, [JR.get(this, :stringBuilder), this])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end


  def jm_processMotionEvents(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        l_motionEventList = JR.aget(JR.get(JR.get(this, :globals), :motionEventListOfList), JR.get(JR.get(this, :globals), :processingMotionEventListIndex))
        JR.lset(f, :motionEventSize, JR.call(l_motionEventList, :jm_size, []))
        JR.lset(f, :motionGestureEvent, nil)
        JR.lset(f, :motionGestureInput, nil)
        JR.lset(f, :pressedAlready, false)
        JR.lset(f, :index, 0)
        JR.jfor(fn -&gt; (JR.lget(f, :index) &lt; JR.lget(f, :motionEventSize)) end, fn -&gt; JR.lpostinc(f, :index, 1, :int32) end, fn -&gt;
            JR.lset(f, :motionGestureEvent, JR.call(l_motionEventList, :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :motionGestureInput, JR.call(JR.lget(f, :motionGestureEvent), :jm_getMotionGesture, []))
            if (JR.lget(f, :motionGestureInput) == JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED)) do
                JR.rput(JR.get(this, :globals), :lastMotionGestureInput, JR.lget(f, :motionGestureInput))
                JR.lset(f, :pressedAlready, true)
            else
                if (JR.lget(f, :motionGestureInput) == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
                if JR.lget(f, :pressedAlready) do
                    JR.lset(f, :motionEventSize, JR.lget(f, :index))
                    throw(:jbreak)
                end
                JR.rput(JR.get(this, :globals), :lastMotionGestureInput, JR.lget(f, :motionGestureInput))
            end
            end
            JR.call(JR.get(JR.get(this, :globals), :lastPointGDNode), :jm_processMotion, [JR.lget(f, :motionGestureEvent), JR.get(JR.get(this, :globals), :lastMotionGestureInput)])
            JR.call(JR.get(JR.get(this, :globals), :mouseButtonGDNode_22392), :jm_processMotion, [JR.lget(f, :motionGestureEvent), JR.get(JR.get(this, :globals), :lastMotionGestureInput)])
            if (JR.lget(f, :motionGestureInput) == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
                JR.call(JR.get(JR.get(this, :globals), :mouseButtonGDNode_22392), :jm_processReleased, [])
            end
        end)
        (jloop_n87071 = fn jloop_n87071, l_index -&gt;
          if (l_index &lt; JR.lget(f, :motionEventSize)) do
            JR.call(l_motionEventList, :jm_removeAt, [0])
            jloop_n87071.(jloop_n87071, JR.int32(l_index + 1))
          end
        end
        jloop_n87071.(jloop_n87071, 0))
        l_scrollingMotionEventList = JR.aget(JR.get(JR.get(this, :globals), :scrollingMotionEventListOfList), JR.get(JR.get(this, :globals), :processingMotionEventListIndex))
        JR.lset(f, :motionEventSize, JR.call(l_scrollingMotionEventList, :jm_size, []))
        JR.lset(f, :pressedAlready, false)
        JR.lset(f, :index, 0)
        JR.jfor(fn -&gt; (JR.lget(f, :index) &lt; JR.lget(f, :motionEventSize)) end, fn -&gt; JR.lpostinc(f, :index, 1, :int32) end, fn -&gt;
            JR.lset(f, :motionGestureEvent, JR.call(l_scrollingMotionEventList, :jm_get, [JR.lget(f, :index)]))
            JR.lset(f, :motionGestureInput, JR.call(JR.lget(f, :motionGestureEvent), :jm_getMotionGesture, []))
            if (JR.lget(f, :motionGestureInput) == JR.get(JR.get(this, :touchMotionGestureFactory), :PRESSED)) do
                JR.rput(JR.get(this, :globals), :lastMotionGestureInput, JR.lget(f, :motionGestureInput))
                JR.lset(f, :pressedAlready, true)
            else
                if (JR.lget(f, :motionGestureInput) == JR.get(JR.get(this, :touchMotionGestureFactory), :RELEASED)) do
                if JR.lget(f, :pressedAlready) do
                    JR.lset(f, :motionEventSize, JR.lget(f, :index))
                    throw(:jbreak)
                end
                JR.rput(JR.get(this, :globals), :lastScrollingMotionGestureInput, JR.lget(f, :motionGestureInput))
            end
            end
        end)
        (jloop_n87707 = fn jloop_n87707, l_index -&gt;
          if (l_index &lt; JR.lget(f, :motionEventSize)) do
            JR.call(l_scrollingMotionEventList, :jm_removeAt, [0])
            jloop_n87707.(jloop_n87707, JR.int32(l_index + 1))
          end
        end
        jloop_n87707.(jloop_n87707, 0))
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :jm_loop, [])
            if (JR.get(JR.get(this, :globals), :processingMotionEventListIndex) == 0) do
                JR.put(JR.get(this, :globals), :processingMotionEventListIndex, 1)
                JR.put(JR.get(this, :globals), :inUseMotionEventListIndex, 0)
            else
                JR.put(JR.get(this, :globals), :processingMotionEventListIndex, 0)
                JR.put(JR.get(this, :globals), :inUseMotionEventListIndex, 1)
            end
            if (JR.get(JR.get(this, :globals), :processingScrollingMotionEventListIndex) == 0) do
                JR.put(JR.get(this, :globals), :processingScrollingMotionEventListIndex, 1)
                JR.put(JR.get(this, :globals), :inUseScrollingMotionEventListIndex, 0)
            else
                JR.put(JR.get(this, :globals), :processingScrollingMotionEventListIndex, 0)
                JR.put(JR.get(this, :globals), :inUseScrollingMotionEventListIndex, 1)
            end
            __MODULE__.jm_processMotionEvents(this)
            JR.call(JR.get(this, :gdNodes), :jm_process, [])
            JR.call(JR.get(this, :gdGlobalsSpecialAnimation), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22250)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22387)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22424)), :jm_process, [])
            JR.lset(f, :size, 0)
            if (JR.get(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n88661 = fn jloop_n88661, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n88661.(jloop_n88661, JR.int32(l_index + 1))
                  end
                end
                jloop_n88661.(jloop_n88661, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :TitleGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :TitleGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n89043 = fn jloop_n89043, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :TitleGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n89043.(jloop_n89043, JR.int32(l_index + 1))
                  end
                end
                jloop_n89043.(jloop_n89043, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :Instruction1GDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :Instruction1GDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n89425 = fn jloop_n89425, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :Instruction1GDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n89425.(jloop_n89425, JR.int32(l_index + 1))
                  end
                end
                jloop_n89425.(jloop_n89425, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :Instruction2GDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :Instruction2GDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n89807 = fn jloop_n89807, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :Instruction2GDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n89807.(jloop_n89807, JR.int32(l_index + 1))
                  end
                end
                jloop_n89807.(jloop_n89807, 0))
            end
            if (JR.get(JR.get(JR.get(this, :globals), :Instruction1bGDGameLayerList), :objectArray) != JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :Instruction1bGDGameLayerList), :jm_size, []))
                JR.lset(f, :gameLayer, nil)
                (jloop_n90189 = fn jloop_n90189, l_index -&gt;
                  if (l_index &lt; JR.lget(f, :size)) do
                    JR.lset(f, :gameLayer, (JR.call(JR.get(JR.get(this, :globals), :Instruction1bGDGameLayerList), :jm_get, [l_index])))
                    JR.call(JR.lget(f, :gameLayer), :jm_process, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    JR.call(JR.lget(f, :gameLayer), :jm_animate, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    jloop_n90189.(jloop_n90189, JR.int32(l_index + 1))
                  end
                end
                jloop_n90189.(jloop_n90189, 0))
            end
            JR.rput(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :lastStartTime, JR.get(JR.get(this, :gameTickTimeDelayHelper), :startTime))
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_paint(this, p_graphics, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_basicColorUtil = BasicColorSetUtil.jm_getInstance()
        JR.call(l_basicColorUtil, :jm_setBasicColorP3, [p_graphics, JR.get(BasicColorFactory.jm_getInstance(), :RED), JR.call(JR.get(BasicColorFactory.jm_getInstance(), :RED), :jm_intValue, [])])
        __MODULE__.jm_textObjectText1(this, p_x, p_y)
        __MODULE__.jm_textObjectText2(this, p_x, p_y)
        __MODULE__.jm_textObjectText4(this, p_x, p_y)
        __MODULE__.jm_textObjectText5(this, p_x, p_y)
    end)
  end

  def jm_paint(this, a1, a2, a3), do: JR.scall(GDSpecialAnimation, :jm_paint, [this, a1, a2, a3])


  def jm_textObjectText1(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_TitleSize = JR.call(JR.get(JR.get(this, :globals), :TitleRectangleList), :jm_size, [])
        if (l_TitleSize != 0) do
            l_TitleGDGameLayer = JR.call(JR.get(JR.get(this, :globals), :TitleGDGameLayerList), :jm_get, [0])
            l_TitleGDobject = JR.get(l_TitleGDGameLayer, :gdObject)
            l_TitleX = JR.int32(p_x + JR.get(l_TitleGDobject, :xP))
            l_TitleY = JR.int32(p_y + JR.get(l_TitleGDobject, :yP))
            l_TitleRectangle = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [l_TitleX, l_TitleY]), JR.call(l_TitleGDobject, :jm_Width, [JR.get(JR.get(this, :globals), :graphics)]), JR.call(l_TitleGDobject, :jm_Height, [JR.get(JR.get(this, :globals), :graphics)]))
            JR.call(JR.get(JR.get(this, :globals), :TitleRectangleList), :jm_add, [l_TitleRectangle])
        end
    end)
  end

  def jm_textObjectText1(this, a1, a2), do: JR.scall(GDSpecialAnimation, :jm_textObjectText1, [this, a1, a2])


  def jm_textObjectText2(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_Instruction2Size = JR.call(JR.get(JR.get(this, :globals), :Instruction2RectangleList), :jm_size, [])
        if (l_Instruction2Size != 0) do
            l_Instruction2GDGameLayer = JR.call(JR.get(JR.get(this, :globals), :Instruction2GDGameLayerList), :jm_get, [0])
            l_Instruction2GDobject = JR.get(l_Instruction2GDGameLayer, :gdObject)
            l_Instruction2X = JR.int32(p_x + JR.get(l_Instruction2GDobject, :xP))
            l_Instruction2Y = JR.int32(p_y + JR.get(l_Instruction2GDobject, :yP))
            l_Instruction2Rectangle = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [l_Instruction2X, l_Instruction2Y]), JR.call(l_Instruction2GDobject, :jm_Width, [JR.get(JR.get(this, :globals), :graphics)]), JR.call(l_Instruction2GDobject, :jm_Height, [JR.get(JR.get(this, :globals), :graphics)]))
            JR.call(JR.get(JR.get(this, :globals), :Instruction2RectangleList), :jm_add, [l_Instruction2Rectangle])
        end
    end)
  end

  def jm_textObjectText2(this, a1, a2), do: JR.scall(GDSpecialAnimation, :jm_textObjectText2, [this, a1, a2])


  def jm_textObjectText4(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_Instruction1Size = JR.call(JR.get(JR.get(this, :globals), :Instruction1RectangleList), :jm_size, [])
        if (l_Instruction1Size != 0) do
            l_Instruction1GDGameLayer = JR.call(JR.get(JR.get(this, :globals), :Instruction1GDGameLayerList), :jm_get, [0])
            l_Instruction1GDobject = JR.get(l_Instruction1GDGameLayer, :gdObject)
            l_Instruction1X = JR.int32(p_x + JR.get(l_Instruction1GDobject, :xP))
            l_Instruction1Y = JR.int32(p_y + JR.get(l_Instruction1GDobject, :yP))
            l_Instruction1Rectangle = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [l_Instruction1X, l_Instruction1Y]), JR.call(l_Instruction1GDobject, :jm_Width, [JR.get(JR.get(this, :globals), :graphics)]), JR.call(l_Instruction1GDobject, :jm_Height, [JR.get(JR.get(this, :globals), :graphics)]))
            JR.call(JR.get(JR.get(this, :globals), :Instruction1RectangleList), :jm_add, [l_Instruction1Rectangle])
        end
    end)
  end

  def jm_textObjectText4(this, a1, a2), do: JR.scall(GDSpecialAnimation, :jm_textObjectText4, [this, a1, a2])


  def jm_textObjectText5(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_Instruction1bSize = JR.call(JR.get(JR.get(this, :globals), :Instruction1bRectangleList), :jm_size, [])
        if (l_Instruction1bSize != 0) do
            l_Instruction1bGDGameLayer = JR.call(JR.get(JR.get(this, :globals), :Instruction1bGDGameLayerList), :jm_get, [0])
            l_Instruction1bGDobject = JR.get(l_Instruction1bGDGameLayer, :gdObject)
            l_Instruction1bX = JR.int32(p_x + JR.get(l_Instruction1bGDobject, :xP))
            l_Instruction1bY = JR.int32(p_y + JR.get(l_Instruction1bGDobject, :yP))
            l_Instruction1bRectangle = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [l_Instruction1bX, l_Instruction1bY]), JR.call(l_Instruction1bGDobject, :jm_Width, [JR.get(JR.get(this, :globals), :graphics)]), JR.call(l_Instruction1bGDobject, :jm_Height, [JR.get(JR.get(this, :globals), :graphics)]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            JR.call(JR.get(JR.get(this, :globals), :Instruction1bRectangleList), :jm_add, [l_Instruction1bRectangle])
        end
    end)
  end

  def jm_textObjectText5(this, a1, a2), do: JR.scall(GDSpecialAnimation, :jm_textObjectText5, [this, a1, a2])


  def jm_open(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(BasicMotionGesturesHandler.jm_getInstance(), :jm_addListenerInterface, [JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint)])
        JR.call(MovedMotionGesturesHandler.jm_getInstance(), :jm_addListenerInterface, [JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint)])
        JR.call(ScrolledMotionGesturesHandler.jm_getInstance(), :jm_addListenerInterface, [JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint)])
        JR.call(GDFormInputProcessor.jm_getInstance(), :jm_open, [])
    end)
  end


  def jm_close(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(GDFormInputProcessor.jm_getInstance(), :jm_close, [])
        JR.call(MovedMotionGesturesHandler.jm_getInstance(), :jm_removeListener, [JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint)])
        JR.call(BasicMotionGesturesHandler.jm_getInstance(), :jm_removeListener, [JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint)])
        JR.call(ScrolledMotionGesturesHandler.jm_getInstance(), :jm_removeListener, [JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint)])
        l_motionEventListOfList = JR.get(JR.get(this, :globals), :motionEventListOfList)
        l_size = JR.alength(l_motionEventListOfList)
        (jloop_n94085 = fn jloop_n94085, l_index -&gt;
          if (l_index &lt; l_size) do
            l_motionEventList = JR.aget(l_motionEventListOfList, l_index)
            JR.call(l_motionEventList, :jm_clear, [])
            jloop_n94085.(jloop_n94085, JR.int32(l_index + 1))
          end
        end
        jloop_n94085.(jloop_n94085, 0))
        JR.rput(JR.get(this, :globals), :lastMotionGestureInput, JR.get(JR.get(this, :touchMotionGestureFactory), :NO_MOTION))
    end)
  end


  def jm_reinitInstances(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        if !JR.get(this, :clear) do
            throw({:jreturn, nil})
        end
        JR.call(JR.get(this, :globals), :jm_reset, [])
        l_abToGBUtil = ABToGBUtil.jm_getInstance()
        l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
        JR.lset(f, :size, 0)
        JR.lset(f, :gameLayer, nil)
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :BackgroundGDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n94576 = fn jloop_n94576, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :BackgroundGDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n94576.(jloop_n94576, JR.int32(l_index + 1))
          end
        end
        jloop_n94576.(jloop_n94576, 0))
        JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :BackgroundGDInstanceGDGameLayerList)])
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :TitleGDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n94955 = fn jloop_n94955, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :TitleGDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n94955.(jloop_n94955, JR.int32(l_index + 1))
          end
        end
        jloop_n94955.(jloop_n94955, 0))
        JR.call(JR.get(JR.get(this, :globals), :TitleGDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :TitleGDInstanceGDGameLayerList)])
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :Instruction1GDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n95334 = fn jloop_n95334, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :Instruction1GDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n95334.(jloop_n95334, JR.int32(l_index + 1))
          end
        end
        jloop_n95334.(jloop_n95334, 0))
        JR.call(JR.get(JR.get(this, :globals), :Instruction1GDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :Instruction1GDInstanceGDGameLayerList)])
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :Instruction2GDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n95713 = fn jloop_n95713, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :Instruction2GDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n95713.(jloop_n95713, JR.int32(l_index + 1))
          end
        end
        jloop_n95713.(jloop_n95713, 0))
        JR.call(JR.get(JR.get(this, :globals), :Instruction2GDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :Instruction2GDInstanceGDGameLayerList)])
        JR.lset(f, :size, JR.call(JR.get(JR.get(this, :globals), :Instruction1bGDInstanceGDGameLayerList), :jm_size, []))
        (jloop_n96092 = fn jloop_n96092, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.lset(f, :gameLayer, JR.call(JR.get(JR.get(this, :globals), :Instruction1bGDInstanceGDGameLayerList), :jm_get, [l_index]))
            JR.call(JR.call(JR.call(JR.lget(f, :gameLayer), :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_add, [JR.lget(f, :gameLayer)])
            JR.call(JR.get(JR.lget(f, :gameLayer), :gdObject), :jm_reset, [])
            JR.call(JR.lget(f, :gameLayer), :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
            JR.call(l_allBinaryGameLayerManager, :jm_insert, [JR.lget(f, :gameLayer)])
            jloop_n96092.(jloop_n96092, JR.int32(l_index + 1))
          end
        end
        jloop_n96092.(jloop_n96092, 0))
        JR.call(JR.get(JR.get(this, :globals), :Instruction1bGDGameLayerList), :jm_addAllList, [JR.get(JR.get(this, :globals), :Instruction1bGDInstanceGDGameLayerList)])
        JR.call(JR.get(this, :builder), :jm_build, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, ["This layout should not be the highscore layout", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        JR.put(JR.get(this, :globals), :highscoreSubmissionComplete, false)
        JR.put(this, :clear, false)
    end)
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.put(this, :clear, true)
        JR.call(GDFormInputProcessor.jm_getInstance(), :jm_reset, [])
        JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :BackgroundCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :TitleGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :TitleRectangleList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :TitleCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Instruction1GDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Instruction1RectangleList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Instruction1CacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Instruction2GDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Instruction2RectangleList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Instruction2CacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Instruction1bGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Instruction1bRectangleList), :jm_clear, [])
        JR.call(JR.get(JR.get(this, :globals), :Instruction1bCacheGDGameLayerList), :jm_clear, [])
        JR.call(JR.get(this, :gdNodes), :jm_clear, [])
    end)
  end


  def jm_getGlobals(this) do
    _ = this
    JR.get(this, :globals)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
