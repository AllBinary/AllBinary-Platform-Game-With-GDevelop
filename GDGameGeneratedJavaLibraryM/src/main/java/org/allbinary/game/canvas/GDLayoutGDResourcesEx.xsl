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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutGDResources name=Phase1
defmodule GD0SpecialAnimationGDResources do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SpecialAnimation
  def jstatic_method?(:jm_getInstanceOrCreate, 0), do: true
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
    JR.put(this, :pointFactory, nil)
    JR.put(this, :basicColorUtil, nil)
    JR.put(this, :smallBasicColorCacheFactory, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :specialAnimationResources, nil)
    JR.put(this, :animationInterfaceFactoryInterfaceFactory, nil)
    JR.put(this, :EnemyGDGameLayerFactoryList, nil)
    JR.put(this, :Invader1AnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :Invader1ProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :Invader1LayerInfo, nil)
    JR.put(this, :Invader1RectangleArrayOfArrays, nil)
    JR.put(this, :Invader2AnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :Invader2ProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :Invader2LayerInfo, nil)
    JR.put(this, :Invader2RectangleArrayOfArrays, nil)
    JR.put(this, :Invader3AnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :Invader3ProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :Invader3LayerInfo, nil)
    JR.put(this, :Invader3RectangleArrayOfArrays, nil)
    JR.put(this, :ShipAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :ShipProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :ShipLayerInfo, nil)
    JR.put(this, :ShipRectangleArrayOfArrays, nil)
    JR.put(this, :BackgroundAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :BackgroundLayerInfo, nil)
    JR.put(this, :BackgroundRectangleArrayOfArrays, nil)
    JR.put(this, :BulletAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :BulletProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :BulletLayerInfo, nil)
    JR.put(this, :BulletRectangleArrayOfArrays, nil)
    JR.put(this, :LeftAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :LeftProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :LeftLayerInfo, nil)
    JR.put(this, :LeftRectangleArrayOfArrays, nil)
    JR.put(this, :RightAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :RightProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :RightLayerInfo, nil)
    JR.put(this, :RightRectangleArrayOfArrays, nil)
    JR.put(this, :FireAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :FireProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :FireLayerInfo, nil)
    JR.put(this, :FireRectangleArrayOfArrays, nil)
    JR.put(this, :ScoreTEXTAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :ScoreTEXTLayerInfo, nil)
    JR.put(this, :ScoreTEXTRectangleArrayOfArrays, nil)
    JR.put(this, :ScoreNUMAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :ScoreNUMLayerInfo, nil)
    JR.put(this, :ScoreNUMRectangleArrayOfArrays, nil)
    JR.put(this, :UFOAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :UFOProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :UFOLayerInfo, nil)
    JR.put(this, :UFORectangleArrayOfArrays, nil)
    JR.put(this, :BombAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :BombProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :BombLayerInfo, nil)
    JR.put(this, :BombRectangleArrayOfArrays, nil)
    JR.put(this, :CountAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :CountProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :CountLayerInfo, nil)
    JR.put(this, :CountRectangleArrayOfArrays, nil)
    JR.put(this, :BombTextNUMAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :BombTextNUMLayerInfo, nil)
    JR.put(this, :BombTextNUMRectangleArrayOfArrays, nil)
    JR.put(this, :BaseAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :BaseProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :BaseLayerInfo, nil)
    JR.put(this, :BaseRectangleArrayOfArrays, nil)
    JR.put(this, :Invader1GDGameLayerFactory, nil)
    JR.put(this, :Invader2GDGameLayerFactory, nil)
    JR.put(this, :Invader3GDGameLayerFactory, nil)
    JR.put(this, :ShipGDGameLayerFactory, nil)
    JR.put(this, :BackgroundGDGameLayerFactory, nil)
    JR.put(this, :BulletGDGameLayerFactory, nil)
    JR.put(this, :LeftGDGameLayerFactory, nil)
    JR.put(this, :RightGDGameLayerFactory, nil)
    JR.put(this, :FireGDGameLayerFactory, nil)
    JR.put(this, :ScoreTEXTGDGameLayerFactory, nil)
    JR.put(this, :ScoreNUMGDGameLayerFactory, nil)
    JR.put(this, :UFOGDGameLayerFactory, nil)
    JR.put(this, :BombGDGameLayerFactory, nil)
    JR.put(this, :CountGDGameLayerFactory, nil)
    JR.put(this, :BombTextNUMGDGameLayerFactory, nil)
    JR.put(this, :BaseGDGameLayerFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :basicColorUtil, BasicColorUtil.jm_getInstance())
        JR.rput(this, :smallBasicColorCacheFactory, SmallBasicColorCacheFactory.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :specialAnimationResources, GD0SpecialAnimationResources.jm_getInstance())
        JR.rput(this, :animationInterfaceFactoryInterfaceFactory, GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew())
        JR.rput(this, :EnemyGDGameLayerFactoryList, BasicArrayListD.jnew())
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :Invader1GDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :Invader2GDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :Invader3GDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :ShipGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :BackgroundGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :BulletGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :LeftGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :RightGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :FireGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :ScoreTEXTGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :ScoreNUMGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :UFOGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :BombGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :CountGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :BombTextNUMGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :BaseGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
    nil
  end


  def jm_getInstanceOrCreate() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0SpecialAnimationGDResources.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0SpecialAnimationGDResources.jstatic_set_instance(GD0SpecialAnimationGDResources.jnew())
        end
        throw({:jreturn, GD0SpecialAnimationGDResources.jstatic_instance()})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD0SpecialAnimationGDResources.jstatic_instance()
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
        GD0SpecialAnimationGDResources.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_scale = JR.call(GDConfig.jm_getInstance(), :jm_getScaleThreed, [JR.get(GD0LayoutUtil.jm_getInstance(), :scale)])
        JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_init, [0])
        JR.lset(f, :colorAsInt, 0)
        JR.lset(f, :basicColor, nil)
        l_size = 0
        l_animationInterfaceFactoryInterfaceComposite1 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :INVADER1_ANIMATION_NAME)])
        JR.rput(this, :Invader1AnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite1, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite1 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :INVADER1_PROCEDURAL_ANIMATION_NAME)]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        JR.rput(this, :Invader1ProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite1, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :Invader1LayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :INVADER1_RECTANGLE_NAME)]))
        JR.rput(this, :Invader1RectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :INVADER1_ANIMATION_NAME)]))
        l_Invader1BehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :Invader1GDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :Invader1GDGameLayerList), JR.get(JR.get(this, :globals), :Invader1GDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :EnemyGroupInterface), JR.get(JR.get(this, :globals), :Invader1GroupInterface)]), l_Invader1BehaviorList, JR.get(this, :Invader1AnimationInterfaceFactoryInterfaceArray), JR.get(this, :Invader1ProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :Invader1LayerInfo), JR.get(this, :Invader1RectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
        l_animationInterfaceFactoryInterfaceComposite2 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :INVADER2_ANIMATION_NAME)])
        JR.rput(this, :Invader2AnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite2, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite2 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :INVADER2_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :Invader2ProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite2, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :Invader2LayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :INVADER2_RECTANGLE_NAME)]))
        JR.rput(this, :Invader2RectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :INVADER2_ANIMATION_NAME)]))
        l_Invader2BehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :Invader2GDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :Invader2GDGameLayerList), JR.get(JR.get(this, :globals), :Invader2GDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :EnemyGroupInterface), JR.get(JR.get(this, :globals), :Invader2GroupInterface)]), l_Invader2BehaviorList, JR.get(this, :Invader2AnimationInterfaceFactoryInterfaceArray), JR.get(this, :Invader2ProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :Invader2LayerInfo), JR.get(this, :Invader2RectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
        l_animationInterfaceFactoryInterfaceComposite3 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :INVADER3_ANIMATION_NAME)])
        JR.rput(this, :Invader3AnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite3, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite3 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :INVADER3_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :Invader3ProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite3, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :Invader3LayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :INVADER3_RECTANGLE_NAME)]))
        JR.rput(this, :Invader3RectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :INVADER3_ANIMATION_NAME)]))
        l_Invader3BehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :Invader3GDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :Invader3GDGameLayerList), JR.get(JR.get(this, :globals), :Invader3GDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :EnemyGroupInterface), JR.get(JR.get(this, :globals), :Invader3GroupInterface)]), l_Invader3BehaviorList, JR.get(this, :Invader3AnimationInterfaceFactoryInterfaceArray), JR.get(this, :Invader3ProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :Invader3LayerInfo), JR.get(this, :Invader3RectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
        l_animationInterfaceFactoryInterfaceComposite4 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :SHIP_ANIMATION_NAME)])
        JR.rput(this, :ShipAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite4, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite4 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :SHIP_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :ShipProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite4, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :ShipLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :SHIP_RECTANGLE_NAME)]))
        JR.rput(this, :ShipRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :SHIP_ANIMATION_NAME)]))
        l_ShipBehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :ShipGDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :ShipGDGameLayerList), JR.get(JR.get(this, :globals), :ShipGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :ShipGroupInterface)]), l_ShipBehaviorList, JR.get(this, :ShipAnimationInterfaceFactoryInterfaceArray), JR.get(this, :ShipProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :ShipLayerInfo), JR.get(this, :ShipRectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
        l_animationInterfaceFactoryInterfaceComposite5 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_ANIMATION_NAME)])
        JR.rput(this, :BackgroundAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite5, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite5 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite5, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :BackgroundLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_RECTANGLE_NAME)]))
        JR.rput(this, :BackgroundRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_ANIMATION_NAME)]))
        l_BackgroundBehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :BackgroundGDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), JR.get(JR.get(this, :globals), :BackgroundGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :BackgroundGroupInterface)]), l_BackgroundBehaviorList, JR.get(this, :BackgroundAnimationInterfaceFactoryInterfaceArray), JR.get(this, :BackgroundProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :BackgroundLayerInfo), JR.get(this, :BackgroundRectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
        l_animationInterfaceFactoryInterfaceComposite6 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :BULLET_ANIMATION_NAME)])
        JR.rput(this, :BulletAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite6, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite6 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :BULLET_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :BulletProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite6, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :BulletLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :BULLET_RECTANGLE_NAME)]))
        JR.rput(this, :BulletRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :BULLET_ANIMATION_NAME)]))
        l_BulletBehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :BulletGDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :BulletGDGameLayerList), JR.get(JR.get(this, :globals), :BulletGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :BulletGroupInterface)]), l_BulletBehaviorList, JR.get(this, :BulletAnimationInterfaceFactoryInterfaceArray), JR.get(this, :BulletProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :BulletLayerInfo), JR.get(this, :BulletRectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        l_animationInterfaceFactoryInterfaceComposite7 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :LEFT_ANIMATION_NAME)])
        JR.rput(this, :LeftAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite7, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite7 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :LEFT_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :LeftProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite7, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :LeftLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :LEFT_RECTANGLE_NAME)]))
        JR.rput(this, :LeftRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :LEFT_ANIMATION_NAME)]))
        l_LeftBehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :LeftGDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :LeftGDGameLayerList), JR.get(JR.get(this, :globals), :LeftGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :LeftGroupInterface)]), l_LeftBehaviorList, JR.get(this, :LeftAnimationInterfaceFactoryInterfaceArray), JR.get(this, :LeftProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :LeftLayerInfo), JR.get(this, :LeftRectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
        l_animationInterfaceFactoryInterfaceComposite8 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :RIGHT_ANIMATION_NAME)])
        JR.rput(this, :RightAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite8, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite8 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :RIGHT_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :RightProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite8, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :RightLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :RIGHT_RECTANGLE_NAME)]))
        JR.rput(this, :RightRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :RIGHT_ANIMATION_NAME)]))
        l_RightBehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :RightGDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :RightGDGameLayerList), JR.get(JR.get(this, :globals), :RightGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :RightGroupInterface)]), l_RightBehaviorList, JR.get(this, :RightAnimationInterfaceFactoryInterfaceArray), JR.get(this, :RightProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :RightLayerInfo), JR.get(this, :RightRectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
        l_animationInterfaceFactoryInterfaceComposite9 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :FIRE_ANIMATION_NAME)])
        JR.rput(this, :FireAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite9, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite9 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :FIRE_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :FireProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite9, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :FireLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :FIRE_RECTANGLE_NAME)]))
        JR.rput(this, :FireRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :FIRE_ANIMATION_NAME)]))
        l_FireBehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :FireGDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :FireGDGameLayerList), JR.get(JR.get(this, :globals), :FireGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :FireGroupInterface)]), l_FireBehaviorList, JR.get(this, :FireAnimationInterfaceFactoryInterfaceArray), JR.get(this, :FireProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :FireLayerInfo), JR.get(this, :FireRectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
        l_animationInterfaceFactoryInterfaceComposite10 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :SCORETEXT_ANIMATION_NAME)])
        JR.rput(this, :ScoreTEXTAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite10, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite10 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :SCORETEXT_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite10, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :ScoreTEXTLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :SCORETEXT_RECTANGLE_NAME)]))
        JR.rput(this, :ScoreTEXTRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :SCORETEXT_ANIMATION_NAME)]))
        l_ScoreTEXTBehaviorList = BasicArrayListD.jnew()
        JR.lset(f, :colorAsInt, JR.call(JR.get(this, :basicColorUtil), :jm_getARGB, [255, 255, 255, 255]))
        JR.lset(f, :basicColor, JR.call(JR.get(this, :smallBasicColorCacheFactory), :jm_getAndOrCreate, [JR.lget(f, :colorAsInt)]))
        l_ScoreTEXTCustomTextAnimationFactory = JR.aget(JR.get(this, :ScoreTEXTAnimationInterfaceFactoryInterfaceArray), 0)
        JR.rput(l_ScoreTEXTCustomTextAnimationFactory, :basicColor, JR.lget(f, :basicColor))
        JR.call(JR.get(this, :ScoreTEXTLayerInfo), :jm_setWidth, [JR.int32((JR.fdiv(JR.call(l_ScoreTEXTCustomTextAnimationFactory, :jm_getWidth, []), l_scale)))])
        JR.call(JR.get(this, :ScoreTEXTLayerInfo), :jm_setHeight, [JR.int32((JR.call(l_ScoreTEXTCustomTextAnimationFactory, :jm_getHeight, [])))])
        JR.rput(this, :ScoreTEXTGDGameLayerFactory, GD0SpecialAnimationGDResources_Anon_init_1.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :ScoreTEXTGDGameLayerList), JR.get(JR.get(this, :globals), :ScoreTEXTGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :ScoreTEXTGroupInterface)]), l_ScoreTEXTBehaviorList, JR.get(this, :ScoreTEXTAnimationInterfaceFactoryInterfaceArray), JR.get(this, :ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :ScoreTEXTLayerInfo), JR.get(this, :ScoreTEXTRectangleArrayOfArrays), GDAnimationBehaviorBaseFactory.jm_getInstance(), l_ScoreTEXTCustomTextAnimationFactory, l_scale))
        l_animationInterfaceFactoryInterfaceComposite11 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :SCORENUM_ANIMATION_NAME)])
        JR.rput(this, :ScoreNUMAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite11, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite11 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :SCORENUM_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite11, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :ScoreNUMLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :SCORENUM_RECTANGLE_NAME)]))
        JR.rput(this, :ScoreNUMRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :SCORENUM_ANIMATION_NAME)]))
        l_ScoreNUMBehaviorList = BasicArrayListD.jnew()
        JR.lset(f, :colorAsInt, JR.call(JR.get(this, :basicColorUtil), :jm_getARGB, [255, 255, 255, 255]))
        JR.lset(f, :basicColor, JR.call(JR.get(this, :smallBasicColorCacheFactory), :jm_getAndOrCreate, [JR.lget(f, :colorAsInt)]))
        l_ScoreNUMCustomTextAnimationFactory = JR.aget(JR.get(this, :ScoreNUMAnimationInterfaceFactoryInterfaceArray), 0)
        JR.rput(l_ScoreNUMCustomTextAnimationFactory, :basicColor, JR.lget(f, :basicColor))
        JR.call(JR.get(this, :ScoreNUMLayerInfo), :jm_setWidth, [JR.int32((JR.fdiv(JR.call(l_ScoreNUMCustomTextAnimationFactory, :jm_getWidth, []), l_scale)))])
        JR.call(JR.get(this, :ScoreNUMLayerInfo), :jm_setHeight, [JR.int32((JR.call(l_ScoreNUMCustomTextAnimationFactory, :jm_getHeight, [])))])
        JR.rput(this, :ScoreNUMGDGameLayerFactory, GD0SpecialAnimationGDResources_Anon_init_2.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :ScoreNUMGDGameLayerList), JR.get(JR.get(this, :globals), :ScoreNUMGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :ScoreNUMGroupInterface)]), l_ScoreNUMBehaviorList, JR.get(this, :ScoreNUMAnimationInterfaceFactoryInterfaceArray), JR.get(this, :ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :ScoreNUMLayerInfo), JR.get(this, :ScoreNUMRectangleArrayOfArrays), GDAnimationBehaviorBaseFactory.jm_getInstance(), l_ScoreNUMCustomTextAnimationFactory, l_scale))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        l_animationInterfaceFactoryInterfaceComposite12 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :UFO_ANIMATION_NAME)])
        JR.rput(this, :UFOAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite12, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite12 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :UFO_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :UFOProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite12, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :UFOLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :UFO_RECTANGLE_NAME)]))
        JR.rput(this, :UFORectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :UFO_ANIMATION_NAME)]))
        l_UFOBehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :UFOGDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :UFOGDGameLayerList), JR.get(JR.get(this, :globals), :UFOGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :UFOGroupInterface)]), l_UFOBehaviorList, JR.get(this, :UFOAnimationInterfaceFactoryInterfaceArray), JR.get(this, :UFOProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :UFOLayerInfo), JR.get(this, :UFORectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
        l_animationInterfaceFactoryInterfaceComposite13 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :BOMB_ANIMATION_NAME)])
        JR.rput(this, :BombAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite13, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite13 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :BOMB_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :BombProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite13, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :BombLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :BOMB_RECTANGLE_NAME)]))
        JR.rput(this, :BombRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :BOMB_ANIMATION_NAME)]))
        l_BombBehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :BombGDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :BombGDGameLayerList), JR.get(JR.get(this, :globals), :BombGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :BombGroupInterface)]), l_BombBehaviorList, JR.get(this, :BombAnimationInterfaceFactoryInterfaceArray), JR.get(this, :BombProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :BombLayerInfo), JR.get(this, :BombRectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
        l_animationInterfaceFactoryInterfaceComposite14 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :COUNT_ANIMATION_NAME)])
        JR.rput(this, :CountAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite14, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite14 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :COUNT_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :CountProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite14, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :CountLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :COUNT_RECTANGLE_NAME)]))
        JR.rput(this, :CountRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :COUNT_ANIMATION_NAME)]))
        l_CountBehaviorList = BasicArrayListD.jnew()
        JR.lset(f, :colorAsInt, JR.call(JR.get(this, :basicColorUtil), :jm_getARGB, [255, 255, 255, 255]))
        JR.lset(f, :basicColor, JR.call(JR.get(this, :smallBasicColorCacheFactory), :jm_getAndOrCreate, [JR.lget(f, :colorAsInt)]))
        l_CountCustomTextAnimationFactory = JR.aget(JR.get(this, :CountAnimationInterfaceFactoryInterfaceArray), 0)
        JR.rput(l_CountCustomTextAnimationFactory, :basicColor, JR.lget(f, :basicColor))
        JR.call(JR.get(this, :CountLayerInfo), :jm_setWidth, [JR.int32((JR.fdiv(JR.call(l_CountCustomTextAnimationFactory, :jm_getWidth, []), l_scale)))])
        JR.call(JR.get(this, :CountLayerInfo), :jm_setHeight, [JR.int32((JR.call(l_CountCustomTextAnimationFactory, :jm_getHeight, [])))])
        JR.rput(this, :CountGDGameLayerFactory, GD0SpecialAnimationGDResources_Anon_init_3.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :CountGDGameLayerList), JR.get(JR.get(this, :globals), :CountGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :CountGroupInterface)]), l_CountBehaviorList, JR.get(this, :CountAnimationInterfaceFactoryInterfaceArray), JR.get(this, :CountProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :CountLayerInfo), JR.get(this, :CountRectangleArrayOfArrays), GDAnimationBehaviorBaseFactory.jm_getInstance(), l_CountCustomTextAnimationFactory, l_scale))
        l_animationInterfaceFactoryInterfaceComposite15 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :BOMBTEXTNUM_ANIMATION_NAME)])
        JR.rput(this, :BombTextNUMAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite15, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite15 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite15, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :BombTextNUMLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :BOMBTEXTNUM_RECTANGLE_NAME)]))
        JR.rput(this, :BombTextNUMRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :BOMBTEXTNUM_ANIMATION_NAME)]))
        l_BombTextNUMBehaviorList = BasicArrayListD.jnew()
        JR.lset(f, :colorAsInt, JR.call(JR.get(this, :basicColorUtil), :jm_getARGB, [255, 255, 255, 255]))
        JR.lset(f, :basicColor, JR.call(JR.get(this, :smallBasicColorCacheFactory), :jm_getAndOrCreate, [JR.lget(f, :colorAsInt)]))
        l_BombTextNUMCustomTextAnimationFactory = JR.aget(JR.get(this, :BombTextNUMAnimationInterfaceFactoryInterfaceArray), 0)
        JR.rput(l_BombTextNUMCustomTextAnimationFactory, :basicColor, JR.lget(f, :basicColor))
        JR.call(JR.get(this, :BombTextNUMLayerInfo), :jm_setWidth, [JR.int32((JR.fdiv(JR.call(l_BombTextNUMCustomTextAnimationFactory, :jm_getWidth, []), l_scale)))])
        JR.call(JR.get(this, :BombTextNUMLayerInfo), :jm_setHeight, [JR.int32((JR.call(l_BombTextNUMCustomTextAnimationFactory, :jm_getHeight, [])))])
        JR.rput(this, :BombTextNUMGDGameLayerFactory, GD0SpecialAnimationGDResources_Anon_init_4.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :BombTextNUMGDGameLayerList), JR.get(JR.get(this, :globals), :BombTextNUMGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :BombTextNUMGroupInterface)]), l_BombTextNUMBehaviorList, JR.get(this, :BombTextNUMAnimationInterfaceFactoryInterfaceArray), JR.get(this, :BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :BombTextNUMLayerInfo), JR.get(this, :BombTextNUMRectangleArrayOfArrays), GDAnimationBehaviorBaseFactory.jm_getInstance(), l_BombTextNUMCustomTextAnimationFactory, l_scale))
        l_animationInterfaceFactoryInterfaceComposite16 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :BASE_ANIMATION_NAME)])
        JR.rput(this, :BaseAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite16, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite16 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :BASE_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :BaseProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite16, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :BaseLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :BASE_RECTANGLE_NAME)]))
        JR.rput(this, :BaseRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :BASE_ANIMATION_NAME)]))
        l_BaseBehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :BaseGDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :BaseGDGameLayerList), JR.get(JR.get(this, :globals), :BaseGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :BaseGroupInterface)]), l_BaseBehaviorList, JR.get(this, :BaseAnimationInterfaceFactoryInterfaceArray), JR.get(this, :BaseProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :BaseLayerInfo), JR.get(this, :BaseRectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        JR.call(JR.get(this, :EnemyGDGameLayerFactoryList), :jm_add, [JR.get(this, :Invader1GDGameLayerFactory)])
        JR.call(JR.get(this, :EnemyGDGameLayerFactoryList), :jm_add, [JR.get(this, :Invader2GDGameLayerFactory)])
        JR.call(JR.get(this, :EnemyGDGameLayerFactoryList), :jm_add, [JR.get(this, :Invader3GDGameLayerFactory)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationGDResources

defmodule GD0SpecialAnimationGDResources_Anon_init_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDCustomGameLayerFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :ScoreTEXTCustomTextAnimationFactory, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :pointFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_ScoreTEXTCustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_ScoreTEXTCustomTextAnimationFactory, p_scale)
    this
  end

  def jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_ScoreTEXTCustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    p_scale = JR.f32(p_scale)
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDCustomGameLayerFactory.jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9)
        GD0SpecialAnimationGDResources_Anon_init_1.jinitfields(this)
        JR.rput(this, :ScoreTEXTCustomTextAnimationFactory, p_ScoreTEXTCustomTextAnimationFactory)
        JR.put(this, :scale, p_scale)
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
    end)
  end


  def jm_init(this, p_gdObject, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_customTextAnimationFactory = JR.aget(JR.get(this, :animationInterfaceFactoryInterfaceArray), 0)
        JR.put(p_gdObject, :width, JR.int32((JR.fdiv(JR.call(JR.get(this, :ScoreTEXTCustomTextAnimationFactory), :jm_getWidth, []), JR.get(this, :scale)))))
        JR.put(p_gdObject, :height, JR.int32((JR.call(l_customTextAnimationFactory, :jm_getHeight, []))))
        l_rectangle = GameRectangle.jnew(JR.get(JR.get(this, :pointFactory), :ZERO_ZERO), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getWidth, []))), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getHeight, []))))
        throw({:jreturn, l_rectangle})
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(GDCustomGameLayerFactory, :jm_init, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationGDResources

defmodule GD0SpecialAnimationGDResources_Anon_init_2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDCustomGameLayerFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :ScoreNUMCustomTextAnimationFactory, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :pointFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_ScoreNUMCustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_ScoreNUMCustomTextAnimationFactory, p_scale)
    this
  end

  def jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_ScoreNUMCustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    p_scale = JR.f32(p_scale)
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDCustomGameLayerFactory.jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9)
        GD0SpecialAnimationGDResources_Anon_init_2.jinitfields(this)
        JR.rput(this, :ScoreNUMCustomTextAnimationFactory, p_ScoreNUMCustomTextAnimationFactory)
        JR.put(this, :scale, p_scale)
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
    end)
  end


  def jm_init(this, p_gdObject, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_customTextAnimationFactory = JR.aget(JR.get(this, :animationInterfaceFactoryInterfaceArray), 0)
        JR.put(p_gdObject, :width, JR.int32((JR.fdiv(JR.call(JR.get(this, :ScoreNUMCustomTextAnimationFactory), :jm_getWidth, []), JR.get(this, :scale)))))
        JR.put(p_gdObject, :height, JR.int32((JR.call(l_customTextAnimationFactory, :jm_getHeight, []))))
        l_rectangle = GameRectangle.jnew(JR.get(JR.get(this, :pointFactory), :ZERO_ZERO), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getWidth, []))), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getHeight, []))))
        throw({:jreturn, l_rectangle})
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(GDCustomGameLayerFactory, :jm_init, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationGDResources

defmodule GD0SpecialAnimationGDResources_Anon_init_3 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDCustomGameLayerFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :CountCustomTextAnimationFactory, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :pointFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_CountCustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_CountCustomTextAnimationFactory, p_scale)
    this
  end

  def jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_CountCustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    p_scale = JR.f32(p_scale)
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDCustomGameLayerFactory.jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9)
        GD0SpecialAnimationGDResources_Anon_init_3.jinitfields(this)
        JR.rput(this, :CountCustomTextAnimationFactory, p_CountCustomTextAnimationFactory)
        JR.put(this, :scale, p_scale)
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
    end)
  end


  def jm_init(this, p_gdObject, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_customTextAnimationFactory = JR.aget(JR.get(this, :animationInterfaceFactoryInterfaceArray), 0)
        JR.put(p_gdObject, :width, JR.int32((JR.fdiv(JR.call(JR.get(this, :CountCustomTextAnimationFactory), :jm_getWidth, []), JR.get(this, :scale)))))
        JR.put(p_gdObject, :height, JR.int32((JR.call(l_customTextAnimationFactory, :jm_getHeight, []))))
        l_rectangle = GameRectangle.jnew(JR.get(JR.get(this, :pointFactory), :ZERO_ZERO), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getWidth, []))), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getHeight, []))))
        throw({:jreturn, l_rectangle})
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(GDCustomGameLayerFactory, :jm_init, [this, a1, a2, a3])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationGDResources

