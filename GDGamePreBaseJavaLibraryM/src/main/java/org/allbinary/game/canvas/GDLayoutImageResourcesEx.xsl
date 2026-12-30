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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#Layout name=Phase1
defmodule GD0SpecialAnimationImageResources do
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
    JR.put(this, :imageCopyUtil, nil)
    JR.put(this, :imageScaleUtil, nil)
    JR.put(this, :imageCache, nil)
    JR.put(this, :gdResources, nil)
    JR.put(this, :platformAssetManager, nil)
    JR.put(this, :animationInterfaceFactoryInterfaceFactory, nil)
    JR.put(this, :EnemyImageArrayList, nil)
    JR.put(this, :Invader1Rectangle, nil)
    JR.put(this, :Invader1ImageArray, nil)
    JR.put(this, :Invader1ResourceArray, nil)
    JR.put(this, :Invader2Rectangle, nil)
    JR.put(this, :Invader2ImageArray, nil)
    JR.put(this, :Invader2ResourceArray, nil)
    JR.put(this, :Invader3Rectangle, nil)
    JR.put(this, :Invader3ImageArray, nil)
    JR.put(this, :Invader3ResourceArray, nil)
    JR.put(this, :ShipRectangle, nil)
    JR.put(this, :ShipImageArray, nil)
    JR.put(this, :ShipResourceArray, nil)
    JR.put(this, :BackgroundRectangle, nil)
    JR.put(this, :BackgroundImageArray, nil)
    JR.put(this, :BackgroundResourceArray, nil)
    JR.put(this, :BulletRectangle, nil)
    JR.put(this, :BulletImageArray, nil)
    JR.put(this, :BulletResourceArray, nil)
    JR.put(this, :LeftRectangle, nil)
    JR.put(this, :LeftImageArray, nil)
    JR.put(this, :LeftResourceArray, nil)
    JR.put(this, :RightRectangle, nil)
    JR.put(this, :RightImageArray, nil)
    JR.put(this, :RightResourceArray, nil)
    JR.put(this, :FireRectangle, nil)
    JR.put(this, :FireImageArray, nil)
    JR.put(this, :FireResourceArray, nil)
    JR.put(this, :ScoreTEXTRectangle, nil)
    JR.put(this, :ScoreNUMRectangle, nil)
    JR.put(this, :UFORectangle, nil)
    JR.put(this, :UFOImageArray, nil)
    JR.put(this, :UFOResourceArray, nil)
    JR.put(this, :BombRectangle, nil)
    JR.put(this, :BombImageArray, nil)
    JR.put(this, :BombResourceArray, nil)
    JR.put(this, :CountRectangle, nil)
    JR.put(this, :BombTextNUMRectangle, nil)
    JR.put(this, :BaseRectangle, nil)
    JR.put(this, :BaseImageArray, nil)
    JR.put(this, :BaseResourceArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageCopyUtil, ImageCopyUtil.jm_getInstance())
        JR.rput(this, :imageScaleUtil, ImageScaleUtil.jm_getInstance())
        JR.rput(this, :imageCache, ImageCacheFactory.jm_getInstance())
        JR.rput(this, :gdResources, GDResources.jm_getInstance())
        JR.rput(this, :platformAssetManager, PlatformAssetManager.jm_getInstance())
        JR.rput(this, :animationInterfaceFactoryInterfaceFactory, GD0SpecialAnimationResources.jm_getInstance())
        JR.rput(this, :EnemyImageArrayList, BasicArrayListD.jnew())
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
    nil
  end


  def jm_getInstanceOrCreate() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0SpecialAnimationImageResources.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0SpecialAnimationImageResources.jstatic_set_instance(GD0SpecialAnimationImageResources.jnew())
        end
        throw({:jreturn, GD0SpecialAnimationImageResources.jstatic_instance()})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD0SpecialAnimationImageResources.jstatic_instance()
  end


  def jm_getEnemyWidth(this, p_createIndex) when is_integer(p_createIndex) do
    _ = this
    JR.int32((JR.call(JR.aget((JR.call(JR.get(this, :EnemyImageArrayList), :jm_get, [p_createIndex])), 0), :jm_getWidth, [])))
  end

  def jm_getEnemyWidth(this, a1), do: JR.scall(SpecialAnimation, :jm_getEnemyWidth, [this, a1])


  def jm_getEnemyHeight(this, p_createIndex) when is_integer(p_createIndex) do
    _ = this
    JR.int32((JR.call(JR.aget((JR.call(JR.get(this, :EnemyImageArrayList), :jm_get, [p_createIndex])), 0), :jm_getHeight, [])))
  end

  def jm_getEnemyHeight(this, a1), do: JR.scall(SpecialAnimation, :jm_getEnemyHeight, [this, a1])


  def jm_Invader1Width(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :Invader1ImageArray), p_index), :jm_getWidth, [])
  end

  def jm_Invader1Width(this, a1), do: JR.scall(SpecialAnimation, :jm_Invader1Width, [this, a1])


  def jm_Invader1Height(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :Invader1ImageArray), p_index), :jm_getHeight, [])
  end

  def jm_Invader1Height(this, a1), do: JR.scall(SpecialAnimation, :jm_Invader1Height, [this, a1])


  def jm_Invader2Width(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :Invader2ImageArray), p_index), :jm_getWidth, [])
  end

  def jm_Invader2Width(this, a1), do: JR.scall(SpecialAnimation, :jm_Invader2Width, [this, a1])


  def jm_Invader2Height(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :Invader2ImageArray), p_index), :jm_getHeight, [])
  end

  def jm_Invader2Height(this, a1), do: JR.scall(SpecialAnimation, :jm_Invader2Height, [this, a1])


  def jm_Invader3Width(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :Invader3ImageArray), p_index), :jm_getWidth, [])
  end

  def jm_Invader3Width(this, a1), do: JR.scall(SpecialAnimation, :jm_Invader3Width, [this, a1])


  def jm_Invader3Height(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :Invader3ImageArray), p_index), :jm_getHeight, [])
  end

  def jm_Invader3Height(this, a1), do: JR.scall(SpecialAnimation, :jm_Invader3Height, [this, a1])


  def jm_ShipWidth(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :ShipImageArray), p_index), :jm_getWidth, [])
  end

  def jm_ShipWidth(this, a1), do: JR.scall(SpecialAnimation, :jm_ShipWidth, [this, a1])


  def jm_ShipHeight(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :ShipImageArray), p_index), :jm_getHeight, [])
  end

  def jm_ShipHeight(this, a1), do: JR.scall(SpecialAnimation, :jm_ShipHeight, [this, a1])


  def jm_BackgroundWidth(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :BackgroundImageArray), p_index), :jm_getWidth, [])
  end

  def jm_BackgroundWidth(this, a1), do: JR.scall(SpecialAnimation, :jm_BackgroundWidth, [this, a1])


  def jm_BackgroundHeight(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :BackgroundImageArray), p_index), :jm_getHeight, [])
  end

  def jm_BackgroundHeight(this, a1), do: JR.scall(SpecialAnimation, :jm_BackgroundHeight, [this, a1])


  def jm_BulletWidth(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :BulletImageArray), p_index), :jm_getWidth, [])
  end

  def jm_BulletWidth(this, a1), do: JR.scall(SpecialAnimation, :jm_BulletWidth, [this, a1])


  def jm_BulletHeight(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :BulletImageArray), p_index), :jm_getHeight, [])
  end

  def jm_BulletHeight(this, a1), do: JR.scall(SpecialAnimation, :jm_BulletHeight, [this, a1])


  def jm_LeftWidth(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :LeftImageArray), p_index), :jm_getWidth, [])
  end

  def jm_LeftWidth(this, a1), do: JR.scall(SpecialAnimation, :jm_LeftWidth, [this, a1])


  def jm_LeftHeight(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :LeftImageArray), p_index), :jm_getHeight, [])
  end

  def jm_LeftHeight(this, a1), do: JR.scall(SpecialAnimation, :jm_LeftHeight, [this, a1])


  def jm_RightWidth(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :RightImageArray), p_index), :jm_getWidth, [])
  end

  def jm_RightWidth(this, a1), do: JR.scall(SpecialAnimation, :jm_RightWidth, [this, a1])


  def jm_RightHeight(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :RightImageArray), p_index), :jm_getHeight, [])
  end

  def jm_RightHeight(this, a1), do: JR.scall(SpecialAnimation, :jm_RightHeight, [this, a1])


  def jm_FireWidth(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :FireImageArray), p_index), :jm_getWidth, [])
  end

  def jm_FireWidth(this, a1), do: JR.scall(SpecialAnimation, :jm_FireWidth, [this, a1])


  def jm_FireHeight(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :FireImageArray), p_index), :jm_getHeight, [])
  end

  def jm_FireHeight(this, a1), do: JR.scall(SpecialAnimation, :jm_FireHeight, [this, a1])


  def jm_UFOWidth(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :UFOImageArray), p_index), :jm_getWidth, [])
  end

  def jm_UFOWidth(this, a1), do: JR.scall(SpecialAnimation, :jm_UFOWidth, [this, a1])


  def jm_UFOHeight(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :UFOImageArray), p_index), :jm_getHeight, [])
  end

  def jm_UFOHeight(this, a1), do: JR.scall(SpecialAnimation, :jm_UFOHeight, [this, a1])


  def jm_BombWidth(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :BombImageArray), p_index), :jm_getWidth, [])
  end

  def jm_BombWidth(this, a1), do: JR.scall(SpecialAnimation, :jm_BombWidth, [this, a1])


  def jm_BombHeight(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :BombImageArray), p_index), :jm_getHeight, [])
  end

  def jm_BombHeight(this, a1), do: JR.scall(SpecialAnimation, :jm_BombHeight, [this, a1])


  def jm_BaseWidth(this, p_index) when is_integer(p_index) do
    _ = this
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    JR.call(JR.aget(JR.get(this, :BaseImageArray), p_index), :jm_getWidth, [])
  end

  def jm_BaseWidth(this, a1), do: JR.scall(SpecialAnimation, :jm_BaseWidth, [this, a1])


  def jm_BaseHeight(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :BaseImageArray), p_index), :jm_getHeight, [])
  end

  def jm_BaseHeight(this, a1), do: JR.scall(SpecialAnimation, :jm_BaseHeight, [this, a1])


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
        GD0SpecialAnimationImageResources.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_pointFactory = PointFactory.jm_getInstance()
        l_hashTable = JR.call(JR.get(this, :imageCache), :jm_getHashtableP, [])
        l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
        l_scaleLayout = 1
        l_scaleTouchButtons = 1.0
        JR.lset(f, :size, 0)
        JR.rput(this, :Invader1ResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :A18_25_SPACE_SHIPS_05)]))
        l_Invader1Image0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :Invader1ResourceArray), 0)])
        JR.rput(this, :Invader1ImageArray, JR.afrom([l_Invader1Image0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :INVADER1_IMAGE_ARRAY_NAME), JR.get(this, :Invader1ImageArray)])
        JR.rput(this, :Invader1Rectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :Invader1ImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :Invader1ImageArray), 0), :jm_getHeight, [])))
        JR.rput(this, :Invader2ResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :A18_25_SPACE_SHIPS_29)]))
        l_Invader2Image0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :Invader2ResourceArray), 0)])
        JR.rput(this, :Invader2ImageArray, JR.afrom([l_Invader2Image0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :INVADER2_IMAGE_ARRAY_NAME), JR.get(this, :Invader2ImageArray)])
        JR.rput(this, :Invader2Rectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :Invader2ImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :Invader2ImageArray), 0), :jm_getHeight, [])))
        JR.rput(this, :Invader3ResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :A18_25_SPACE_SHIPS_44)]))
        l_Invader3Image0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :Invader3ResourceArray), 0)])
        JR.rput(this, :Invader3ImageArray, JR.afrom([l_Invader3Image0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :INVADER3_IMAGE_ARRAY_NAME), JR.get(this, :Invader3ImageArray)])
        JR.rput(this, :Invader3Rectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :Invader3ImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :Invader3ImageArray), 0), :jm_getHeight, [])))
        JR.rput(this, :ShipResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :PLAYER_18_25_SPACE_SHIPS_46)]))
        l_ShipImage0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :ShipResourceArray), 0)])
        JR.rput(this, :ShipImageArray, JR.afrom([l_ShipImage0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :SHIP_IMAGE_ARRAY_NAME), JR.get(this, :ShipImageArray)])
        JR.rput(this, :ShipRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :ShipImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :ShipImageArray), 0), :jm_getHeight, [])))
        JR.rput(this, :BackgroundResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :BG_2)]))
        l_BackgroundImage0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :BackgroundResourceArray), 0)])
        JR.rput(this, :BackgroundImageArray, JR.afrom([l_BackgroundImage0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :BACKGROUND_IMAGE_ARRAY_NAME), JR.get(this, :BackgroundImageArray)])
        JR.rput(this, :BackgroundRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :BackgroundImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :BackgroundImageArray), 0), :jm_getHeight, [])))
        JR.rput(this, :BulletResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :LASER)]))
        l_BulletImage0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :BulletResourceArray), 0)])
        JR.rput(this, :BulletImageArray, JR.afrom([l_BulletImage0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :BULLET_IMAGE_ARRAY_NAME), JR.get(this, :BulletImageArray)])
        JR.rput(this, :BulletRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :BulletImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :BulletImageArray), 0), :jm_getHeight, [])))
        JR.rput(this, :LeftResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :LEFT)]))
        l_LeftImage0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :LeftResourceArray), 0)])
        JR.rput(this, :LeftImageArray, JR.afrom([l_LeftImage0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :LEFT_IMAGE_ARRAY_NAME), JR.get(this, :LeftImageArray)])
        JR.rput(this, :LeftRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :LeftImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :LeftImageArray), 0), :jm_getHeight, [])))
        JR.rput(this, :RightResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :RIGHT)]))
        l_RightImage0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :RightResourceArray), 0)])
        JR.rput(this, :RightImageArray, JR.afrom([l_RightImage0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :RIGHT_IMAGE_ARRAY_NAME), JR.get(this, :RightImageArray)])
        JR.rput(this, :RightRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :RightImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :RightImageArray), 0), :jm_getHeight, [])))
        JR.rput(this, :FireResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :FIRE)]))
        l_FireImage0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :FireResourceArray), 0)])
        JR.rput(this, :FireImageArray, JR.afrom([l_FireImage0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :FIRE_IMAGE_ARRAY_NAME), JR.get(this, :FireImageArray)])
        JR.rput(this, :FireRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :FireImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :FireImageArray), 0), :jm_getHeight, [])))
        JR.rput(this, :ScoreTEXTRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), 0, 0))
        JR.rput(this, :ScoreNUMRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), 0, 0))
        JR.rput(this, :UFOResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :SPACESTATION_002)]))
        l_UFOImage0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :UFOResourceArray), 0)])
        JR.rput(this, :UFOImageArray, JR.afrom([l_UFOImage0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :UFO_IMAGE_ARRAY_NAME), JR.get(this, :UFOImageArray)])
        JR.rput(this, :UFORectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :UFOImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :UFOImageArray), 0), :jm_getHeight, [])))
        JR.rput(this, :BombResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :BOMB)]))
        l_BombImage0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :BombResourceArray), 0)])
        JR.rput(this, :BombImageArray, JR.afrom([l_BombImage0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :BOMB_IMAGE_ARRAY_NAME), JR.get(this, :BombImageArray)])
        JR.rput(this, :BombRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :BombImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :BombImageArray), 0), :jm_getHeight, [])))
        JR.rput(this, :CountRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), 0, 0))
        JR.rput(this, :BombTextNUMRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), 0, 0))
        JR.rput(this, :BaseResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :BASE)]))
        l_BaseImage0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :BaseResourceArray), 0)])
        JR.rput(this, :BaseImageArray, JR.afrom([l_BaseImage0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :BASE_IMAGE_ARRAY_NAME), JR.get(this, :BaseImageArray)])
        JR.rput(this, :BaseRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :BaseImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :BaseImageArray), 0), :jm_getHeight, [])))
        JR.call(JR.get(this, :EnemyImageArrayList), :jm_add, [JR.get(this, :Invader1ImageArray)])
        JR.call(JR.get(this, :EnemyImageArrayList), :jm_add, [JR.get(this, :Invader2ImageArray)])
        JR.call(JR.get(this, :EnemyImageArrayList), :jm_add, [JR.get(this, :Invader3ImageArray)])
    end)
  end


  def jm_validateSprites(this, p_name, p_resourceArray, p_imageArray) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        l_commonSeps = CommonSeps.jm_getInstance()
        l_size = JR.alength(p_imageArray)
        JR.lset(f, :image, nil)
        (jloop_n76834 = fn jloop_n76834, l_index -&gt;
          if (l_index &lt; l_size) do
            JR.lset(f, :image, JR.aget(p_imageArray, l_index))
            if ((JR.call(JR.lget(f, :image), :jm_getWidth, []) &gt; JR.call(JR.lget(f, :image), :jm_getHeight, [])) &amp;&amp; (JR.jrem(JR.call(JR.lget(f, :image), :jm_getWidth, []), JR.call(JR.lget(f, :image), :jm_getHeight, [])) != 0)) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_appendint, [l_index]), :jm_append, [p_name]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :image), :jm_getWidth, []))]), :jm_append, [JR.get(l_commonSeps, :COLON)]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :image), :jm_getHeight, []))]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.exception("Exception", "")])
            end
            jloop_n76834.(jloop_n76834, JR.int32(l_index + 1))
          end
        end
        jloop_n76834.(jloop_n76834, 0))
    end)
  end

  def jm_validateSprites(this, a1, a2, a3), do: JR.scall(SpecialAnimation, :jm_validateSprites, [this, a1, a2, a3])
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#Layout name=Title
defmodule GD1SpecialAnimationImageResources do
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
    JR.put(this, :imageCopyUtil, nil)
    JR.put(this, :imageScaleUtil, nil)
    JR.put(this, :imageCache, nil)
    JR.put(this, :gdResources, nil)
    JR.put(this, :platformAssetManager, nil)
    JR.put(this, :animationInterfaceFactoryInterfaceFactory, nil)
    JR.put(this, :BackgroundRectangle, nil)
    JR.put(this, :BackgroundImageArray, nil)
    JR.put(this, :BackgroundResourceArray, nil)
    JR.put(this, :TitleRectangle, nil)
    JR.put(this, :Instruction1Rectangle, nil)
    JR.put(this, :Instruction2Rectangle, nil)
    JR.put(this, :Instruction1bRectangle, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageCopyUtil, ImageCopyUtil.jm_getInstance())
        JR.rput(this, :imageScaleUtil, ImageScaleUtil.jm_getInstance())
        JR.rput(this, :imageCache, ImageCacheFactory.jm_getInstance())
        JR.rput(this, :gdResources, GDResources.jm_getInstance())
        JR.rput(this, :platformAssetManager, PlatformAssetManager.jm_getInstance())
        JR.rput(this, :animationInterfaceFactoryInterfaceFactory, GD1SpecialAnimationResources.jm_getInstance())
        
        
        
        
        
        
        
    nil
  end


  def jm_getInstanceOrCreate() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1SpecialAnimationImageResources.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1SpecialAnimationImageResources.jstatic_set_instance(GD1SpecialAnimationImageResources.jnew())
        end
        throw({:jreturn, GD1SpecialAnimationImageResources.jstatic_instance()})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD1SpecialAnimationImageResources.jstatic_instance()
  end


  def jm_BackgroundWidth(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :BackgroundImageArray), p_index), :jm_getWidth, [])
  end

  def jm_BackgroundWidth(this, a1), do: JR.scall(SpecialAnimation, :jm_BackgroundWidth, [this, a1])


  def jm_BackgroundHeight(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.aget(JR.get(this, :BackgroundImageArray), p_index), :jm_getHeight, [])
  end

  def jm_BackgroundHeight(this, a1), do: JR.scall(SpecialAnimation, :jm_BackgroundHeight, [this, a1])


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
        GD1SpecialAnimationImageResources.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_pointFactory = PointFactory.jm_getInstance()
        l_hashTable = JR.call(JR.get(this, :imageCache), :jm_getHashtableP, [])
        l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
        l_scaleLayout = 1
        l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
        JR.lset(f, :size, 0)
        JR.rput(this, :BackgroundResourceArray, JR.afrom([JR.get(JR.get(this, :gdResources), :BG_2)]))
        l_BackgroundImage0 = JR.call(JR.get(this, :imageCache), :jm_getWithKey, [JR.aget(JR.get(this, :BackgroundResourceArray), 0)])
        JR.rput(this, :BackgroundImageArray, JR.afrom([l_BackgroundImage0]))
        JR.call(l_hashTable, :jm_put, [JR.get(JR.get(this, :animationInterfaceFactoryInterfaceFactory), :BACKGROUND_IMAGE_ARRAY_NAME), JR.get(this, :BackgroundImageArray)])
        JR.rput(this, :BackgroundRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), JR.call(JR.aget(JR.get(this, :BackgroundImageArray), 0), :jm_getWidth, []), JR.call(JR.aget(JR.get(this, :BackgroundImageArray), 0), :jm_getHeight, [])))
        JR.rput(this, :TitleRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), 0, 0))
        JR.rput(this, :Instruction1Rectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), 0, 0))
        JR.rput(this, :Instruction2Rectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), 0, 0))
        JR.rput(this, :Instruction1bRectangle, GameRectangle.jnew(JR.get(l_pointFactory, :ZERO_ZERO), 0, 0))
    end)
  end


  def jm_validateSprites(this, p_name, p_resourceArray, p_imageArray) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        l_commonSeps = CommonSeps.jm_getInstance()
        l_size = JR.alength(p_imageArray)
        JR.lset(f, :image, nil)
        (jloop_n68945 = fn jloop_n68945, l_index -&gt;
          if (l_index &lt; l_size) do
            JR.lset(f, :image, JR.aget(p_imageArray, l_index))
            if ((JR.call(JR.lget(f, :image), :jm_getWidth, []) &gt; JR.call(JR.lget(f, :image), :jm_getHeight, [])) &amp;&amp; (JR.jrem(JR.call(JR.lget(f, :image), :jm_getWidth, []), JR.call(JR.lget(f, :image), :jm_getHeight, [])) != 0)) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_appendint, [l_index]), :jm_append, [p_name]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :image), :jm_getWidth, []))]), :jm_append, [JR.get(l_commonSeps, :COLON)]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :image), :jm_getHeight, []))]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.exception("Exception", "")])
            end
            jloop_n68945.(jloop_n68945, JR.int32(l_index + 1))
          end
        end
        jloop_n68945.(jloop_n68945, 0))
    end)
  end

  def jm_validateSprites(this, a1, a2, a3), do: JR.scall(SpecialAnimation, :jm_validateSprites, [this, a1, a2, a3])
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
