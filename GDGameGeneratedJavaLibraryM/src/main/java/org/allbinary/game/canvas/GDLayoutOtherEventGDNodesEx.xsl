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
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutOtherEvent name=Phase1
defmodule GD0SpecialAnimationOtherEventGDNodes do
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
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :objectStrings, nil)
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
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :objectStrings, GDObjectStrings.jm_getInstance())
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
        if (GD0SpecialAnimationOtherEventGDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0SpecialAnimationOtherEventGDNodes.jstatic_set_instance(GD0SpecialAnimationOtherEventGDNodes.jnew())
        end
        throw({:jreturn, GD0SpecialAnimationOtherEventGDNodes.jstatic_instance()})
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
        GD0SpecialAnimationOtherEventGDNodes.jinitfields(this)
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17688)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17688")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17688), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_17688))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17722)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17722")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17722), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_17722))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17773)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17773")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17773), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_17773))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17831)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17831")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17831), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_17831))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17859)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17859")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17859), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_17859))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17910)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17910")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17910), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_17910))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17956)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17956")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17956), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_17956))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17979)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "17979")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_17979), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_17979))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18127)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18127")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18127), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_18127))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18188)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18188")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18188), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_18188))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18241)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18241")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18241), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_18241))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18301)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18301")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18301), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_18301))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18375)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18375")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18375), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_18375))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18397)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18397")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18397), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_18397))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18456)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18456")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18456), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_18456))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18551)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18551")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18551), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_18551))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18610)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18610")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18610), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_18610))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18701)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18701")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18701), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_18701))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18711)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18711")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18711), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_18711))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18770)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18770")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18770), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_18770))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18890)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18890")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18890), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_18890))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18965)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18965")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18965), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_18965))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18970)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "18970")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_18970), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_18970))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19029)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19029")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19029), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19029))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19072)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19072")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19072), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_19072))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19166)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19166")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19166), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19166))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19236)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19236")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19236), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19236))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19296)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19296")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19296), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19296))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19356)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19356")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19356), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19356))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19416)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19416")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19416), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19416))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19476)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19476")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19476), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19476))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19559)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19559")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19559), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19559))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19652)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19652")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19652), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_19652))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19676)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19676")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19676), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19676))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19719)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19719")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19719), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19719))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19743)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19743")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19743), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_19743))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19786)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19786")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19786), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19786))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19810)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19810")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19810), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_19810))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19883)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19883")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19883), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_19883))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19906)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19906")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19906), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19906))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19925)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19925")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19925), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19925))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19968)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19968")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19968), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19968))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19987)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "19987")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_19987), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_19987))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20030)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20030")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20030), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_20030))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20049)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20049")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20049), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_20049))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20121)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20121")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20121), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_20121))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20144)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20144")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20144), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_20144))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20258)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20258")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20258), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_20258))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20354)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20354")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20354), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_20354))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20432)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20432")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20432), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_20432))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20455)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20455")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20455), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_20455))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20497)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20497")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20497), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_20497))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20520)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20520")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20520), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_20520))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20543)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20543")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20543), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_20543))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20603)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20603")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20603), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_20603))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20699)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20699")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20699), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_20699))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20722)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20722")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20722), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_20722))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20744)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20744")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20744), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_20744))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20805)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20805")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20805), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_20805))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20828)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20828")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20828), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_20828))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20877)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "20877")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20877), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_20877))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20991)) != nil) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                throw({:jexception, JR.exception("RuntimeException", "20991")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_20991), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_20991))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21014)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21014")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21014), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_21014))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21072)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21072")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21072), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_21072))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21095)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21095")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21095), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_21095))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21172)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21172")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21172), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_21172))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21241)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21241")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21241), JR.get(GD0BuiltIn0GDNodes.jm_getInstance(), :NODE_21241))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21267)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "21267")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_21267), JR.get(GD0BuiltIn1GDNodes.jm_getInstance(), :NODE_21267))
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

<xsl:template name="fragment4">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutOtherEvent name=Title
defmodule GD1SpecialAnimationOtherEventGDNodes do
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
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :objectStrings, nil)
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
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :objectStrings, GDObjectStrings.jm_getInstance())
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
        if (GD1SpecialAnimationOtherEventGDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1SpecialAnimationOtherEventGDNodes.jstatic_set_instance(GD1SpecialAnimationOtherEventGDNodes.jnew())
        end
        throw({:jreturn, GD1SpecialAnimationOtherEventGDNodes.jstatic_instance()})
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
        GD1SpecialAnimationOtherEventGDNodes.jinitfields(this)
        try do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22250)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22250")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22250), JR.get(GD1BuiltIn0GDNodes.jm_getInstance(), :NODE_22250))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22387)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22387")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22387), JR.get(GD1BuiltIn1GDNodes.jm_getInstance(), :NODE_22387))
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22424)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "22424")})
            end
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_22424), JR.get(GD1BuiltIn0GDNodes.jm_getInstance(), :NODE_22424))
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