defmodule GD0SpecialAnimationGDResources_Anon_init_4 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDCustomGameLayerFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :BombTextNUMCustomTextAnimationFactory, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :pointFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_BombTextNUMCustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_BombTextNUMCustomTextAnimationFactory, p_scale)
    this
  end

  def jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_BombTextNUMCustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    p_scale = JR.f32(p_scale)
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDCustomGameLayerFactory.jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9)
        GD0SpecialAnimationGDResources_Anon_init_4.jinitfields(this)
        JR.rput(this, :BombTextNUMCustomTextAnimationFactory, p_BombTextNUMCustomTextAnimationFactory)
        JR.put(this, :scale, p_scale)
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
    end)
  end


  def jm_init(this, p_gdObject, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_customTextAnimationFactory = JR.aget(JR.get(this, :animationInterfaceFactoryInterfaceArray), 0)
        JR.put(p_gdObject, :width, JR.int32((JR.fdiv(JR.call(JR.get(this, :BombTextNUMCustomTextAnimationFactory), :jm_getWidth, []), JR.get(this, :scale)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        JR.put(p_gdObject, :height, JR.int32((JR.call(l_customTextAnimationFactory, :jm_getHeight, []))))
        l_rectangle = GameRectangle.jnew(JR.get(JR.get(this, :pointFactory), :ZERO_ZERO), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getWidth, []))), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getHeight, []))))
        throw({:jreturn, l_rectangle})
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(GDCustomGameLayerFactory, :jm_init, [this, a1, a2, a3])
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutGDResources name=Title
defmodule GD1SpecialAnimationGDResources do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SpecialAnimation
  def jstatic_method?(:jm_getInstanceOrCreate, 0), do: true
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
    JR.put(this, :pointFactory, nil)
    JR.put(this, :basicColorUtil, nil)
    JR.put(this, :smallBasicColorCacheFactory, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :specialAnimationResources, nil)
    JR.put(this, :animationInterfaceFactoryInterfaceFactory, nil)
    JR.put(this, :BackgroundAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :BackgroundLayerInfo, nil)
    JR.put(this, :BackgroundRectangleArrayOfArrays, nil)
    JR.put(this, :TitleAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :TitleProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :TitleLayerInfo, nil)
    JR.put(this, :TitleRectangleArrayOfArrays, nil)
    JR.put(this, :Instruction1AnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :Instruction1LayerInfo, nil)
    JR.put(this, :Instruction1RectangleArrayOfArrays, nil)
    JR.put(this, :Instruction2AnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :Instruction2LayerInfo, nil)
    JR.put(this, :Instruction2RectangleArrayOfArrays, nil)
    JR.put(this, :Instruction1bAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray, nil)
    JR.put(this, :Instruction1bLayerInfo, nil)
    JR.put(this, :Instruction1bRectangleArrayOfArrays, nil)
    JR.put(this, :BackgroundGDGameLayerFactory, nil)
    JR.put(this, :TitleGDGameLayerFactory, nil)
    JR.put(this, :Instruction1GDGameLayerFactory, nil)
    JR.put(this, :Instruction2GDGameLayerFactory, nil)
    JR.put(this, :Instruction1bGDGameLayerFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :basicColorUtil, BasicColorUtil.jm_getInstance())
        JR.rput(this, :smallBasicColorCacheFactory, SmallBasicColorCacheFactory.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :specialAnimationResources, GD1SpecialAnimationResources.jm_getInstance())
        JR.rput(this, :animationInterfaceFactoryInterfaceFactory, GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew())
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :BackgroundGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :TitleGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :Instruction1GDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :Instruction2GDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
        JR.rput(this, :Instruction1bGDGameLayerFactory, NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY())
    nil
  end


  def jm_getInstanceOrCreate() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1SpecialAnimationGDResources.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1SpecialAnimationGDResources.jstatic_set_instance(GD1SpecialAnimationGDResources.jnew())
        end
        throw({:jreturn, GD1SpecialAnimationGDResources.jstatic_instance()})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD1SpecialAnimationGDResources.jstatic_instance()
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
        GD1SpecialAnimationGDResources.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_scale = JR.call(GDConfig.jm_getInstance(), :jm_getScaleThreed, [JR.get(GD1LayoutUtil.jm_getInstance(), :scale)])
        JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_init, [1])
        JR.lset(f, :colorAsInt, 0)
        JR.lset(f, :basicColor, nil)
        l_size = 0
        l_animationInterfaceFactoryInterfaceComposite1 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_ANIMATION_NAME)])
        JR.rput(this, :BackgroundAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite1, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite1 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite1, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :BackgroundLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_RECTANGLE_NAME)]))
        JR.rput(this, :BackgroundRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_ANIMATION_NAME)]))
        l_BackgroundBehaviorList = BasicArrayListD.jnew()
        JR.rput(this, :BackgroundGDGameLayerFactory, GDCustomGameLayerFactory.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), JR.get(JR.get(this, :globals), :BackgroundGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :BackgroundGroupInterface)]), l_BackgroundBehaviorList, JR.get(this, :BackgroundAnimationInterfaceFactoryInterfaceArray), JR.get(this, :BackgroundProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :BackgroundLayerInfo), JR.get(this, :BackgroundRectangleArrayOfArrays), GDRotationBehaviorFactory.jm_getInstance()))
        l_animationInterfaceFactoryInterfaceComposite2 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :TITLE_ANIMATION_NAME)])
        JR.rput(this, :TitleAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite2, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite2 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :TITLE_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :TitleProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite2, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :TitleLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :TITLE_RECTANGLE_NAME)]))
        JR.rput(this, :TitleRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :TITLE_ANIMATION_NAME)]))
        l_TitleBehaviorList = BasicArrayListD.jnew()
        JR.lset(f, :colorAsInt, JR.call(JR.get(this, :basicColorUtil), :jm_getARGB, [255, 178, 0, 0]))
        JR.lset(f, :basicColor, JR.call(JR.get(this, :smallBasicColorCacheFactory), :jm_getAndOrCreate, [JR.lget(f, :colorAsInt)]))
        l_TitleCustomTextAnimationFactory = JR.aget(JR.get(this, :TitleAnimationInterfaceFactoryInterfaceArray), 0)
        JR.rput(l_TitleCustomTextAnimationFactory, :basicColor, JR.lget(f, :basicColor))
        JR.call(JR.get(this, :TitleLayerInfo), :jm_setWidth, [JR.int32((JR.fdiv(JR.call(l_TitleCustomTextAnimationFactory, :jm_getWidth, []), l_scale)))])
        JR.call(JR.get(this, :TitleLayerInfo), :jm_setHeight, [JR.int32((JR.call(l_TitleCustomTextAnimationFactory, :jm_getHeight, [])))])
        JR.rput(this, :TitleGDGameLayerFactory, GD1SpecialAnimationGDResources_Anon_init_1.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :TitleGDGameLayerList), JR.get(JR.get(this, :globals), :TitleGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :TitleGroupInterface)]), l_TitleBehaviorList, JR.get(this, :TitleAnimationInterfaceFactoryInterfaceArray), JR.get(this, :TitleProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :TitleLayerInfo), JR.get(this, :TitleRectangleArrayOfArrays), GDAnimationBehaviorBaseFactory.jm_getInstance(), l_TitleCustomTextAnimationFactory, l_scale))
        l_animationInterfaceFactoryInterfaceComposite3 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1_ANIMATION_NAME)])
        JR.rput(this, :Instruction1AnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite3, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite3 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1_PROCEDURAL_ANIMATION_NAME)]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        JR.rput(this, :Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite3, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :Instruction1LayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1_RECTANGLE_NAME)]))
        JR.rput(this, :Instruction1RectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1_ANIMATION_NAME)]))
        l_Instruction1BehaviorList = BasicArrayListD.jnew()
        JR.lset(f, :colorAsInt, JR.call(JR.get(this, :basicColorUtil), :jm_getARGB, [255, 250, 251, 133]))
        JR.lset(f, :basicColor, JR.call(JR.get(this, :smallBasicColorCacheFactory), :jm_getAndOrCreate, [JR.lget(f, :colorAsInt)]))
        l_Instruction1CustomTextAnimationFactory = JR.aget(JR.get(this, :Instruction1AnimationInterfaceFactoryInterfaceArray), 0)
        JR.rput(l_Instruction1CustomTextAnimationFactory, :basicColor, JR.lget(f, :basicColor))
        JR.call(JR.get(this, :Instruction1LayerInfo), :jm_setWidth, [JR.int32((JR.fdiv(JR.call(l_Instruction1CustomTextAnimationFactory, :jm_getWidth, []), l_scale)))])
        JR.call(JR.get(this, :Instruction1LayerInfo), :jm_setHeight, [JR.int32((JR.call(l_Instruction1CustomTextAnimationFactory, :jm_getHeight, [])))])
        JR.rput(this, :Instruction1GDGameLayerFactory, GD1SpecialAnimationGDResources_Anon_init_2.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :Instruction1GDGameLayerList), JR.get(JR.get(this, :globals), :Instruction1GDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :Instruction1GroupInterface)]), l_Instruction1BehaviorList, JR.get(this, :Instruction1AnimationInterfaceFactoryInterfaceArray), JR.get(this, :Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :Instruction1LayerInfo), JR.get(this, :Instruction1RectangleArrayOfArrays), GDAnimationBehaviorBaseFactory.jm_getInstance(), l_Instruction1CustomTextAnimationFactory, l_scale))
        l_animationInterfaceFactoryInterfaceComposite4 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION2_ANIMATION_NAME)])
        JR.rput(this, :Instruction2AnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite4, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite4 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION2_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite4, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :Instruction2LayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION2_RECTANGLE_NAME)]))
        JR.rput(this, :Instruction2RectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION2_ANIMATION_NAME)]))
        l_Instruction2BehaviorList = BasicArrayListD.jnew()
        JR.lset(f, :colorAsInt, JR.call(JR.get(this, :basicColorUtil), :jm_getARGB, [255, 145, 218, 76]))
        JR.lset(f, :basicColor, JR.call(JR.get(this, :smallBasicColorCacheFactory), :jm_getAndOrCreate, [JR.lget(f, :colorAsInt)]))
        l_Instruction2CustomTextAnimationFactory = JR.aget(JR.get(this, :Instruction2AnimationInterfaceFactoryInterfaceArray), 0)
        JR.rput(l_Instruction2CustomTextAnimationFactory, :basicColor, JR.lget(f, :basicColor))
        JR.call(JR.get(this, :Instruction2LayerInfo), :jm_setWidth, [JR.int32((JR.fdiv(JR.call(l_Instruction2CustomTextAnimationFactory, :jm_getWidth, []), l_scale)))])
        JR.call(JR.get(this, :Instruction2LayerInfo), :jm_setHeight, [JR.int32((JR.call(l_Instruction2CustomTextAnimationFactory, :jm_getHeight, [])))])
        JR.rput(this, :Instruction2GDGameLayerFactory, GD1SpecialAnimationGDResources_Anon_init_3.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :Instruction2GDGameLayerList), JR.get(JR.get(this, :globals), :Instruction2GDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :Instruction2GroupInterface)]), l_Instruction2BehaviorList, JR.get(this, :Instruction2AnimationInterfaceFactoryInterfaceArray), JR.get(this, :Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :Instruction2LayerInfo), JR.get(this, :Instruction2RectangleArrayOfArrays), GDAnimationBehaviorBaseFactory.jm_getInstance(), l_Instruction2CustomTextAnimationFactory, l_scale))
        l_animationInterfaceFactoryInterfaceComposite5 = JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1B_ANIMATION_NAME)])
        JR.rput(this, :Instruction1bAnimationInterfaceFactoryInterfaceArray, JR.call(l_animationInterfaceFactoryInterfaceComposite5, :jm_getAnimationInterfaceFactoryInterfaceArray, []))
        l_baseAnimationInterfaceFactoryInterfaceComposite5 = (JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getBasicAnimationInterfaceFactoryInstance, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME)]))
        JR.rput(this, :Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray, JR.call(l_baseAnimationInterfaceFactoryInterfaceComposite5, :jm_getBasicAnimationInterfaceFactoryInterfaceArray, []))
        JR.rput(this, :Instruction1bLayerInfo, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangle, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1B_RECTANGLE_NAME)]))
        JR.rput(this, :Instruction1bRectangleArrayOfArrays, JR.call(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :jm_getRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1B_ANIMATION_NAME)]))
        l_Instruction1bBehaviorList = BasicArrayListD.jnew()
        JR.lset(f, :colorAsInt, JR.call(JR.get(this, :basicColorUtil), :jm_getARGB, [255, 250, 251, 133]))
        JR.lset(f, :basicColor, JR.call(JR.get(this, :smallBasicColorCacheFactory), :jm_getAndOrCreate, [JR.lget(f, :colorAsInt)]))
        l_Instruction1bCustomTextAnimationFactory = JR.aget(JR.get(this, :Instruction1bAnimationInterfaceFactoryInterfaceArray), 0)
        JR.rput(l_Instruction1bCustomTextAnimationFactory, :basicColor, JR.lget(f, :basicColor))
        JR.call(JR.get(this, :Instruction1bLayerInfo), :jm_setWidth, [JR.int32((JR.fdiv(JR.call(l_Instruction1bCustomTextAnimationFactory, :jm_getWidth, []), l_scale)))])
        JR.call(JR.get(this, :Instruction1bLayerInfo), :jm_setHeight, [JR.int32((JR.call(l_Instruction1bCustomTextAnimationFactory, :jm_getHeight, [])))])
        JR.rput(this, :Instruction1bGDGameLayerFactory, GD1SpecialAnimationGDResources_Anon_init_4.jnew(NullAnimationFactory.jm_getFactoryInstance(), JR.get(JR.get(this, :globals), :Instruction1bGDGameLayerList), JR.get(JR.get(this, :globals), :Instruction1bGDGameLayerDestroyedList), JR.afrom([JR.get(JR.get(this, :globals), :Instruction1bGroupInterface)]), l_Instruction1bBehaviorList, JR.get(this, :Instruction1bAnimationInterfaceFactoryInterfaceArray), JR.get(this, :Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray), JR.get(this, :Instruction1bLayerInfo), JR.get(this, :Instruction1bRectangleArrayOfArrays), GDAnimationBehaviorBaseFactory.jm_getInstance(), l_Instruction1bCustomTextAnimationFactory, l_scale))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1SpecialAnimationGDResources

