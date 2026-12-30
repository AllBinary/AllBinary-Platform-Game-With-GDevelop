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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layer/GDGameLayerFactory"

module ::Org; module Allbinary; module Game; module Layer

class GDCustomGameLayerFactory &lt; GDGameLayerFactory
    attr_accessor :primitiveDrawingAnimationFactory, :width, :height

    def jfields_org_allbinary_game_layer_GDCustomGameLayerFactory
        @primitiveDrawingAnimationFactory = nil unless instance_variable_defined?(:@primitiveDrawingAnimationFactory)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
    end
    

    def initialize(primitiveDrawingAnimationFactory, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory)
        super(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, true)
        jfields_org_allbinary_game_layer_GDCustomGameLayerFactory
        @primitiveDrawingAnimationFactory = primitiveDrawingAnimationFactory
        @width = layerInfo.getWidth()
        @height = layerInfo.getHeight()
    end
    

    # throws Exception
    def create(layoutIndex, name, gdObject, scaleX, scaleY, collidableBehavior)
        scaleX = scaleX.to_f
        scaleY = scaleY.to_f
        if !(name.start_with?(gdObject.name))
            stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @logUtil.put(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(name).append(" 0GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(@animationInterfaceFactoryInterfaceArray.length).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(stringUtil.toString(@animationInterfaceFactoryInterfaceArray[0])).to_s, self, "create", StandardError.new())
        end
        gdObjectWidth = gdObject.Width(nil)
        gdObjectHeight = gdObject.Height(nil)
        if gdObjectWidth != 0 &amp;&amp; gdObjectHeight != 0 &amp;&amp; (@width != gdObjectWidth || @height != gdObjectHeight)
            @layerInfo.setWidth(gdObjectWidth)
            @layerInfo.setHeight(gdObjectHeight)
        else
            @layerInfo.setWidth(@width)
            @layerInfo.setHeight(@height)
        end
        rectangle = self.init(gdObject, scaleX, scaleY)
        gameLayer = GDCustomGameLayer.new(layoutIndex, @primitiveDrawingAnimationFactory.getInstance(0), @gameLayerList, @gameLayerDestroyedList, @behaviorList, ::Org::Allbinary::Game::Multiplayer::Layer::RemoteInfo::REMOTE_INFO, @groupInterface, name, @animationInterfaceFactoryInterfaceArray, @proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, @rectangleArrayOfArrays, gdObject, @animationBehaviorFactory.create(), @resetAnimationBehavior)
        if gameLayer.hasCollisionMask()
            gameLayer.setCollidableInferface(::Org::Allbinary::Game::Layer::Special::GDCustomMaskCollidableBehavior.new(collidableBehavior, true))
        else
            gameLayer.setCollidableInferface(::Org::Allbinary::Game::Layer::Special::GDCustomCollidableBehavior.new(collidableBehavior, true))
        end
        return gameLayer
    end
    java_overload :create, 6, -&gt; { [nil, nil, ::Org::Allbinary::Game::Layout::GDObject, nil, nil, ::Org::Allbinary::Game::Layer::Special::GDConditionWithGroupActions] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Game::Layout::GDObject)) &amp;&amp; java_overload_args[3].is_a?(::Numeric) &amp;&amp; java_overload_args[4].is_a?(::Numeric) &amp;&amp; (java_overload_args[5].nil? || java_overload_args[5].is_a?(::Org::Allbinary::Game::Layer::Special::GDConditionWithGroupActions)) end
    

    def init(gdObject, scaleX, scaleY)
        scaleX = scaleX.to_f
        scaleY = scaleY.to_f
        gdObject.updateScale(scaleX, scaleY)
        rectangle = ::Org::Allbinary::Graphics::Rectangle.new(::Org::Allbinary::Graphics::PointFactory.getInstance().ZERO_ZERO, (((@layerInfo.getWidth() * scaleX)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((@layerInfo.getHeight() * scaleY)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        return rectangle
    end
    java_overload :init, 3, -&gt; { [::Org::Allbinary::Game::Layout::GDObject, nil, nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) &amp;&amp; java_overload_args[1].is_a?(::Numeric) &amp;&amp; java_overload_args[2].is_a?(::Numeric) end
end

module ::Org; module Allbinary; module Animation; autoload :Animation, "org/allbinary/animation/Animation" unless const_defined?(:Animation, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BasicAnimationInterfaceFactoryInterface, "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface" unless const_defined?(:BasicAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :ProceduralAnimationInterfaceFactoryInterface, "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" unless const_defined?(:ProceduralAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDCustomCollidableBehavior, "org/allbinary/game/layer/special/GDCustomCollidableBehavior" unless const_defined?(:GDCustomCollidableBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDCustomMaskCollidableBehavior, "org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior" unless const_defined?(:GDCustomMaskCollidableBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Multiplayer; module Layer; autoload :RemoteInfo, "org/allbinary/game/multiplayer/layer/RemoteInfo" unless const_defined?(:RemoteInfo, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
autoload :GDAnimationBehaviorBaseFactory, "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory" unless const_defined?(:GDAnimationBehaviorBaseFactory, false)
autoload :GDCustomGameLayer, "org/allbinary/game/layer/GDCustomGameLayer" unless const_defined?(:GDCustomGameLayer, false)
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
