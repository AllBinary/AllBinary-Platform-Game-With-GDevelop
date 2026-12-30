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
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer

defmodule GDCustomGameLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDGameLayer
  def jinterfaces(), do: [TopViewCharacterInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :basicGeographicMapUtil, nil)
    JR.put(this, :gdBehaviorUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :groupCommonFactory, nil)
    JR.put(this, :scale, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :basicGeographicMapUtil, BasicGeographicMapUtil.jm_getInstance())
        JR.rput(this, :gdBehaviorUtil, GDBehaviorUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :groupCommonFactory, GroupCommonFactory.jm_getInstance())
        
    nil
  end


  def jnew(p_layoutIndex, p_primitiveDrawing, p_gameLayerList, p_gameLayerDestroyedList, p_behaviorList, p_remoteInfo, p_groupInterface, p_gdName, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_gdObject, p_animationBehavior, p_resetAnimationBehavior) when is_integer(p_layoutIndex) and (is_binary(p_gdName) or is_nil(p_gdName)) and is_boolean(p_resetAnimationBehavior) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layoutIndex, p_primitiveDrawing, p_gameLayerList, p_gameLayerDestroyedList, p_behaviorList, p_remoteInfo, p_groupInterface, p_gdName, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_gdObject, p_animationBehavior, p_resetAnimationBehavior)
    this
  end

  def jinit(this, p_layoutIndex, p_primitiveDrawing, p_gameLayerList, p_gameLayerDestroyedList, p_behaviorList, p_remoteInfo, p_groupInterface, p_gdName, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_gdObject, p_animationBehavior, p_resetAnimationBehavior) when is_integer(p_layoutIndex) and (is_binary(p_gdName) or is_nil(p_gdName)) and is_boolean(p_resetAnimationBehavior) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDGameLayer.jinit(this, p_primitiveDrawing, p_gameLayerList, p_gameLayerDestroyedList, p_behaviorList, VelocityProperties.jnew(9600, 9600), p_remoteInfo, p_groupInterface, p_gdName, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, ViewPosition.jm_getInstanceD(), p_gdObject, p_animationBehavior, p_resetAnimationBehavior)
        GDCustomGameLayer.jinitfields(this)
        l_features = Features.jm_getInstance()
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        JR.lset(f, :isThreed, false)
        if (JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_2D_AND_3D)]) || JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_3D)])) do
            JR.lset(f, :isThreed, true)
        end
        if (p_layoutIndex == 0) do
            JR.call(this, :jm_handleLayout0, [])
            JR.put(this, :scale, JR.call(GDConfig.jm_getInstance(), :jm_getScaleThreed, [JR.get(GD0LayoutUtil.jm_getInstance(), :scale)]))
        end
        if (p_layoutIndex == 1) do
            JR.call(this, :jm_handleLayout1, [])
            JR.put(this, :scale, JR.call(GDConfig.jm_getInstance(), :jm_getScaleThreed, [JR.get(GD1LayoutUtil.jm_getInstance(), :scale)]))
        end
    end)
  end


  def jm_onMeasure(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_textInterface = (JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), 0))
        JR.rput(JR.get(this, :gdObject), :width, JR.int32((JR.fdiv(JR.call(l_textInterface, :jm_getWidth, []), JR.get(this, :scale)))))
        JR.rput(JR.get(this, :gdObject), :height, JR.call(l_textInterface, :jm_getFontHeight, []))
        JR.call(this, :jm_setWidth, [JR.get(JR.get(this, :gdObject), :width)])
        JR.call(this, :jm_setHeight, [JR.get(JR.get(this, :gdObject), :height)])
    end)
  end


  def jm_upp(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_leftp(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_rightp(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_terrainMove(this, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_terrainMove(this, a1, a2, a3, a4), do: JR.scall(GDGameLayer, :jm_terrainMove, [this, a1, a2, a3, a4])


  def jm_terrainEvent(this, p_dx, p_dy, p_geographicMapInterfaceArray, p_geographicMapCellTypeArray, p_geographicMapCellPosition) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end

  def jm_terrainEvent(this, a1, a2, a3, a4, a5), do: JR.scall(GDGameLayer, :jm_terrainEvent, [this, a1, a2, a3, a4, a5])


  def jm_setValue(this, p_value) when is_integer(p_value) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call((JR.call(JR.call(this, :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, [])), :jm_setValue, [p_value])
    end)
  end

  def jm_setValue(this, a1), do: JR.scall(GDGameLayer, :jm_setValue, [this, a1])


  def jm_Value(this) do
    _ = this
    JR.call((JR.call(JR.call(this, :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, [])), :jm_Value, [])
  end


  def jm_handleLayout0(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_handleLayout1(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