defmodule GD1SpecialAnimationGDResources_Anon_init_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDCustomGameLayerFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :TitleCustomTextAnimationFactory, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :pointFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_TitleCustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_TitleCustomTextAnimationFactory, p_scale)
    this
  end

  def jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_TitleCustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    p_scale = JR.f32(p_scale)
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDCustomGameLayerFactory.jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9)
        GD1SpecialAnimationGDResources_Anon_init_1.jinitfields(this)
        JR.rput(this, :TitleCustomTextAnimationFactory, p_TitleCustomTextAnimationFactory)
        JR.put(this, :scale, p_scale)
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
    end)
  end


  def jm_init(this, p_gdObject, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_customTextAnimationFactory = JR.aget(JR.get(this, :animationInterfaceFactoryInterfaceArray), 0)
        JR.put(p_gdObject, :width, JR.int32((JR.fdiv(JR.call(JR.get(this, :TitleCustomTextAnimationFactory), :jm_getWidth, []), JR.get(this, :scale)))))
        JR.put(p_gdObject, :height, JR.int32((JR.call(l_customTextAnimationFactory, :jm_getHeight, []))))
        l_rectangle = GameRectangle.jnew(JR.get(JR.get(this, :pointFactory), :ZERO_ZERO), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getWidth, []))), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getHeight, []))))
        throw({:jreturn, l_rectangle})
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(GDCustomGameLayerFactory, :jm_init, [this, a1, a2, a3])
end
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>


