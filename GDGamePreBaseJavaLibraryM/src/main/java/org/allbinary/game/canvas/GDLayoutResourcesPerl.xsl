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

#Layout name=Phase1
package org::allbinary::game::canvas::GD0SpecialAnimationResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GD0SpecialAnimationResources'-&gt;new() };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{INVADER1_IMAGE_ARRAY_NAME} = "Invader1_image_array";
    $self-&gt;{INVADER1_ANIMATION_NAME} = "Invader1_animation";
    $self-&gt;{INVADER1_PROCEDURAL_ANIMATION_NAME} = "Invader1_procedural_animation";
    $self-&gt;{INVADER1_RECTANGLE_NAME} = "Invader1_rectangle";
    $self-&gt;{INVADER2_IMAGE_ARRAY_NAME} = "Invader2_image_array";
    $self-&gt;{INVADER2_ANIMATION_NAME} = "Invader2_animation";
    $self-&gt;{INVADER2_PROCEDURAL_ANIMATION_NAME} = "Invader2_procedural_animation";
    $self-&gt;{INVADER2_RECTANGLE_NAME} = "Invader2_rectangle";
    $self-&gt;{INVADER3_IMAGE_ARRAY_NAME} = "Invader3_image_array";
    $self-&gt;{INVADER3_ANIMATION_NAME} = "Invader3_animation";
    $self-&gt;{INVADER3_PROCEDURAL_ANIMATION_NAME} = "Invader3_procedural_animation";
    $self-&gt;{INVADER3_RECTANGLE_NAME} = "Invader3_rectangle";
    $self-&gt;{SHIP_IMAGE_ARRAY_NAME} = "Ship_image_array";
    $self-&gt;{SHIP_ANIMATION_NAME} = "Ship_animation";
    $self-&gt;{SHIP_PROCEDURAL_ANIMATION_NAME} = "Ship_procedural_animation";
    $self-&gt;{SHIP_RECTANGLE_NAME} = "Ship_rectangle";
    $self-&gt;{BACKGROUND_IMAGE_ARRAY_NAME} = "Background_image_array";
    $self-&gt;{BACKGROUND_ANIMATION_NAME} = "Background_animation";
    $self-&gt;{BACKGROUND_PROCEDURAL_ANIMATION_NAME} = "Background_procedural_animation";
    $self-&gt;{BACKGROUND_RECTANGLE_NAME} = "Background_rectangle";
    $self-&gt;{BULLET_IMAGE_ARRAY_NAME} = "Bullet_image_array";
    $self-&gt;{BULLET_ANIMATION_NAME} = "Bullet_animation";
    $self-&gt;{BULLET_PROCEDURAL_ANIMATION_NAME} = "Bullet_procedural_animation";
    $self-&gt;{BULLET_RECTANGLE_NAME} = "Bullet_rectangle";
    $self-&gt;{LEFT_IMAGE_ARRAY_NAME} = "Left_image_array";
    $self-&gt;{LEFT_ANIMATION_NAME} = "Left_animation";
    $self-&gt;{LEFT_PROCEDURAL_ANIMATION_NAME} = "Left_procedural_animation";
    $self-&gt;{LEFT_RECTANGLE_NAME} = "Left_rectangle";
    $self-&gt;{RIGHT_IMAGE_ARRAY_NAME} = "Right_image_array";
    $self-&gt;{RIGHT_ANIMATION_NAME} = "Right_animation";
    $self-&gt;{RIGHT_PROCEDURAL_ANIMATION_NAME} = "Right_procedural_animation";
    $self-&gt;{RIGHT_RECTANGLE_NAME} = "Right_rectangle";
    $self-&gt;{FIRE_IMAGE_ARRAY_NAME} = "Fire_image_array";
    $self-&gt;{FIRE_ANIMATION_NAME} = "Fire_animation";
    $self-&gt;{FIRE_PROCEDURAL_ANIMATION_NAME} = "Fire_procedural_animation";
    $self-&gt;{FIRE_RECTANGLE_NAME} = "Fire_rectangle";
    $self-&gt;{SCORETEXT_IMAGE_ARRAY_NAME} = "ScoreTEXT_image_array";
    $self-&gt;{SCORETEXT_ANIMATION_NAME} = "ScoreTEXT_animation";
    $self-&gt;{SCORETEXT_PROCEDURAL_ANIMATION_NAME} = "ScoreTEXT_procedural_animation";
    $self-&gt;{SCORETEXT_RECTANGLE_NAME} = "ScoreTEXT_rectangle";
    $self-&gt;{SCORENUM_IMAGE_ARRAY_NAME} = "ScoreNUM_image_array";
    $self-&gt;{SCORENUM_ANIMATION_NAME} = "ScoreNUM_animation";
    $self-&gt;{SCORENUM_PROCEDURAL_ANIMATION_NAME} = "ScoreNUM_procedural_animation";
    $self-&gt;{SCORENUM_RECTANGLE_NAME} = "ScoreNUM_rectangle";
    $self-&gt;{UFO_IMAGE_ARRAY_NAME} = "UFO_image_array";
    $self-&gt;{UFO_ANIMATION_NAME} = "UFO_animation";
    $self-&gt;{UFO_PROCEDURAL_ANIMATION_NAME} = "UFO_procedural_animation";
    $self-&gt;{UFO_RECTANGLE_NAME} = "UFO_rectangle";
    $self-&gt;{BOMB_IMAGE_ARRAY_NAME} = "Bomb_image_array";
    $self-&gt;{BOMB_ANIMATION_NAME} = "Bomb_animation";
    $self-&gt;{BOMB_PROCEDURAL_ANIMATION_NAME} = "Bomb_procedural_animation";
    $self-&gt;{BOMB_RECTANGLE_NAME} = "Bomb_rectangle";
    $self-&gt;{COUNT_IMAGE_ARRAY_NAME} = "Count_image_array";
    $self-&gt;{COUNT_ANIMATION_NAME} = "Count_animation";
    $self-&gt;{COUNT_PROCEDURAL_ANIMATION_NAME} = "Count_procedural_animation";
    $self-&gt;{COUNT_RECTANGLE_NAME} = "Count_rectangle";
    $self-&gt;{BOMBTEXTNUM_IMAGE_ARRAY_NAME} = "BombTextNUM_image_array";
    $self-&gt;{BOMBTEXTNUM_ANIMATION_NAME} = "BombTextNUM_animation";
    $self-&gt;{BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME} = "BombTextNUM_procedural_animation";
    $self-&gt;{BOMBTEXTNUM_RECTANGLE_NAME} = "BombTextNUM_rectangle";
    $self-&gt;{BASE_IMAGE_ARRAY_NAME} = "Base_image_array";
    $self-&gt;{BASE_ANIMATION_NAME} = "Base_animation";
    $self-&gt;{BASE_PROCEDURAL_ANIMATION_NAME} = "Base_procedural_animation";
    $self-&gt;{BASE_RECTANGLE_NAME} = "Base_rectangle";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD0SpecialAnimationResources::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();

