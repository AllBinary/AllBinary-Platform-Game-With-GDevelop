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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer

defmodule GDCustomGameLayerFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDGameLayerFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :primitiveDrawingAnimationFactory, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_primitiveDrawingAnimationFactory, p_gameLayerList, p_gameLayerDestroyedList, p_groupInterface, p_behaviorList, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_animationBehaviorFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_primitiveDrawingAnimationFactory, p_gameLayerList, p_gameLayerDestroyedList, p_groupInterface, p_behaviorList, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_primitiveDrawingAnimationFactory, p_gameLayerList, p_gameLayerDestroyedList, p_groupInterface, p_behaviorList, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_animationBehaviorFactory) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDGameLayerFactory.jinit(this, p_gameLayerList, p_gameLayerDestroyedList, p_groupInterface, p_behaviorList, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_animationBehaviorFactory, true)
        GDCustomGameLayerFactory.jinitfields(this)
        JR.rput(this, :primitiveDrawingAnimationFactory, p_primitiveDrawingAnimationFactory)
        JR.put(this, :width, JR.call(p_layerInfo, :jm_getWidth, []))
        JR.put(this, :height, JR.call(p_layerInfo, :jm_getHeight, []))
    end)
  end


  def jm_create(this, p_layoutIndex, p_name, p_gdObject, p_scaleX, p_scaleY, p_collidableBehavior) when is_integer(p_layoutIndex) and (is_binary(p_name) or is_nil(p_name)) and is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if !String.starts_with?(p_name, JR.get(p_gdObject, :name)) do
            l_stringUtil = StringUtil.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [p_name]), :jm_append, [" 0GDObject name: "]), :jm_append, [JR.get(p_gdObject, :name)]), :jm_append, [" animationInterfaceFactoryInterfaceArray size: "]), :jm_appendint, [JR.alength(JR.get(this, :animationInterfaceFactoryInterfaceArray))]), :jm_append, [" animationInterfaceFactoryInterfaceArray[0]: "]), :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.aget(JR.get(this, :animationInterfaceFactoryInterfaceArray), 0)])]), :jm_toString, []), this, "create", JR.exception("Exception", "")])
        end
        l_gdObjectWidth = JR.call(p_gdObject, :jm_Width, [nil])
        l_gdObjectHeight = JR.call(p_gdObject, :jm_Height, [nil])
        if (((l_gdObjectWidth != 0) &amp;&amp; (l_gdObjectHeight != 0)) &amp;&amp; (((JR.get(this, :width) != l_gdObjectWidth) || (JR.get(this, :height) != l_gdObjectHeight)))) do
            JR.call(JR.get(this, :layerInfo), :jm_setWidth, [l_gdObjectWidth])
            JR.call(JR.get(this, :layerInfo), :jm_setHeight, [l_gdObjectHeight])
        else
            JR.call(JR.get(this, :layerInfo), :jm_setWidth, [JR.get(this, :width)])
            JR.call(JR.get(this, :layerInfo), :jm_setHeight, [JR.get(this, :height)])
        end
        l_rectangle = JR.call(this, :jm_init, [p_gdObject, p_scaleX, p_scaleY])
        l_gameLayer = GDCustomGameLayer.jnew(p_layoutIndex, JR.call(JR.get(this, :primitiveDrawingAnimationFactory), :jm_getInstance, [0]), JR.get(this, :gameLayerList), JR.get(this, :gameLayerDestroyedList), JR.get(this, :behaviorList), RemoteInfo.jstatic_REMOTE_INFO(), JR.get(this, :groupInterface), p_name, JR.get(this, :animationInterfaceFactoryInterfaceArray), JR.get(this, :proceduralAnimationInterfaceFactoryInterfaceArray), l_rectangle, JR.get(this, :rectangleArrayOfArrays), p_gdObject, JR.call(JR.get(this, :animationBehaviorFactory), :jm_create, []), JR.get(this, :resetAnimationBehavior))
        if JR.call(l_gameLayer, :jm_hasCollisionMask, []) do
            JR.call(l_gameLayer, :jm_setCollidableInferface, [GDCustomMaskCollidableBehavior.jnew(p_collidableBehavior, true)])
        else
            JR.call(l_gameLayer, :jm_setCollidableInferface, [GDCustomCollidableBehavior.jnew(p_collidableBehavior, true)])
        end
        throw({:jreturn, l_gameLayer})
    end)
  end

  def jm_create(this, a1, a2, a3, a4, a5, a6), do: JR.scall(GDGameLayerFactory, :jm_create, [this, a1, a2, a3, a4, a5, a6])


  def jm_init(this, p_gdObject, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(p_gdObject, :jm_updateScale, [p_scaleX, p_scaleY])
        l_rectangle = GameRectangle.jnew(JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO), JR.int32(((JR.call(JR.get(this, :layerInfo), :jm_getWidth, []) * p_scaleX))), JR.int32(((JR.call(JR.get(this, :layerInfo), :jm_getHeight, []) * p_scaleY))))
        throw({:jreturn, l_rectangle})
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(GDGameLayerFactory, :jm_init, [this, a1, a2, a3])
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
