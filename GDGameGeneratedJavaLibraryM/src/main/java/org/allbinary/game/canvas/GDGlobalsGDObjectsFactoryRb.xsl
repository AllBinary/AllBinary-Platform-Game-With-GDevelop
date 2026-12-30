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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layout/GDObject"

module ::Org; module Allbinary; module Game; module Canvas

class GDGlobalsGDObjectsFactory
    attr_accessor :logUtil, :stringUtil, :gdBehaviorUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes
    #ObjectsGroups - GDObject
    class Enemy &lt; ::Org::Allbinary::Game::Layout::GDObject
        attr_accessor :stringUtil, :tsUtil

        def jfields_org_allbinary_game_canvas_GDGlobalsGDObjectsFactory_Enemy
            @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
            @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        end
        

        def initialize(width, height, name, type)
            super(width, height, name, type)
            jfields_org_allbinary_game_canvas_GDGlobalsGDObjectsFactory_Enemy
        end
        

        def reset()
            @initialVariables.reset()
        end
        java_overload :reset, 0
    end

    def jfields_org_allbinary_game_canvas_GDGlobalsGDObjectsFactory
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @gdBehaviorUtil = ::Org::Allbinary::Game::Layer::Behavior::GDBehaviorUtil.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
    end
    

    def self.getInstanceOrCreate()
        return @@jfields_org_allbinary_game_canvas_GDGlobalsGDObjectsFactory_instance
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_canvas_GDGlobalsGDObjectsFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_GDGlobalsGDObjectsFactory
    end

    def self.instance()
        GDGlobalsGDObjectsFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_canvas_GDGlobalsGDObjectsFactory_instance) ? @@jfields_org_allbinary_game_canvas_GDGlobalsGDObjectsFactory_instance : nil
    end

    def self.instance=(value)
        GDGlobalsGDObjectsFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_canvas_GDGlobalsGDObjectsFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_canvas_GDGlobalsGDObjectsFactory_instance = GDGlobalsGDObjectsFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDGlobalsGDObjectsFactory.java_static_fields
            return GDGlobalsGDObjectsFactory.const_get(name, false) if GDGlobalsGDObjectsFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :SWTUtil, "org/allbinary/game/layer/SWTUtil" unless const_defined?(:SWTUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectFactory, "org/allbinary/game/layout/GDObjectFactory" unless const_defined?(:GDObjectFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)

begin
    GDGlobalsGDObjectsFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
