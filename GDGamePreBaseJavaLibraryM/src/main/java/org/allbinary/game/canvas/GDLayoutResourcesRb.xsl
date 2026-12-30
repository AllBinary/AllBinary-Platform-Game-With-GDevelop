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
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#Layout name=Phase1
class GD0SpecialAnimationResources &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :INVADER1_IMAGE_ARRAY_NAME, :INVADER1_ANIMATION_NAME, :INVADER1_PROCEDURAL_ANIMATION_NAME, :INVADER1_RECTANGLE_NAME, :INVADER2_IMAGE_ARRAY_NAME, :INVADER2_ANIMATION_NAME, :INVADER2_PROCEDURAL_ANIMATION_NAME, :INVADER2_RECTANGLE_NAME, :INVADER3_IMAGE_ARRAY_NAME, :INVADER3_ANIMATION_NAME, :INVADER3_PROCEDURAL_ANIMATION_NAME, :INVADER3_RECTANGLE_NAME, :SHIP_IMAGE_ARRAY_NAME, :SHIP_ANIMATION_NAME, :SHIP_PROCEDURAL_ANIMATION_NAME, :SHIP_RECTANGLE_NAME, :BACKGROUND_IMAGE_ARRAY_NAME, :BACKGROUND_ANIMATION_NAME, :BACKGROUND_PROCEDURAL_ANIMATION_NAME, :BACKGROUND_RECTANGLE_NAME, :BULLET_IMAGE_ARRAY_NAME, :BULLET_ANIMATION_NAME, :BULLET_PROCEDURAL_ANIMATION_NAME, :BULLET_RECTANGLE_NAME, :LEFT_IMAGE_ARRAY_NAME, :LEFT_ANIMATION_NAME, :LEFT_PROCEDURAL_ANIMATION_NAME, :LEFT_RECTANGLE_NAME, :RIGHT_IMAGE_ARRAY_NAME, :RIGHT_ANIMATION_NAME, :RIGHT_PROCEDURAL_ANIMATION_NAME, :RIGHT_RECTANGLE_NAME, :FIRE_IMAGE_ARRAY_NAME, :FIRE_ANIMATION_NAME, :FIRE_PROCEDURAL_ANIMATION_NAME, :FIRE_RECTANGLE_NAME, :SCORETEXT_IMAGE_ARRAY_NAME, :SCORETEXT_ANIMATION_NAME, :SCORETEXT_PROCEDURAL_ANIMATION_NAME, :SCORETEXT_RECTANGLE_NAME, :SCORENUM_IMAGE_ARRAY_NAME, :SCORENUM_ANIMATION_NAME, :SCORENUM_PROCEDURAL_ANIMATION_NAME, :SCORENUM_RECTANGLE_NAME, :UFO_IMAGE_ARRAY_NAME, :UFO_ANIMATION_NAME, :UFO_PROCEDURAL_ANIMATION_NAME, :UFO_RECTANGLE_NAME, :BOMB_IMAGE_ARRAY_NAME, :BOMB_ANIMATION_NAME, :BOMB_PROCEDURAL_ANIMATION_NAME, :BOMB_RECTANGLE_NAME, :COUNT_IMAGE_ARRAY_NAME, :COUNT_ANIMATION_NAME, :COUNT_PROCEDURAL_ANIMATION_NAME, :COUNT_RECTANGLE_NAME, :BOMBTEXTNUM_IMAGE_ARRAY_NAME, :BOMBTEXTNUM_ANIMATION_NAME, :BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME, :BOMBTEXTNUM_RECTANGLE_NAME, :BASE_IMAGE_ARRAY_NAME, :BASE_ANIMATION_NAME, :BASE_PROCEDURAL_ANIMATION_NAME, :BASE_RECTANGLE_NAME

    def jfields_org_allbinary_game_canvas_GD0SpecialAnimationResources
        @INVADER1_IMAGE_ARRAY_NAME = "Invader1_image_array"
        @INVADER1_ANIMATION_NAME = "Invader1_animation"
        @INVADER1_PROCEDURAL_ANIMATION_NAME = "Invader1_procedural_animation"
        @INVADER1_RECTANGLE_NAME = "Invader1_rectangle"
        @INVADER2_IMAGE_ARRAY_NAME = "Invader2_image_array"
        @INVADER2_ANIMATION_NAME = "Invader2_animation"
        @INVADER2_PROCEDURAL_ANIMATION_NAME = "Invader2_procedural_animation"
        @INVADER2_RECTANGLE_NAME = "Invader2_rectangle"
        @INVADER3_IMAGE_ARRAY_NAME = "Invader3_image_array"
        @INVADER3_ANIMATION_NAME = "Invader3_animation"
        @INVADER3_PROCEDURAL_ANIMATION_NAME = "Invader3_procedural_animation"
        @INVADER3_RECTANGLE_NAME = "Invader3_rectangle"
        @SHIP_IMAGE_ARRAY_NAME = "Ship_image_array"
        @SHIP_ANIMATION_NAME = "Ship_animation"
        @SHIP_PROCEDURAL_ANIMATION_NAME = "Ship_procedural_animation"
        @SHIP_RECTANGLE_NAME = "Ship_rectangle"
        @BACKGROUND_IMAGE_ARRAY_NAME = "Background_image_array"
        @BACKGROUND_ANIMATION_NAME = "Background_animation"
        @BACKGROUND_PROCEDURAL_ANIMATION_NAME = "Background_procedural_animation"
        @BACKGROUND_RECTANGLE_NAME = "Background_rectangle"
        @BULLET_IMAGE_ARRAY_NAME = "Bullet_image_array"
        @BULLET_ANIMATION_NAME = "Bullet_animation"
        @BULLET_PROCEDURAL_ANIMATION_NAME = "Bullet_procedural_animation"
        @BULLET_RECTANGLE_NAME = "Bullet_rectangle"
        @LEFT_IMAGE_ARRAY_NAME = "Left_image_array"
        @LEFT_ANIMATION_NAME = "Left_animation"
        @LEFT_PROCEDURAL_ANIMATION_NAME = "Left_procedural_animation"
        @LEFT_RECTANGLE_NAME = "Left_rectangle"
        @RIGHT_IMAGE_ARRAY_NAME = "Right_image_array"
        @RIGHT_ANIMATION_NAME = "Right_animation"
        @RIGHT_PROCEDURAL_ANIMATION_NAME = "Right_procedural_animation"
        @RIGHT_RECTANGLE_NAME = "Right_rectangle"
        @FIRE_IMAGE_ARRAY_NAME = "Fire_image_array"
        @FIRE_ANIMATION_NAME = "Fire_animation"
        @FIRE_PROCEDURAL_ANIMATION_NAME = "Fire_procedural_animation"
        @FIRE_RECTANGLE_NAME = "Fire_rectangle"
        @SCORETEXT_IMAGE_ARRAY_NAME = "ScoreTEXT_image_array"
        @SCORETEXT_ANIMATION_NAME = "ScoreTEXT_animation"
        @SCORETEXT_PROCEDURAL_ANIMATION_NAME = "ScoreTEXT_procedural_animation"
        @SCORETEXT_RECTANGLE_NAME = "ScoreTEXT_rectangle"
        @SCORENUM_IMAGE_ARRAY_NAME = "ScoreNUM_image_array"
        @SCORENUM_ANIMATION_NAME = "ScoreNUM_animation"
        @SCORENUM_PROCEDURAL_ANIMATION_NAME = "ScoreNUM_procedural_animation"
        @SCORENUM_RECTANGLE_NAME = "ScoreNUM_rectangle"
        @UFO_IMAGE_ARRAY_NAME = "UFO_image_array"
        @UFO_ANIMATION_NAME = "UFO_animation"
        @UFO_PROCEDURAL_ANIMATION_NAME = "UFO_procedural_animation"
        @UFO_RECTANGLE_NAME = "UFO_rectangle"
        @BOMB_IMAGE_ARRAY_NAME = "Bomb_image_array"
        @BOMB_ANIMATION_NAME = "Bomb_animation"
        @BOMB_PROCEDURAL_ANIMATION_NAME = "Bomb_procedural_animation"
        @BOMB_RECTANGLE_NAME = "Bomb_rectangle"
        @COUNT_IMAGE_ARRAY_NAME = "Count_image_array"
        @COUNT_ANIMATION_NAME = "Count_animation"
        @COUNT_PROCEDURAL_ANIMATION_NAME = "Count_procedural_animation"
        @COUNT_RECTANGLE_NAME = "Count_rectangle"
        @BOMBTEXTNUM_IMAGE_ARRAY_NAME = "BombTextNUM_image_array"
        @BOMBTEXTNUM_ANIMATION_NAME = "BombTextNUM_animation"
        @BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME = "BombTextNUM_procedural_animation"
        @BOMBTEXTNUM_RECTANGLE_NAME = "BombTextNUM_rectangle"
        @BASE_IMAGE_ARRAY_NAME = "Base_image_array"
        @BASE_ANIMATION_NAME = "Base_animation"
        @BASE_PROCEDURAL_ANIMATION_NAME = "Base_procedural_animation"
        @BASE_RECTANGLE_NAME = "Base_rectangle"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_canvas_GD0SpecialAnimationResources_instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD0SpecialAnimationResources
    end

    def self.instance()
        GD0SpecialAnimationResources.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_canvas_GD0SpecialAnimationResources_instance) ? @@jfields_org_allbinary_game_canvas_GD0SpecialAnimationResources_instance : nil
    end

    def self.instance=(value)
        GD0SpecialAnimationResources.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_canvas_GD0SpecialAnimationResources_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_canvas_GD0SpecialAnimationResources_instance = GD0SpecialAnimationResources.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD0SpecialAnimationResources.java_static_fields
            return GD0SpecialAnimationResources.const_get(name, false) if GD0SpecialAnimationResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end

