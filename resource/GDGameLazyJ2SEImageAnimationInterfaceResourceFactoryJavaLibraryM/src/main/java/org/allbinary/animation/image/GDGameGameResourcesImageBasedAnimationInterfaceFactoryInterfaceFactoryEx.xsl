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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
# Generated Code Do Not Modify
# package org.allbinary.animation.image

defmodule GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseResourceAnimationInterfaceFactoryInterfaceFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addInvader1SpriteAnimations), do: ImageCache
  def jparam_type(:jm_addInvader2SpriteAnimations), do: ImageCache
  def jparam_type(:jm_addInvader3SpriteAnimations), do: ImageCache
  def jparam_type(:jm_addShipSpriteAnimations), do: ImageCache
  def jparam_type(:jm_addBackgroundSpriteAnimations), do: ImageCache
  def jparam_type(:jm_addBulletSpriteAnimations), do: ImageCache
  def jparam_type(:jm_addLeftSpriteAnimations), do: ImageCache
  def jparam_type(:jm_addRightSpriteAnimations), do: ImageCache
  def jparam_type(:jm_addFireSpriteAnimations), do: ImageCache
  def jparam_type(:jm_addScoreTEXTTextObjectAnimations), do: ImageCache
  def jparam_type(:jm_addScoreNUMTextObjectAnimations), do: ImageCache
  def jparam_type(:jm_addUFOSpriteAnimations), do: ImageCache
  def jparam_type(:jm_addBombSpriteAnimations), do: ImageCache
  def jparam_type(:jm_addCountTextObjectAnimations), do: ImageCache
  def jparam_type(:jm_addBombTextNUMTextObjectAnimations), do: ImageCache
  def jparam_type(:jm_addBaseSpriteAnimations), do: ImageCache
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :stringUtil, nil)
    JR.put(this, :pointFactory, nil)
    JR.put(this, :specialAnimationResources, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :halfScale, 0.0)
    JR.put(this, :scaleTouchButtons, 0.0)
    JR.put(this, :animationScale, 0)
    JR.put(this, :NaN, 0)
    JR.put(this, :angleIncrement, 0)
    JR.put(this, :sequenceArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :specialAnimationResources, GD0SpecialAnimationResources.jm_getInstance())
        JR.put(this, :scale, JR.get(GD0LayoutUtil.jm_getInstance(), :scale))
        JR.put(this, :halfScale, JR.f32(((JR.get(this, :scale)) / 2.0)))
        JR.put(this, :scaleTouchButtons, 1.0)
        JR.put(this, :animationScale, 1)
        JR.put(this, :NaN, 0)
        JR.put(this, :angleIncrement, 1)
        JR.rput(this, :sequenceArray, JR.afrom([-1]))
    nil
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
        BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit(this, "Game Image Animations", JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []), JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []), JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinitfields(this)
    end)
  end


  def jm_init(this, p_level) when is_integer(p_level) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(this, :jm_init, [ImageCacheFactory.jm_getInstance(), p_level])
    end)
  end

  def jm_init(this, a1), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_init, [this, a1])


  def jm_init(this, p_imageCache, p_level) when is_integer(p_level) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(this, :jm_isInitialized, []) do
            throw({:jreturn, nil})
        end
        try do
            l_gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.jm_getInstance()
            __MODULE__.jm_addInvader1SpriteAnimations(this, p_imageCache)
            __MODULE__.jm_addInvader2SpriteAnimations(this, p_imageCache)
            __MODULE__.jm_addInvader3SpriteAnimations(this, p_imageCache)
            __MODULE__.jm_addShipSpriteAnimations(this, p_imageCache)
            __MODULE__.jm_addBackgroundSpriteAnimations(this, p_imageCache)
            __MODULE__.jm_addBulletSpriteAnimations(this, p_imageCache)
            __MODULE__.jm_addLeftSpriteAnimations(this, p_imageCache)
            __MODULE__.jm_addRightSpriteAnimations(this, p_imageCache)
            __MODULE__.jm_addFireSpriteAnimations(this, p_imageCache)
            __MODULE__.jm_addScoreTEXTTextObjectAnimations(this, p_imageCache)
            __MODULE__.jm_addScoreNUMTextObjectAnimations(this, p_imageCache)
            __MODULE__.jm_addUFOSpriteAnimations(this, p_imageCache)
            __MODULE__.jm_addBombSpriteAnimations(this, p_imageCache)
            __MODULE__.jm_addCountTextObjectAnimations(this, p_imageCache)
            __MODULE__.jm_addBombTextNUMTextObjectAnimations(this, p_imageCache)
            __MODULE__.jm_addBaseSpriteAnimations(this, p_imageCache)
            JR.call(GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew(JR.call(this, :jm_getHashtable, []), JR.call(this, :jm_getRectangleHashtable, []), JR.call(this, :jm_getRectangleArrayOfArraysHashtable, [])), :jm_init, [-1])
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
        JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_init, [this, p_level])
    end)
  end

  def jm_init(this, a1, a2), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_init, [this, a1, a2])


  def jm_addInvader1SpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_Invader1ImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :INVADER1_IMAGE_ARRAY_NAME)])
        if (l_Invader1ImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "Invader1ImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Invader1ImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_Invader1AnimationInterfaceFactoryInterfaceArray = JR.afrom([LazyImageRotationAnimationFactory.jnew(1, 0, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_Invader1ImageArray, 0), JR.call(JR.aget(l_Invader1ImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_Invader1ImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(-1, 1000), true))])
        l_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :INVADER1_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_Invader1AnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :INVADER1_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_Invader1LayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.call(JR.aget(l_Invader1ImageArray, 0), :jm_getHeight, []), JR.call(JR.aget(l_Invader1ImageArray, 0), :jm_getHeight, []))
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :INVADER1_RECTANGLE_NAME), l_Invader1LayerInfo])
    end)
  end


  def jm_addInvader2SpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_Invader2ImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :INVADER2_IMAGE_ARRAY_NAME)])
        if (l_Invader2ImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "Invader2ImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Invader2ImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_Invader2AnimationInterfaceFactoryInterfaceArray = JR.afrom([LazyImageRotationAnimationFactory.jnew(1, 1, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_Invader2ImageArray, 0), JR.call(JR.aget(l_Invader2ImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_Invader2ImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(1, 1000), true))])
        l_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :INVADER2_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_Invader2AnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :INVADER2_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_Invader2LayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.call(JR.aget(l_Invader2ImageArray, 0), :jm_getHeight, []), JR.call(JR.aget(l_Invader2ImageArray, 0), :jm_getHeight, []))
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :INVADER2_RECTANGLE_NAME), l_Invader2LayerInfo])
        l_rectangleArrayOfArrays = JR.anew_of(1, fn -&gt; JR.anew(360, nil) end)
        l_hackScale = JR.get(this, :scale)
        l_Invader21CollisionMask = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [JR.int32(JR.d2i(((0.0 * l_hackScale)))), JR.int32(JR.d2i(((0.0 * l_hackScale))))]), JR.int32(JR.d2i(((JR.i2f((JR.int32(48 - 0))) * l_hackScale)))), JR.int32(JR.d2i(((JR.i2f((JR.int32(48 - 0))) * l_hackScale)))))
        (jloop_n71121 = fn jloop_n71121, l_index2 -&gt;
          if (l_index2 &lt; 1) do
            (jloop_n71129 = fn jloop_n71129, l_index -&gt;
              if (l_index &lt; 360) do
                JR.aset(JR.aget(l_rectangleArrayOfArrays, l_index2), l_index, l_Invader21CollisionMask)
                jloop_n71129.(jloop_n71129, JR.int32(l_index + 1))
              end
            end
            jloop_n71129.(jloop_n71129, 0))
            jloop_n71121.(jloop_n71121, JR.int32(l_index2 + 1))
          end
        end
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        jloop_n71121.(jloop_n71121, 0))
        JR.call(this, :jm_addRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :INVADER2_ANIMATION_NAME), l_rectangleArrayOfArrays])
    end)
  end


  def jm_addInvader3SpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_Invader3ImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :INVADER3_IMAGE_ARRAY_NAME)])
        if (l_Invader3ImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "Invader3ImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Invader3ImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_Invader3AnimationInterfaceFactoryInterfaceArray = JR.afrom([LazyImageRotationAnimationFactory.jnew(1, 2, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_Invader3ImageArray, 0), JR.call(JR.aget(l_Invader3ImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_Invader3ImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(1, 1000), true))])
        l_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :INVADER3_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_Invader3AnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :INVADER3_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_Invader3LayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.call(JR.aget(l_Invader3ImageArray, 0), :jm_getHeight, []), JR.call(JR.aget(l_Invader3ImageArray, 0), :jm_getHeight, []))
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :INVADER3_RECTANGLE_NAME), l_Invader3LayerInfo])
        l_rectangleArrayOfArrays = JR.anew_of(1, fn -&gt; JR.anew(360, nil) end)
        l_hackScale = JR.get(this, :scale)
        l_Invader31CollisionMask = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [JR.int32(JR.d2i(((0.0 * l_hackScale)))), JR.int32(JR.d2i(((0.0 * l_hackScale))))]), JR.int32(JR.d2i(((JR.i2f((JR.int32(48 - 0))) * l_hackScale)))), JR.int32(JR.d2i(((JR.i2f((JR.int32(48 - 0))) * l_hackScale)))))
        (jloop_n72549 = fn jloop_n72549, l_index2 -&gt;
          if (l_index2 &lt; 1) do
            (jloop_n72557 = fn jloop_n72557, l_index -&gt;
              if (l_index &lt; 360) do
                JR.aset(JR.aget(l_rectangleArrayOfArrays, l_index2), l_index, l_Invader31CollisionMask)
                jloop_n72557.(jloop_n72557, JR.int32(l_index + 1))
              end
            end
            jloop_n72557.(jloop_n72557, 0))
            jloop_n72549.(jloop_n72549, JR.int32(l_index2 + 1))
          end
        end
        jloop_n72549.(jloop_n72549, 0))
        JR.call(this, :jm_addRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :INVADER3_ANIMATION_NAME), l_rectangleArrayOfArrays])
    end)
  end


  def jm_addShipSpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_ShipImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :SHIP_IMAGE_ARRAY_NAME)])
        if (l_ShipImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "ShipImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["ShipImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_ShipAnimationInterfaceFactoryInterfaceArray = JR.afrom([LazyImageRotationAnimationFactory.jnew(1, 3, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_ShipImageArray, 0), JR.call(JR.aget(l_ShipImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_ShipImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(1, 1000), true))])
        l_ShipProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :SHIP_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_ShipAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :SHIP_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_ShipProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_ShipLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.call(JR.aget(l_ShipImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_ShipImageArray, 0), :jm_getHeight, []))
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :SHIP_RECTANGLE_NAME), l_ShipLayerInfo])
    end)
  end


  def jm_addBackgroundSpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_BackgroundImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_IMAGE_ARRAY_NAME)])
        if (l_BackgroundImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "BackgroundImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["BackgroundImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_BackgroundAnimationInterfaceFactoryInterfaceArray = JR.afrom([GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1.jnew(1, 4, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_BackgroundImageArray, 0), JR.call(JR.aget(l_BackgroundImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_BackgroundImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(1, 1000), true))])
        l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_BackgroundAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_BackgroundLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), 1000, 600)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_RECTANGLE_NAME), l_BackgroundLayerInfo])
        l_rectangleArrayOfArrays = JR.anew_of(1, fn -&gt; JR.anew(360, nil) end)
        l_autoScale = 1.0
        l_newX = JR.f32(JR.divide((((JR.call(l_BackgroundLayerInfo, :jm_getWidth, []) * JR.f32(1.44)) - JR.call(l_BackgroundLayerInfo, :jm_getWidth, []))), 2))
        l_newY = JR.f32(JR.divide((((JR.call(l_BackgroundLayerInfo, :jm_getHeight, []) * JR.f32(1.44)) - JR.call(l_BackgroundLayerInfo, :jm_getHeight, []))), 2))
        l_BackgroundRotationCollisionMask = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [JR.int32(JR.d2i((((l_newX * 3.0) * l_autoScale)))), JR.int32(JR.d2i((((l_newY * 3.0) * l_autoScale))))]), JR.int32((((JR.call(l_BackgroundLayerInfo, :jm_getWidth, []) * 3) * l_autoScale))), JR.int32((((JR.call(l_BackgroundLayerInfo, :jm_getHeight, []) * 3) * l_autoScale))))
        (jloop_n75004 = fn jloop_n75004, l_index2 -&gt;
          if (l_index2 &lt; 1) do
            (jloop_n75012 = fn jloop_n75012, l_index -&gt;
              if (l_index &lt; 360) do
                JR.aset(JR.aget(l_rectangleArrayOfArrays, l_index2), l_index, l_BackgroundRotationCollisionMask)
                jloop_n75012.(jloop_n75012, JR.int32(l_index + 1))
              end
            end
            jloop_n75012.(jloop_n75012, 0))
            jloop_n75004.(jloop_n75004, JR.int32(l_index2 + 1))
          end
        end
        jloop_n75004.(jloop_n75004, 0))
        JR.call(this, :jm_addRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_ANIMATION_NAME), l_rectangleArrayOfArrays])
    end)
  end


  def jm_addBulletSpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_BulletImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :BULLET_IMAGE_ARRAY_NAME)])
        if (l_BulletImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "BulletImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["BulletImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_BulletAnimationInterfaceFactoryInterfaceArray = JR.afrom([LazyImageRotationAnimationFactory.jnew(1, 5, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_BulletImageArray, 0), JR.call(JR.aget(l_BulletImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_BulletImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(1, 1000), true))])
        l_BulletProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :BULLET_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_BulletAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :BULLET_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_BulletProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_BulletLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.call(JR.aget(l_BulletImageArray, 0), :jm_getHeight, []), JR.call(JR.aget(l_BulletImageArray, 0), :jm_getHeight, []))
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :BULLET_RECTANGLE_NAME), l_BulletLayerInfo])
        l_rectangleArrayOfArrays = JR.anew_of(1, fn -&gt; JR.anew(360, nil) end)
        l_hackScale = JR.get(this, :scale)
        l_Bullet1CollisionMask = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [JR.int32(JR.d2i(((0.0 * l_hackScale)))), JR.int32(JR.d2i(((0.0 * l_hackScale))))]), JR.int32(JR.d2i(((JR.i2f((JR.int32(8 - 0))) * l_hackScale)))), JR.int32(JR.d2i(((JR.i2f((JR.int32(8 - 0))) * l_hackScale)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        (jloop_n76428 = fn jloop_n76428, l_index2 -&gt;
          if (l_index2 &lt; 1) do
            (jloop_n76436 = fn jloop_n76436, l_index -&gt;
              if (l_index &lt; 360) do
                JR.aset(JR.aget(l_rectangleArrayOfArrays, l_index2), l_index, l_Bullet1CollisionMask)
                jloop_n76436.(jloop_n76436, JR.int32(l_index + 1))
              end
            end
            jloop_n76436.(jloop_n76436, 0))
            jloop_n76428.(jloop_n76428, JR.int32(l_index2 + 1))
          end
        end
        jloop_n76428.(jloop_n76428, 0))
        JR.call(this, :jm_addRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :BULLET_ANIMATION_NAME), l_rectangleArrayOfArrays])
    end)
  end


  def jm_addLeftSpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_LeftImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :LEFT_IMAGE_ARRAY_NAME)])
        if (l_LeftImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "LeftImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["LeftImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_LeftAnimationInterfaceFactoryInterfaceArray = JR.afrom([LazyImageRotationAnimationFactory.jnew(1, 6, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_LeftImageArray, 0), JR.call(JR.aget(l_LeftImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_LeftImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(1, 1000), true))])
        l_LeftProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :LEFT_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_LeftAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :LEFT_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_LeftProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_LeftLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), 128, 128)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :LEFT_RECTANGLE_NAME), l_LeftLayerInfo])
        l_rectangleArrayOfArrays = JR.anew_of(1, fn -&gt; JR.anew(360, nil) end)
        l_autoScale = 1.0
        l_newX = JR.f32(JR.divide((((JR.call(l_LeftLayerInfo, :jm_getWidth, []) * JR.f32(1.44)) - JR.call(l_LeftLayerInfo, :jm_getWidth, []))), 2))
        l_newY = JR.f32(JR.divide((((JR.call(l_LeftLayerInfo, :jm_getHeight, []) * JR.f32(1.44)) - JR.call(l_LeftLayerInfo, :jm_getHeight, []))), 2))
        l_LeftRotationCollisionMask = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [JR.int32(JR.d2i((((l_newX * 3.0) * l_autoScale)))), JR.int32(JR.d2i((((l_newY * 3.0) * l_autoScale))))]), JR.int32((((JR.call(l_LeftLayerInfo, :jm_getWidth, []) * 3) * l_autoScale))), JR.int32((((JR.call(l_LeftLayerInfo, :jm_getHeight, []) * 3) * l_autoScale))))
        (jloop_n78034 = fn jloop_n78034, l_index2 -&gt;
          if (l_index2 &lt; 1) do
            (jloop_n78042 = fn jloop_n78042, l_index -&gt;
              if (l_index &lt; 360) do
                JR.aset(JR.aget(l_rectangleArrayOfArrays, l_index2), l_index, l_LeftRotationCollisionMask)
                jloop_n78042.(jloop_n78042, JR.int32(l_index + 1))
              end
            end
            jloop_n78042.(jloop_n78042, 0))
            jloop_n78034.(jloop_n78034, JR.int32(l_index2 + 1))
          end
        end
        jloop_n78034.(jloop_n78034, 0))
        JR.call(this, :jm_addRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :LEFT_ANIMATION_NAME), l_rectangleArrayOfArrays])
    end)
  end


  def jm_addRightSpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_RightImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :RIGHT_IMAGE_ARRAY_NAME)])
        if (l_RightImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "RightImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["RightImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_RightAnimationInterfaceFactoryInterfaceArray = JR.afrom([LazyImageRotationAnimationFactory.jnew(1, 7, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_RightImageArray, 0), JR.call(JR.aget(l_RightImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_RightImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(1, 1000), true))])
        l_RightProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :RIGHT_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_RightAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :RIGHT_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_RightProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_RightLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), 128, 128)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :RIGHT_RECTANGLE_NAME), l_RightLayerInfo])
        l_rectangleArrayOfArrays = JR.anew_of(1, fn -&gt; JR.anew(360, nil) end)
        l_hackScale = JR.get(this, :scale)
        l_Right1CollisionMask = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [JR.int32(JR.d2i(((0.0 * l_hackScale)))), JR.int32(JR.d2i(((0.0 * l_hackScale))))]), JR.int32(JR.d2i(((JR.i2f((JR.int32(512 - 0))) * l_hackScale)))), JR.int32(JR.d2i(((JR.i2f((JR.int32(512 - 0))) * l_hackScale)))))
        (jloop_n79419 = fn jloop_n79419, l_index2 -&gt;
          if (l_index2 &lt; 1) do
            (jloop_n79427 = fn jloop_n79427, l_index -&gt;
              if (l_index &lt; 360) do
                JR.aset(JR.aget(l_rectangleArrayOfArrays, l_index2), l_index, l_Right1CollisionMask)
                jloop_n79427.(jloop_n79427, JR.int32(l_index + 1))
              end
            end
            jloop_n79427.(jloop_n79427, 0))
            jloop_n79419.(jloop_n79419, JR.int32(l_index2 + 1))
          end
        end
        jloop_n79419.(jloop_n79419, 0))
        JR.call(this, :jm_addRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :RIGHT_ANIMATION_NAME), l_rectangleArrayOfArrays])
    end)
  end


  def jm_addFireSpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_FireImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :FIRE_IMAGE_ARRAY_NAME)])
        if (l_FireImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "FireImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["FireImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_FireAnimationInterfaceFactoryInterfaceArray = JR.afrom([LazyImageRotationAnimationFactory.jnew(1, 8, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_FireImageArray, 0), JR.call(JR.aget(l_FireImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_FireImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(1, 1000), true))])
        l_FireProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :FIRE_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_FireAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :FIRE_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_FireProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_FireLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), 128, 128)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :FIRE_RECTANGLE_NAME), l_FireLayerInfo])
        l_rectangleArrayOfArrays = JR.anew_of(1, fn -&gt; JR.anew(360, nil) end)
        l_autoScale = 1.0
        l_newX = JR.f32(JR.divide((((JR.call(l_FireLayerInfo, :jm_getWidth, []) * JR.f32(1.44)) - JR.call(l_FireLayerInfo, :jm_getWidth, []))), 2))
        l_newY = JR.f32(JR.divide((((JR.call(l_FireLayerInfo, :jm_getHeight, []) * JR.f32(1.44)) - JR.call(l_FireLayerInfo, :jm_getHeight, []))), 2))
        l_FireRotationCollisionMask = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [JR.int32(JR.d2i((((l_newX * 3.0) * l_autoScale)))), JR.int32(JR.d2i((((l_newY * 3.0) * l_autoScale))))]), JR.int32((((JR.call(l_FireLayerInfo, :jm_getWidth, []) * 3) * l_autoScale))), JR.int32((((JR.call(l_FireLayerInfo, :jm_getHeight, []) * 3) * l_autoScale))))
        (jloop_n81025 = fn jloop_n81025, l_index2 -&gt;
          if (l_index2 &lt; 1) do
            (jloop_n81033 = fn jloop_n81033, l_index -&gt;
              if (l_index &lt; 360) do
                JR.aset(JR.aget(l_rectangleArrayOfArrays, l_index2), l_index, l_FireRotationCollisionMask)
                jloop_n81033.(jloop_n81033, JR.int32(l_index + 1))
              end
            end
            jloop_n81033.(jloop_n81033, 0))
            jloop_n81025.(jloop_n81025, JR.int32(l_index2 + 1))
          end
        end
        jloop_n81025.(jloop_n81025, 0))
        JR.call(this, :jm_addRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :FIRE_ANIMATION_NAME), l_rectangleArrayOfArrays])
    end)
  end


  def jm_addScoreTEXTTextObjectAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_ScoreTEXTTextAnimationSize = (div(JR.int32(20 * 3), 2))
        l_ScoreTEXTAnimationInterfaceFactoryInterfaceArray = JR.afrom([CustomTextAnimationFactory.jnew("SCORE:", l_ScoreTEXTTextAnimationSize, AnimationBehaviorFactory.jm_getInstance())])
        l_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :SCORETEXT_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_ScoreTEXTAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :SCORETEXT_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        l_ScoreTEXTLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.int32(l_ScoreTEXTTextAnimationSize * (JR.int32(12 - 1))), l_ScoreTEXTTextAnimationSize)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :SCORETEXT_RECTANGLE_NAME), l_ScoreTEXTLayerInfo])
    end)
  end


  def jm_addScoreNUMTextObjectAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_ScoreNUMTextAnimationSize = (div(JR.int32(20 * 3), 2))
        l_ScoreNUMAnimationInterfaceFactoryInterfaceArray = JR.afrom([CustomTextAnimationFactory.jnew("00000", l_ScoreNUMTextAnimationSize, AnimationBehaviorFactory.jm_getInstance())])
        l_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :SCORENUM_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_ScoreNUMAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :SCORENUM_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_ScoreNUMLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.int32(l_ScoreNUMTextAnimationSize * (JR.int32(12 - 1))), l_ScoreNUMTextAnimationSize)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :SCORENUM_RECTANGLE_NAME), l_ScoreNUMLayerInfo])
    end)
  end


  def jm_addUFOSpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_UFOImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :UFO_IMAGE_ARRAY_NAME)])
        if (l_UFOImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "UFOImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["UFOImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_UFOAnimationInterfaceFactoryInterfaceArray = JR.afrom([LazyImageRotationAnimationFactory.jnew(1, 11, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_UFOImageArray, 0), JR.call(JR.aget(l_UFOImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_UFOImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(1, 1000), true))])
        l_UFOProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :UFO_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_UFOAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :UFO_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_UFOProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_UFOLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.call(JR.aget(l_UFOImageArray, 0), :jm_getHeight, []), JR.call(JR.aget(l_UFOImageArray, 0), :jm_getHeight, []))
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :UFO_RECTANGLE_NAME), l_UFOLayerInfo])
        l_rectangleArrayOfArrays = JR.anew_of(1, fn -&gt; JR.anew(360, nil) end)
        l_hackScale = JR.get(this, :scale)
        l_UFO1CollisionMask = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [JR.int32(JR.d2i(((0.0 * l_hackScale)))), JR.int32(JR.d2i(((0.0 * l_hackScale))))]), JR.int32(JR.d2i(((JR.i2f((JR.int32(64 - 0))) * l_hackScale)))), JR.int32(JR.d2i(((JR.i2f((JR.int32(64 - 0))) * l_hackScale)))))
        (jloop_n83601 = fn jloop_n83601, l_index2 -&gt;
          if (l_index2 &lt; 1) do
            (jloop_n83609 = fn jloop_n83609, l_index -&gt;
              if (l_index &lt; 360) do
                JR.aset(JR.aget(l_rectangleArrayOfArrays, l_index2), l_index, l_UFO1CollisionMask)
                jloop_n83609.(jloop_n83609, JR.int32(l_index + 1))
              end
            end
            jloop_n83609.(jloop_n83609, 0))
            jloop_n83601.(jloop_n83601, JR.int32(l_index2 + 1))
          end
        end
        jloop_n83601.(jloop_n83601, 0))
        JR.call(this, :jm_addRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :UFO_ANIMATION_NAME), l_rectangleArrayOfArrays])
    end)
  end


  def jm_addBombSpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_BombImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :BOMB_IMAGE_ARRAY_NAME)])
        if (l_BombImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "BombImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["BombImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_BombAnimationInterfaceFactoryInterfaceArray = JR.afrom([LazyImageRotationAnimationFactory.jnew(1, 12, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_BombImageArray, 0), JR.call(JR.aget(l_BombImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_BombImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(1, 1000), true))])
        l_BombProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :BOMB_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_BombAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :BOMB_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_BombProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_BombLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.call(JR.aget(l_BombImageArray, 0), :jm_getHeight, []), JR.call(JR.aget(l_BombImageArray, 0), :jm_getHeight, []))
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :BOMB_RECTANGLE_NAME), l_BombLayerInfo])
        l_rectangleArrayOfArrays = JR.anew_of(1, fn -&gt; JR.anew(360, nil) end)
        l_hackScale = JR.get(this, :scale)
        l_Bomb1CollisionMask = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [JR.int32(JR.d2i(((0.0 * l_hackScale)))), JR.int32(JR.d2i(((0.0 * l_hackScale))))]), JR.int32(JR.d2i(((JR.i2f((JR.int32(16 - 0))) * l_hackScale)))), JR.int32(JR.d2i(((JR.i2f((JR.int32(16 - 0))) * l_hackScale)))))
        (jloop_n85029 = fn jloop_n85029, l_index2 -&gt;
          if (l_index2 &lt; 1) do
            (jloop_n85037 = fn jloop_n85037, l_index -&gt;
              if (l_index &lt; 360) do
                JR.aset(JR.aget(l_rectangleArrayOfArrays, l_index2), l_index, l_Bomb1CollisionMask)
                jloop_n85037.(jloop_n85037, JR.int32(l_index + 1))
              end
            end
            jloop_n85037.(jloop_n85037, 0))
            jloop_n85029.(jloop_n85029, JR.int32(l_index2 + 1))
          end
        end
        jloop_n85029.(jloop_n85029, 0))
        JR.call(this, :jm_addRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :BOMB_ANIMATION_NAME), l_rectangleArrayOfArrays])
    end)
  end


  def jm_addCountTextObjectAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_CountTextAnimationSize = (div(JR.int32(20 * 3), 2))
        l_CountAnimationInterfaceFactoryInterfaceArray = JR.afrom([CustomTextAnimationFactory.jnew("24", l_CountTextAnimationSize, AnimationBehaviorFactory.jm_getInstance())])
        l_CountProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :COUNT_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_CountAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :COUNT_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_CountProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_CountLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.int32(l_CountTextAnimationSize * (JR.int32(12 - 1))), l_CountTextAnimationSize)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :COUNT_RECTANGLE_NAME), l_CountLayerInfo])
    end)
  end


  def jm_addBombTextNUMTextObjectAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_BombTextNUMTextAnimationSize = (div(JR.int32(20 * 3), 2))
        l_BombTextNUMAnimationInterfaceFactoryInterfaceArray = JR.afrom([CustomTextAnimationFactory.jnew("Text", l_BombTextNUMTextAnimationSize, AnimationBehaviorFactory.jm_getInstance())])
        l_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :BOMBTEXTNUM_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_BombTextNUMAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_BombTextNUMLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.int32(l_BombTextNUMTextAnimationSize * (JR.int32(12 - 1))), l_BombTextNUMTextAnimationSize)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :BOMBTEXTNUM_RECTANGLE_NAME), l_BombTextNUMLayerInfo])
    end)
  end


  def jm_addBaseSpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_BaseImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :BASE_IMAGE_ARRAY_NAME)])
        if (l_BaseImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "BaseImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["BaseImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_BaseAnimationInterfaceFactoryInterfaceArray = JR.afrom([LazyImageRotationAnimationFactory.jnew(1, 15, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_BaseImageArray, 0), JR.call(JR.aget(l_BaseImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_BaseImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(1, 1000), true))])
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        l_BaseProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :BASE_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_BaseAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :BASE_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_BaseProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_BaseLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.call(JR.aget(l_BaseImageArray, 0), :jm_getHeight, []), JR.call(JR.aget(l_BaseImageArray, 0), :jm_getHeight, []))
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :BASE_RECTANGLE_NAME), l_BaseLayerInfo])
        l_rectangleArrayOfArrays = JR.anew_of(1, fn -&gt; JR.anew(360, nil) end)
        l_hackScale = JR.get(this, :scale)
        l_Base1CollisionMask = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [JR.int32(JR.d2i(((0.0 * l_hackScale)))), JR.int32(JR.d2i(((0.0 * l_hackScale))))]), JR.int32(JR.d2i(((JR.i2f((JR.int32(5 - 0))) * l_hackScale)))), JR.int32(JR.d2i(((JR.i2f((JR.int32(8 - 0))) * l_hackScale)))))
        (jloop_n87609 = fn jloop_n87609, l_index2 -&gt;
          if (l_index2 &lt; 1) do
            (jloop_n87617 = fn jloop_n87617, l_index -&gt;
              if (l_index &lt; 360) do
                JR.aset(JR.aget(l_rectangleArrayOfArrays, l_index2), l_index, l_Base1CollisionMask)
                jloop_n87617.(jloop_n87617, JR.int32(l_index + 1))
              end
            end
            jloop_n87617.(jloop_n87617, 0))
            jloop_n87609.(jloop_n87609, JR.int32(l_index2 + 1))
          end
        end
        jloop_n87609.(jloop_n87609, 0))
        JR.call(this, :jm_addRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :BASE_ANIMATION_NAME), l_rectangleArrayOfArrays])
    end)
  end


  def jm_isLoadingLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if (p_level == JR.call(JR.get(ResourceLoadingLevelFactory.jm_getInstance(), :LOAD_GAME), :jm_getLevel, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_isLoadingLevel, [this, p_level])})
        end
    end)
  end

  def jm_isLoadingLevel(this, a1), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_isLoadingLevel, [this, a1])


  def jm_isFeature(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        if ((JR.call(l_features, :jm_isFeature, [JR.get(GraphicsFeatureFactory.jm_getInstance(), :IMAGE_GRAPHICS)]) &amp;&amp; JR.call(l_features, :jm_isFeature, [JR.get(GraphicsFeatureFactory.jm_getInstance(), :IMAGE_TO_ARRAY_GRAPHICS)])) &amp;&amp; !JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_addRectangles(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end
end



#instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
# Generated Code Do Not Modify
# package org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

defmodule GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: LazyImageRotationAnimationFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_jarg0, p_jarg1, p_jarg2) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0, p_jarg1, p_jarg2)
    this
  end

  def jinit(this, p_jarg0, p_jarg1, p_jarg2) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        LazyImageRotationAnimationFactory.jinit(this, p_jarg0, p_jarg1, p_jarg2)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1.jinitfields(this)
    end)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_scaleProperties1 = ScaleProperties.jnew()
        JR.rput(l_scaleProperties1, :shouldScale, JR.get(p_scaleProperties, :shouldScale))
        JR.rput(l_scaleProperties1, :scaleX, JR.divide((JR.get(p_scaleProperties, :scaleX) * 116), 100))
        JR.rput(l_scaleProperties1, :scaleY, JR.divide((JR.get(p_scaleProperties, :scaleY) * 116), 100))
        JR.rput(l_scaleProperties1, :scaleWidth, JR.divide((JR.get(p_scaleProperties, :scaleWidth) * 116), 100))
        JR.rput(l_scaleProperties1, :scaleHeight, JR.divide((JR.get(p_scaleProperties, :scaleHeight) * 116), 100))
        JR.scall(LazyImageRotationAnimationFactory, :jm_setInitialScale, [this, l_scaleProperties1])
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify
# package org.allbinary.animation.image

