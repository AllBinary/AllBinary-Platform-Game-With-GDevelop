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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $item/name='Base'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#externalLayouts - externalLayoutsGDNodes
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Phase1
defmodule GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance do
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
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jstatic_set_instance(GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jnew())
        end
        throw({:jreturn, GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jstatic_instance()})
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


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = JR.int32(JR.call(JR.get(p_imageResources, :BaseRectangle), :jm_getWidth, []))
                l_height = JR.int32(JR.call(JR.get(p_imageResources, :BaseRectangle), :jm_getHeight, []))
                l_customScale = 1.0
                l_tempX = JR.f32((</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * l_baseLayerScale))
                l_tempY = JR.f32((</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * l_baseLayerScale))
                l_BaseX = JR.int32(JR.d2i(l_tempX))
                l_BaseY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :BaseGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :BaseGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_Base = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :BaseGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :BASE_OBJECT_NAME)])
                JR.call(l_Base, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_BaseX, l_BaseY, 201])
                JR.put(l_Base, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :BaseGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_BaseGDGameLayer = JR.call(JR.get(p_resources, :BaseGDGameLayerFactory), :jm_create, [0, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :BASE_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_Base, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_BaseGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :BaseGDGameLayerList), :jm_add, [l_BaseGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :BaseGDInstanceGDGameLayerList), :jm_add, [l_BaseGDGameLayer])
                JR.call(l_BaseGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_BaseGDGameLayer])
            end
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