#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1SpecialAnimationGDResources

defmodule GD1SpecialAnimationGDResources_Anon_init_2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDCustomGameLayerFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :Instruction1CustomTextAnimationFactory, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :pointFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_Instruction1CustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_Instruction1CustomTextAnimationFactory, p_scale)
    this
  end

  def jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_Instruction1CustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    p_scale = JR.f32(p_scale)
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDCustomGameLayerFactory.jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9)
        GD1SpecialAnimationGDResources_Anon_init_2.jinitfields(this)
        JR.rput(this, :Instruction1CustomTextAnimationFactory, p_Instruction1CustomTextAnimationFactory)
        JR.put(this, :scale, p_scale)
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
    end)
  end


  def jm_init(this, p_gdObject, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_customTextAnimationFactory = JR.aget(JR.get(this, :animationInterfaceFactoryInterfaceArray), 0)
        JR.put(p_gdObject, :width, JR.int32((JR.fdiv(JR.call(JR.get(this, :Instruction1CustomTextAnimationFactory), :jm_getWidth, []), JR.get(this, :scale)))))
        JR.put(p_gdObject, :height, JR.int32((JR.call(l_customTextAnimationFactory, :jm_getHeight, []))))
        l_rectangle = GameRectangle.jnew(JR.get(JR.get(this, :pointFactory), :ZERO_ZERO), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getWidth, []))), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getHeight, []))))
        throw({:jreturn, l_rectangle})
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(GDCustomGameLayerFactory, :jm_init, [this, a1, a2, a3])
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1SpecialAnimationGDResources

