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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#Layout name=Phase1
defmodule GD0SpecialAnimationTouchImageResources do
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
    JR.put(this, :animationInterfaceFactoryInterfaceFactory, nil)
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
        JR.rput(this, :animationInterfaceFactoryInterfaceFactory, GD0SpecialAnimationResources.jm_getInstance())
    nil
  end


  def jm_getInstanceOrCreate() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0SpecialAnimationTouchImageResources.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0SpecialAnimationTouchImageResources.jstatic_set_instance(GD0SpecialAnimationTouchImageResources.jnew())
        end
        throw({:jreturn, GD0SpecialAnimationTouchImageResources.jstatic_instance()})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD0SpecialAnimationTouchImageResources.jstatic_instance()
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
        GD0SpecialAnimationTouchImageResources.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_pointFactory = PointFactory.jm_getInstance()
        l_hashTable = JR.call(JR.get(this, :imageCache), :jm_getHashtableP, [])
        l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
        l_scaleLayout = 1
        l_scaleTouchButtons = 1.0
        JR.lset(f, :size, 0)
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
        (jloop_n67994 = fn jloop_n67994, l_index -&gt;
          if (l_index &lt; l_size) do
            JR.lset(f, :image, JR.aget(p_imageArray, l_index))
            if ((JR.call(JR.lget(f, :image), :jm_getWidth, []) &gt; JR.call(JR.lget(f, :image), :jm_getHeight, [])) &amp;&amp; (JR.jrem(JR.call(JR.lget(f, :image), :jm_getWidth, []), JR.call(JR.lget(f, :image), :jm_getHeight, [])) != 0)) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_appendint, [l_index]), :jm_append, [p_name]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :image), :jm_getWidth, []))]), :jm_append, [JR.get(l_commonSeps, :COLON)]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :image), :jm_getHeight, []))]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.exception("Exception", "")])
            end
            jloop_n67994.(jloop_n67994, JR.int32(l_index + 1))
          end
        end
        jloop_n67994.(jloop_n67994, 0))
    end)
  end

  def jm_validateSprites(this, a1, a2, a3), do: JR.scall(SpecialAnimation, :jm_validateSprites, [this, a1, a2, a3])
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#Layout name=Title
defmodule GD1SpecialAnimationTouchImageResources do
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
    JR.put(this, :animationInterfaceFactoryInterfaceFactory, nil)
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
        JR.rput(this, :animationInterfaceFactoryInterfaceFactory, GD1SpecialAnimationResources.jm_getInstance())
    nil
  end


  def jm_getInstanceOrCreate() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1SpecialAnimationTouchImageResources.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1SpecialAnimationTouchImageResources.jstatic_set_instance(GD1SpecialAnimationTouchImageResources.jnew())
        end
        throw({:jreturn, GD1SpecialAnimationTouchImageResources.jstatic_instance()})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD1SpecialAnimationTouchImageResources.jstatic_instance()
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
        GD1SpecialAnimationTouchImageResources.jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        l_pointFactory = PointFactory.jm_getInstance()
        l_hashTable = JR.call(JR.get(this, :imageCache), :jm_getHashtableP, [])
        l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
        l_scaleLayout = 1
        l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
        JR.lset(f, :size, 0)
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
        (jloop_n67809 = fn jloop_n67809, l_index -&gt;
          if (l_index &lt; l_size) do
            JR.lset(f, :image, JR.aget(p_imageArray, l_index))
            if ((JR.call(JR.lget(f, :image), :jm_getWidth, []) &gt; JR.call(JR.lget(f, :image), :jm_getHeight, [])) &amp;&amp; (JR.jrem(JR.call(JR.lget(f, :image), :jm_getWidth, []), JR.call(JR.lget(f, :image), :jm_getHeight, [])) != 0)) do
                JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_appendint, [l_index]), :jm_append, [p_name]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :image), :jm_getWidth, []))]), :jm_append, [JR.get(l_commonSeps, :COLON)]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :image), :jm_getHeight, []))]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.exception("Exception", "")])
            end
            jloop_n67809.(jloop_n67809, JR.int32(l_index + 1))
          end
        end
        jloop_n67809.(jloop_n67809, 0))
    end)
  end

  def jm_validateSprites(this, a1, a2, a3), do: JR.scall(SpecialAnimation, :jm_validateSprites, [this, a1, a2, a3])
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
