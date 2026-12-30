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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment40"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin

#selectedNodeIdSet=1
defmodule GD0BuiltIn0GDNodes do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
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
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :gdObjectsFactory, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :imageResources, nil)
    JR.put(this, :NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>, nil)
    JR.put(this, :NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>, nil)
    JR.put(this, :NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>, nil)
    JR.put(this, :NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>, nil)
    JR.put(this, :NODE_17722, nil)
    JR.put(this, :NODE_17773, nil)
    JR.put(this, :NODE_17801, nil)
    JR.put(this, :NODE_17831, nil)
    JR.put(this, :NODE_17910, nil)
    JR.put(this, :NODE_18211, nil)
    JR.put(this, :NODE_18241, nil)
    JR.put(this, :NODE_18301, nil)
    JR.put(this, :NODE_18551, nil)
    JR.put(this, :NODE_18610, nil)
    JR.put(this, :NODE_18701, nil)
    JR.put(this, :NODE_18711, nil)
    JR.put(this, :NODE_18770, nil)
    JR.put(this, :NODE_18890, nil)
    JR.put(this, :NODE_18970, nil)
    JR.put(this, :NODE_19072, nil)
    JR.put(this, :NODE_19652, nil)
    JR.put(this, :NODE_19743, nil)
    JR.put(this, :NODE_19810, nil)
    JR.put(this, :NODE_19883, nil)
    JR.put(this, :NODE_20030, nil)
    JR.put(this, :NODE_20121, nil)
    JR.put(this, :NODE_20144, nil)
    JR.put(this, :NODE_20354, nil)
    JR.put(this, :NODE_20432, nil)
    JR.put(this, :NODE_20520, nil)
    JR.put(this, :NODE_20543, nil)
    JR.put(this, :NODE_20603, nil)
    JR.put(this, :NODE_20722, nil)
    JR.put(this, :NODE_20744, nil)
    JR.put(this, :NODE_20991, nil)
    JR.put(this, :NODE_21014, nil)
    JR.put(this, :NODE_21072, nil)
    JR.put(this, :NODE_21142, nil)
    JR.put(this, :NODE_21172, nil)
    JR.put(this, :NODE_21241, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :imageResources, GD0SpecialAnimationImageResources.jm_getInstance())
        JR.rput(this, :NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>, GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.jnew(this))
        JR.rput(this, :NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>, GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.jnew(this))
        JR.rput(this, :NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>, GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.jnew(this))
        JR.rput(this, :NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>, GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.jnew(this))
        JR.rput(this, :NODE_17722, GD17722GDNode.jnew(this))
        JR.rput(this, :NODE_17773, GD17773GDNode.jnew(this))
        JR.rput(this, :NODE_17801, GD17801GDNode.jnew(this))
        JR.rput(this, :NODE_17831, GD17831GDNode.jnew(this))
        JR.rput(this, :NODE_17910, GD17910GDNode.jnew(this))
        JR.rput(this, :NODE_18211, GD18211GDNode.jnew(this))
        JR.rput(this, :NODE_18241, GD18241GDNode.jnew(this))
        JR.rput(this, :NODE_18301, GD18301GDNode.jnew(this))
        JR.rput(this, :NODE_18551, GD18551GDNode.jnew(this))
        JR.rput(this, :NODE_18610, GD18610GDNode.jnew(this))
        JR.rput(this, :NODE_18701, GD18701GDNode.jnew(this))
        JR.rput(this, :NODE_18711, GD18711GDNode.jnew(this))
        JR.rput(this, :NODE_18770, GD18770GDNode.jnew(this))
        JR.rput(this, :NODE_18890, GD18890GDNode.jnew(this))
        JR.rput(this, :NODE_18970, GD18970GDNode.jnew(this))
        JR.rput(this, :NODE_19072, GD19072GDNode.jnew(this))
        JR.rput(this, :NODE_19652, GD19652GDNode.jnew(this))
        JR.rput(this, :NODE_19743, GD19743GDNode.jnew(this))
        JR.rput(this, :NODE_19810, GD19810GDNode.jnew(this))
        JR.rput(this, :NODE_19883, GD19883GDNode.jnew(this))
        JR.rput(this, :NODE_20030, GD20030GDNode.jnew(this))
        JR.rput(this, :NODE_20121, GD20121GDNode.jnew(this))
        JR.rput(this, :NODE_20144, GD20144GDNode.jnew(this))
        JR.rput(this, :NODE_20354, GD20354GDNode.jnew(this))
        JR.rput(this, :NODE_20432, GD20432GDNode.jnew(this))
        JR.rput(this, :NODE_20520, GD20520GDNode.jnew(this))
        JR.rput(this, :NODE_20543, GD20543GDNode.jnew(this))
        JR.rput(this, :NODE_20603, GD20603GDNode.jnew(this))
        JR.rput(this, :NODE_20722, GD20722GDNode.jnew(this))
        JR.rput(this, :NODE_20744, GD20744GDNode.jnew(this))
        JR.rput(this, :NODE_20991, GD20991GDNode.jnew(this))
        JR.rput(this, :NODE_21014, GD21014GDNode.jnew(this))
        JR.rput(this, :NODE_21072, GD21072GDNode.jnew(this))
        JR.rput(this, :NODE_21142, GD21142GDNode.jnew(this))
        JR.rput(this, :NODE_21172, GD21172GDNode.jnew(this))
        JR.rput(this, :NODE_21241, GD21241GDNode.jnew(this))
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0BuiltIn0GDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0BuiltIn0GDNodes.jstatic_set_instance(GD0BuiltIn0GDNodes.jnew())
        end
        throw({:jreturn, GD0BuiltIn0GDNodes.jstatic_instance()})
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node17091"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>, "Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    nil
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
        GDNode.jinit(this, </xsl:text><xsl:value-of select="$node17091"/><xsl:text>)
        GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        throw({:jreturn, true})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17114"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>defmodule GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>, "Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, </xsl:text><xsl:value-of select="$node17114"/><xsl:text>)
        GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17688)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17831)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17956)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18127)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17688)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17831)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17956)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18127)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>
  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17688)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17831)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17956)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18127)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17688)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17831)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17956)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18127)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)), :jm_processReleased, []) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17688)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17831)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17956)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18127)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17461"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>, "Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, </xsl:text><xsl:value-of select="$node17461"/><xsl:text>)
        GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :RightGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :RightGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :RightGDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :RightGDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 11, JR.lget(f, :RightGDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>, "Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, </xsl:text><xsl:value-of select="$node17551"/><xsl:text>)
        GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :ShipGDGameLayerList)
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :ShipGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :ShipGDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :ShipGDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 7, JR.lget(f, :ShipGDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD17722GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_17722, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_17722, "Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, 17722)
        GD17722GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :BackgroundGDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :BackgroundGDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 8, JR.lget(f, :BackgroundGDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17727)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17748)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD17773GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_17773, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_17773, "Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, 17773)
        GD17773GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :BaseGDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :BaseGDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 19, JR.lget(f, :BaseGDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17778)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD17801GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
    nil
  end


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>      _ = f
        GDNode.jinit(this, 17801)
        GD17801GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD17831GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_17831, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_17831, "Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 17831)
        GD17831GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17859)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17910)), :jm_process, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)), :jm_processIndex, [p_index3])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17859)), :jm_processIndex, [p_index3])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17910)), :jm_processIndex, [p_index3])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17859)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17910)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17859)), :jm_processGD, [p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17910)), :jm_processGD, [p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17859)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17910)), :jm_processReleased, [])
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD17910GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_17910, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_17910, "Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, 17910)
        GD17910GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BaseGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :BaseGDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :BaseGDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 19, JR.lget(f, :BaseGDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17915)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17933)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18211GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
    nil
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
        GDNode.jinit(this, 18211)
        GD18211GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text># package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18241GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18241, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18241, "Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 18241)
        GD18241GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18246)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18264)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18282)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18246)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18264)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18282)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18246)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18264)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18282)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18246)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18264)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18282)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18246)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18264)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18282)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18301GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18301, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18301, "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 18301)
        GD18301GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18306)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18324)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18338)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18350)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18362)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18306)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18324)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18338)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18350)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18362)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18306)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18324)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18338)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18350)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18362)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18306)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18324)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18338)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18350)), :jm_processGD, [p_gameLayerArray])
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18362)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18306)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18324)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18338)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18350)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18362)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18551GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18551, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18551, "Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, 18551)
        GD18551GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :Invader2GDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :Invader2GDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :Invader2GDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :Invader2GDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 5, JR.lget(f, :Invader2GDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18574)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18592)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18610)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18701)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18610GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18610, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18610, "Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 18610)
        GD18610GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18615)), :jm_process, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18615)), :jm_processIndex, [p_index3])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18615)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18615)), :jm_processGD, [p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18615)), :jm_processReleased, [])
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18701GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18701, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18701, "Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 18701)
        GD18701GDNode.jinitfields(this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18711GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18711, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18711, "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, 18711)
        GD18711GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :Invader3GDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :Invader3GDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :Invader3GDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :Invader3GDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 6, JR.lget(f, :Invader3GDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18716)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18734)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18752)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18770)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18770GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18770, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18770, "Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 18770)
        GD18770GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18775)), :jm_process, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18775)), :jm_processIndex, [p_index3])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18775)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18775)), :jm_processGD, [p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18775)), :jm_processReleased, [])
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18890GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18890, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18890, "Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 18890)
        GD18890GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18895)), :jm_process, [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18909)), :jm_process, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18895)), :jm_processIndex, [p_index3])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18909)), :jm_processIndex, [p_index3])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18895)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18909)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18895)), :jm_processGD, [p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18909)), :jm_processGD, [p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18895)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18909)), :jm_processReleased, [])
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18970GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18970, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18970, "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 18970)
        GD18970GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18975)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18993)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19011)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19029)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18975)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18993)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19011)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19029)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18975)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18993)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19011)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19029)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18975)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18993)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19011)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19029)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18975)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18993)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19011)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19029)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19072GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19072, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19072, "Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19072)
        GD19072GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19077)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19095)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19113)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19077)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19095)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19113)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19077)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19095)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19113)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19077)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19095)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19113)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19077)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19095)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19113)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19652GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19652, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19652, "Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19652)
        GD19652GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19657)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19676)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19657)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19676)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19657)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19676)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19743GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19743, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19743, "Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19743)
        GD19743GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19748)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19748)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19748)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19748)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19748)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19810GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19810, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19810, "Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19810)
        GD19810GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19815)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19833)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19855)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19833)), :jm_processEnd, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19815)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19833)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19855)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19833)), :jm_processEnd, [])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19815)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19833)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19855)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19833)), :jm_processEnd, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19815)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19833)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19855)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19833)), :jm_processEnd, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19815)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19855)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19833)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19883GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19883, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19883, "Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    nil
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
        GDNode.jinit(this, 19883)
        GD19883GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        throw({:jreturn, true})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20030GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20030, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20030, "Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 20030)
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>        GD20030GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20035)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20049)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20035)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20049)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20035)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20049)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20121GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20121, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20121, "Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    nil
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
        GDNode.jinit(this, 20121)
        GD20121GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        throw({:jreturn, true})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20144GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20144, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20144, "Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 20144)
        GD20144GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20149)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20168)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20182)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20196)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20232)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20149)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20168)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20182)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20196)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20232)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20149)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20168)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20182)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20196)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20232)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20149)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20168)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20182)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20196)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20232)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20149)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20168)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20182)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20196)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20232)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20354GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20354, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20354, "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 20354)
        GD20354GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20359)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20378)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20392)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20406)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20359)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20378)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20392)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20406)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20359)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20378)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20392)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20406)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20359)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20378)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20392)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20406)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20359)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20378)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20392)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20406)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20432GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20432, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20432, "Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, 20432)
        GD20432GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>        throw({:jreturn, JR.call(this, :jm_process, [])})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BulletGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :BulletGDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :BulletGDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 9, JR.lget(f, :BulletGDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20437)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20455)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20520GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20520, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20520, "Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, 20520)
        GD20520GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BombGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BombGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :BombGDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :BombGDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 16, JR.lget(f, :BombGDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20525)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20543)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20543GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20543, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20543, "Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 20543)
        GD20543GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20548)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20566)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20580)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20548)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20566)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20580)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20548)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20566)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20580)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20548)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20566)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20580)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20548)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20566)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20580)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>
#BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20603GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20603, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20603, "Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 20603)
        GD20603GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20608)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20627)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20641)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20655)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20673)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20608)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20627)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20641)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20655)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20673)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20608)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20627)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20641)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20655)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20673)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20608)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20627)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20641)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20655)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20673)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20608)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20627)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20641)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20655)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20673)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20722GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20722, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20722, "Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 20722)
        GD20722GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20727)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20744)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20727)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20744)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20727)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20744)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20727)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20744)), :jm_processGD, [p_gameLayerArray])
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20727)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20744)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20744GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20744, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20744, "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 20744)
        GD20744GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20749)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20767)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20789)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20767)), :jm_processEnd, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20749)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20767)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20789)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20767)), :jm_processEnd, [])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20749)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20767)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20789)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20767)), :jm_processEnd, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20749)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20767)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20789)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20767)), :jm_processEnd, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20749)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20789)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20767)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20991GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20991, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20991, "Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    nil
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
        GDNode.jinit(this, 20991)
        GD20991GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        throw({:jreturn, true})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD21014GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_21014, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_21014, "Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
  end


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>      _ = f
        GDNode.jinit(this, 21014)
        GD21014GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21019)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21037)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21019)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21037)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21019)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21037)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21019)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21037)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21019)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21037)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD21072GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_21072, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_21072, "Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    nil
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
        GDNode.jinit(this, 21072)
        GD21072GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        throw({:jreturn, true})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD21142GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
    nil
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
        GDNode.jinit(this, 21142)
        GD21142GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD21172GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_21172, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_21172, "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 21172)
        GD21172GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21177)), :jm_process, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21177)), :jm_processIndex, [p_index3])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21177)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21177)), :jm_processGD, [p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21177)), :jm_processReleased, [])
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes

#BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD21241GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_21241, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_21241, "Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true")
    nil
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
        GDNode.jinit(this, 21241)
        GD21241GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin

#selectedNodeIdSet=7
defmodule GD0BuiltIn1GDNodes do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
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
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :gdObjectsFactory, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :imageResources, nil)
    JR.put(this, :NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>, nil)
    JR.put(this, :NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>, nil)
    JR.put(this, :NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>, nil)
    JR.put(this, :NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>, nil)
    JR.put(this, :NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>, nil)
    JR.put(this, :NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>, nil)
    JR.put(this, :NODE_17658, nil)
    JR.put(this, :NODE_17688, nil)
    JR.put(this, :NODE_17859, nil)
    JR.put(this, :NODE_17956, nil)
    JR.put(this, :NODE_17979, nil)
    JR.put(this, :NODE_18127, nil)
    JR.put(this, :NODE_18188, nil)
    JR.put(this, :NODE_18375, nil)
    JR.put(this, :NODE_18397, nil)
    JR.put(this, :NODE_18456, nil)
    JR.put(this, :NODE_18935, nil)
    JR.put(this, :NODE_18965, nil)
    JR.put(this, :NODE_19029, nil)
    JR.put(this, :NODE_19136, nil)
    JR.put(this, :NODE_19166, nil)
    JR.put(this, :NODE_19206, nil)
    JR.put(this, :NODE_19236, nil)
    JR.put(this, :NODE_19296, nil)
    JR.put(this, :NODE_19356, nil)
    JR.put(this, :NODE_19416, nil)
    JR.put(this, :NODE_19476, nil)
    JR.put(this, :NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>, nil)
    JR.put(this, :NODE_19559, nil)
    JR.put(this, :NODE_19676, nil)
    JR.put(this, :NODE_19719, nil)
    JR.put(this, :NODE_19786, nil)
    JR.put(this, :NODE_19906, nil)
    JR.put(this, :NODE_19925, nil)
    JR.put(this, :NODE_19968, nil)
    JR.put(this, :NODE_19987, nil)
    JR.put(this, :NODE_20049, nil)
    JR.put(this, :NODE_20258, nil)
    JR.put(this, :NODE_20455, nil)
    JR.put(this, :NODE_20497, nil)
    JR.put(this, :NODE_20699, nil)
    JR.put(this, :NODE_20805, nil)
    JR.put(this, :NODE_20828, nil)
    JR.put(this, :NODE_20877, nil)
    JR.put(this, :NODE_21095, nil)
    JR.put(this, :NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>, nil)
    JR.put(this, :NODE_21267, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :imageResources, GD0SpecialAnimationImageResources.jm_getInstance())
        JR.rput(this, :NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text>, GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.jnew(this))
        JR.rput(this, :NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text>, GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.jnew(this))
        JR.rput(this, :NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>, GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.jnew(this))
        JR.rput(this, :NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>, GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.jnew(this))
        JR.rput(this, :NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text>, GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.jnew(this))
        JR.rput(this, :NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>, GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.jnew(this))
        JR.rput(this, :NODE_17658, GD17658GDNode.jnew(this))
        JR.rput(this, :NODE_17688, GD17688GDNode.jnew(this))
        JR.rput(this, :NODE_17859, GD17859GDNode.jnew(this))
        JR.rput(this, :NODE_17956, GD17956GDNode.jnew(this))
        JR.rput(this, :NODE_17979, GD17979GDNode.jnew(this))
        JR.rput(this, :NODE_18127, GD18127GDNode.jnew(this))
        JR.rput(this, :NODE_18188, GD18188GDNode.jnew(this))
        JR.rput(this, :NODE_18375, GD18375GDNode.jnew(this))
        JR.rput(this, :NODE_18397, GD18397GDNode.jnew(this))
        JR.rput(this, :NODE_18456, GD18456GDNode.jnew(this))
        JR.rput(this, :NODE_18935, GD18935GDNode.jnew(this))
        JR.rput(this, :NODE_18965, GD18965GDNode.jnew(this))
        JR.rput(this, :NODE_19029, GD19029GDNode.jnew(this))
        JR.rput(this, :NODE_19136, GD19136GDNode.jnew(this))
        JR.rput(this, :NODE_19166, GD19166GDNode.jnew(this))
        JR.rput(this, :NODE_19206, GD19206GDNode.jnew(this))
        JR.rput(this, :NODE_19236, GD19236GDNode.jnew(this))
        JR.rput(this, :NODE_19296, GD19296GDNode.jnew(this))
        JR.rput(this, :NODE_19356, GD19356GDNode.jnew(this))
        JR.rput(this, :NODE_19416, GD19416GDNode.jnew(this))
        JR.rput(this, :NODE_19476, GD19476GDNode.jnew(this))
        JR.rput(this, :NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>, GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.jnew(this))
        JR.rput(this, :NODE_19559, GD19559GDNode.jnew(this))
        JR.rput(this, :NODE_19676, GD19676GDNode.jnew(this))
        JR.rput(this, :NODE_19719, GD19719GDNode.jnew(this))
        JR.rput(this, :NODE_19786, GD19786GDNode.jnew(this))
        JR.rput(this, :NODE_19906, GD19906GDNode.jnew(this))
        JR.rput(this, :NODE_19925, GD19925GDNode.jnew(this))
        JR.rput(this, :NODE_19968, GD19968GDNode.jnew(this))
        JR.rput(this, :NODE_19987, GD19987GDNode.jnew(this))
        JR.rput(this, :NODE_20049, GD20049GDNode.jnew(this))
        JR.rput(this, :NODE_20258, GD20258GDNode.jnew(this))
        JR.rput(this, :NODE_20455, GD20455GDNode.jnew(this))
        JR.rput(this, :NODE_20497, GD20497GDNode.jnew(this))
        JR.rput(this, :NODE_20699, GD20699GDNode.jnew(this))
        JR.rput(this, :NODE_20805, GD20805GDNode.jnew(this))
        JR.rput(this, :NODE_20828, GD20828GDNode.jnew(this))
        JR.rput(this, :NODE_20877, GD20877GDNode.jnew(this))
        JR.rput(this, :NODE_21095, GD21095GDNode.jnew(this))
        JR.rput(this, :NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>, GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.jnew(this))
        JR.rput(this, :NODE_21267, GD21267GDNode.jnew(this))
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0BuiltIn1GDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0BuiltIn1GDNodes.jstatic_set_instance(GD0BuiltIn1GDNodes.jnew())
        end
        throw({:jreturn, GD0BuiltIn1GDNodes.jstatic_instance()})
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
    nil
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
        GDNode.jinit(this, </xsl:text><xsl:value-of select="$node17356"/><xsl:text>)
        GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17386"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
    nil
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
        GDNode.jinit(this, </xsl:text><xsl:value-of select="$node17386"/><xsl:text>)
        GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>, "Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, </xsl:text><xsl:value-of select="$node17416"/><xsl:text>)
        GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :LeftGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :LeftGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :LeftGDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :LeftGDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 10, JR.lget(f, :LeftGDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17506"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>, "Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, </xsl:text><xsl:value-of select="$node17506"/><xsl:text>)
        GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :FireGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :FireGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :FireGDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :FireGDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 12, JR.lget(f, :FireGDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17596"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
    nil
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
        GDNode.jinit(this, </xsl:text><xsl:value-of select="$node17596"/><xsl:text>)
        GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17626"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>, "Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true")
    nil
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
        GDNode.jinit(this, </xsl:text><xsl:value-of select="$node17626"/><xsl:text>)
        GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD17658GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
    nil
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
        GDNode.jinit(this, 17658)
        GD17658GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD17688GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_17688, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_17688, "Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true")
    nil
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
        GDNode.jinit(this, 17688)
        GD17688GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD17859GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_17859, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_17859, "Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, 17859)
        GD17859GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :BackgroundGDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :BackgroundGDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 8, JR.lget(f, :BackgroundGDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17864)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17885)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD17956GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_17956, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_17956, "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    nil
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
        GDNode.jinit(this, 17956)
        GD17956GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17961)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17979)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17961)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17979)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17961)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17979)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17961)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17979)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17961)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17979)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD17979GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdStrings, nil)
    JR.put(this, :EVENT_AS_STRING_17979, nil)
    JR.put(this, :iterationTotal, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdStrings, GDStrings.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_17979, "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=")
        
    nil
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
        GDNode.jinit(this, 17979)
        GD17979GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.put(this, :iterationTotal, 0)
        JR.jwhile(fn -&gt; JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17981)), :jm_process, []) end, fn -&gt;
            JR.postinc(this, :iterationTotal, 1, :int64)
            if (rem(JR.get(this, :iterationTotal), 10000) == 0) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :EVENT_AS_STRING_17979)) &lt;&gt; JR.str(JR.get(JR.get(this, :gdStrings), :LONG_RUNNING_WHILE_LOOP)) &lt;&gt; JR.str(JR.get(this, :iterationTotal)), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
            end
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18027)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18045)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18067)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18085)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18107)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)), :jm_processEnd, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18045)), :jm_processEnd, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18085)), :jm_processEnd, [])
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.put(this, :iterationTotal, 0)
        JR.jwhile(fn -&gt; JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17981)), :jm_processIndex, [p_index3]) end, fn -&gt;
            JR.postinc(this, :iterationTotal, 1, :int64)
            if (rem(JR.get(this, :iterationTotal), 10000) == 0) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :EVENT_AS_STRING_17979)) &lt;&gt; JR.str(JR.get(JR.get(this, :gdStrings), :LONG_RUNNING_WHILE_LOOP)) &lt;&gt; JR.str(JR.get(this, :iterationTotal)), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
            end
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18027)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18045)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18067)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18085)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18107)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)), :jm_processEnd, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18045)), :jm_processEnd, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18085)), :jm_processEnd, [])
        end)
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        JR.put(this, :iterationTotal, 0)
        JR.jwhile(fn -&gt; JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17981)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) end, fn -&gt;
            JR.postinc(this, :iterationTotal, 1, :int64)
            if (rem(JR.get(this, :iterationTotal), 10000) == 0) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :EVENT_AS_STRING_17979)) &lt;&gt; JR.str(JR.get(JR.get(this, :gdStrings), :LONG_RUNNING_WHILE_LOOP)) &lt;&gt; JR.str(JR.get(this, :iterationTotal)), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
            end
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18027)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18045)), :jm_processCreate, [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18067)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18085)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18107)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)), :jm_processEnd, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18045)), :jm_processEnd, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18085)), :jm_processEnd, [])
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.put(this, :iterationTotal, 0)
        JR.jwhile(fn -&gt; JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17981)), :jm_processGD, [p_gameLayerArray]) end, fn -&gt;
            JR.postinc(this, :iterationTotal, 1, :int64)
            if (rem(JR.get(this, :iterationTotal), 10000) == 0) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :EVENT_AS_STRING_17979)) &lt;&gt; JR.str(JR.get(JR.get(this, :gdStrings), :LONG_RUNNING_WHILE_LOOP)) &lt;&gt; JR.str(JR.get(this, :iterationTotal)), this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
            end
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18027)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18045)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18067)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18085)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18107)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)), :jm_processEnd, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18045)), :jm_processEnd, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18085)), :jm_processEnd, [])
        end)
        throw({:jreturn, true})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18127GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18127, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18127, "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 18127)
        GD18127GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18132)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18150)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18168)), :jm_process, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18132)), :jm_processIndex, [p_index3])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18150)), :jm_processIndex, [p_index3])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18168)), :jm_processIndex, [p_index3])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18132)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18150)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18168)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18132)), :jm_processGD, [p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18150)), :jm_processGD, [p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18168)), :jm_processGD, [p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18132)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18150)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18168)), :jm_processReleased, [])
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18188GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18188, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18188, "Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    nil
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
        GDNode.jinit(this, 18188)
        GD18188GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        throw({:jreturn, true})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18375GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18375, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18375, "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 18375)
        GD18375GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18380)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18397)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18551)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18711)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18890)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18965)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19166)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18380)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18397)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18551)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18711)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18890)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18965)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19166)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18380)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18397)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18551)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18711)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18890)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18965)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19166)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18380)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18397)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18551)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18711)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18890)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18965)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19166)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18380)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18397)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18551)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18711)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18890)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18965)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19166)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18397GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18397, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18397, "Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, 18397)
        GD18397GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>        l_gdGameLayerList = JR.get(JR.get(this, :globals), :Invader1GDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :Invader1GDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :Invader1GDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :Invader1GDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 4, JR.lget(f, :Invader1GDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18402)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18420)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18438)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18456)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18456GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18456, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18456, "Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 18456)
        GD18456GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18461)), :jm_process, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18461)), :jm_processIndex, [p_index3])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18461)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18461)), :jm_processGD, [p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18461)), :jm_processReleased, [])
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18935GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
    nil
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
        GDNode.jinit(this, 18935)
        GD18935GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD18965GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_18965, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_18965, "Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, 18965)
        GD18965GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_size3 = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_size, [])
        (jloop_n88010 = fn jloop_n88010, l_index3 -&gt;
          if (l_index3 &lt; l_size3) do
            l_gdGameLayerList = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_get, [l_index3])
            JR.call(this, :jm_processList, [l_gdGameLayerList])
            jloop_n88010.(jloop_n88010, JR.int32(l_index3 + 1))
          end
        end
        jloop_n88010.(jloop_n88010, 0))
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_size3 = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_size, [])
        (jloop_n88485 = fn jloop_n88485, l_index3 -&gt;
          if (l_index3 &lt; l_size3) do
            l_gdGameLayerList = JR.call(JR.get(JR.get(this, :globals), :EnemyGDGameLayerListOfList), :jm_get, [l_index3])
            JR.call(this, :jm_processList, [l_gdGameLayerList])
            jloop_n88485.(jloop_n88485, JR.int32(l_index3 + 1))
          end
        end
        jloop_n88485.(jloop_n88485, 0))
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :EnemyGDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :EnemyGDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 0, JR.lget(f, :EnemyGDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18970)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19072)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19029GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19029, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19029, "Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19029)
        GD19029GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19034)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19052)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19034)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19052)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19034)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19052)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19034)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19052)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19034)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19052)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19136GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
    nil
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
        GDNode.jinit(this, 19136)
        GD19136GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19166GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19166, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19166, "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19166)
        GD19166GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19171)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19190)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19171)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19190)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19171)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19190)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19171)), :jm_processGD, [p_gameLayerArray]) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19190)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19171)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19190)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19206GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
    nil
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
        GDNode.jinit(this, 19206)
        GD19206GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19236GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19236, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19236, "Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19236)
        GD19236GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19241)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19259)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19277)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19241)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19259)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19277)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19241)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19259)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19277)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19241)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19259)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19277)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19241)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19259)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19277)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19296GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19296, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19296, "Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19296)
        GD19296GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19301)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19319)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19337)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19301)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19319)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19337)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19301)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19319)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19337)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19301)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19319)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19337)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19301)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19319)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19337)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19356GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19356, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19356, "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19356)
        GD19356GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19361)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19379)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19397)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19361)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19379)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19397)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19361)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19379)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19397)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19361)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19379)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19397)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19361)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19379)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19397)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19416GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19416, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19416, "Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19416)
        GD19416GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19421)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19439)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19457)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19421)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19439)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19457)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19421)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19439)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19457)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19421)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19439)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19457)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19421)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19439)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19457)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19476GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19476, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19476, "Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19476)
        GD19476GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19481)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19499)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19517)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19481)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19499)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19517)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19481)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19499)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19517)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19481)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19499)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19517)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19481)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19499)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19517)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19536"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>, "Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    nil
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
        GDNode.jinit(this, </xsl:text><xsl:value-of select="$node19536"/><xsl:text>)
        GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        throw({:jreturn, true})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19559GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19559, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19559, "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19559)
        GD19559GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19564)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19578)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19592)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19606)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19620)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19634)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19652)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19719)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19786)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19564)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19578)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19592)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19606)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19620)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19634)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19652)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19719)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19786)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19564)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19578)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19592)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19606)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19620)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19634)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19652)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19719)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19786)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19676GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19676, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19676, "Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19676)
        GD19676GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19681)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19699)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19681)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19699)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19681)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19699)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19681)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19699)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19681)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19699)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>


# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19719GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19719, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19719, "Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19719)
        GD19719GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19724)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19743)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19724)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19743)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19724)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19743)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19786GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19786, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19786, "Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19786)
        GD19786GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19791)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19810)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19791)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19810)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19791)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19810)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19906GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19906, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19906, "Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19906)
        GD19906GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19911)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19925)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19911)), :jm_processGD, [p_gameLayerArray]) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19925)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19911)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19925)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19925GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19925, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19925, "Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19925)
        GD19925GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19930)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19948)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19930)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19948)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19930)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19948)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19930)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19948)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19930)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19948)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19968GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19968, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19968, "Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19968)
        GD19968GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19973)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19987)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19973)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19987)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19973)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19987)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD19987GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_19987, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_19987, "Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 19987)
        GD19987GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19992)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20010)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19992)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20010)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19992)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20010)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19992)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20010)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19992)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20010)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20049GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20049, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20049, "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 20049)
        GD20049GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20054)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20072)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20094)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20072)), :jm_processEnd, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20054)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20072)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20094)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20072)), :jm_processEnd, [])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20054)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20072)), :jm_processCreate, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20094)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20072)), :jm_processEnd, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20054)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20072)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20094)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20072)), :jm_processEnd, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20054)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20094)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20072)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20258GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20258, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20258, "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 20258)
        GD20258GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20263)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20282)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20296)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20328)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20263)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20282)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20296)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20328)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20263)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20282)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20296)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20328)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20263)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20282)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20296)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20328)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20263)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20282)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20296)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20328)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20455GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20455, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20455, "Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 20455)
        GD20455GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20460)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20478)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20460)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20478)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20460)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20478)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20460)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20478)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20460)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20478)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20497GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20497, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20497, "Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>  end


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, 20497)
        GD20497GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        throw({:jreturn, true})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20699GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20699, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20699, "Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    nil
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
        GDNode.jinit(this, 20699)
        GD20699GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        throw({:jreturn, true})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20805GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processList), do: BasicArrayList
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20805, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20805, "Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
    nil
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
        GDNode.jinit(this, 20805)
        GD20805GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :UFOGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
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
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        l_gdGameLayerList = JR.get(JR.get(this, :globals), :UFOGDGameLayerList)
        JR.call(this, :jm_processList, [l_gdGameLayerList])
        throw({:jreturn, true})
    end)
  end


  def jm_processList(this, p_gdGameLayerList) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :UFOGDGameLayer, nil)
        JR.lset(f, :index, 0)
        JR.jwhile(fn -&gt; (JR.lget(f, :index) &lt; JR.call(p_gdGameLayerList, :jm_size, [])) end, fn -&gt;
            l_initialSize = JR.call(p_gdGameLayerList, :jm_size, [])
            JR.lset(f, :UFOGDGameLayer, JR.call(p_gdGameLayerList, :jm_get, [JR.lget(f, :index)]))
            JR.aset(JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray), 15, JR.lget(f, :UFOGDGameLayer))
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20810)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20828)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            if (l_initialSize &gt; JR.call(p_gdGameLayerList, :jm_size, [])) do
                JR.lpostinc(f, :index, -1, :int32)
            end
            JR.lpostinc(f, :index, 1, :int32)
        end)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20828GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20828, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20828, "Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 20828)
        GD20828GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20833)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20847)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20833)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20847)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20833)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20847)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20833)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20847)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20833)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20847)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD20877GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_20877, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_20877, "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 20877)
        GD20877GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20882)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20901)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20915)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20929)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20947)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20965)), :jm_processGD, [JR.get(JR.get(this, :gameGlobals), :tempGameLayerArray)])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20882)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20901)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20915)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20929)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20947)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20965)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20882)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20901)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20915)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20929)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20947)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20965)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20882)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20901)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20915)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20929)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20947)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20965)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20882)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20901)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20915)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20929)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20947)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20965)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD21095GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_21095, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_21095, "Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>    nil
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
        GDNode.jinit(this, 21095)
        GD21095GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21100)), :jm_process, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21100)), :jm_processIndex, [p_index3])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21100)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21100)), :jm_processGD, [p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21100)), :jm_processReleased, [])
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21119"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>, "Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    nil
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
        GDNode.jinit(this, </xsl:text><xsl:value-of select="$node21119"/><xsl:text>)
        GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        throw({:jreturn, true})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD21267GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_21267, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_21267, "Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 21267)
        GD21267GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21272)), :jm_process, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21290)), :jm_process, [])
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21272)), :jm_processIndex, [p_index3])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21290)), :jm_processIndex, [p_index3])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21272)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21290)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21272)), :jm_processGD, [p_gameLayerArray])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21290)), :jm_processGD, [p_gameLayerArray])
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21272)), :jm_processReleased, [])
        JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21290)), :jm_processReleased, [])
        throw({:jreturn, false})
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin

