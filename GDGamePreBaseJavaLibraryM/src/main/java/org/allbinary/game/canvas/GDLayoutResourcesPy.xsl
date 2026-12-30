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

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#Layout name=Phase1
@java_inherited_overloads
class GD0SpecialAnimationResources(SpecialAnimation):
    instance: GD0SpecialAnimationResources = None
    def _java_defaults(self):
        vars(self).setdefault("INVADER1_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("INVADER1_ANIMATION_NAME", None)
        vars(self).setdefault("INVADER1_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("INVADER1_RECTANGLE_NAME", None)
        vars(self).setdefault("INVADER2_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("INVADER2_ANIMATION_NAME", None)
        vars(self).setdefault("INVADER2_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("INVADER2_RECTANGLE_NAME", None)
        vars(self).setdefault("INVADER3_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("INVADER3_ANIMATION_NAME", None)
        vars(self).setdefault("INVADER3_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("INVADER3_RECTANGLE_NAME", None)
        vars(self).setdefault("SHIP_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("SHIP_ANIMATION_NAME", None)
        vars(self).setdefault("SHIP_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("SHIP_RECTANGLE_NAME", None)
        vars(self).setdefault("BACKGROUND_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("BACKGROUND_ANIMATION_NAME", None)
        vars(self).setdefault("BACKGROUND_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("BACKGROUND_RECTANGLE_NAME", None)
        vars(self).setdefault("BULLET_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("BULLET_ANIMATION_NAME", None)
        vars(self).setdefault("BULLET_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("BULLET_RECTANGLE_NAME", None)
        vars(self).setdefault("LEFT_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("LEFT_ANIMATION_NAME", None)
        vars(self).setdefault("LEFT_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("LEFT_RECTANGLE_NAME", None)
        vars(self).setdefault("RIGHT_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("RIGHT_ANIMATION_NAME", None)
        vars(self).setdefault("RIGHT_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("RIGHT_RECTANGLE_NAME", None)
        vars(self).setdefault("FIRE_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("FIRE_ANIMATION_NAME", None)
        vars(self).setdefault("FIRE_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("FIRE_RECTANGLE_NAME", None)
        vars(self).setdefault("SCORETEXT_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("SCORETEXT_ANIMATION_NAME", None)
        vars(self).setdefault("SCORETEXT_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("SCORETEXT_RECTANGLE_NAME", None)
        vars(self).setdefault("SCORENUM_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("SCORENUM_ANIMATION_NAME", None)
        vars(self).setdefault("SCORENUM_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("SCORENUM_RECTANGLE_NAME", None)
        vars(self).setdefault("UFO_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("UFO_ANIMATION_NAME", None)
        vars(self).setdefault("UFO_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("UFO_RECTANGLE_NAME", None)
        vars(self).setdefault("BOMB_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("BOMB_ANIMATION_NAME", None)
        vars(self).setdefault("BOMB_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("BOMB_RECTANGLE_NAME", None)
        vars(self).setdefault("COUNT_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("COUNT_ANIMATION_NAME", None)
        vars(self).setdefault("COUNT_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("COUNT_RECTANGLE_NAME", None)
        vars(self).setdefault("BOMBTEXTNUM_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("BOMBTEXTNUM_ANIMATION_NAME", None)
        vars(self).setdefault("BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("BOMBTEXTNUM_RECTANGLE_NAME", None)
        vars(self).setdefault("BASE_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("BASE_ANIMATION_NAME", None)
        vars(self).setdefault("BASE_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("BASE_RECTANGLE_NAME", None)

    def _init_fields(self) -&gt; None:
        self.INVADER1_IMAGE_ARRAY_NAME: str = "Invader1_image_array"
        self.INVADER1_ANIMATION_NAME: str = "Invader1_animation"
        self.INVADER1_PROCEDURAL_ANIMATION_NAME: str = "Invader1_procedural_animation"
        self.INVADER1_RECTANGLE_NAME: str = "Invader1_rectangle"
        self.INVADER2_IMAGE_ARRAY_NAME: str = "Invader2_image_array"
        self.INVADER2_ANIMATION_NAME: str = "Invader2_animation"
        self.INVADER2_PROCEDURAL_ANIMATION_NAME: str = "Invader2_procedural_animation"
        self.INVADER2_RECTANGLE_NAME: str = "Invader2_rectangle"
        self.INVADER3_IMAGE_ARRAY_NAME: str = "Invader3_image_array"
        self.INVADER3_ANIMATION_NAME: str = "Invader3_animation"
        self.INVADER3_PROCEDURAL_ANIMATION_NAME: str = "Invader3_procedural_animation"
        self.INVADER3_RECTANGLE_NAME: str = "Invader3_rectangle"
        self.SHIP_IMAGE_ARRAY_NAME: str = "Ship_image_array"
        self.SHIP_ANIMATION_NAME: str = "Ship_animation"
        self.SHIP_PROCEDURAL_ANIMATION_NAME: str = "Ship_procedural_animation"
        self.SHIP_RECTANGLE_NAME: str = "Ship_rectangle"
        self.BACKGROUND_IMAGE_ARRAY_NAME: str = "Background_image_array"
        self.BACKGROUND_ANIMATION_NAME: str = "Background_animation"
        self.BACKGROUND_PROCEDURAL_ANIMATION_NAME: str = "Background_procedural_animation"
        self.BACKGROUND_RECTANGLE_NAME: str = "Background_rectangle"
        self.BULLET_IMAGE_ARRAY_NAME: str = "Bullet_image_array"
        self.BULLET_ANIMATION_NAME: str = "Bullet_animation"
        self.BULLET_PROCEDURAL_ANIMATION_NAME: str = "Bullet_procedural_animation"
        self.BULLET_RECTANGLE_NAME: str = "Bullet_rectangle"
        self.LEFT_IMAGE_ARRAY_NAME: str = "Left_image_array"
        self.LEFT_ANIMATION_NAME: str = "Left_animation"
        self.LEFT_PROCEDURAL_ANIMATION_NAME: str = "Left_procedural_animation"
        self.LEFT_RECTANGLE_NAME: str = "Left_rectangle"
        self.RIGHT_IMAGE_ARRAY_NAME: str = "Right_image_array"
        self.RIGHT_ANIMATION_NAME: str = "Right_animation"
        self.RIGHT_PROCEDURAL_ANIMATION_NAME: str = "Right_procedural_animation"
        self.RIGHT_RECTANGLE_NAME: str = "Right_rectangle"
        self.FIRE_IMAGE_ARRAY_NAME: str = "Fire_image_array"
        self.FIRE_ANIMATION_NAME: str = "Fire_animation"
        self.FIRE_PROCEDURAL_ANIMATION_NAME: str = "Fire_procedural_animation"
        self.FIRE_RECTANGLE_NAME: str = "Fire_rectangle"
        self.SCORETEXT_IMAGE_ARRAY_NAME: str = "ScoreTEXT_image_array"
        self.SCORETEXT_ANIMATION_NAME: str = "ScoreTEXT_animation"
        self.SCORETEXT_PROCEDURAL_ANIMATION_NAME: str = "ScoreTEXT_procedural_animation"
        self.SCORETEXT_RECTANGLE_NAME: str = "ScoreTEXT_rectangle"
        self.SCORENUM_IMAGE_ARRAY_NAME: str = "ScoreNUM_image_array"
        self.SCORENUM_ANIMATION_NAME: str = "ScoreNUM_animation"
        self.SCORENUM_PROCEDURAL_ANIMATION_NAME: str = "ScoreNUM_procedural_animation"
        self.SCORENUM_RECTANGLE_NAME: str = "ScoreNUM_rectangle"
        self.UFO_IMAGE_ARRAY_NAME: str = "UFO_image_array"
        self.UFO_ANIMATION_NAME: str = "UFO_animation"
        self.UFO_PROCEDURAL_ANIMATION_NAME: str = "UFO_procedural_animation"
        self.UFO_RECTANGLE_NAME: str = "UFO_rectangle"
        self.BOMB_IMAGE_ARRAY_NAME: str = "Bomb_image_array"
        self.BOMB_ANIMATION_NAME: str = "Bomb_animation"
        self.BOMB_PROCEDURAL_ANIMATION_NAME: str = "Bomb_procedural_animation"
        self.BOMB_RECTANGLE_NAME: str = "Bomb_rectangle"
        self.COUNT_IMAGE_ARRAY_NAME: str = "Count_image_array"
        self.COUNT_ANIMATION_NAME: str = "Count_animation"
        self.COUNT_PROCEDURAL_ANIMATION_NAME: str = "Count_procedural_animation"
        self.COUNT_RECTANGLE_NAME: str = "Count_rectangle"
        self.BOMBTEXTNUM_IMAGE_ARRAY_NAME: str = "BombTextNUM_image_array"
        self.BOMBTEXTNUM_ANIMATION_NAME: str = "BombTextNUM_animation"
        self.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME: str = "BombTextNUM_procedural_animation"
        self.BOMBTEXTNUM_RECTANGLE_NAME: str = "BombTextNUM_rectangle"
        self.BASE_IMAGE_ARRAY_NAME: str = "Base_image_array"
        self.BASE_ANIMATION_NAME: str = "Base_animation"
        self.BASE_PROCEDURAL_ANIMATION_NAME: str = "Base_procedural_animation"
        self.BASE_RECTANGLE_NAME: str = "Base_rectangle"
    

    @staticmethod
    def getInstance() -&gt; GD0SpecialAnimationResources:
        return GD0SpecialAnimationResources.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior


def _GD0SpecialAnimationResources_instance() -&gt; object:
    return GD0SpecialAnimationResources()

lazy_static(GD0SpecialAnimationResources, "instance", _GD0SpecialAnimationResources_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation


#Layout name=Title
@java_inherited_overloads
class GD1SpecialAnimationResources(SpecialAnimation):
    instance: GD1SpecialAnimationResources = None
    def _java_defaults(self):
        vars(self).setdefault("BACKGROUND_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("BACKGROUND_ANIMATION_NAME", None)
        vars(self).setdefault("BACKGROUND_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("BACKGROUND_RECTANGLE_NAME", None)
        vars(self).setdefault("TITLE_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("TITLE_ANIMATION_NAME", None)
        vars(self).setdefault("TITLE_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("TITLE_RECTANGLE_NAME", None)
        vars(self).setdefault("INSTRUCTION1_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("INSTRUCTION1_ANIMATION_NAME", None)
        vars(self).setdefault("INSTRUCTION1_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("INSTRUCTION1_RECTANGLE_NAME", None)
        vars(self).setdefault("INSTRUCTION2_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("INSTRUCTION2_ANIMATION_NAME", None)
        vars(self).setdefault("INSTRUCTION2_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("INSTRUCTION2_RECTANGLE_NAME", None)
        vars(self).setdefault("INSTRUCTION1B_IMAGE_ARRAY_NAME", None)
        vars(self).setdefault("INSTRUCTION1B_ANIMATION_NAME", None)
        vars(self).setdefault("INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME", None)
        vars(self).setdefault("INSTRUCTION1B_RECTANGLE_NAME", None)

    def _init_fields(self) -&gt; None:
        self.BACKGROUND_IMAGE_ARRAY_NAME: str = "Background_image_array"
        self.BACKGROUND_ANIMATION_NAME: str = "Background_animation"
        self.BACKGROUND_PROCEDURAL_ANIMATION_NAME: str = "Background_procedural_animation"
        self.BACKGROUND_RECTANGLE_NAME: str = "Background_rectangle"
        self.TITLE_IMAGE_ARRAY_NAME: str = "Title_image_array"
        self.TITLE_ANIMATION_NAME: str = "Title_animation"
        self.TITLE_PROCEDURAL_ANIMATION_NAME: str = "Title_procedural_animation"
        self.TITLE_RECTANGLE_NAME: str = "Title_rectangle"
        self.INSTRUCTION1_IMAGE_ARRAY_NAME: str = "Instruction1_image_array"
        self.INSTRUCTION1_ANIMATION_NAME: str = "Instruction1_animation"
        self.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME: str = "Instruction1_procedural_animation"
        self.INSTRUCTION1_RECTANGLE_NAME: str = "Instruction1_rectangle"
        self.INSTRUCTION2_IMAGE_ARRAY_NAME: str = "Instruction2_image_array"
        self.INSTRUCTION2_ANIMATION_NAME: str = "Instruction2_animation"
        self.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME: str = "Instruction2_procedural_animation"
        self.INSTRUCTION2_RECTANGLE_NAME: str = "Instruction2_rectangle"
        self.INSTRUCTION1B_IMAGE_ARRAY_NAME: str = "Instruction1b_image_array"
        self.INSTRUCTION1B_ANIMATION_NAME: str = "Instruction1b_animation"
        self.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME: str = "Instruction1b_procedural_animation"
        self.INSTRUCTION1B_RECTANGLE_NAME: str = "Instruction1b_rectangle"
    

    @staticmethod
    def getInstance() -&gt; GD1SpecialAnimationResources:
        return GD1SpecialAnimationResources.instance
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.animation.AnimationBehavior import AnimationBehavior
        super().__init__(AnimationBehavior.getInstance())
        __class__._init_fields(self)
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior


def _GD1SpecialAnimationResources_instance() -&gt; object:
    return GD1SpecialAnimationResources()

lazy_static(GD1SpecialAnimationResources, "instance", _GD1SpecialAnimationResources_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
