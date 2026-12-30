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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,,Enemy,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas.node.action

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action

#LayoutExternalAction name=Phase1
class GD0ExternalAction0GDNodes
    attr_accessor :stringUtil, :EMPTY_STRING, :nullUtil, :arrayUtil, :basicColorUtil, :smallBasicColorCacheFactory, :pointFactory, :gameTickTimeDelayHelper, :gameTickDisplayInfoSingleton, :smallIntegerSingletonFactory, :gameGlobalsFactory, :gdBehaviorUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :gdObjectsFactory, :imageResources, :resources, :abeClientInformation, :scale, :halfScale, :scaleTouchButtons

    def jfields_org_allbinary_game_canvas_node_action_GD0ExternalAction0GDNodes
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @EMPTY_STRING = @stringUtil.EMPTY_STRING
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @smallBasicColorCacheFactory = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @gdBehaviorUtil = ::Org::Allbinary::Game::Layer::Behavior::GDBehaviorUtil.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        @gdObjectsFactory = ::Org::Allbinary::Game::Canvas::GD0GDObjectsFactory.getInstance()
        @imageResources = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationImageResources.getInstance()
        @resources = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGDResources.getInstance()
        @abeClientInformation = ::Org::Allbinary::Game::Canvas::GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION
        @scale = ::Org::Allbinary::Game::Canvas::GD0LayoutUtil.getInstance().scale
        @halfScale = (@scale) / 2.0
        @scaleTouchButtons = 1.0
    end

    def initialize
        jfields_org_allbinary_game_canvas_node_action_GD0ExternalAction0GDNodes
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0ExternalAction0GDNodes.new()
        end
        return @@instance
    end

    def self.instance()
        GD0ExternalAction0GDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0ExternalAction0GDNodes.java_static_fields unless @java_static_fields_started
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
            GD0ExternalAction0GDNodes.java_static_fields
            return GD0ExternalAction0GDNodes.const_get(name, false) if GD0ExternalAction0GDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONTokener, "org/json/me/JSONTokener" unless const_defined?(:JSONTokener, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Animation; module Special; autoload :SpecialAnimation, "org/allbinary/animation/special/SpecialAnimation" unless const_defined?(:SpecialAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :ABToGBUtil, "org/allbinary/game/canvas/ABToGBUtil" unless const_defined?(:ABToGBUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0GDObjectsFactory, "org/allbinary/game/canvas/GD0GDObjectsFactory" unless const_defined?(:GD0GDObjectsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationGDResources, "org/allbinary/game/canvas/GD0SpecialAnimationGDResources" unless const_defined?(:GD0SpecialAnimationGDResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationImageResources, "org/allbinary/game/canvas/GD0SpecialAnimationImageResources" unless const_defined?(:GD0SpecialAnimationImageResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameSoftwareInfo, "org/allbinary/game/canvas/GDGameSoftwareInfo" unless const_defined?(:GDGameSoftwareInfo, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGlobalsGDObjectsFactory, "org/allbinary/game/canvas/GDGlobalsGDObjectsFactory" unless const_defined?(:GDGlobalsGDObjectsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGlobalsGDResources, "org/allbinary/game/canvas/GDGlobalsGDResources" unless const_defined?(:GDGlobalsGDResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectOnlyPrimitiveDrawing, "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing" unless const_defined?(:GDRectOnlyPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingLinesOnly, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly" unless const_defined?(:GDPrimitiveDrawingLinesOnly, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectFactory, "org/allbinary/game/layout/GDObjectFactory" unless const_defined?(:GDObjectFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :PathFindingBehavior, "org/allbinary/game/layer/behavior/PathFindingBehavior" unless const_defined?(:PathFindingBehavior, false); end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelperFactory, "org/allbinary/time/GameTickTimeDelayHelperFactory" unless const_defined?(:GameTickTimeDelayHelperFactory, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PlayerComposite, "org/allbinary/media/audio/PlayerComposite" unless const_defined?(:PlayerComposite, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :PathFindingThreadPool, "org/allbinary/thread/PathFindingThreadPool" unless const_defined?(:PathFindingThreadPool, false); end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonPhoneStrings, "org/allbinary/string/CommonPhoneStrings" unless const_defined?(:CommonPhoneStrings, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end

begin
    GD0ExternalAction0GDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>#objectsGroupsAsString=,,Enemy,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas.node.action

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action

#LayoutExternalAction name=Phase1
class GD0ExternalAction1GDNodes
    attr_accessor :stringUtil, :EMPTY_STRING, :nullUtil, :arrayUtil, :basicColorUtil, :smallBasicColorCacheFactory, :pointFactory, :gameTickTimeDelayHelper, :gameTickDisplayInfoSingleton, :smallIntegerSingletonFactory, :gameGlobalsFactory, :gdBehaviorUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :gdObjectsFactory, :imageResources, :resources, :abeClientInformation, :scale, :halfScale, :scaleTouchButtons

    def jfields_org_allbinary_game_canvas_node_action_GD0ExternalAction1GDNodes
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @EMPTY_STRING = @stringUtil.EMPTY_STRING
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @smallBasicColorCacheFactory = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @gdBehaviorUtil = ::Org::Allbinary::Game::Layer::Behavior::GDBehaviorUtil.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @globals = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGlobals.getInstance()
        @gdObjectsFactory = ::Org::Allbinary::Game::Canvas::GD0GDObjectsFactory.getInstance()
        @imageResources = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationImageResources.getInstance()
        @resources = ::Org::Allbinary::Game::Canvas::GD0SpecialAnimationGDResources.getInstance()
        @abeClientInformation = ::Org::Allbinary::Game::Canvas::GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION
        @scale = ::Org::Allbinary::Game::Canvas::GD0LayoutUtil.getInstance().scale
        @halfScale = (@scale) / 2.0
        @scaleTouchButtons = 1.0
    end

    def initialize
        jfields_org_allbinary_game_canvas_node_action_GD0ExternalAction1GDNodes
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0ExternalAction1GDNodes.new()
        end
        return @@instance
    end

    def self.instance()
        GD0ExternalAction1GDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0ExternalAction1GDNodes.java_static_fields unless @java_static_fields_started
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
            GD0ExternalAction1GDNodes.java_static_fields
            return GD0ExternalAction1GDNodes.const_get(name, false) if GD0ExternalAction1GDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONTokener, "org/json/me/JSONTokener" unless const_defined?(:JSONTokener, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Animation; module Special; autoload :SpecialAnimation, "org/allbinary/animation/special/SpecialAnimation" unless const_defined?(:SpecialAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :ABToGBUtil, "org/allbinary/game/canvas/ABToGBUtil" unless const_defined?(:ABToGBUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0GDObjectsFactory, "org/allbinary/game/canvas/GD0GDObjectsFactory" unless const_defined?(:GD0GDObjectsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationGDResources, "org/allbinary/game/canvas/GD0SpecialAnimationGDResources" unless const_defined?(:GD0SpecialAnimationGDResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0SpecialAnimationImageResources, "org/allbinary/game/canvas/GD0SpecialAnimationImageResources" unless const_defined?(:GD0SpecialAnimationImageResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameSoftwareInfo, "org/allbinary/game/canvas/GDGameSoftwareInfo" unless const_defined?(:GDGameSoftwareInfo, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGlobalsGDObjectsFactory, "org/allbinary/game/canvas/GDGlobalsGDObjectsFactory" unless const_defined?(:GDGlobalsGDObjectsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGlobalsGDResources, "org/allbinary/game/canvas/GDGlobalsGDResources" unless const_defined?(:GDGlobalsGDResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectOnlyPrimitiveDrawing, "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing" unless const_defined?(:GDRectOnlyPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingLinesOnly, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly" unless const_defined?(:GDPrimitiveDrawingLinesOnly, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectFactory, "org/allbinary/game/layout/GDObjectFactory" unless const_defined?(:GDObjectFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :PathFindingBehavior, "org/allbinary/game/layer/behavior/PathFindingBehavior" unless const_defined?(:PathFindingBehavior, false); end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelperFactory, "org/allbinary/time/GameTickTimeDelayHelperFactory" unless const_defined?(:GameTickTimeDelayHelperFactory, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PlayerComposite, "org/allbinary/media/audio/PlayerComposite" unless const_defined?(:PlayerComposite, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :PathFindingThreadPool, "org/allbinary/thread/PathFindingThreadPool" unless const_defined?(:PathFindingThreadPool, false); end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonPhoneStrings, "org/allbinary/string/CommonPhoneStrings" unless const_defined?(:CommonPhoneStrings, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end

begin
    GD0ExternalAction1GDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#objectsGroupsAsString=,,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas.node.action

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action

#LayoutExternalAction name=Title
class GD1ExternalAction0GDNodes
    attr_accessor :stringUtil, :EMPTY_STRING, :nullUtil, :arrayUtil, :basicColorUtil, :smallBasicColorCacheFactory, :pointFactory, :gameTickTimeDelayHelper, :gameTickDisplayInfoSingleton, :smallIntegerSingletonFactory, :gameGlobalsFactory, :gdBehaviorUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :gdObjectsFactory, :imageResources, :resources, :abeClientInformation, :scale, :halfScale, :scaleTouchButtons

    def jfields_org_allbinary_game_canvas_node_action_GD1ExternalAction0GDNodes
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @EMPTY_STRING = @stringUtil.EMPTY_STRING
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @smallBasicColorCacheFactory = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @gdBehaviorUtil = ::Org::Allbinary::Game::Layer::Behavior::GDBehaviorUtil.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @globals = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationGlobals.getInstance()
        @gdObjectsFactory = ::Org::Allbinary::Game::Canvas::GD1GDObjectsFactory.getInstance()
        @imageResources = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationImageResources.getInstance()
        @resources = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationGDResources.getInstance()
        @abeClientInformation = ::Org::Allbinary::Game::Canvas::GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION
        @scale = ::Org::Allbinary::Game::Canvas::GD1LayoutUtil.getInstance().scale
        @halfScale = (@scale) / 2.0
        @scaleTouchButtons = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
    end

    def initialize
        jfields_org_allbinary_game_canvas_node_action_GD1ExternalAction0GDNodes
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1ExternalAction0GDNodes.new()
        end
        return @@instance
    end

    def self.instance()
        GD1ExternalAction0GDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1ExternalAction0GDNodes.java_static_fields unless @java_static_fields_started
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
            GD1ExternalAction0GDNodes.java_static_fields
            return GD1ExternalAction0GDNodes.const_get(name, false) if GD1ExternalAction0GDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONTokener, "org/json/me/JSONTokener" unless const_defined?(:JSONTokener, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Animation; module Special; autoload :SpecialAnimation, "org/allbinary/animation/special/SpecialAnimation" unless const_defined?(:SpecialAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :ABToGBUtil, "org/allbinary/game/canvas/ABToGBUtil" unless const_defined?(:ABToGBUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1GDObjectsFactory, "org/allbinary/game/canvas/GD1GDObjectsFactory" unless const_defined?(:GD1GDObjectsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationGDResources, "org/allbinary/game/canvas/GD1SpecialAnimationGDResources" unless const_defined?(:GD1SpecialAnimationGDResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationImageResources, "org/allbinary/game/canvas/GD1SpecialAnimationImageResources" unless const_defined?(:GD1SpecialAnimationImageResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameSoftwareInfo, "org/allbinary/game/canvas/GDGameSoftwareInfo" unless const_defined?(:GDGameSoftwareInfo, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGlobalsGDObjectsFactory, "org/allbinary/game/canvas/GDGlobalsGDObjectsFactory" unless const_defined?(:GDGlobalsGDObjectsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGlobalsGDResources, "org/allbinary/game/canvas/GDGlobalsGDResources" unless const_defined?(:GDGlobalsGDResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectOnlyPrimitiveDrawing, "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing" unless const_defined?(:GDRectOnlyPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingLinesOnly, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly" unless const_defined?(:GDPrimitiveDrawingLinesOnly, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectFactory, "org/allbinary/game/layout/GDObjectFactory" unless const_defined?(:GDObjectFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :PathFindingBehavior, "org/allbinary/game/layer/behavior/PathFindingBehavior" unless const_defined?(:PathFindingBehavior, false); end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelperFactory, "org/allbinary/time/GameTickTimeDelayHelperFactory" unless const_defined?(:GameTickTimeDelayHelperFactory, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PlayerComposite, "org/allbinary/media/audio/PlayerComposite" unless const_defined?(:PlayerComposite, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :PathFindingThreadPool, "org/allbinary/thread/PathFindingThreadPool" unless const_defined?(:PathFindingThreadPool, false); end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonPhoneStrings, "org/allbinary/string/CommonPhoneStrings" unless const_defined?(:CommonPhoneStrings, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end

begin
    GD1ExternalAction0GDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#objectsGroupsAsString=,,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas.node.action

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas; module Node; module Action

#LayoutExternalAction name=Title
class GD1ExternalAction1GDNodes
    attr_accessor :stringUtil, :EMPTY_STRING, :nullUtil, :arrayUtil, :basicColorUtil, :smallBasicColorCacheFactory, :pointFactory, :gameTickTimeDelayHelper, :gameTickDisplayInfoSingleton, :smallIntegerSingletonFactory, :gameGlobalsFactory, :gdBehaviorUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals, :gdObjectsFactory, :imageResources, :resources, :abeClientInformation, :scale, :halfScale, :scaleTouchButtons

    def jfields_org_allbinary_game_canvas_node_action_GD1ExternalAction1GDNodes
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @EMPTY_STRING = @stringUtil.EMPTY_STRING
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @smallBasicColorCacheFactory = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
        @gameTickDisplayInfoSingleton = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
        @gdBehaviorUtil = ::Org::Allbinary::Game::Layer::Behavior::GDBehaviorUtil.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = ::Org::Allbinary::Game::Canvas::GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @globals = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationGlobals.getInstance()
        @gdObjectsFactory = ::Org::Allbinary::Game::Canvas::GD1GDObjectsFactory.getInstance()
        @imageResources = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationImageResources.getInstance()
        @resources = ::Org::Allbinary::Game::Canvas::GD1SpecialAnimationGDResources.getInstance()
        @abeClientInformation = ::Org::Allbinary::Game::Canvas::GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION
        @scale = ::Org::Allbinary::Game::Canvas::GD1LayoutUtil.getInstance().scale
        @halfScale = (@scale) / 2.0
        @scaleTouchButtons = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
    end

    def initialize
        jfields_org_allbinary_game_canvas_node_action_GD1ExternalAction1GDNodes
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1ExternalAction1GDNodes.new()
        end
        return @@instance
    end

    def self.instance()
        GD1ExternalAction1GDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1ExternalAction1GDNodes.java_static_fields unless @java_static_fields_started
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
            GD1ExternalAction1GDNodes.java_static_fields
            return GD1ExternalAction1GDNodes.const_get(name, false) if GD1ExternalAction1GDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONTokener, "org/json/me/JSONTokener" unless const_defined?(:JSONTokener, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Animation; module Special; autoload :SpecialAnimation, "org/allbinary/animation/special/SpecialAnimation" unless const_defined?(:SpecialAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :ABToGBUtil, "org/allbinary/game/canvas/ABToGBUtil" unless const_defined?(:ABToGBUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1GDObjectsFactory, "org/allbinary/game/canvas/GD1GDObjectsFactory" unless const_defined?(:GD1GDObjectsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationGDResources, "org/allbinary/game/canvas/GD1SpecialAnimationGDResources" unless const_defined?(:GD1SpecialAnimationGDResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1SpecialAnimationImageResources, "org/allbinary/game/canvas/GD1SpecialAnimationImageResources" unless const_defined?(:GD1SpecialAnimationImageResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameSoftwareInfo, "org/allbinary/game/canvas/GDGameSoftwareInfo" unless const_defined?(:GDGameSoftwareInfo, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGlobalsGDObjectsFactory, "org/allbinary/game/canvas/GDGlobalsGDObjectsFactory" unless const_defined?(:GDGlobalsGDObjectsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGlobalsGDResources, "org/allbinary/game/canvas/GDGlobalsGDResources" unless const_defined?(:GDGlobalsGDResources, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectOnlyPrimitiveDrawing, "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing" unless const_defined?(:GDRectOnlyPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawingLinesOnly, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly" unless const_defined?(:GDPrimitiveDrawingLinesOnly, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :GDBehaviorUtil, "org/allbinary/game/layer/behavior/GDBehaviorUtil" unless const_defined?(:GDBehaviorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObjectFactory, "org/allbinary/game/layout/GDObjectFactory" unless const_defined?(:GDObjectFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Behavior; autoload :PathFindingBehavior, "org/allbinary/game/layer/behavior/PathFindingBehavior" unless const_defined?(:PathFindingBehavior, false); end; end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelperFactory, "org/allbinary/time/GameTickTimeDelayHelperFactory" unless const_defined?(:GameTickTimeDelayHelperFactory, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PlayerComposite, "org/allbinary/media/audio/PlayerComposite" unless const_defined?(:PlayerComposite, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :PathFindingThreadPool, "org/allbinary/thread/PathFindingThreadPool" unless const_defined?(:PathFindingThreadPool, false); end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonPhoneStrings, "org/allbinary/string/CommonPhoneStrings" unless const_defined?(:CommonPhoneStrings, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end

begin
    GD1ExternalAction1GDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
