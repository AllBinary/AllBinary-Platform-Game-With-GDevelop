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
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#Layout name=Phase1
class GD0SpecialAnimationTouchImageResources &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :imageCopyUtil, :imageScaleUtil, :imageCache, :gdResources, :animationInterfaceFactoryInterfaceFactory

    def jfields_org_allbinary_game_canvas_GD0SpecialAnimationTouchImageResources
        @imageCopyUtil = ::Org::Allbinary::Media::Image::ImageCopyUtil.getInstance()
        @imageScaleUtil = ::Org::Allbinary::Media::Image::ImageScaleUtil.getInstance()
        @imageCache = ::Org::Allbinary::Image::ImageCacheFactory.getInstance()
        @gdResources = ::Org::Allbinary::Game::Gd::Resource::GDResources.getInstance()
        @animationInterfaceFactoryInterfaceFactory = GD0SpecialAnimationResources.getInstance()
    end
    

    # throws Exception
    def self.getInstanceOrCreate()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0SpecialAnimationTouchImageResources.new()
        end
        return @@instance
    end
    

    def self.getInstance()
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD0SpecialAnimationTouchImageResources
        @logUtil.putF(@commonStrings.CONSTRUCTOR, self, @commonStrings.CONSTRUCTOR)
        pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        hashTable = @imageCache.getHashtableP()
        scale = GD0LayoutUtil.getInstance().scale
        scaleLayout = 1
        scaleTouchButtons = 1.0
        size = 0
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
        GD0SpecialAnimationTouchImageResources.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0SpecialAnimationTouchImageResources.java_static_fields unless @java_static_fields_started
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
            GD0SpecialAnimationTouchImageResources.java_static_fields
            return GD0SpecialAnimationTouchImageResources.const_get(name, false) if GD0SpecialAnimationTouchImageResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDResources, "org/allbinary/game/gd/resource/GDResources" unless const_defined?(:GDResources, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCacheFactory, "org/allbinary/image/ImageCacheFactory" unless const_defined?(:ImageCacheFactory, false); end; end; end
module ::Org; module Allbinary; module Image; module Opengles; autoload :OpenGLImageCacheFactory, "org/allbinary/image/opengles/OpenGLImageCacheFactory" unless const_defined?(:OpenGLImageCacheFactory, false); end; end; end; end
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
autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false)
autoload :GD0SpecialAnimationResources, "org/allbinary/game/canvas/GD0SpecialAnimationResources" unless const_defined?(:GD0SpecialAnimationResources, false)

begin
    GD0SpecialAnimationTouchImageResources.java_static_fields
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
class GD1SpecialAnimationTouchImageResources &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :imageCopyUtil, :imageScaleUtil, :imageCache, :gdResources, :animationInterfaceFactoryInterfaceFactory

    def jfields_org_allbinary_game_canvas_GD1SpecialAnimationTouchImageResources
        @imageCopyUtil = ::Org::Allbinary::Media::Image::ImageCopyUtil.getInstance()
        @imageScaleUtil = ::Org::Allbinary::Media::Image::ImageScaleUtil.getInstance()
        @imageCache = ::Org::Allbinary::Image::ImageCacheFactory.getInstance()
        @gdResources = ::Org::Allbinary::Game::Gd::Resource::GDResources.getInstance()
        @animationInterfaceFactoryInterfaceFactory = GD1SpecialAnimationResources.getInstance()
    end
    

    # throws Exception
    def self.getInstanceOrCreate()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1SpecialAnimationTouchImageResources.new()
        end
        return @@instance
    end
    

    def self.getInstance()
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD1SpecialAnimationTouchImageResources
        @logUtil.putF(@commonStrings.CONSTRUCTOR, self, @commonStrings.CONSTRUCTOR)
        pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        hashTable = @imageCache.getHashtableP()
        scale = GD1LayoutUtil.getInstance().scale
        scaleLayout = 1
        scaleTouchButtons = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        size = 0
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
        GD1SpecialAnimationTouchImageResources.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1SpecialAnimationTouchImageResources.java_static_fields unless @java_static_fields_started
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
            GD1SpecialAnimationTouchImageResources.java_static_fields
            return GD1SpecialAnimationTouchImageResources.const_get(name, false) if GD1SpecialAnimationTouchImageResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDResources, "org/allbinary/game/gd/resource/GDResources" unless const_defined?(:GDResources, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCacheFactory, "org/allbinary/image/ImageCacheFactory" unless const_defined?(:ImageCacheFactory, false); end; end; end
module ::Org; module Allbinary; module Image; module Opengles; autoload :OpenGLImageCacheFactory, "org/allbinary/image/opengles/OpenGLImageCacheFactory" unless const_defined?(:OpenGLImageCacheFactory, false); end; end; end; end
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
autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false)
autoload :GD1SpecialAnimationResources, "org/allbinary/game/canvas/GD1SpecialAnimationResources" unless const_defined?(:GD1SpecialAnimationResources, false)

begin
    GD1SpecialAnimationTouchImageResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