defmodule GD1SpecialAnimationGDResources_Anon_init_3 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDCustomGameLayerFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :Instruction2CustomTextAnimationFactory, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :pointFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_Instruction2CustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_Instruction2CustomTextAnimationFactory, p_scale)
    this
  end

  def jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_Instruction2CustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    p_scale = JR.f32(p_scale)
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDCustomGameLayerFactory.jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9)
        GD1SpecialAnimationGDResources_Anon_init_3.jinitfields(this)
        JR.rput(this, :Instruction2CustomTextAnimationFactory, p_Instruction2CustomTextAnimationFactory)
        JR.put(this, :scale, p_scale)
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
    end)
  end


  def jm_init(this, p_gdObject, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_customTextAnimationFactory = JR.aget(JR.get(this, :animationInterfaceFactoryInterfaceArray), 0)
        JR.put(p_gdObject, :width, JR.int32((JR.fdiv(JR.call(JR.get(this, :Instruction2CustomTextAnimationFactory), :jm_getWidth, []), JR.get(this, :scale)))))
        JR.put(p_gdObject, :height, JR.int32((JR.call(l_customTextAnimationFactory, :jm_getHeight, []))))
        l_rectangle = GameRectangle.jnew(JR.get(JR.get(this, :pointFactory), :ZERO_ZERO), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getWidth, []))), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getHeight, []))))
        throw({:jreturn, l_rectangle})
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(GDCustomGameLayerFactory, :jm_init, [this, a1, a2, a3])
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1SpecialAnimationGDResources

