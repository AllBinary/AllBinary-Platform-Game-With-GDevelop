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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

#LayoutExternalEvent name=Phase1
class GD0SpecialAnimationExternalEventGDNodes &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :stringUtil, :nullUtil, :arrayUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

    def jfields_org_allbinary_game_canvas_GD0SpecialAnimationExternalEventGDNodes
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @globals = GD0SpecialAnimationGlobals.getInstance()
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0SpecialAnimationExternalEventGDNodes.new()
        end
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD0SpecialAnimationExternalEventGDNodes
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD0SpecialAnimationExternalEventGDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0SpecialAnimationExternalEventGDNodes.java_static_fields unless @java_static_fields_started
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
            GD0SpecialAnimationExternalEventGDNodes.java_static_fields
            return GD0SpecialAnimationExternalEventGDNodes.const_get(name, false) if GD0SpecialAnimationExternalEventGDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)

begin
    GD0SpecialAnimationExternalEventGDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutExternalEvent name=Title
class GD1SpecialAnimationExternalEventGDNodes &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :stringUtil, :nullUtil, :arrayUtil, :gdUtil, :gameGlobals, :gdExtensionGDNodes, :globals

    def jfields_org_allbinary_game_canvas_GD1SpecialAnimationExternalEventGDNodes
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @nullUtil = ::Org::Allbinary::Logic::NullUtil.getInstance()
        @arrayUtil = ::Org::Allbinary::Util::ArrayUtil.getInstance()
        @gdUtil = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @gameGlobals = GDGameGlobals.getInstance()
        @gdExtensionGDNodes = ::Org::Allbinary::Game::Canvas::GDExtensionGDNodes.getInstance()
        @globals = GD1SpecialAnimationGlobals.getInstance()
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1SpecialAnimationExternalEventGDNodes.new()
        end
        return @@instance
    end
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD1SpecialAnimationExternalEventGDNodes
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD1SpecialAnimationExternalEventGDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1SpecialAnimationExternalEventGDNodes.java_static_fields unless @java_static_fields_started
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
            GD1SpecialAnimationExternalEventGDNodes.java_static_fields
            return GD1SpecialAnimationExternalEventGDNodes.const_get(name, false) if GD1SpecialAnimationExternalEventGDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDExtensionGDNodes, "org/allbinary/game/canvas/GDExtensionGDNodes" unless const_defined?(:GDExtensionGDNodes, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Rand; autoload :MyRandomFactory, "org/allbinary/game/rand/MyRandomFactory" unless const_defined?(:MyRandomFactory, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)

begin
    GD1SpecialAnimationExternalEventGDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
