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
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutAction name=Phase1
defmodule GD0SpecialAnimationActionGDNodes do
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
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :abeClientInformation, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :abeClientInformation, GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0SpecialAnimationActionGDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0SpecialAnimationActionGDNodes.jstatic_set_instance(GD0SpecialAnimationActionGDNodes.jnew())
        end
        throw({:jreturn, GD0SpecialAnimationActionGDNodes.jstatic_instance()})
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
        GD0SpecialAnimationActionGDNodes.jinitfields(this)
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_globalImageResources = GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate()
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17634)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17634")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17634), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_17634))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17699)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17699")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17699), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_17699))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17727)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17727")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17727), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_17727))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17748)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17748")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17748), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_17748))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17778)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17778")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17778), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_17778))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17864)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17864")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17864), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_17864))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17885)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17885")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17885), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_17885))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17915)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17915")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17915), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_17915))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17933)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17933")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17933), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_17933))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18027)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18027")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18027), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18027))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18045)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18045")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18045), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18045))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18067)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18067")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18067), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18067))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18085)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18085")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18085), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18085))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18107)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18107")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18107), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18107))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18132)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18132")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18132), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18132))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18150)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18150")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18150), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18150))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18168)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18168")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18168), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18168))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18264)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18264")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18264), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18264))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18282)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18282")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18282), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18282))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18324)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18324")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18324), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18324))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18338)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18338")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18338), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18338))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18350)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18350")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18350), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18350))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18362)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18362")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18362), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18362))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18402)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18402")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18402), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18402))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18420)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18420")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18420), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18420))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18438)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18438")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18438), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18438))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18506)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18506")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18506), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18506))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18528)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18528")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18528), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18528))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18574)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18574")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18574), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18574))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18592)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18592")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18592), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18592))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18660)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18660")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18660), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18660))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18682)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18682")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18682), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18682))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18716)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18716")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18716), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18716))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18734)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18734")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18734), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18734))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18752)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18752")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18752), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18752))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18842)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18842")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18842), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18842))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18860)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18860")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18860), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18860))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18895)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18895")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18895), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18895))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18909)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18909")})
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18909), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_18909))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18993)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18993")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18993), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_18993))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19011)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19011")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19011), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_19011))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19052)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19052")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19052), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_19052))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19095)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19095")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19095), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19095))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19113)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19113")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19113), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_19113))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19190)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19190")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19190), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_19190))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19259)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19259")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19259), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19259))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19277)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19277")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19277), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19277))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19319)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19319")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19319), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19319))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19337)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19337")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19337), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19337))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19379)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19379")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19379), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19379))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19397)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19397")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19397), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19397))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19439)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19439")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19439), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19439))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19457)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19457")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19457), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19457))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19499)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19499")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19499), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19499))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19517)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19517")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19517), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19517))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19578)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19578")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19578), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19578))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19592)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19592")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19592), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_19592))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19606)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19606")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19606), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19606))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19620)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19620")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19620), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_19620))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19634)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19634")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19634), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_19634))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19699)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19699")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19699), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19699))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19833)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19833")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19833), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_19833))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19855)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19855")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19855), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19855))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19948)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19948")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19948), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_19948))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20010)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20010")})
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20010), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_20010))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20072)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20072")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20072), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_20072))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20094)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20094")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20094), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_20094))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20168)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20168")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20168), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20168))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20182)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20182")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20182), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_20182))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20196)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20196")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20196), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20196))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20232)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20232")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20232), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_20232))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20282)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20282")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20282), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_20282))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20296)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20296")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20296), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20296))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20328)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20328")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20328), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20328))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20378)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20378")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20378), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20378))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20392)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20392")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20392), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_20392))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20406)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20406")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20406), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20406))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20437)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20437")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20437), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20437))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20478)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20478")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20478), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20478))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20525)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20525")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20525), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20525))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20566)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20566")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20566), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20566))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20580)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20580")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20580), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_20580))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20627)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20627")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20627), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20627))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20641)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20641")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20641), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_20641))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20655)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20655")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20655), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20655))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20673)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20673")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20673), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_20673))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20767)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20767")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20767), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20767))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20789)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20789")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20789), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20789))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20810)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20810")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20810), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_20810))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20847)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20847")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20847), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20847))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20901)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20901")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20901), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_20901))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20915)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20915")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20915), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20915))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20929)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20929")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20929), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20929))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20947)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20947")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20947), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20947))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20965)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20965")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20965), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_20965))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21037)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21037")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21037), JR.get(GD0Action1GDNodes.jm_getInstance(), :NODE_21037))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21100)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21100")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21100), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_21100))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21224)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21224")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21224), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_21224))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21272)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21272")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21272), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_21272))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21290)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21290")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21290), JR.get(GD0Action0GDNodes.jm_getInstance(), :NODE_21290))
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


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutAction name=Title
defmodule GD1SpecialAnimationActionGDNodes do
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
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :abeClientInformation, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :abeClientInformation, GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1SpecialAnimationActionGDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1SpecialAnimationActionGDNodes.jstatic_set_instance(GD1SpecialAnimationActionGDNodes.jnew())
        end
        throw({:jreturn, GD1SpecialAnimationActionGDNodes.jstatic_instance()})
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
        GD1SpecialAnimationActionGDNodes.jinitfields(this)
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
            l_globalImageResources = GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate()
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22266)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22266")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22266), JR.get(GD1Action1GDNodes.jm_getInstance(), :NODE_22266))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22284)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22284")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22284), JR.get(GD1Action0GDNodes.jm_getInstance(), :NODE_22284))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22302)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22302")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22302), JR.get(GD1Action0GDNodes.jm_getInstance(), :NODE_22302))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22320)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22320")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22320), JR.get(GD1Action0GDNodes.jm_getInstance(), :NODE_22320))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22338)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22338")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22338), JR.get(GD1Action1GDNodes.jm_getInstance(), :NODE_22338))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22406)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22406")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22406), JR.get(GD1Action1GDNodes.jm_getInstance(), :NODE_22406))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22440)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22440")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22440), JR.get(GD1Action0GDNodes.jm_getInstance(), :NODE_22440))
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


</xsl:text>
</xsl:template>
</xsl:stylesheet>