begin
    GD0SpecialAnimationResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#Layout name=Title
class GD1SpecialAnimationResources &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :BACKGROUND_IMAGE_ARRAY_NAME, :BACKGROUND_ANIMATION_NAME, :BACKGROUND_PROCEDURAL_ANIMATION_NAME, :BACKGROUND_RECTANGLE_NAME, :TITLE_IMAGE_ARRAY_NAME, :TITLE_ANIMATION_NAME, :TITLE_PROCEDURAL_ANIMATION_NAME, :TITLE_RECTANGLE_NAME, :INSTRUCTION1_IMAGE_ARRAY_NAME, :INSTRUCTION1_ANIMATION_NAME, :INSTRUCTION1_PROCEDURAL_ANIMATION_NAME, :INSTRUCTION1_RECTANGLE_NAME, :INSTRUCTION2_IMAGE_ARRAY_NAME, :INSTRUCTION2_ANIMATION_NAME, :INSTRUCTION2_PROCEDURAL_ANIMATION_NAME, :INSTRUCTION2_RECTANGLE_NAME, :INSTRUCTION1B_IMAGE_ARRAY_NAME, :INSTRUCTION1B_ANIMATION_NAME, :INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME, :INSTRUCTION1B_RECTANGLE_NAME

    def jfields_org_allbinary_game_canvas_GD1SpecialAnimationResources
        @BACKGROUND_IMAGE_ARRAY_NAME = "Background_image_array"
        @BACKGROUND_ANIMATION_NAME = "Background_animation"
        @BACKGROUND_PROCEDURAL_ANIMATION_NAME = "Background_procedural_animation"
        @BACKGROUND_RECTANGLE_NAME = "Background_rectangle"
        @TITLE_IMAGE_ARRAY_NAME = "Title_image_array"
        @TITLE_ANIMATION_NAME = "Title_animation"
        @TITLE_PROCEDURAL_ANIMATION_NAME = "Title_procedural_animation"
        @TITLE_RECTANGLE_NAME = "Title_rectangle"
        @INSTRUCTION1_IMAGE_ARRAY_NAME = "Instruction1_image_array"
        @INSTRUCTION1_ANIMATION_NAME = "Instruction1_animation"
        @INSTRUCTION1_PROCEDURAL_ANIMATION_NAME = "Instruction1_procedural_animation"
        @INSTRUCTION1_RECTANGLE_NAME = "Instruction1_rectangle"
        @INSTRUCTION2_IMAGE_ARRAY_NAME = "Instruction2_image_array"
        @INSTRUCTION2_ANIMATION_NAME = "Instruction2_animation"
        @INSTRUCTION2_PROCEDURAL_ANIMATION_NAME = "Instruction2_procedural_animation"
        @INSTRUCTION2_RECTANGLE_NAME = "Instruction2_rectangle"
        @INSTRUCTION1B_IMAGE_ARRAY_NAME = "Instruction1b_image_array"
        @INSTRUCTION1B_ANIMATION_NAME = "Instruction1b_animation"
        @INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME = "Instruction1b_procedural_animation"
        @INSTRUCTION1B_RECTANGLE_NAME = "Instruction1b_rectangle"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_canvas_GD1SpecialAnimationResources_instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD1SpecialAnimationResources
    end

    def self.instance()
        GD1SpecialAnimationResources.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_canvas_GD1SpecialAnimationResources_instance) ? @@jfields_org_allbinary_game_canvas_GD1SpecialAnimationResources_instance : nil
    end

    def self.instance=(value)
        GD1SpecialAnimationResources.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_canvas_GD1SpecialAnimationResources_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_canvas_GD1SpecialAnimationResources_instance = GD1SpecialAnimationResources.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD1SpecialAnimationResources.java_static_fields
            return GD1SpecialAnimationResources.const_get(name, false) if GD1SpecialAnimationResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end

begin
    GD1SpecialAnimationResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
