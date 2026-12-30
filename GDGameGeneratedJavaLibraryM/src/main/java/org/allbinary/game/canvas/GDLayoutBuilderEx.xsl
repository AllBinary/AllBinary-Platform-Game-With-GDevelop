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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutBuilder name=Phase1
defmodule GD0SpecialAnimationBuilder do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SpecialAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :pointFactory, nil)
    JR.put(this, :basicColorUtil, nil)
    JR.put(this, :smallBasicColorCacheFactory, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :objectStrings, nil)
    JR.put(this, :gdNodeStatsFactory, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdGlobalsObjectsFactory, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :basicColorUtil, BasicColorUtil.jm_getInstance())
        JR.rput(this, :smallBasicColorCacheFactory, SmallBasicColorCacheFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :objectStrings, GDObjectStrings.jm_getInstance())
        JR.rput(this, :gdNodeStatsFactory, GDNodeStatsFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdGlobalsObjectsFactory, GDGlobalsGDObjectsFactory.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_createSpecialAnimationImageResources(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, GD0SpecialAnimationImageResources.jm_getInstanceOrCreate()})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; "GD0SpecialAnimationImageResources", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end


  def jm_createSpecialAnimationTouchImageResources(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, GD0SpecialAnimationTouchImageResources.jm_getInstanceOrCreate()})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; "GD0SpecialAnimationTouchImageResources", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end


  def jm_createSpecialAnimationGDResources(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, GD0SpecialAnimationGDResources.jm_getInstanceOrCreate()})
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
        throw({:jreturn, nil})
    end)
  end


  def jm_createGlobalSpecialAnimationImageResources(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate()})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; "GDGlobalSpecialAnimationImageResources", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end


  def jm_createGlobalsSpecialAnimationGDResources(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, GDGlobalsGDResources.jm_getInstanceOrCreate()})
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
        throw({:jreturn, nil})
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
        GD0SpecialAnimationBuilder.jinitfields(this)
        l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
        l_scaleLayout = 1
        l_scaleTouchButtons = 1.0
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :START)]), :jm_append, [":GD0SpecialAnimationBuilder scale: "]), :jm_appendfloat, [l_scale]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.rput(JR.get(this, :globals), :eventListenerInterfaceLastPoint, GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jnew(this))
        JR.rput(JR.get(this, :globals), :lastPointGDNode, GD0SpecialAnimationBuilder_Anon_init_1.jnew(-14489))
        JR.rput(JR.get(this, :globals), :mouseButtonGDNode_19564, GD0SpecialAnimationBuilder_Anon_init_2.jnew(-19564))
        JR.lset(f, :externalEventNodes, nil)
        JR.lset(f, :externalLayoutNodes, nil)
        JR.lset(f, :externalActionNodes, nil)
        JR.lset(f, :externalConditionNodes, nil)
        JR.lset(f, :externalOtherEventNodes, nil)
        JR.lset(f, :externalObjectEventNodes, nil)
        JR.lset(f, :actionNodes, nil)
        JR.lset(f, :conditionNodes, nil)
        JR.lset(f, :otherEventNodes, nil)
        JR.lset(f, :objectEventNodes, nil)
        l_nodeArray = JR.get(JR.get(this, :gameGlobals), :nodeArray)
        l_size = JR.alength(l_nodeArray)
        l_globalImageResources = JR.call(this, :jm_createGlobalSpecialAnimationImageResources, [])
        l_imageResources = __MODULE__.jm_createSpecialAnimationImageResources(this)
        l_touchImageResources = __MODULE__.jm_createSpecialAnimationTouchImageResources(this)
        l_globalResources = JR.call(this, :jm_createGlobalsSpecialAnimationGDResources, [])
        l_resources = __MODULE__.jm_createSpecialAnimationGDResources(this)
        JR.lset(f, :externalEventNodes, GD0SpecialAnimationExternalEventGDNodes.jm_getInstance())
        JR.lset(f, :externalLayoutNodes, GD0SpecialAnimationExternalLayoutGDNodes.jm_getInstance())
        JR.lset(f, :externalActionNodes, GD0SpecialAnimationExternalActionGDNodes.jm_getInstance())
        JR.lset(f, :externalConditionNodes, GD0SpecialAnimationExternalConditionGDNodes.jm_getInstance())
        JR.lset(f, :externalOtherEventNodes, GD0SpecialAnimationExternalOtherEventGDNodes.jm_getInstance())
        JR.lset(f, :externalObjectEventNodes, GD0SpecialAnimationExternalObjectEventGDNodes.jm_getInstance())
        JR.lset(f, :actionNodes, GD0SpecialAnimationActionGDNodes.jm_getInstance())
        JR.lset(f, :conditionNodes, GD0SpecialAnimationConditionGDNodes.jm_getInstance())
        JR.lset(f, :otherEventNodes, GD0SpecialAnimationOtherEventGDNodes.jm_getInstance())
        JR.lset(f, :objectEventNodes, GD0SpecialAnimationObjectEventGDNodes.jm_getInstance())
        try do
            JR.call(GD0Game0CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
            JR.call(GD0Game1CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
            JR.call(GD0Game2CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
            JR.call(GD0Game3CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
            JR.call(GD0Game4CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
            JR.call(GD0Game5CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
            JR.call(GD0Game6CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
            JR.call(GD0Game7CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
            JR.call(GD0Game8CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        JR.call(this, :jm_build, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end


  def jm_build(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_tempGameLayerUtil = TempGameLayerUtil.jm_getInstance()
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>)), :jm_process, [])
            l_nodeList19171 = BasicArrayListD.jnew()
            l_nodeList20149 = BasicArrayListD.jnew()
            l_nodeList20263 = BasicArrayListD.jnew()
            l_nodeList20359 = BasicArrayListD.jnew()
            l_nodeList20608 = BasicArrayListD.jnew()
            l_nodeList20882 = BasicArrayListD.jnew()
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19911)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19973)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20035)), :jm_process, [])
            if (JR.aget(JR.get(JR.get(this, :globals), :anyKeyProcessorArray), 0) == nil) do
                JR.aset(JR.get(JR.get(this, :globals), :anyKeyProcessorArray), 0, GameInputProcessor.jm_getInstance())
            end
            GameInputProcessorUtil.jm_init(JR.get(JR.get(this, :globals), :inputProcessorArray))
            GameInputProcessorUtil.jm_init(JR.get(JR.get(this, :globals), :unmappedInputProcessorArray))
            JR.call(JR.get(this, :logUtil), :jm_putF, ["DepartScene - completed newCanvas is now false", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
            JR.rput(JR.get(this, :gameGlobalsFactory), :newCanvas, false)
            JR.put(JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint), :initialized, true)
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
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationBuilder

defmodule GD0SpecialAnimationBuilder_Anon_init_1 do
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
        GD0SpecialAnimationBuilder_Anon_init_1.jinitfields(this)
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    _ = this
    true
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationBuilder

defmodule GD0SpecialAnimationBuilder_Anon_init_2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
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
        GD0SpecialAnimationBuilder_Anon_init_2.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    _ = this
    JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19564)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
  end


  def jm_processReleased(this) do
    _ = this
    JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19564)), :jm_processReleased, [])
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationBuilder

defmodule GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDMotionGestureEventListener
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onScrolledMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
    nil
  end


  def jm_onMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            if !JR.get(this, :initialized) do
                throw({:jreturn, nil})
            end
            JR.rput(JR.get(this, :gameGlobalsFactory), :point, JR.call(p_motionGestureEvent, :jm_getCurrentPoint, []))
            JR.call(JR.aget(JR.get(JR.get(this, :globals), :motionEventListOfList), JR.get(JR.get(this, :globals), :inUseMotionEventListIndex)), :jm_add, [p_motionGestureEvent])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            l_logUtil = LogUtil.jm_getInstance()
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_onScrolledMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :globals), :scrollingMotionEventListOfList), JR.get(JR.get(this, :globals), :inUseScrollingMotionEventListIndex)), :jm_add, [p_motionGestureEvent])
    end)
  end


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDMotionGestureEventListener.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutBuilder name=Title
defmodule GD1SpecialAnimationBuilder do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SpecialAnimation
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :pointFactory, nil)
    JR.put(this, :basicColorUtil, nil)
    JR.put(this, :smallBasicColorCacheFactory, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :objectStrings, nil)
    JR.put(this, :gdNodeStatsFactory, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdGlobalsObjectsFactory, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :basicColorUtil, BasicColorUtil.jm_getInstance())
        JR.rput(this, :smallBasicColorCacheFactory, SmallBasicColorCacheFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :objectStrings, GDObjectStrings.jm_getInstance())
        JR.rput(this, :gdNodeStatsFactory, GDNodeStatsFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdGlobalsObjectsFactory, GDGlobalsGDObjectsFactory.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD1GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_createSpecialAnimationImageResources(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, GD1SpecialAnimationImageResources.jm_getInstanceOrCreate()})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; "GD1SpecialAnimationImageResources", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end


  def jm_createSpecialAnimationTouchImageResources(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, GD1SpecialAnimationTouchImageResources.jm_getInstanceOrCreate()})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; "GD1SpecialAnimationTouchImageResources", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end


  def jm_createSpecialAnimationGDResources(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, GD1SpecialAnimationGDResources.jm_getInstanceOrCreate()})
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
        throw({:jreturn, nil})
    end)
  end


  def jm_createGlobalSpecialAnimationImageResources(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate()})
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)) &lt;&gt; "GDGlobalSpecialAnimationImageResources", this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
        throw({:jreturn, nil})
    end)
  end


  def jm_createGlobalsSpecialAnimationGDResources(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            throw({:jreturn, GDGlobalsGDResources.jm_getInstanceOrCreate()})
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
        throw({:jreturn, nil})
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
        GD1SpecialAnimationBuilder.jinitfields(this)
        l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
        l_scaleLayout = 1
        l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :commonStrings), :START)]), :jm_append, [":GD1SpecialAnimationBuilder scale: "]), :jm_appendfloat, [l_scale]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.rput(JR.get(this, :globals), :eventListenerInterfaceLastPoint, GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jnew(this))
        JR.rput(JR.get(this, :globals), :lastPointGDNode, GD1SpecialAnimationBuilder_Anon_init_1.jnew(-21310))
        JR.rput(JR.get(this, :globals), :mouseButtonGDNode_22392, GD1SpecialAnimationBuilder_Anon_init_2.jnew(-22392))
        JR.lset(f, :externalEventNodes, nil)
        JR.lset(f, :externalLayoutNodes, nil)
        JR.lset(f, :externalActionNodes, nil)
        JR.lset(f, :externalConditionNodes, nil)
        JR.lset(f, :externalOtherEventNodes, nil)
        JR.lset(f, :externalObjectEventNodes, nil)
        JR.lset(f, :actionNodes, nil)
        JR.lset(f, :conditionNodes, nil)
        JR.lset(f, :otherEventNodes, nil)
        JR.lset(f, :objectEventNodes, nil)
        l_nodeArray = JR.get(JR.get(this, :gameGlobals), :nodeArray)
        l_size = JR.alength(l_nodeArray)
        l_globalImageResources = JR.call(this, :jm_createGlobalSpecialAnimationImageResources, [])
        l_imageResources = __MODULE__.jm_createSpecialAnimationImageResources(this)
        l_touchImageResources = __MODULE__.jm_createSpecialAnimationTouchImageResources(this)
        l_globalResources = JR.call(this, :jm_createGlobalsSpecialAnimationGDResources, [])
        l_resources = __MODULE__.jm_createSpecialAnimationGDResources(this)
        JR.lset(f, :externalEventNodes, GD1SpecialAnimationExternalEventGDNodes.jm_getInstance())
        JR.lset(f, :externalLayoutNodes, GD1SpecialAnimationExternalLayoutGDNodes.jm_getInstance())
        JR.lset(f, :externalActionNodes, GD1SpecialAnimationExternalActionGDNodes.jm_getInstance())
        JR.lset(f, :externalConditionNodes, GD1SpecialAnimationExternalConditionGDNodes.jm_getInstance())
        JR.lset(f, :externalOtherEventNodes, GD1SpecialAnimationExternalOtherEventGDNodes.jm_getInstance())
        JR.lset(f, :externalObjectEventNodes, GD1SpecialAnimationExternalObjectEventGDNodes.jm_getInstance())
        JR.lset(f, :actionNodes, GD1SpecialAnimationActionGDNodes.jm_getInstance())
        JR.lset(f, :conditionNodes, GD1SpecialAnimationConditionGDNodes.jm_getInstance())
        JR.lset(f, :otherEventNodes, GD1SpecialAnimationOtherEventGDNodes.jm_getInstance())
        JR.lset(f, :objectEventNodes, GD1SpecialAnimationObjectEventGDNodes.jm_getInstance())
        try do
            JR.call(GD1Game0CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
            JR.call(GD1Game1CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
            JR.call(GD1Game2CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
            JR.call(GD1Game3CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
            JR.call(GD1Game4CreateInstance.jm_getInstance(), :jm_init, [l_imageResources, l_resources])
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        JR.call(this, :jm_build, [])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end


  def jm_build(this) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
            l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
            l_tempGameLayerUtil = TempGameLayerUtil.jm_getInstance()
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22250)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22429)), :jm_process, [])
            if (JR.aget(JR.get(JR.get(this, :globals), :anyKeyProcessorArray), 0) == nil) do
                JR.aset(JR.get(JR.get(this, :globals), :anyKeyProcessorArray), 0, GameInputProcessor.jm_getInstance())
            end
            GameInputProcessorUtil.jm_init(JR.get(JR.get(this, :globals), :inputProcessorArray))
            GameInputProcessorUtil.jm_init(JR.get(JR.get(this, :globals), :unmappedInputProcessorArray))
            JR.call(JR.get(this, :logUtil), :jm_putF, ["DepartScene - completed newCanvas is now false", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
            JR.rput(JR.get(this, :gameGlobalsFactory), :newCanvas, false)
            JR.put(JR.get(JR.get(this, :globals), :eventListenerInterfaceLastPoint), :initialized, true)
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
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1SpecialAnimationBuilder

defmodule GD1SpecialAnimationBuilder_Anon_init_1 do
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
        GD1SpecialAnimationBuilder_Anon_init_1.jinitfields(this)
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    _ = this
    true
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1SpecialAnimationBuilder

defmodule GD1SpecialAnimationBuilder_Anon_init_2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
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
        GD1SpecialAnimationBuilder_Anon_init_2.jinitfields(this)
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    _ = this
    JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22392)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
  end


  def jm_processReleased(this) do
    _ = this
    JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22392)), :jm_processReleased, [])
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1SpecialAnimationBuilder

defmodule GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDMotionGestureEventListener
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onScrolledMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
    nil
  end


  def jm_onMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            if !JR.get(this, :initialized) do
                throw({:jreturn, nil})
            end
            JR.rput(JR.get(this, :gameGlobalsFactory), :point, JR.call(p_motionGestureEvent, :jm_getCurrentPoint, []))
            JR.call(JR.aget(JR.get(JR.get(this, :globals), :motionEventListOfList), JR.get(JR.get(this, :globals), :inUseMotionEventListIndex)), :jm_add, [p_motionGestureEvent])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            l_logUtil = LogUtil.jm_getInstance()
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :PROCESS), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_onScrolledMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(JR.get(this, :globals), :scrollingMotionEventListOfList), JR.get(JR.get(this, :globals), :inUseScrollingMotionEventListIndex)), :jm_add, [p_motionGestureEvent])
    end)
  end


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDMotionGestureEventListener.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