#selectedNodeIdSet=4
defmodule GD1BuiltIn0GDNodes do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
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
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :gdObjectsFactory, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :imageResources, nil)
    JR.put(this, :NODE_22250, nil)
    JR.put(this, :NODE_22424, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD1GDObjectsFactory.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :imageResources, GD1SpecialAnimationImageResources.jm_getInstance())
        JR.rput(this, :NODE_22250, GD22250GDNode.jnew(this))
        JR.rput(this, :NODE_22424, GD22424GDNode.jnew(this))
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1BuiltIn0GDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1BuiltIn0GDNodes.jstatic_set_instance(GD1BuiltIn0GDNodes.jnew())
        end
        throw({:jreturn, GD1BuiltIn0GDNodes.jstatic_instance()})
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD22250GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_22250, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_22250, "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 22250)
        GD22250GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22255)), :jm_process, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22266)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22284)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22302)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22320)), :jm_process, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22338)), :jm_process, [])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22255)), :jm_processIndex, [p_index3]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22266)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22284)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22302)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22320)), :jm_processIndex, [p_index3])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22338)), :jm_processIndex, [p_index3])
        end
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22255)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22266)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22284)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22302)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22320)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22338)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22255)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22266)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22284)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22302)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22320)), :jm_processGD, [p_gameLayerArray])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22338)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22255)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22266)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22284)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22302)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22320)), :jm_processReleased, [])
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22338)), :jm_processReleased, [])
            throw({:jreturn, true})
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>        end
        throw({:jreturn, false})
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD22424GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_22424, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_22424, "Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 22424)
        GD22424GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22429)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22440)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22429)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22440)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22429)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22440)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin

#selectedNodeIdSet=7
defmodule GD1BuiltIn1GDNodes do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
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
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :gdObjectsFactory, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :imageResources, nil)
    JR.put(this, :NODE_22357, nil)
    JR.put(this, :NODE_22387, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD1GDObjectsFactory.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :imageResources, GD1SpecialAnimationImageResources.jm_getInstance())
        JR.rput(this, :NODE_22357, GD22357GDNode.jnew(this))
        JR.rput(this, :NODE_22387, GD22387GDNode.jnew(this))
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1BuiltIn1GDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1BuiltIn1GDNodes.jstatic_set_instance(GD1BuiltIn1GDNodes.jnew())
        end
        throw({:jreturn, GD1BuiltIn1GDNodes.jstatic_instance()})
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
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes

#BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD22357GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
    nil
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
        GDNode.jinit(this, 22357)
        GD22357GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes

#BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
defmodule GD22387GDNode do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :EVENT_AS_STRING_22387, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_22387, "Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    nil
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
        GDNode.jinit(this, 22387)
        GD22387GDNode.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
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


  def jm_processIndex(this, p_index3) when is_integer(p_index3) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processStats, [this])
        throw({:jreturn, true})
    end)
  end

  def jm_processIndex(this, a1), do: JR.scall(GDNode, :jm_processIndex, [this, a1])


  def jm_processMotion(this, p_motionGestureEvent, p_lastMotionGestureInput) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processMotionStats, [this, p_motionGestureEvent])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22392)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22406)), :jm_processMotion, [p_motionGestureEvent, p_lastMotionGestureInput])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processGD(this, p_gameLayerArray) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processGDStats, [this, p_gameLayerArray])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22392)), :jm_processGD, [p_gameLayerArray]) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22406)), :jm_processGD, [p_gameLayerArray])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_processReleased(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.scall(GDNode, :jm_processReleasedStats, [this])
        if JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22392)), :jm_processReleased, []) do
            JR.call(JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22406)), :jm_processReleased, [])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
