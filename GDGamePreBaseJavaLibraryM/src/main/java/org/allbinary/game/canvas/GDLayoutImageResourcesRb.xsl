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
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#Layout name=Phase1
class GD0SpecialAnimationImageResources &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :imageCopyUtil, :imageScaleUtil, :imageCache, :gdResources, :platformAssetManager, :animationInterfaceFactoryInterfaceFactory, :EnemyImageArrayList, :Invader1Rectangle, :Invader1ImageArray, :Invader1ResourceArray, :Invader2Rectangle, :Invader2ImageArray, :Invader2ResourceArray, :Invader3Rectangle, :Invader3ImageArray, :Invader3ResourceArray, :ShipRectangle, :ShipImageArray, :ShipResourceArray, :BackgroundRectangle, :BackgroundImageArray, :BackgroundResourceArray, :BulletRectangle, :BulletImageArray, :BulletResourceArray, :LeftRectangle, :LeftImageArray, :LeftResourceArray, :RightRectangle, :RightImageArray, :RightResourceArray, :FireRectangle, :FireImageArray, :FireResourceArray, :ScoreTEXTRectangle, :ScoreNUMRectangle, :UFORectangle, :UFOImageArray, :UFOResourceArray, :BombRectangle, :BombImageArray, :BombResourceArray, :CountRectangle, :BombTextNUMRectangle, :BaseRectangle, :BaseImageArray, :BaseResourceArray

    def jfields_org_allbinary_game_canvas_GD0SpecialAnimationImageResources
        @imageCopyUtil = ::Org::Allbinary::Media::Image::ImageCopyUtil.getInstance()
        @imageScaleUtil = ::Org::Allbinary::Media::Image::ImageScaleUtil.getInstance()
        @imageCache = ::Org::Allbinary::Image::ImageCacheFactory.getInstance()
        @gdResources = ::Org::Allbinary::Game::Gd::Resource::GDResources.getInstance()
        @platformAssetManager = ::Org::Allbinary::Logic::System::PlatformAssetManager.getInstance()
        @animationInterfaceFactoryInterfaceFactory = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationResources.getInstance()
        @EnemyImageArrayList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @Invader1Rectangle = nil unless instance_variable_defined?(:@Invader1Rectangle)
        @Invader1ImageArray = nil unless instance_variable_defined?(:@Invader1ImageArray)
        @Invader1ResourceArray = nil unless instance_variable_defined?(:@Invader1ResourceArray)
        @Invader2Rectangle = nil unless instance_variable_defined?(:@Invader2Rectangle)
        @Invader2ImageArray = nil unless instance_variable_defined?(:@Invader2ImageArray)
        @Invader2ResourceArray = nil unless instance_variable_defined?(:@Invader2ResourceArray)
        @Invader3Rectangle = nil unless instance_variable_defined?(:@Invader3Rectangle)
        @Invader3ImageArray = nil unless instance_variable_defined?(:@Invader3ImageArray)
        @Invader3ResourceArray = nil unless instance_variable_defined?(:@Invader3ResourceArray)
        @ShipRectangle = nil unless instance_variable_defined?(:@ShipRectangle)
        @ShipImageArray = nil unless instance_variable_defined?(:@ShipImageArray)
        @ShipResourceArray = nil unless instance_variable_defined?(:@ShipResourceArray)
        @BackgroundRectangle = nil unless instance_variable_defined?(:@BackgroundRectangle)
        @BackgroundImageArray = nil unless instance_variable_defined?(:@BackgroundImageArray)
        @BackgroundResourceArray = nil unless instance_variable_defined?(:@BackgroundResourceArray)
        @BulletRectangle = nil unless instance_variable_defined?(:@BulletRectangle)
        @BulletImageArray = nil unless instance_variable_defined?(:@BulletImageArray)
        @BulletResourceArray = nil unless instance_variable_defined?(:@BulletResourceArray)
        @LeftRectangle = nil unless instance_variable_defined?(:@LeftRectangle)
        @LeftImageArray = nil unless instance_variable_defined?(:@LeftImageArray)
        @LeftResourceArray = nil unless instance_variable_defined?(:@LeftResourceArray)
        @RightRectangle = nil unless instance_variable_defined?(:@RightRectangle)
        @RightImageArray = nil unless instance_variable_defined?(:@RightImageArray)
        @RightResourceArray = nil unless instance_variable_defined?(:@RightResourceArray)
        @FireRectangle = nil unless instance_variable_defined?(:@FireRectangle)
        @FireImageArray = nil unless instance_variable_defined?(:@FireImageArray)
        @FireResourceArray = nil unless instance_variable_defined?(:@FireResourceArray)
        @ScoreTEXTRectangle = nil unless instance_variable_defined?(:@ScoreTEXTRectangle)
        @ScoreNUMRectangle = nil unless instance_variable_defined?(:@ScoreNUMRectangle)
        @UFORectangle = nil unless instance_variable_defined?(:@UFORectangle)
        @UFOImageArray = nil unless instance_variable_defined?(:@UFOImageArray)
        @UFOResourceArray = nil unless instance_variable_defined?(:@UFOResourceArray)
        @BombRectangle = nil unless instance_variable_defined?(:@BombRectangle)
        @BombImageArray = nil unless instance_variable_defined?(:@BombImageArray)
        @BombResourceArray = nil unless instance_variable_defined?(:@BombResourceArray)
        @CountRectangle = nil unless instance_variable_defined?(:@CountRectangle)
        @BombTextNUMRectangle = nil unless instance_variable_defined?(:@BombTextNUMRectangle)
        @BaseRectangle = nil unless instance_variable_defined?(:@BaseRectangle)
        @BaseImageArray = nil unless instance_variable_defined?(:@BaseImageArray)
        @BaseResourceArray = nil unless instance_variable_defined?(:@BaseResourceArray)
    end
    

    # throws Exception
    def self.getInstanceOrCreate()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0SpecialAnimationImageResources.new()
        end
        return @@instance
    end
    

    def self.getInstance()
        return @@instance
    end
    

    def getEnemyWidth(createIndex)
        return ((((@EnemyImageArrayList.get(createIndex))[0].getWidth())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
    end
    java_overload :getEnemyWidth, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def getEnemyHeight(createIndex)
        return ((((@EnemyImageArrayList.get(createIndex))[0].getHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
    end
    java_overload :getEnemyHeight, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def Invader1Width(index)
        return @Invader1ImageArray[index].getWidth()
    end
    java_overload :Invader1Width, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def Invader1Height(index)
        return @Invader1ImageArray[index].getHeight()
    end
    java_overload :Invader1Height, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def Invader2Width(index)
        return @Invader2ImageArray[index].getWidth()
    end
    java_overload :Invader2Width, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def Invader2Height(index)
        return @Invader2ImageArray[index].getHeight()
    end
    java_overload :Invader2Height, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def Invader3Width(index)
        return @Invader3ImageArray[index].getWidth()
    end
    java_overload :Invader3Width, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def Invader3Height(index)
        return @Invader3ImageArray[index].getHeight()
    end
    java_overload :Invader3Height, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def ShipWidth(index)
        return @ShipImageArray[index].getWidth()
    end
    java_overload :ShipWidth, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def ShipHeight(index)
        return @ShipImageArray[index].getHeight()
    end
    java_overload :ShipHeight, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def BackgroundWidth(index)
        return @BackgroundImageArray[index].getWidth()
    end
    java_overload :BackgroundWidth, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def BackgroundHeight(index)
        return @BackgroundImageArray[index].getHeight()
    end
    java_overload :BackgroundHeight, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def BulletWidth(index)
        return @BulletImageArray[index].getWidth()
    end
    java_overload :BulletWidth, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def BulletHeight(index)
        return @BulletImageArray[index].getHeight()
    end
    java_overload :BulletHeight, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def LeftWidth(index)
        return @LeftImageArray[index].getWidth()
    end
    java_overload :LeftWidth, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def LeftHeight(index)
        return @LeftImageArray[index].getHeight()
    end
    java_overload :LeftHeight, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def RightWidth(index)
        return @RightImageArray[index].getWidth()
    end
    java_overload :RightWidth, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def RightHeight(index)
        return @RightImageArray[index].getHeight()
    end
    java_overload :RightHeight, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def FireWidth(index)
        return @FireImageArray[index].getWidth()
    end
    java_overload :FireWidth, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def FireHeight(index)
        return @FireImageArray[index].getHeight()
    end
    java_overload :FireHeight, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def UFOWidth(index)
        return @UFOImageArray[index].getWidth()
    end
    java_overload :UFOWidth, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def UFOHeight(index)
        return @UFOImageArray[index].getHeight()
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    end
    java_overload :UFOHeight, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def BombWidth(index)
        return @BombImageArray[index].getWidth()
    end
    java_overload :BombWidth, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def BombHeight(index)
        return @BombImageArray[index].getHeight()
    end
    java_overload :BombHeight, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def BaseWidth(index)
        return @BaseImageArray[index].getWidth()
    end
    java_overload :BaseWidth, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def BaseHeight(index)
        return @BaseImageArray[index].getHeight()
    end
    java_overload :BaseHeight, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD0SpecialAnimationImageResources
        @logUtil.putF(@commonStrings.CONSTRUCTOR, self, @commonStrings.CONSTRUCTOR)
        pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        hashTable = @imageCache.getHashtableP()
        scale = ::Org::Allbinary::Game::Canvas::GD0LayoutUtil.getInstance().scale
        scaleLayout = 1
        scaleTouchButtons = 1.0
        size = 0
        @Invader1ResourceArray = [@gdResources.A18_25_SPACE_SHIPS_05]
        _Invader1Image0 = @imageCache.getWithKey(@Invader1ResourceArray[0])
        @Invader1ImageArray = [_Invader1Image0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.INVADER1_IMAGE_ARRAY_NAME, @Invader1ImageArray)
        @Invader1Rectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @Invader1ImageArray[0].getWidth(), @Invader1ImageArray[0].getHeight())
        @Invader2ResourceArray = [@gdResources.A18_25_SPACE_SHIPS_29]
        _Invader2Image0 = @imageCache.getWithKey(@Invader2ResourceArray[0])
        @Invader2ImageArray = [_Invader2Image0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.INVADER2_IMAGE_ARRAY_NAME, @Invader2ImageArray)
        @Invader2Rectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @Invader2ImageArray[0].getWidth(), @Invader2ImageArray[0].getHeight())
        @Invader3ResourceArray = [@gdResources.A18_25_SPACE_SHIPS_44]
        _Invader3Image0 = @imageCache.getWithKey(@Invader3ResourceArray[0])
        @Invader3ImageArray = [_Invader3Image0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.INVADER3_IMAGE_ARRAY_NAME, @Invader3ImageArray)
        @Invader3Rectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @Invader3ImageArray[0].getWidth(), @Invader3ImageArray[0].getHeight())
        @ShipResourceArray = [@gdResources.PLAYER_18_25_SPACE_SHIPS_46]
        _ShipImage0 = @imageCache.getWithKey(@ShipResourceArray[0])
        @ShipImageArray = [_ShipImage0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.SHIP_IMAGE_ARRAY_NAME, @ShipImageArray)
        @ShipRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @ShipImageArray[0].getWidth(), @ShipImageArray[0].getHeight())
        @BackgroundResourceArray = [@gdResources.BG_2]
        _BackgroundImage0 = @imageCache.getWithKey(@BackgroundResourceArray[0])
        @BackgroundImageArray = [_BackgroundImage0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, @BackgroundImageArray)
        @BackgroundRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @BackgroundImageArray[0].getWidth(), @BackgroundImageArray[0].getHeight())
        @BulletResourceArray = [@gdResources.LASER]
        _BulletImage0 = @imageCache.getWithKey(@BulletResourceArray[0])
        @BulletImageArray = [_BulletImage0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.BULLET_IMAGE_ARRAY_NAME, @BulletImageArray)
        @BulletRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @BulletImageArray[0].getWidth(), @BulletImageArray[0].getHeight())
        @LeftResourceArray = [@gdResources.LEFT]
        _LeftImage0 = @imageCache.getWithKey(@LeftResourceArray[0])
        @LeftImageArray = [_LeftImage0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.LEFT_IMAGE_ARRAY_NAME, @LeftImageArray)
        @LeftRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @LeftImageArray[0].getWidth(), @LeftImageArray[0].getHeight())
        @RightResourceArray = [@gdResources.RIGHT]
        _RightImage0 = @imageCache.getWithKey(@RightResourceArray[0])
        @RightImageArray = [_RightImage0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.RIGHT_IMAGE_ARRAY_NAME, @RightImageArray)
        @RightRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @RightImageArray[0].getWidth(), @RightImageArray[0].getHeight())
        @FireResourceArray = [@gdResources.FIRE]
        _FireImage0 = @imageCache.getWithKey(@FireResourceArray[0])
        @FireImageArray = [_FireImage0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.FIRE_IMAGE_ARRAY_NAME, @FireImageArray)
        @FireRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @FireImageArray[0].getWidth(), @FireImageArray[0].getHeight())
        @ScoreTEXTRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        @ScoreNUMRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        @UFOResourceArray = [@gdResources.SPACESTATION_002]
        _UFOImage0 = @imageCache.getWithKey(@UFOResourceArray[0])
        @UFOImageArray = [_UFOImage0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.UFO_IMAGE_ARRAY_NAME, @UFOImageArray)
        @UFORectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @UFOImageArray[0].getWidth(), @UFOImageArray[0].getHeight())
        @BombResourceArray = [@gdResources.BOMB]
        _BombImage0 = @imageCache.getWithKey(@BombResourceArray[0])
        @BombImageArray = [_BombImage0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.BOMB_IMAGE_ARRAY_NAME, @BombImageArray)
        @BombRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @BombImageArray[0].getWidth(), @BombImageArray[0].getHeight())
        @CountRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        @BombTextNUMRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        @BaseResourceArray = [@gdResources.BASE]
        _BaseImage0 = @imageCache.getWithKey(@BaseResourceArray[0])
        @BaseImageArray = [_BaseImage0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.BASE_IMAGE_ARRAY_NAME, @BaseImageArray)
        @BaseRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @BaseImageArray[0].getWidth(), @BaseImageArray[0].getHeight())
        @EnemyImageArrayList.add(@Invader1ImageArray)
        @EnemyImageArrayList.add(@Invader2ImageArray)
        @EnemyImageArrayList.add(@Invader3ImageArray)
    end
    

    def validateSprites(name, resourceArray, imageArray)
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        size = imageArray.length
        image = nil
        index = 0
        while index &lt; size
            image = imageArray[index]
            if image.getWidth() &gt; image.getHeight() &amp;&amp; (image.getWidth()).java_rem(image.getHeight()) != 0
                @logUtil.put(::Org::Allbinary::Logic::StringPackage::StringMaker.new().appendint(index).append(name).appendint(((image.getWidth()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).append(commonSeps.COLON).appendint(((image.getHeight()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).to_s, self, @commonStrings.PROCESS, StandardError.new())
            end
            index += 1
        end
    end
    java_overload :validateSprites, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) &amp;&amp; (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) &amp;&amp; (java_overload_args[1].empty? || (java_overload_args[1][0].nil? || java_overload_args[1][0].is_a?(::String))))) &amp;&amp; (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) &amp;&amp; (java_overload_args[2].empty? || !(java_overload_args[2][0].is_a?(::Numeric) || java_overload_args[2][0].is_a?(::String) || java_overload_args[2][0] == true || java_overload_args[2][0] == false)))) end

    def self.instance()
        GD0SpecialAnimationImageResources.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0SpecialAnimationImageResources.java_static_fields unless @java_static_fields_started
        @@instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@instance = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD0SpecialAnimationImageResources.java_static_fields
            return GD0SpecialAnimationImageResources.const_get(name, false) if GD0SpecialAnimationImageResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationResources, "org/allbinary/game/canvas/GD0SpecialAnimationResources" unless const_defined?(:GD0SpecialAnimationResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDResources, "org/allbinary/game/gd/resource/GDResources" unless const_defined?(:GDResources, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCacheFactory, "org/allbinary/image/ImageCacheFactory" unless const_defined?(:ImageCacheFactory, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; autoload :PlatformAssetManager, "org/allbinary/logic/system/PlatformAssetManager" unless const_defined?(:PlatformAssetManager, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :ImageCopyUtil, "org/allbinary/media/image/ImageCopyUtil" unless const_defined?(:ImageCopyUtil, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :ImageScaleUtil, "org/allbinary/media/image/ImageScaleUtil" unless const_defined?(:ImageScaleUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashtable, "org/allbinary/util/ABHashtable" unless const_defined?(:ABHashtable, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end

begin
    GD0SpecialAnimationImageResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#Layout name=Title
class GD1SpecialAnimationImageResources &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :imageCopyUtil, :imageScaleUtil, :imageCache, :gdResources, :platformAssetManager, :animationInterfaceFactoryInterfaceFactory, :BackgroundRectangle, :BackgroundImageArray, :BackgroundResourceArray, :TitleRectangle, :Instruction1Rectangle, :Instruction2Rectangle, :Instruction1bRectangle

    def jfields_org_allbinary_game_canvas_GD1SpecialAnimationImageResources
        @imageCopyUtil = ::Org::Allbinary::Media::Image::ImageCopyUtil.getInstance()
        @imageScaleUtil = ::Org::Allbinary::Media::Image::ImageScaleUtil.getInstance()
        @imageCache = ::Org::Allbinary::Image::ImageCacheFactory.getInstance()
        @gdResources = ::Org::Allbinary::Game::Gd::Resource::GDResources.getInstance()
        @platformAssetManager = ::Org::Allbinary::Logic::System::PlatformAssetManager.getInstance()
        @animationInterfaceFactoryInterfaceFactory = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationResources.getInstance()
        @BackgroundRectangle = nil unless instance_variable_defined?(:@BackgroundRectangle)
        @BackgroundImageArray = nil unless instance_variable_defined?(:@BackgroundImageArray)
        @BackgroundResourceArray = nil unless instance_variable_defined?(:@BackgroundResourceArray)
        @TitleRectangle = nil unless instance_variable_defined?(:@TitleRectangle)
        @Instruction1Rectangle = nil unless instance_variable_defined?(:@Instruction1Rectangle)
        @Instruction2Rectangle = nil unless instance_variable_defined?(:@Instruction2Rectangle)
        @Instruction1bRectangle = nil unless instance_variable_defined?(:@Instruction1bRectangle)
    end
    

    # throws Exception
    def self.getInstanceOrCreate()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1SpecialAnimationImageResources.new()
        end
        return @@instance
    end
    

    def self.getInstance()
        return @@instance
    end
    

    def BackgroundWidth(index)
        return @BackgroundImageArray[index].getWidth()
    end
    java_overload :BackgroundWidth, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def BackgroundHeight(index)
        return @BackgroundImageArray[index].getHeight()
    end
    java_overload :BackgroundHeight, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD1SpecialAnimationImageResources
        @logUtil.putF(@commonStrings.CONSTRUCTOR, self, @commonStrings.CONSTRUCTOR)
        pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        hashTable = @imageCache.getHashtableP()
        scale = ::Org::Allbinary::Game::Canvas::GD1LayoutUtil.getInstance().scale
        scaleLayout = 1
        scaleTouchButtons = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        size = 0
        @BackgroundResourceArray = [@gdResources.BG_2]
        _BackgroundImage0 = @imageCache.getWithKey(@BackgroundResourceArray[0])
        @BackgroundImageArray = [_BackgroundImage0]
        hashTable.put(@animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, @BackgroundImageArray)
        @BackgroundRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, @BackgroundImageArray[0].getWidth(), @BackgroundImageArray[0].getHeight())
        @TitleRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        @Instruction1Rectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        @Instruction2Rectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
        @Instruction1bRectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.ZERO_ZERO, 0, 0)
    end
    

    def validateSprites(name, resourceArray, imageArray)
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        size = imageArray.length
        image = nil
        index = 0
        while index &lt; size
            image = imageArray[index]
            if image.getWidth() &gt; image.getHeight() &amp;&amp; (image.getWidth()).java_rem(image.getHeight()) != 0
                @logUtil.put(::Org::Allbinary::Logic::StringPackage::StringMaker.new().appendint(index).append(name).appendint(((image.getWidth()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).append(commonSeps.COLON).appendint(((image.getHeight()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).to_s, self, @commonStrings.PROCESS, StandardError.new())
            end
            index += 1
        end
    end
    java_overload :validateSprites, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) &amp;&amp; (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) &amp;&amp; (java_overload_args[1].empty? || (java_overload_args[1][0].nil? || java_overload_args[1][0].is_a?(::String))))) &amp;&amp; (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) &amp;&amp; (java_overload_args[2].empty? || !(java_overload_args[2][0].is_a?(::Numeric) || java_overload_args[2][0].is_a?(::String) || java_overload_args[2][0] == true || java_overload_args[2][0] == false)))) end

    def self.instance()
        GD1SpecialAnimationImageResources.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1SpecialAnimationImageResources.java_static_fields unless @java_static_fields_started
        @@instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@instance = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD1SpecialAnimationImageResources.java_static_fields
            return GD1SpecialAnimationImageResources.const_get(name, false) if GD1SpecialAnimationImageResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationResources, "org/allbinary/game/canvas/GD1SpecialAnimationResources" unless const_defined?(:GD1SpecialAnimationResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDResources, "org/allbinary/game/gd/resource/GDResources" unless const_defined?(:GDResources, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCacheFactory, "org/allbinary/image/ImageCacheFactory" unless const_defined?(:ImageCacheFactory, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; autoload :PlatformAssetManager, "org/allbinary/logic/system/PlatformAssetManager" unless const_defined?(:PlatformAssetManager, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :ImageCopyUtil, "org/allbinary/media/image/ImageCopyUtil" unless const_defined?(:ImageCopyUtil, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Image; autoload :ImageScaleUtil, "org/allbinary/media/image/ImageScaleUtil" unless const_defined?(:ImageScaleUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashtable, "org/allbinary/util/ABHashtable" unless const_defined?(:ABHashtable, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end

begin
    GD1SpecialAnimationImageResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
