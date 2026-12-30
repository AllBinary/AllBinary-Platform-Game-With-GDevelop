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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>//instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//Layout name=Phase1
pub struct GD0SpecialAnimationResources {
    pub base: SpecialAnimation,
    pub INVADER1_IMAGE_ARRAY_NAME: String,
    pub INVADER1_ANIMATION_NAME: String,
    pub INVADER1_PROCEDURAL_ANIMATION_NAME: String,
    pub INVADER1_RECTANGLE_NAME: String,
    pub INVADER2_IMAGE_ARRAY_NAME: String,
    pub INVADER2_ANIMATION_NAME: String,
    pub INVADER2_PROCEDURAL_ANIMATION_NAME: String,
    pub INVADER2_RECTANGLE_NAME: String,
    pub INVADER3_IMAGE_ARRAY_NAME: String,
    pub INVADER3_ANIMATION_NAME: String,
    pub INVADER3_PROCEDURAL_ANIMATION_NAME: String,
    pub INVADER3_RECTANGLE_NAME: String,
    pub SHIP_IMAGE_ARRAY_NAME: String,
    pub SHIP_ANIMATION_NAME: String,
    pub SHIP_PROCEDURAL_ANIMATION_NAME: String,
    pub SHIP_RECTANGLE_NAME: String,
    pub BACKGROUND_IMAGE_ARRAY_NAME: String,
    pub BACKGROUND_ANIMATION_NAME: String,
    pub BACKGROUND_PROCEDURAL_ANIMATION_NAME: String,
    pub BACKGROUND_RECTANGLE_NAME: String,
    pub BULLET_IMAGE_ARRAY_NAME: String,
    pub BULLET_ANIMATION_NAME: String,
    pub BULLET_PROCEDURAL_ANIMATION_NAME: String,
    pub BULLET_RECTANGLE_NAME: String,
    pub LEFT_IMAGE_ARRAY_NAME: String,
    pub LEFT_ANIMATION_NAME: String,
    pub LEFT_PROCEDURAL_ANIMATION_NAME: String,
    pub LEFT_RECTANGLE_NAME: String,
    pub RIGHT_IMAGE_ARRAY_NAME: String,
    pub RIGHT_ANIMATION_NAME: String,
    pub RIGHT_PROCEDURAL_ANIMATION_NAME: String,
    pub RIGHT_RECTANGLE_NAME: String,
    pub FIRE_IMAGE_ARRAY_NAME: String,
    pub FIRE_ANIMATION_NAME: String,
    pub FIRE_PROCEDURAL_ANIMATION_NAME: String,
    pub FIRE_RECTANGLE_NAME: String,
    pub SCORETEXT_IMAGE_ARRAY_NAME: String,
    pub SCORETEXT_ANIMATION_NAME: String,
    pub SCORETEXT_PROCEDURAL_ANIMATION_NAME: String,
    pub SCORETEXT_RECTANGLE_NAME: String,
    pub SCORENUM_IMAGE_ARRAY_NAME: String,
    pub SCORENUM_ANIMATION_NAME: String,
    pub SCORENUM_PROCEDURAL_ANIMATION_NAME: String,
    pub SCORENUM_RECTANGLE_NAME: String,
    pub UFO_IMAGE_ARRAY_NAME: String,
    pub UFO_ANIMATION_NAME: String,
    pub UFO_PROCEDURAL_ANIMATION_NAME: String,
    pub UFO_RECTANGLE_NAME: String,
    pub BOMB_IMAGE_ARRAY_NAME: String,
    pub BOMB_ANIMATION_NAME: String,
    pub BOMB_PROCEDURAL_ANIMATION_NAME: String,
    pub BOMB_RECTANGLE_NAME: String,
    pub COUNT_IMAGE_ARRAY_NAME: String,
    pub COUNT_ANIMATION_NAME: String,
    pub COUNT_PROCEDURAL_ANIMATION_NAME: String,
    pub COUNT_RECTANGLE_NAME: String,
    pub BOMBTEXTNUM_IMAGE_ARRAY_NAME: String,
    pub BOMBTEXTNUM_ANIMATION_NAME: String,
    pub BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME: String,
    pub BOMBTEXTNUM_RECTANGLE_NAME: String,
    pub BASE_IMAGE_ARRAY_NAME: String,
    pub BASE_ANIMATION_NAME: String,
    pub BASE_PROCEDURAL_ANIMATION_NAME: String,
    pub BASE_RECTANGLE_NAME: String,
}

