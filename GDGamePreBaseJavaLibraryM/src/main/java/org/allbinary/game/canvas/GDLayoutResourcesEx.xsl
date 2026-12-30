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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#Layout name=Phase1
defmodule GD0SpecialAnimationResources do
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
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(GD0SpecialAnimationResources.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :INVADER1_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :INVADER1_ANIMATION_NAME, nil)
    JR.put(this, :INVADER1_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :INVADER1_RECTANGLE_NAME, nil)
    JR.put(this, :INVADER2_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :INVADER2_ANIMATION_NAME, nil)
    JR.put(this, :INVADER2_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :INVADER2_RECTANGLE_NAME, nil)
    JR.put(this, :INVADER3_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :INVADER3_ANIMATION_NAME, nil)
    JR.put(this, :INVADER3_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :INVADER3_RECTANGLE_NAME, nil)
    JR.put(this, :SHIP_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :SHIP_ANIMATION_NAME, nil)
    JR.put(this, :SHIP_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :SHIP_RECTANGLE_NAME, nil)
    JR.put(this, :BACKGROUND_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :BACKGROUND_ANIMATION_NAME, nil)
    JR.put(this, :BACKGROUND_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :BACKGROUND_RECTANGLE_NAME, nil)
    JR.put(this, :BULLET_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :BULLET_ANIMATION_NAME, nil)
    JR.put(this, :BULLET_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :BULLET_RECTANGLE_NAME, nil)
    JR.put(this, :LEFT_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :LEFT_ANIMATION_NAME, nil)
    JR.put(this, :LEFT_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :LEFT_RECTANGLE_NAME, nil)
    JR.put(this, :RIGHT_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :RIGHT_ANIMATION_NAME, nil)
    JR.put(this, :RIGHT_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :RIGHT_RECTANGLE_NAME, nil)
    JR.put(this, :FIRE_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :FIRE_ANIMATION_NAME, nil)
    JR.put(this, :FIRE_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :FIRE_RECTANGLE_NAME, nil)
    JR.put(this, :SCORETEXT_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :SCORETEXT_ANIMATION_NAME, nil)
    JR.put(this, :SCORETEXT_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :SCORETEXT_RECTANGLE_NAME, nil)
    JR.put(this, :SCORENUM_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :SCORENUM_ANIMATION_NAME, nil)
    JR.put(this, :SCORENUM_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :SCORENUM_RECTANGLE_NAME, nil)
    JR.put(this, :UFO_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :UFO_ANIMATION_NAME, nil)
    JR.put(this, :UFO_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :UFO_RECTANGLE_NAME, nil)
    JR.put(this, :BOMB_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :BOMB_ANIMATION_NAME, nil)
    JR.put(this, :BOMB_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :BOMB_RECTANGLE_NAME, nil)
    JR.put(this, :COUNT_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :COUNT_ANIMATION_NAME, nil)
    JR.put(this, :COUNT_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :COUNT_RECTANGLE_NAME, nil)
    JR.put(this, :BOMBTEXTNUM_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :BOMBTEXTNUM_ANIMATION_NAME, nil)
    JR.put(this, :BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :BOMBTEXTNUM_RECTANGLE_NAME, nil)
    JR.put(this, :BASE_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :BASE_ANIMATION_NAME, nil)
    JR.put(this, :BASE_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :BASE_RECTANGLE_NAME, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :INVADER1_IMAGE_ARRAY_NAME, "Invader1_image_array")
        JR.rput(this, :INVADER1_ANIMATION_NAME, "Invader1_animation")
        JR.rput(this, :INVADER1_PROCEDURAL_ANIMATION_NAME, "Invader1_procedural_animation")
        JR.rput(this, :INVADER1_RECTANGLE_NAME, "Invader1_rectangle")
        JR.rput(this, :INVADER2_IMAGE_ARRAY_NAME, "Invader2_image_array")
        JR.rput(this, :INVADER2_ANIMATION_NAME, "Invader2_animation")
        JR.rput(this, :INVADER2_PROCEDURAL_ANIMATION_NAME, "Invader2_procedural_animation")
        JR.rput(this, :INVADER2_RECTANGLE_NAME, "Invader2_rectangle")
        JR.rput(this, :INVADER3_IMAGE_ARRAY_NAME, "Invader3_image_array")
        JR.rput(this, :INVADER3_ANIMATION_NAME, "Invader3_animation")
        JR.rput(this, :INVADER3_PROCEDURAL_ANIMATION_NAME, "Invader3_procedural_animation")
        JR.rput(this, :INVADER3_RECTANGLE_NAME, "Invader3_rectangle")
        JR.rput(this, :SHIP_IMAGE_ARRAY_NAME, "Ship_image_array")
        JR.rput(this, :SHIP_ANIMATION_NAME, "Ship_animation")
        JR.rput(this, :SHIP_PROCEDURAL_ANIMATION_NAME, "Ship_procedural_animation")
        JR.rput(this, :SHIP_RECTANGLE_NAME, "Ship_rectangle")
        JR.rput(this, :BACKGROUND_IMAGE_ARRAY_NAME, "Background_image_array")
        JR.rput(this, :BACKGROUND_ANIMATION_NAME, "Background_animation")
        JR.rput(this, :BACKGROUND_PROCEDURAL_ANIMATION_NAME, "Background_procedural_animation")
        JR.rput(this, :BACKGROUND_RECTANGLE_NAME, "Background_rectangle")
        JR.rput(this, :BULLET_IMAGE_ARRAY_NAME, "Bullet_image_array")
        JR.rput(this, :BULLET_ANIMATION_NAME, "Bullet_animation")
        JR.rput(this, :BULLET_PROCEDURAL_ANIMATION_NAME, "Bullet_procedural_animation")
        JR.rput(this, :BULLET_RECTANGLE_NAME, "Bullet_rectangle")
        JR.rput(this, :LEFT_IMAGE_ARRAY_NAME, "Left_image_array")
        JR.rput(this, :LEFT_ANIMATION_NAME, "Left_animation")
        JR.rput(this, :LEFT_PROCEDURAL_ANIMATION_NAME, "Left_procedural_animation")
        JR.rput(this, :LEFT_RECTANGLE_NAME, "Left_rectangle")
        JR.rput(this, :RIGHT_IMAGE_ARRAY_NAME, "Right_image_array")
        JR.rput(this, :RIGHT_ANIMATION_NAME, "Right_animation")
        JR.rput(this, :RIGHT_PROCEDURAL_ANIMATION_NAME, "Right_procedural_animation")
        JR.rput(this, :RIGHT_RECTANGLE_NAME, "Right_rectangle")
        JR.rput(this, :FIRE_IMAGE_ARRAY_NAME, "Fire_image_array")
        JR.rput(this, :FIRE_ANIMATION_NAME, "Fire_animation")
        JR.rput(this, :FIRE_PROCEDURAL_ANIMATION_NAME, "Fire_procedural_animation")
        JR.rput(this, :FIRE_RECTANGLE_NAME, "Fire_rectangle")
        JR.rput(this, :SCORETEXT_IMAGE_ARRAY_NAME, "ScoreTEXT_image_array")
        JR.rput(this, :SCORETEXT_ANIMATION_NAME, "ScoreTEXT_animation")
        JR.rput(this, :SCORETEXT_PROCEDURAL_ANIMATION_NAME, "ScoreTEXT_procedural_animation")
        JR.rput(this, :SCORETEXT_RECTANGLE_NAME, "ScoreTEXT_rectangle")
        JR.rput(this, :SCORENUM_IMAGE_ARRAY_NAME, "ScoreNUM_image_array")
        JR.rput(this, :SCORENUM_ANIMATION_NAME, "ScoreNUM_animation")
        JR.rput(this, :SCORENUM_PROCEDURAL_ANIMATION_NAME, "ScoreNUM_procedural_animation")
        JR.rput(this, :SCORENUM_RECTANGLE_NAME, "ScoreNUM_rectangle")
        JR.rput(this, :UFO_IMAGE_ARRAY_NAME, "UFO_image_array")
        JR.rput(this, :UFO_ANIMATION_NAME, "UFO_animation")
        JR.rput(this, :UFO_PROCEDURAL_ANIMATION_NAME, "UFO_procedural_animation")
        JR.rput(this, :UFO_RECTANGLE_NAME, "UFO_rectangle")
        JR.rput(this, :BOMB_IMAGE_ARRAY_NAME, "Bomb_image_array")
        JR.rput(this, :BOMB_ANIMATION_NAME, "Bomb_animation")
        JR.rput(this, :BOMB_PROCEDURAL_ANIMATION_NAME, "Bomb_procedural_animation")
        JR.rput(this, :BOMB_RECTANGLE_NAME, "Bomb_rectangle")
        JR.rput(this, :COUNT_IMAGE_ARRAY_NAME, "Count_image_array")
        JR.rput(this, :COUNT_ANIMATION_NAME, "Count_animation")
        JR.rput(this, :COUNT_PROCEDURAL_ANIMATION_NAME, "Count_procedural_animation")
        JR.rput(this, :COUNT_RECTANGLE_NAME, "Count_rectangle")
        JR.rput(this, :BOMBTEXTNUM_IMAGE_ARRAY_NAME, "BombTextNUM_image_array")
        JR.rput(this, :BOMBTEXTNUM_ANIMATION_NAME, "BombTextNUM_animation")
        JR.rput(this, :BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME, "BombTextNUM_procedural_animation")
        JR.rput(this, :BOMBTEXTNUM_RECTANGLE_NAME, "BombTextNUM_rectangle")
        JR.rput(this, :BASE_IMAGE_ARRAY_NAME, "Base_image_array")
        JR.rput(this, :BASE_ANIMATION_NAME, "Base_animation")
        JR.rput(this, :BASE_PROCEDURAL_ANIMATION_NAME, "Base_procedural_animation")
        JR.rput(this, :BASE_RECTANGLE_NAME, "Base_rectangle")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD0SpecialAnimationResources.jstatic_instance()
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
        GD0SpecialAnimationResources.jinitfields(this)
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#Layout name=Title
defmodule GD1SpecialAnimationResources do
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
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(GD1SpecialAnimationResources.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :BACKGROUND_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :BACKGROUND_ANIMATION_NAME, nil)
    JR.put(this, :BACKGROUND_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :BACKGROUND_RECTANGLE_NAME, nil)
    JR.put(this, :TITLE_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :TITLE_ANIMATION_NAME, nil)
    JR.put(this, :TITLE_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :TITLE_RECTANGLE_NAME, nil)
    JR.put(this, :INSTRUCTION1_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :INSTRUCTION1_ANIMATION_NAME, nil)
    JR.put(this, :INSTRUCTION1_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :INSTRUCTION1_RECTANGLE_NAME, nil)
    JR.put(this, :INSTRUCTION2_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :INSTRUCTION2_ANIMATION_NAME, nil)
    JR.put(this, :INSTRUCTION2_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :INSTRUCTION2_RECTANGLE_NAME, nil)
    JR.put(this, :INSTRUCTION1B_IMAGE_ARRAY_NAME, nil)
    JR.put(this, :INSTRUCTION1B_ANIMATION_NAME, nil)
    JR.put(this, :INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME, nil)
    JR.put(this, :INSTRUCTION1B_RECTANGLE_NAME, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :BACKGROUND_IMAGE_ARRAY_NAME, "Background_image_array")
        JR.rput(this, :BACKGROUND_ANIMATION_NAME, "Background_animation")
        JR.rput(this, :BACKGROUND_PROCEDURAL_ANIMATION_NAME, "Background_procedural_animation")
        JR.rput(this, :BACKGROUND_RECTANGLE_NAME, "Background_rectangle")
        JR.rput(this, :TITLE_IMAGE_ARRAY_NAME, "Title_image_array")
        JR.rput(this, :TITLE_ANIMATION_NAME, "Title_animation")
        JR.rput(this, :TITLE_PROCEDURAL_ANIMATION_NAME, "Title_procedural_animation")
        JR.rput(this, :TITLE_RECTANGLE_NAME, "Title_rectangle")
        JR.rput(this, :INSTRUCTION1_IMAGE_ARRAY_NAME, "Instruction1_image_array")
        JR.rput(this, :INSTRUCTION1_ANIMATION_NAME, "Instruction1_animation")
        JR.rput(this, :INSTRUCTION1_PROCEDURAL_ANIMATION_NAME, "Instruction1_procedural_animation")
        JR.rput(this, :INSTRUCTION1_RECTANGLE_NAME, "Instruction1_rectangle")
        JR.rput(this, :INSTRUCTION2_IMAGE_ARRAY_NAME, "Instruction2_image_array")
        JR.rput(this, :INSTRUCTION2_ANIMATION_NAME, "Instruction2_animation")
        JR.rput(this, :INSTRUCTION2_PROCEDURAL_ANIMATION_NAME, "Instruction2_procedural_animation")
        JR.rput(this, :INSTRUCTION2_RECTANGLE_NAME, "Instruction2_rectangle")
        JR.rput(this, :INSTRUCTION1B_IMAGE_ARRAY_NAME, "Instruction1b_image_array")
        JR.rput(this, :INSTRUCTION1B_ANIMATION_NAME, "Instruction1b_animation")
        JR.rput(this, :INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME, "Instruction1b_procedural_animation")
        JR.rput(this, :INSTRUCTION1B_RECTANGLE_NAME, "Instruction1b_rectangle")
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD1SpecialAnimationResources.jstatic_instance()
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
        GD1SpecialAnimationResources.jinitfields(this)
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