defmodule GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseResourceAnimationInterfaceFactoryInterfaceFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addBackgroundSpriteAnimations), do: ImageCache
  def jparam_type(:jm_addTitleTextObjectAnimations), do: ImageCache
  def jparam_type(:jm_addInstruction1TextObjectAnimations), do: ImageCache
  def jparam_type(:jm_addInstruction2TextObjectAnimations), do: ImageCache
  def jparam_type(:jm_addInstruction1bTextObjectAnimations), do: ImageCache
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :stringUtil, nil)
    JR.put(this, :pointFactory, nil)
    JR.put(this, :specialAnimationResources, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :halfScale, 0.0)
    JR.put(this, :scaleTouchButtons, 0.0)
    JR.put(this, :animationScale, 0)
    JR.put(this, :NaN, 0)
    JR.put(this, :angleIncrement, 0)
    JR.put(this, :sequenceArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :specialAnimationResources, GD1SpecialAnimationResources.jm_getInstance())
        JR.put(this, :scale, JR.get(GD1LayoutUtil.jm_getInstance(), :scale))
        JR.put(this, :halfScale, JR.f32(((JR.get(this, :scale)) / 2.0)))
        JR.put(this, :scaleTouchButtons, JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0]))
        JR.put(this, :animationScale, 1)
        JR.put(this, :NaN, 0)
        JR.put(this, :angleIncrement, 1)
        JR.rput(this, :sequenceArray, JR.afrom([-1]))
    nil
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
        BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit(this, "Game Image Animations", JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []), JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []), JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinitfields(this)
    end)
  end


  def jm_init(this, p_level) when is_integer(p_level) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(this, :jm_init, [ImageCacheFactory.jm_getInstance(), p_level])
    end)
  end

  def jm_init(this, a1), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_init, [this, a1])


  def jm_init(this, p_imageCache, p_level) when is_integer(p_level) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(this, :jm_isInitialized, []) do
            throw({:jreturn, nil})
        end
        try do
            l_gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.jm_getInstance()
            __MODULE__.jm_addBackgroundSpriteAnimations(this, p_imageCache)
            __MODULE__.jm_addTitleTextObjectAnimations(this, p_imageCache)
            __MODULE__.jm_addInstruction1TextObjectAnimations(this, p_imageCache)
            __MODULE__.jm_addInstruction2TextObjectAnimations(this, p_imageCache)
            __MODULE__.jm_addInstruction1bTextObjectAnimations(this, p_imageCache)
            JR.call(GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew(JR.call(this, :jm_getHashtable, []), JR.call(this, :jm_getRectangleHashtable, []), JR.call(this, :jm_getRectangleArrayOfArraysHashtable, [])), :jm_init, [-1])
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
        JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_init, [this, p_level])
    end)
  end

  def jm_init(this, a1, a2), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_init, [this, a1, a2])


  def jm_addBackgroundSpriteAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_BackgroundImageArray = JR.call(JR.call(p_imageCache, :jm_getHashtableP, []), :jm_get, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_IMAGE_ARRAY_NAME)])
        if (l_BackgroundImageArray == nil) do
            throw({:jexception, JR.exception("Exception", "BackgroundImageArray was null (This happens 1 time during the initial loading)")})
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["BackgroundImageArray found", this, JR.get(JR.get(this, :commonStrings), :INIT)])
        end
        l_BackgroundAnimationInterfaceFactoryInterfaceArray = JR.afrom([GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1.jnew(2, 0, AllBinaryJ2SEImageRotationAnimationFactory.jnew(JR.aget(l_BackgroundImageArray, 0), JR.call(JR.aget(l_BackgroundImageArray, 0), :jm_getWidth, []), JR.call(JR.aget(l_BackgroundImageArray, 0), :jm_getHeight, []), JR.get(this, :angleIncrement), IndexedAnimationBehaviorFactory.jnew(1, 1000), true))])
        l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_BackgroundAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_BackgroundLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), 1077, 557)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_RECTANGLE_NAME), l_BackgroundLayerInfo])
        l_rectangleArrayOfArrays = JR.anew_of(1, fn -&gt; JR.anew(360, nil) end)
        l_hackScale = JR.get(this, :scale)
        l_Background1CollisionMask = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [JR.int32(JR.d2i(((0.0 * l_hackScale)))), JR.int32(JR.d2i(((0.0 * l_hackScale))))]), JR.int32(JR.d2i(((JR.i2f((JR.int32(2250 - 0))) * l_hackScale)))), JR.int32(JR.d2i(((JR.i2f((JR.int32(1500 - 0))) * l_hackScale)))))
        (jloop_n69643 = fn jloop_n69643, l_index2 -&gt;
          if (l_index2 &lt; 1) do
            (jloop_n69651 = fn jloop_n69651, l_index -&gt;
              if (l_index &lt; 360) do
                JR.aset(JR.aget(l_rectangleArrayOfArrays, l_index2), l_index, l_Background1CollisionMask)
                jloop_n69651.(jloop_n69651, JR.int32(l_index + 1))
              end
            end
            jloop_n69651.(jloop_n69651, 0))
            jloop_n69643.(jloop_n69643, JR.int32(l_index2 + 1))
          end
        end
        jloop_n69643.(jloop_n69643, 0))
        JR.call(this, :jm_addRectangleArrayOfArrays, [JR.get(JR.get(this, :specialAnimationResources), :BACKGROUND_ANIMATION_NAME), l_rectangleArrayOfArrays])
    end)
  end


  def jm_addTitleTextObjectAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_TitleTextAnimationSize = (div(JR.int32(34 * 3), 2))
        l_TitleAnimationInterfaceFactoryInterfaceArray = JR.afrom([CustomTextAnimationFactory.jnew("Mini Space Invaders", l_TitleTextAnimationSize, AnimationBehaviorFactory.jm_getInstance())])
        l_TitleProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :TITLE_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_TitleAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :TITLE_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_TitleProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_TitleLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.int32(l_TitleTextAnimationSize * (JR.int32(12 - 1))), l_TitleTextAnimationSize)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :TITLE_RECTANGLE_NAME), l_TitleLayerInfo])
    end)
  end


  def jm_addInstruction1TextObjectAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_Instruction1TextAnimationSize = (div(JR.int32(20 * 3), 2))
        l_Instruction1AnimationInterfaceFactoryInterfaceArray = JR.afrom([CustomTextAnimationFactory.jnew("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", l_Instruction1TextAnimationSize, AnimationBehaviorFactory.jm_getInstance())])
        l_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_Instruction1AnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_Instruction1LayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.int32(l_Instruction1TextAnimationSize * (JR.int32(12 - 1))), l_Instruction1TextAnimationSize)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1_RECTANGLE_NAME), l_Instruction1LayerInfo])
    end)
  end


  def jm_addInstruction2TextObjectAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_Instruction2TextAnimationSize = (div(JR.int32(28 * 3), 2))
        l_Instruction2AnimationInterfaceFactoryInterfaceArray = JR.afrom([CustomTextAnimationFactory.jnew("Touch or press any key to start.", l_Instruction2TextAnimationSize, AnimationBehaviorFactory.jm_getInstance())])
        l_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION2_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_Instruction2AnimationInterfaceFactoryInterfaceArray)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION2_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_Instruction2LayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.int32(l_Instruction2TextAnimationSize * (JR.int32(12 - 1))), l_Instruction2TextAnimationSize)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION2_RECTANGLE_NAME), l_Instruction2LayerInfo])
    end)
  end


  def jm_addInstruction1bTextObjectAnimations(this, p_imageCache) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_Instruction1bTextAnimationSize = (div(JR.int32(20 * 3), 2))
        l_Instruction1bAnimationInterfaceFactoryInterfaceArray = JR.afrom([CustomTextAnimationFactory.jnew("Mobile - Use touch controls", l_Instruction1bTextAnimationSize, AnimationBehaviorFactory.jm_getInstance())])
        l_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = JR.anew(0, nil)
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1B_ANIMATION_NAME), AnimationInterfaceFactoryInterfaceComposite.jnew(l_Instruction1bAnimationInterfaceFactoryInterfaceArray)])
        JR.call(this, :jm_add, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME), BaseAnimationInterfaceFactoryInterfaceComposite.jnew(l_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray)])
        l_Instruction1bLayerInfo = GameRectangle.jnew(JR.call(JR.get(this, :pointFactory), :jm_createXY, [0, 0]), JR.int32(l_Instruction1bTextAnimationSize * (JR.int32(12 - 1))), l_Instruction1bTextAnimationSize)
        JR.call(this, :jm_addRectangle, [JR.get(JR.get(this, :specialAnimationResources), :INSTRUCTION1B_RECTANGLE_NAME), l_Instruction1bLayerInfo])
    end)
  end


  def jm_isLoadingLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if (p_level == JR.call(JR.get(ResourceLoadingLevelFactory.jm_getInstance(), :LOAD_GAME), :jm_getLevel, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_isLoadingLevel, [this, p_level])})
        end
    end)
  end

  def jm_isLoadingLevel(this, a1), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_isLoadingLevel, [this, a1])


  def jm_isFeature(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        if ((JR.call(l_features, :jm_isFeature, [JR.get(GraphicsFeatureFactory.jm_getInstance(), :IMAGE_GRAPHICS)]) &amp;&amp; JR.call(l_features, :jm_isFeature, [JR.get(GraphicsFeatureFactory.jm_getInstance(), :IMAGE_TO_ARRAY_GRAPHICS)])) &amp;&amp; !JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_addRectangles(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end
end



#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify
# package org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

defmodule GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: LazyImageRotationAnimationFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end


  def jnew(p_jarg0, p_jarg1, p_jarg2) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0, p_jarg1, p_jarg2)
    this
  end

  def jinit(this, p_jarg0, p_jarg1, p_jarg2) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        LazyImageRotationAnimationFactory.jinit(this, p_jarg0, p_jarg1, p_jarg2)
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1.jinitfields(this)
    end)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_scaleProperties1 = ScaleProperties.jnew()
        JR.rput(l_scaleProperties1, :shouldScale, JR.get(p_scaleProperties, :shouldScale))
        JR.rput(l_scaleProperties1, :scaleX, JR.divide((JR.get(p_scaleProperties, :scaleX) * 116), 100))
        JR.rput(l_scaleProperties1, :scaleY, JR.divide((JR.get(p_scaleProperties, :scaleY) * 116), 100))
        JR.rput(l_scaleProperties1, :scaleWidth, JR.divide((JR.get(p_scaleProperties, :scaleWidth) * 116), 100))
        JR.rput(l_scaleProperties1, :scaleHeight, JR.divide((JR.get(p_scaleProperties, :scaleHeight) * 116), 100))
        JR.scall(LazyImageRotationAnimationFactory, :jm_setInitialScale, [this, l_scaleProperties1])
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
