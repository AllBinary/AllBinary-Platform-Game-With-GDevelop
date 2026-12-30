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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#instancesAsString=,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.animation.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory"

module ::Org; module Allbinary; module Animation; module Image

class GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory &lt; ::Org::Allbinary::Animation::Resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory
    attr_accessor :pointFactory, :specialAnimationResources, :scale, :NaN, :angleIncrement, :sequenceArray

    def jfields_org_allbinary_animation_image_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @specialAnimationResources = ::Org::Allbinary::Game::Canvas::GDGlobalSpecialAnimationResources.getInstance()
        @scale = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        @NaN = 0
        @angleIncrement = 1
        @sequenceArray = [-1]
    end
    

    def initialize()
        super("Game Image Animations", ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable(), ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable(), ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable())
        jfields_org_allbinary_animation_image_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    end
    

    # throws Exception
    def init_j1(level)
        self.init(::Org::Allbinary::Image::ImageCacheFactory.getInstance(), level)
    end
    

    # throws Exception
    def init_j2(imageCache, level)
        if self.isInitialized()
            return
        end
        begin
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
        GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.superclass.java_super_method(:init, 1).bind(self).call(level)
    end
    java_overload_classes(:init_j2) { [::Org::Allbinary::Image::ImageCache, nil] }

    def init(*java_overload_args)
        return init_j1(*java_overload_args) if java_overload_args.length == 1
        return init_j2(*java_overload_args) if java_overload_args.length == 2
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method init takes #{java_overload_args.length} arguments"
    end
    

    def isLoadingLevel(level)
        if level == ::Org::Allbinary::Game::Resource::ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel()
            return true
        else
            return GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.superclass.java_super_method(:isLoadingLevel, 1).bind(self).call(level)
        end
    end
    java_overload :isLoadingLevel, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) end
    

    def isFeature()
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        if features.isFeature(::Org::Allbinary::Game::Configuration::Feature::GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(::Org::Allbinary::Game::Configuration::Feature::GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !(features.isDefault(::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance().OPENGL))
            return true
        else
            return false
        end
    end
    java_overload :isFeature, 0
    

    # throws Exception
    def addRectangles()
    end
    java_overload :addRectangles, 0
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehaviorFactory, "org/allbinary/animation/AnimationBehaviorFactory" unless const_defined?(:AnimationBehaviorFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterfaceComposite, "org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite" unless const_defined?(:AnimationInterfaceFactoryInterfaceComposite, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BaseAnimationInterfaceFactoryInterfaceComposite, "org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite" unless const_defined?(:BaseAnimationInterfaceFactoryInterfaceComposite, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimationBehaviorFactory, "org/allbinary/animation/IndexedAnimationBehaviorFactory" unless const_defined?(:IndexedAnimationBehaviorFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullRotationAnimationFactory, "org/allbinary/animation/NullRotationAnimationFactory" unless const_defined?(:NullRotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :ProceduralAnimationInterfaceFactoryInterface, "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" unless const_defined?(:ProceduralAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BasicAnimationInterfaceFactoryInterface, "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface" unless const_defined?(:BasicAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; module Compound; autoload :SliderAnimationInterfaceFactory, "org/allbinary/animation/compound/SliderAnimationInterfaceFactory" unless const_defined?(:SliderAnimationInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Compound; autoload :SimultaneousCompoundIndexedAnimationInterfaceFactory, "org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimationInterfaceFactory" unless const_defined?(:SimultaneousCompoundIndexedAnimationInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Image; autoload :LazyImageRotationAnimationFactory, "org/allbinary/animation/image/LazyImageRotationAnimationFactory" unless const_defined?(:LazyImageRotationAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Image; autoload :AllBinaryJ2SEImageRotationAnimationFactory, "org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory" unless const_defined?(:AllBinaryJ2SEImageRotationAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Image; module Sprite; autoload :OneRowSpriteIndexedAnimationFactory, "org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory" unless const_defined?(:OneRowSpriteIndexedAnimationFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextAnimationFactory, "org/allbinary/animation/text/CustomTextAnimationFactory" unless const_defined?(:CustomTextAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextBoxIndexedAnimationFactory, "org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory" unless const_defined?(:CustomTextBoxIndexedAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGlobalSpecialAnimationResources, "org/allbinary/game/canvas/GDGlobalSpecialAnimationResources" unless const_defined?(:GDGlobalSpecialAnimationResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Resource; autoload :ResourceLoadingLevelFactory, "org/allbinary/game/resource/ResourceLoadingLevelFactory" unless const_defined?(:ResourceLoadingLevelFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GraphicsFeatureFactory, "org/allbinary/game/configuration/feature/GraphicsFeatureFactory" unless const_defined?(:GraphicsFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCacheFactory, "org/allbinary/image/ImageCacheFactory" unless const_defined?(:ImageCacheFactory, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :PrimitiveIntUtil, "org/allbinary/logic/math/PrimitiveIntUtil" unless const_defined?(:PrimitiveIntUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogFactory, "org/allbinary/logic/communication/log/LogFactory" unless const_defined?(:LogFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :StdUtil, "org/allbinary/logic/StdUtil" unless const_defined?(:StdUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashtable, "org/allbinary/util/ABHashtable" unless const_defined?(:ABHashtable, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
