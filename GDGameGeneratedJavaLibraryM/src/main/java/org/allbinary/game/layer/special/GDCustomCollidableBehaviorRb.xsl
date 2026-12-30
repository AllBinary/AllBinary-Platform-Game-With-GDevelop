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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer.special

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/collision/CollidableBaseBehavior"

module ::Org; module Allbinary; module Game; module Layer; module Special

class GDCustomCollidableBehavior &lt; ::Org::Allbinary::Game::Collision::CollidableBaseBehavior
    attr_accessor :stringUtil, :conditionWIthGroupActions

    def jfields_org_allbinary_game_layer_special_GDCustomCollidableBehavior
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @conditionWIthGroupActions = nil unless instance_variable_defined?(:@conditionWIthGroupActions)
    end
    

    def initialize(collidableBehavior, collidable)
        super(collidable)
        jfields_org_allbinary_game_layer_special_GDCustomCollidableBehavior
        @conditionWIthGroupActions = collidableBehavior
    end
    

    def isCollision(ownerLayer, collisionLayer)
        collisionMaskCustomGameLayer = (collisionLayer)
        return GDCustomCollidableBehavior.superclass.java_super_method(:isCollision, 2).bind(self).call(ownerLayer, collisionLayer)
    end
    java_overload :isCollision, 2, -&gt; { [::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Game::Layer::CollidableCompositeLayer] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) end
    

    def isCollision2(ownerLayer, collisionLayer)
        if (collisionLayer.getCollidableInferface()).conditionWIthGroupActions.groupWithActionsList.size() &gt; 0
            if ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]
                return GDCustomCollidableBehavior.superclass.java_super_method(:isCollision, 2).bind(self).call(ownerLayer, collisionLayer)
            end
        else
        end
        return false
    end
    java_overload :isCollision2, 2, -&gt; { [::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Game::Layer::CollidableCompositeLayer] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) end
    

    # throws Exception
    def collide(ownerLayer, collisionLayer)
        if (collisionLayer).isDestroyed()
            return
        end
        if (ownerLayer).isDestroyed()
            return
        end
        if @conditionWIthGroupActions.groupWithActionsList.size() &gt; 0
            groupInterfaceArray = collisionLayer.getGroupInterface()
            size = groupInterfaceArray.length
            indexOfGroup = 0
            node = nil
            index = 0
            while index &lt; size
                indexOfGroup = @conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray[index])
                if indexOfGroup &gt;= 0
                    node = (@conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup))
                    if true
                        raise RuntimeError.new()
                    end
                    tempGameLayerUtil = TempGameLayerUtil.getInstance()
                    tempGameLayerUtil.clear()
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer
                    tempGameLayerUtil.clear2()
                end
                index += 1
            end
        else
        end
    end
    java_overload :collide, 2, -&gt; { [::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Game::Layer::CollidableCompositeLayer] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) end
    

    def isCollisionInterface(ownerLayer, collidableInterfaceCompositeInterface)
        ::Org::Allbinary::Logic::Communication::Log::ForcedLogUtil.log("No Longer Used", self)
        return false
    end
    java_overload :isCollisionInterface, 2, -&gt; { [::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Game::Collision::CollidableInterfaceCompositeInterface] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Collision::CollidableInterfaceCompositeInterface)) end
    

    # throws Exception
    def collideInterface(ownerLayer, collidableInterfaceCompositeInterface)
        ::Org::Allbinary::Logic::Communication::Log::ForcedLogUtil.log("No Longer Used", self)
    end
    java_overload :collideInterface, 2, -&gt; { [::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Game::Collision::CollidableInterfaceCompositeInterface] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Collision::CollidableInterfaceCompositeInterface)) end
    

    def toString(ownerLayer, collisionLayer, stringBuilder)
        size = ownerLayer.getGroupInterface().length
        index = 0
        while index &lt; size
            stringBuilder.append(@stringUtil.toString(ownerLayer.getGroupInterface()[index]))
            index += 1
        end
        stringBuilder.append(" != ")
        size = collisionLayer.getGroupInterface().length
        index = 0
        while index &lt; size
            stringBuilder.append(@stringUtil.toString(collisionLayer.getGroupInterface()[index]))
            index += 1
        end
        return stringBuilder.to_s
    end
    java_overload :toString, 3, -&gt; { [::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Logic::StringPackage::StringMaker] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) &amp;&amp; (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Logic::StringPackage::StringMaker)) end
end

module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Collision; autoload :CollidableInterfaceCompositeInterface, "org/allbinary/game/collision/CollidableInterfaceCompositeInterface" unless const_defined?(:CollidableInterfaceCompositeInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :GroupInterface, "org/allbinary/game/identification/GroupInterface" unless const_defined?(:GroupInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDCustomGameLayer, "org/allbinary/game/layer/GDCustomGameLayer" unless const_defined?(:GDCustomGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :ForcedLogUtil, "org/allbinary/logic/communication/log/ForcedLogUtil" unless const_defined?(:ForcedLogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :BasicGeographicMap, "org/allbinary/media/graphics/geography/map/BasicGeographicMap" unless const_defined?(:BasicGeographicMap, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellPosition, "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" unless const_defined?(:GeographicMapCellPosition, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellType, "org/allbinary/media/graphics/geography/map/GeographicMapCellType" unless const_defined?(:GeographicMapCellType, false); end; end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCompositeInterface, "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" unless const_defined?(:GeographicMapCompositeInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :SimpleGeographicMapCellPositionFactory, "org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" unless const_defined?(:SimpleGeographicMapCellPositionFactory, false); end; end; end; end; end; end
autoload :CollidableDestroyableDamageableLayer, "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" unless const_defined?(:CollidableDestroyableDamageableLayer, false)
autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false)
autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false)

end; end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