defmodule GD1SpecialAnimationGDResources_Anon_init_4 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDCustomGameLayerFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :Instruction1bCustomTextAnimationFactory, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :pointFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_Instruction1bCustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_Instruction1bCustomTextAnimationFactory, p_scale)
    this
  end

  def jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9, p_Instruction1bCustomTextAnimationFactory, p_scale) when is_number(p_scale) do
    p_scale = JR.f32(p_scale)
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDCustomGameLayerFactory.jinit(this, p_jarg0, p_jarg1, p_jarg2, p_jarg3, p_jarg4, p_jarg5, p_jarg6, p_jarg7, p_jarg8, p_jarg9)
        GD1SpecialAnimationGDResources_Anon_init_4.jinitfields(this)
        JR.rput(this, :Instruction1bCustomTextAnimationFactory, p_Instruction1bCustomTextAnimationFactory)
        JR.put(this, :scale, p_scale)
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
    end)
  end


  def jm_init(this, p_gdObject, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_customTextAnimationFactory = JR.aget(JR.get(this, :animationInterfaceFactoryInterfaceArray), 0)
        JR.put(p_gdObject, :width, JR.int32((JR.fdiv(JR.call(JR.get(this, :Instruction1bCustomTextAnimationFactory), :jm_getWidth, []), JR.get(this, :scale)))))
        JR.put(p_gdObject, :height, JR.int32((JR.call(l_customTextAnimationFactory, :jm_getHeight, []))))
        l_rectangle = GameRectangle.jnew(JR.get(JR.get(this, :pointFactory), :ZERO_ZERO), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getWidth, []))), JR.int32((JR.call(JR.get(this, :layerInfo), :jm_getHeight, []))))
        throw({:jreturn, l_rectangle})
    end)
  end

  def jm_init(this, a1, a2, a3), do: JR.scall(GDCustomGameLayerFactory, :jm_init, [this, a1, a2, a3])
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