1;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify

#Layout name=Title
package org::allbinary::game::canvas::GD1SpecialAnimationResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::special::SpecialAnimation';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GD1SpecialAnimationResources'-&gt;new() };

sub _init_fields {
    my ($self) = @_;
    $self-&gt;{BACKGROUND_IMAGE_ARRAY_NAME} = "Background_image_array";
    $self-&gt;{BACKGROUND_ANIMATION_NAME} = "Background_animation";
    $self-&gt;{BACKGROUND_PROCEDURAL_ANIMATION_NAME} = "Background_procedural_animation";
    $self-&gt;{BACKGROUND_RECTANGLE_NAME} = "Background_rectangle";
    $self-&gt;{TITLE_IMAGE_ARRAY_NAME} = "Title_image_array";
    $self-&gt;{TITLE_ANIMATION_NAME} = "Title_animation";
    $self-&gt;{TITLE_PROCEDURAL_ANIMATION_NAME} = "Title_procedural_animation";
    $self-&gt;{TITLE_RECTANGLE_NAME} = "Title_rectangle";
    $self-&gt;{INSTRUCTION1_IMAGE_ARRAY_NAME} = "Instruction1_image_array";
    $self-&gt;{INSTRUCTION1_ANIMATION_NAME} = "Instruction1_animation";
    $self-&gt;{INSTRUCTION1_PROCEDURAL_ANIMATION_NAME} = "Instruction1_procedural_animation";
    $self-&gt;{INSTRUCTION1_RECTANGLE_NAME} = "Instruction1_rectangle";
    $self-&gt;{INSTRUCTION2_IMAGE_ARRAY_NAME} = "Instruction2_image_array";
    $self-&gt;{INSTRUCTION2_ANIMATION_NAME} = "Instruction2_animation";
    $self-&gt;{INSTRUCTION2_PROCEDURAL_ANIMATION_NAME} = "Instruction2_procedural_animation";
    $self-&gt;{INSTRUCTION2_RECTANGLE_NAME} = "Instruction2_rectangle";
    $self-&gt;{INSTRUCTION1B_IMAGE_ARRAY_NAME} = "Instruction1b_image_array";
    $self-&gt;{INSTRUCTION1B_ANIMATION_NAME} = "Instruction1b_animation";
    $self-&gt;{INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME} = "Instruction1b_procedural_animation";
    $self-&gt;{INSTRUCTION1B_RECTANGLE_NAME} = "Instruction1b_rectangle";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GD1SpecialAnimationResources::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class-&gt;SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))-&gt;getInstance());
    _init_fields($self);
        # super(...) made $self above
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();

1;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
