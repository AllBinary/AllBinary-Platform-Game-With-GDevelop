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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
# Generated Code Do Not Modify
# package org.allbinary.animation.image

defmodule GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseResourceAnimationInterfaceFactoryInterfaceFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :pointFactory, nil)
    JR.put(this, :specialAnimationResources, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :halfScale, 0.0)
    JR.put(this, :scaleTouchButtons, 0.0)
    JR.put(this, :animationScale, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :specialAnimationResources, GD0SpecialAnimationResources.jm_getInstance())
        JR.put(this, :scale, JR.get(GD0LayoutUtil.jm_getInstance(), :scale))
        JR.put(this, :halfScale, JR.f32(((JR.get(this, :scale)) / 2.0)))
        JR.put(this, :scaleTouchButtons, 1.0)
        JR.put(this, :animationScale, 1)
    nil
  end


  def jnew(p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable)
    this
  end

  def jinit(this, p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit(this, "Game Image Animations", p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable)
        GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinitfields(this)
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
            l_NaN = 0
            l_angleIncrement = 1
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


  def jm_isLoadingLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if (p_level == 1) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end

  def jm_isLoadingLevel(this, a1), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_isLoadingLevel, [this, a1])


  def jm_isFeature(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        l_graphicsFeatureFactory = GraphicsFeatureFactory.jm_getInstance()
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        if (((JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :IMAGE_GRAPHICS)]) &amp;&amp; JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :IMAGE_TO_ARRAY_GRAPHICS)])) &amp;&amp; JR.call(l_features, :jm_isDefault, [JR.get(l_openGLFeatureFactory, :OPENGL)])) &amp;&amp; ((JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_2D_AND_3D)]) || JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_3D)])))) do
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


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify
# package org.allbinary.animation.image

defmodule GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseResourceAnimationInterfaceFactoryInterfaceFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :pointFactory, nil)
    JR.put(this, :specialAnimationResources, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :halfScale, 0.0)
    JR.put(this, :scaleTouchButtons, 0.0)
    JR.put(this, :animationScale, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :specialAnimationResources, GD1SpecialAnimationResources.jm_getInstance())
        JR.put(this, :scale, JR.get(GD1LayoutUtil.jm_getInstance(), :scale))
        JR.put(this, :halfScale, JR.f32(((JR.get(this, :scale)) / 2.0)))
        JR.put(this, :scaleTouchButtons, JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0]))
        JR.put(this, :animationScale, 1)
    nil
  end


  def jnew(p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable)
    this
  end

  def jinit(this, p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit(this, "Game Image Animations", p_hashtable, p_rectangleHashtable, p_rectangleArrayHashtable)
        GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinitfields(this)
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
            l_NaN = 0
            l_angleIncrement = 1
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


  def jm_isLoadingLevel(this, p_level) when is_integer(p_level) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if (p_level == 1) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end

  def jm_isLoadingLevel(this, a1), do: JR.scall(BaseResourceAnimationInterfaceFactoryInterfaceFactory, :jm_isLoadingLevel, [this, a1])


  def jm_isFeature(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        l_graphicsFeatureFactory = GraphicsFeatureFactory.jm_getInstance()
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        if (((JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :IMAGE_GRAPHICS)]) &amp;&amp; JR.call(l_features, :jm_isFeature, [JR.get(l_graphicsFeatureFactory, :IMAGE_TO_ARRAY_GRAPHICS)])) &amp;&amp; JR.call(l_features, :jm_isDefault, [JR.get(l_openGLFeatureFactory, :OPENGL)])) &amp;&amp; ((JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_2D_AND_3D)]) || JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_3D)])))) do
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


</xsl:text>
</xsl:template>
</xsl:stylesheet>
