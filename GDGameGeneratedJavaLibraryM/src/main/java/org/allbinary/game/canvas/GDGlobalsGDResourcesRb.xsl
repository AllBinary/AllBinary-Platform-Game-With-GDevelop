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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

class GDGlobalsGDResources &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :basicColorUtil, :pointFactory, :smallBasicColorCacheFactory, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :specialAnimationResources, :animationInterfaceFactoryInterfaceFactory

    def jfields_org_allbinary_game_canvas_GDGlobalsGDResources
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @smallBasicColorCacheFactory = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @specialAnimationResources = GDGlobalSpecialAnimationResources.getInstance()
        @animationInterfaceFactoryInterfaceFactory = ::Org::Allbinary::Animation::Image::GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new()
    end
    

    # throws Exception
    def self.getInstanceOrCreate()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GDGlobalsGDResources.new()
        end
        return @@instance
    end
    

    def self.getInstance()
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GDGlobalsGDResources
        @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        openGLFeatureFactory = ::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance()
        isThreed = false
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)
            isThreed = true
        end
        @animationInterfaceFactoryInterfaceFactory.init(-1)
        scale = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        colorAsInt = 0
        basicColor = nil
        size = 0
        @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
    end

    def self.instance()
        GDGlobalsGDResources.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GDGlobalsGDResources.java_static_fields unless @java_static_fields_started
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
            GDGlobalsGDResources.java_static_fields
            return GDGlobalsGDResources.const_get(name, false) if GDGlobalsGDResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterfaceComposite, "org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite" unless const_defined?(:AnimationInterfaceFactoryInterfaceComposite, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BaseAnimationInterfaceFactoryInterfaceComposite, "org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite" unless const_defined?(:BaseAnimationInterfaceFactoryInterfaceComposite, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BasicAnimationInterfaceFactoryInterface, "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface" unless const_defined?(:BasicAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullAnimationFactory, "org/allbinary/animation/NullAnimationFactory" unless const_defined?(:NullAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :ProceduralAnimationInterfaceFactoryInterface, "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" unless const_defined?(:ProceduralAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :RotationAnimationFactory, "org/allbinary/animation/RotationAnimationFactory" unless const_defined?(:RotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; module Image; autoload :GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" unless const_defined?(:GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextAnimationFactory, "org/allbinary/animation/text/CustomTextAnimationFactory" unless const_defined?(:CustomTextAnimationFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDCustomGameLayerFactory, "org/allbinary/game/layer/GDCustomGameLayerFactory" unless const_defined?(:GDCustomGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDIndividualAnimationBehaviorFactory, "org/allbinary/game/layer/GDIndividualAnimationBehaviorFactory" unless const_defined?(:GDIndividualAnimationBehaviorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDAnimationBehaviorBase, "org/allbinary/game/layer/GDAnimationBehaviorBase" unless const_defined?(:GDAnimationBehaviorBase, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDAnimationBehaviorBaseFactory, "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory" unless const_defined?(:GDAnimationBehaviorBaseFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRotationBehaviorFactory, "org/allbinary/game/layer/GDRotationBehaviorFactory" unless const_defined?(:GDRotationBehaviorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)
autoload :GDGlobalSpecialAnimationResources, "org/allbinary/game/canvas/GDGlobalSpecialAnimationResources" unless const_defined?(:GDGlobalSpecialAnimationResources, false)

begin
    GDGlobalsGDResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