pub static GD0SpecialAnimationResources_instance: crate::JavaStatic&lt;Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationResources&gt;&gt;&gt;&gt; = crate::JavaStatic::new(|| GD0SpecialAnimationResources::new());

impl GD0SpecialAnimationResources {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD0SpecialAnimationResources&gt;&gt;&gt; {
        return GD0SpecialAnimationResources_instance.with(Clone::clone).clone();
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
            INVADER1_IMAGE_ARRAY_NAME: String::new(),
            INVADER1_ANIMATION_NAME: String::new(),
            INVADER1_PROCEDURAL_ANIMATION_NAME: String::new(),
            INVADER1_RECTANGLE_NAME: String::new(),
            INVADER2_IMAGE_ARRAY_NAME: String::new(),
            INVADER2_ANIMATION_NAME: String::new(),
            INVADER2_PROCEDURAL_ANIMATION_NAME: String::new(),
            INVADER2_RECTANGLE_NAME: String::new(),
            INVADER3_IMAGE_ARRAY_NAME: String::new(),
            INVADER3_ANIMATION_NAME: String::new(),
            INVADER3_PROCEDURAL_ANIMATION_NAME: String::new(),
            INVADER3_RECTANGLE_NAME: String::new(),
            SHIP_IMAGE_ARRAY_NAME: String::new(),
            SHIP_ANIMATION_NAME: String::new(),
            SHIP_PROCEDURAL_ANIMATION_NAME: String::new(),
            SHIP_RECTANGLE_NAME: String::new(),
            BACKGROUND_IMAGE_ARRAY_NAME: String::new(),
            BACKGROUND_ANIMATION_NAME: String::new(),
            BACKGROUND_PROCEDURAL_ANIMATION_NAME: String::new(),
            BACKGROUND_RECTANGLE_NAME: String::new(),
            BULLET_IMAGE_ARRAY_NAME: String::new(),
            BULLET_ANIMATION_NAME: String::new(),
            BULLET_PROCEDURAL_ANIMATION_NAME: String::new(),
            BULLET_RECTANGLE_NAME: String::new(),
            LEFT_IMAGE_ARRAY_NAME: String::new(),
            LEFT_ANIMATION_NAME: String::new(),
            LEFT_PROCEDURAL_ANIMATION_NAME: String::new(),
            LEFT_RECTANGLE_NAME: String::new(),
            RIGHT_IMAGE_ARRAY_NAME: String::new(),
            RIGHT_ANIMATION_NAME: String::new(),
            RIGHT_PROCEDURAL_ANIMATION_NAME: String::new(),
            RIGHT_RECTANGLE_NAME: String::new(),
            FIRE_IMAGE_ARRAY_NAME: String::new(),
            FIRE_ANIMATION_NAME: String::new(),
            FIRE_PROCEDURAL_ANIMATION_NAME: String::new(),
            FIRE_RECTANGLE_NAME: String::new(),
            SCORETEXT_IMAGE_ARRAY_NAME: String::new(),
            SCORETEXT_ANIMATION_NAME: String::new(),
            SCORETEXT_PROCEDURAL_ANIMATION_NAME: String::new(),
            SCORETEXT_RECTANGLE_NAME: String::new(),
            SCORENUM_IMAGE_ARRAY_NAME: String::new(),
            SCORENUM_ANIMATION_NAME: String::new(),
            SCORENUM_PROCEDURAL_ANIMATION_NAME: String::new(),
            SCORENUM_RECTANGLE_NAME: String::new(),
            UFO_IMAGE_ARRAY_NAME: String::new(),
            UFO_ANIMATION_NAME: String::new(),
            UFO_PROCEDURAL_ANIMATION_NAME: String::new(),
            UFO_RECTANGLE_NAME: String::new(),
            BOMB_IMAGE_ARRAY_NAME: String::new(),
            BOMB_ANIMATION_NAME: String::new(),
            BOMB_PROCEDURAL_ANIMATION_NAME: String::new(),
            BOMB_RECTANGLE_NAME: String::new(),
            COUNT_IMAGE_ARRAY_NAME: String::new(),
            COUNT_ANIMATION_NAME: String::new(),
            COUNT_PROCEDURAL_ANIMATION_NAME: String::new(),
            COUNT_RECTANGLE_NAME: String::new(),
            BOMBTEXTNUM_IMAGE_ARRAY_NAME: String::new(),
            BOMBTEXTNUM_ANIMATION_NAME: String::new(),
            BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME: String::new(),
            BOMBTEXTNUM_RECTANGLE_NAME: String::new(),
            BASE_IMAGE_ARRAY_NAME: String::new(),
            BASE_ANIMATION_NAME: String::new(),
            BASE_PROCEDURAL_ANIMATION_NAME: String::new(),
            BASE_RECTANGLE_NAME: String::new(),
        };
        this.INVADER1_IMAGE_ARRAY_NAME = String::from("Invader1_image_array");
        this.INVADER1_ANIMATION_NAME = String::from("Invader1_animation");
        this.INVADER1_PROCEDURAL_ANIMATION_NAME = String::from("Invader1_procedural_animation");
        this.INVADER1_RECTANGLE_NAME = String::from("Invader1_rectangle");
        this.INVADER2_IMAGE_ARRAY_NAME = String::from("Invader2_image_array");
        this.INVADER2_ANIMATION_NAME = String::from("Invader2_animation");
        this.INVADER2_PROCEDURAL_ANIMATION_NAME = String::from("Invader2_procedural_animation");
        this.INVADER2_RECTANGLE_NAME = String::from("Invader2_rectangle");
        this.INVADER3_IMAGE_ARRAY_NAME = String::from("Invader3_image_array");
        this.INVADER3_ANIMATION_NAME = String::from("Invader3_animation");
        this.INVADER3_PROCEDURAL_ANIMATION_NAME = String::from("Invader3_procedural_animation");
        this.INVADER3_RECTANGLE_NAME = String::from("Invader3_rectangle");
        this.SHIP_IMAGE_ARRAY_NAME = String::from("Ship_image_array");
        this.SHIP_ANIMATION_NAME = String::from("Ship_animation");
        this.SHIP_PROCEDURAL_ANIMATION_NAME = String::from("Ship_procedural_animation");
        this.SHIP_RECTANGLE_NAME = String::from("Ship_rectangle");
        this.BACKGROUND_IMAGE_ARRAY_NAME = String::from("Background_image_array");
        this.BACKGROUND_ANIMATION_NAME = String::from("Background_animation");
        this.BACKGROUND_PROCEDURAL_ANIMATION_NAME = String::from("Background_procedural_animation");
        this.BACKGROUND_RECTANGLE_NAME = String::from("Background_rectangle");
        this.BULLET_IMAGE_ARRAY_NAME = String::from("Bullet_image_array");
        this.BULLET_ANIMATION_NAME = String::from("Bullet_animation");
        this.BULLET_PROCEDURAL_ANIMATION_NAME = String::from("Bullet_procedural_animation");
        this.BULLET_RECTANGLE_NAME = String::from("Bullet_rectangle");
        this.LEFT_IMAGE_ARRAY_NAME = String::from("Left_image_array");
        this.LEFT_ANIMATION_NAME = String::from("Left_animation");
        this.LEFT_PROCEDURAL_ANIMATION_NAME = String::from("Left_procedural_animation");
        this.LEFT_RECTANGLE_NAME = String::from("Left_rectangle");
        this.RIGHT_IMAGE_ARRAY_NAME = String::from("Right_image_array");
        this.RIGHT_ANIMATION_NAME = String::from("Right_animation");
        this.RIGHT_PROCEDURAL_ANIMATION_NAME = String::from("Right_procedural_animation");
        this.RIGHT_RECTANGLE_NAME = String::from("Right_rectangle");
        this.FIRE_IMAGE_ARRAY_NAME = String::from("Fire_image_array");
        this.FIRE_ANIMATION_NAME = String::from("Fire_animation");
        this.FIRE_PROCEDURAL_ANIMATION_NAME = String::from("Fire_procedural_animation");
        this.FIRE_RECTANGLE_NAME = String::from("Fire_rectangle");
        this.SCORETEXT_IMAGE_ARRAY_NAME = String::from("ScoreTEXT_image_array");
        this.SCORETEXT_ANIMATION_NAME = String::from("ScoreTEXT_animation");
        this.SCORETEXT_PROCEDURAL_ANIMATION_NAME = String::from("ScoreTEXT_procedural_animation");
        this.SCORETEXT_RECTANGLE_NAME = String::from("ScoreTEXT_rectangle");
        this.SCORENUM_IMAGE_ARRAY_NAME = String::from("ScoreNUM_image_array");
        this.SCORENUM_ANIMATION_NAME = String::from("ScoreNUM_animation");
        this.SCORENUM_PROCEDURAL_ANIMATION_NAME = String::from("ScoreNUM_procedural_animation");
        this.SCORENUM_RECTANGLE_NAME = String::from("ScoreNUM_rectangle");
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        this.UFO_IMAGE_ARRAY_NAME = String::from("UFO_image_array");
        this.UFO_ANIMATION_NAME = String::from("UFO_animation");
        this.UFO_PROCEDURAL_ANIMATION_NAME = String::from("UFO_procedural_animation");
        this.UFO_RECTANGLE_NAME = String::from("UFO_rectangle");
        this.BOMB_IMAGE_ARRAY_NAME = String::from("Bomb_image_array");
        this.BOMB_ANIMATION_NAME = String::from("Bomb_animation");
        this.BOMB_PROCEDURAL_ANIMATION_NAME = String::from("Bomb_procedural_animation");
        this.BOMB_RECTANGLE_NAME = String::from("Bomb_rectangle");
        this.COUNT_IMAGE_ARRAY_NAME = String::from("Count_image_array");
        this.COUNT_ANIMATION_NAME = String::from("Count_animation");
        this.COUNT_PROCEDURAL_ANIMATION_NAME = String::from("Count_procedural_animation");
        this.COUNT_RECTANGLE_NAME = String::from("Count_rectangle");
        this.BOMBTEXTNUM_IMAGE_ARRAY_NAME = String::from("BombTextNUM_image_array");
        this.BOMBTEXTNUM_ANIMATION_NAME = String::from("BombTextNUM_animation");
        this.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME = String::from("BombTextNUM_procedural_animation");
        this.BOMBTEXTNUM_RECTANGLE_NAME = String::from("BombTextNUM_rectangle");
        this.BASE_IMAGE_ARRAY_NAME = String::from("Base_image_array");
        this.BASE_ANIMATION_NAME = String::from("Base_animation");
        this.BASE_PROCEDURAL_ANIMATION_NAME = String::from("Base_procedural_animation");
        this.BASE_RECTANGLE_NAME = String::from("Base_rectangle");
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
}
impl std::ops::Deref for GD0SpecialAnimationResources {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD0SpecialAnimationResources {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>//instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#![allow(non_snake_case, non_camel_case_types, non_upper_case_globals, unused, unused_mut, static_mut_refs, arithmetic_overflow, overflowing_literals)]

use std::cell::RefCell;
use std::rc::Rc;
use super::*;
use crate::org::allbinary::animation::AnimationBehavior::AnimationBehavior;
use crate::org::allbinary::animation::special::SpecialAnimation::SpecialAnimation;

// Borrows the object of a Java reference
macro_rules! jcall {
    ($value:expr) =&gt; {
        { #[cfg(allbinary_desktop)] { unsafe { &amp;mut *$value.as_ref().expect("null reference").as_ptr() } } #[cfg(not(allbinary_desktop))] { $value.as_ref().expect("null reference").borrow_mut() } }
    };
}

//Layout name=Title
pub struct GD1SpecialAnimationResources {
    pub base: SpecialAnimation,
    pub BACKGROUND_IMAGE_ARRAY_NAME: String,
    pub BACKGROUND_ANIMATION_NAME: String,
    pub BACKGROUND_PROCEDURAL_ANIMATION_NAME: String,
    pub BACKGROUND_RECTANGLE_NAME: String,
    pub TITLE_IMAGE_ARRAY_NAME: String,
    pub TITLE_ANIMATION_NAME: String,
    pub TITLE_PROCEDURAL_ANIMATION_NAME: String,
    pub TITLE_RECTANGLE_NAME: String,
    pub INSTRUCTION1_IMAGE_ARRAY_NAME: String,
    pub INSTRUCTION1_ANIMATION_NAME: String,
    pub INSTRUCTION1_PROCEDURAL_ANIMATION_NAME: String,
    pub INSTRUCTION1_RECTANGLE_NAME: String,
    pub INSTRUCTION2_IMAGE_ARRAY_NAME: String,
    pub INSTRUCTION2_ANIMATION_NAME: String,
    pub INSTRUCTION2_PROCEDURAL_ANIMATION_NAME: String,
    pub INSTRUCTION2_RECTANGLE_NAME: String,
    pub INSTRUCTION1B_IMAGE_ARRAY_NAME: String,
    pub INSTRUCTION1B_ANIMATION_NAME: String,
    pub INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME: String,
    pub INSTRUCTION1B_RECTANGLE_NAME: String,
}

pub static GD1SpecialAnimationResources_instance: crate::JavaStatic&lt;Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationResources&gt;&gt;&gt;&gt; = crate::JavaStatic::new(|| GD1SpecialAnimationResources::new());

impl GD1SpecialAnimationResources {
    

    pub fn getInstance() -&gt; Option&lt;Rc&lt;RefCell&lt;GD1SpecialAnimationResources&gt;&gt;&gt; {
        return GD1SpecialAnimationResources_instance.with(Clone::clone).clone();
    }
    

    pub fn new_struct() -&gt; Self {
        let mut this = Self {
            base: SpecialAnimation::new_struct1(AnimationBehavior::getInstance()),
            BACKGROUND_IMAGE_ARRAY_NAME: String::new(),
            BACKGROUND_ANIMATION_NAME: String::new(),
            BACKGROUND_PROCEDURAL_ANIMATION_NAME: String::new(),
            BACKGROUND_RECTANGLE_NAME: String::new(),
            TITLE_IMAGE_ARRAY_NAME: String::new(),
            TITLE_ANIMATION_NAME: String::new(),
            TITLE_PROCEDURAL_ANIMATION_NAME: String::new(),
            TITLE_RECTANGLE_NAME: String::new(),
            INSTRUCTION1_IMAGE_ARRAY_NAME: String::new(),
            INSTRUCTION1_ANIMATION_NAME: String::new(),
            INSTRUCTION1_PROCEDURAL_ANIMATION_NAME: String::new(),
            INSTRUCTION1_RECTANGLE_NAME: String::new(),
            INSTRUCTION2_IMAGE_ARRAY_NAME: String::new(),
            INSTRUCTION2_ANIMATION_NAME: String::new(),
            INSTRUCTION2_PROCEDURAL_ANIMATION_NAME: String::new(),
            INSTRUCTION2_RECTANGLE_NAME: String::new(),
            INSTRUCTION1B_IMAGE_ARRAY_NAME: String::new(),
            INSTRUCTION1B_ANIMATION_NAME: String::new(),
            INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME: String::new(),
            INSTRUCTION1B_RECTANGLE_NAME: String::new(),
        };
        this.BACKGROUND_IMAGE_ARRAY_NAME = String::from("Background_image_array");
        this.BACKGROUND_ANIMATION_NAME = String::from("Background_animation");
        this.BACKGROUND_PROCEDURAL_ANIMATION_NAME = String::from("Background_procedural_animation");
        this.BACKGROUND_RECTANGLE_NAME = String::from("Background_rectangle");
        this.TITLE_IMAGE_ARRAY_NAME = String::from("Title_image_array");
        this.TITLE_ANIMATION_NAME = String::from("Title_animation");
        this.TITLE_PROCEDURAL_ANIMATION_NAME = String::from("Title_procedural_animation");
        this.TITLE_RECTANGLE_NAME = String::from("Title_rectangle");
        this.INSTRUCTION1_IMAGE_ARRAY_NAME = String::from("Instruction1_image_array");
        this.INSTRUCTION1_ANIMATION_NAME = String::from("Instruction1_animation");
        this.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME = String::from("Instruction1_procedural_animation");
        this.INSTRUCTION1_RECTANGLE_NAME = String::from("Instruction1_rectangle");
        this.INSTRUCTION2_IMAGE_ARRAY_NAME = String::from("Instruction2_image_array");
        this.INSTRUCTION2_ANIMATION_NAME = String::from("Instruction2_animation");
        this.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME = String::from("Instruction2_procedural_animation");
        this.INSTRUCTION2_RECTANGLE_NAME = String::from("Instruction2_rectangle");
        this.INSTRUCTION1B_IMAGE_ARRAY_NAME = String::from("Instruction1b_image_array");
        this.INSTRUCTION1B_ANIMATION_NAME = String::from("Instruction1b_animation");
        this.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME = String::from("Instruction1b_procedural_animation");
        this.INSTRUCTION1B_RECTANGLE_NAME = String::from("Instruction1b_rectangle");
        // super(...) is in the struct literal above
        this
    }

    pub fn new() -&gt; Option&lt;Rc&lt;RefCell&lt;Self&gt;&gt;&gt; {
        Some(Rc::new(RefCell::new(Self::new_struct())))
    }
}
impl std::ops::Deref for GD1SpecialAnimationResources {
    type Target = SpecialAnimation;
    fn deref(&amp;self) -&gt; &amp;Self::Target { &amp;self.base }
}
impl std::ops::DerefMut for GD1SpecialAnimationResources {
    fn deref_mut(&amp;mut self) -&gt; &amp;mut Self::Target { &amp;mut self.base }
}



</xsl:text>
</xsl:template>
</xsl:stylesheet>
