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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutExternalEvent name=Phase1
class GD0SpecialAnimationExternalLayoutGDNodes &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :globals, :layoutNameList, :layoutGDNodeList

    def jfields_org_allbinary_game_canvas_GD0SpecialAnimationExternalLayoutGDNodes
        @globals = GD0SpecialAnimationGlobals.getInstance()
        @layoutNameList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @layoutGDNodeList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD0SpecialAnimationExternalLayoutGDNodes.new()
        end
        return @@instance
    end
    

    def createSpecialAnimationImageResources()
        begin
            return GD0SpecialAnimationImageResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + "GD0SpecialAnimationImageResources", self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createSpecialAnimationImageResources, 0
    

    def createSpecialAnimationGDResources()
        begin
            return GD0SpecialAnimationGDResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createSpecialAnimationGDResources, 0
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD0SpecialAnimationExternalLayoutGDNodes
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
            imageResources = self.createSpecialAnimationImageResources()
            resources = self.createSpecialAnimationGDResources()
            GD0Game0ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources)
            @layoutNameList.add("LandscapeBases")
            @layoutGDNodeList.add(@globals.LandscapeBasesGDNode)
            GD0Game1ExternalLinkLayoutGDNode.getInstance().init(imageResources, resources)
            @layoutNameList.add("PortraitBases")
            @layoutGDNodeList.add(@globals.PortraitBasesGDNode)
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD0SpecialAnimationExternalLayoutGDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD0SpecialAnimationExternalLayoutGDNodes.java_static_fields unless @java_static_fields_started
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
            GD0SpecialAnimationExternalLayoutGDNodes.java_static_fields
            return GD0SpecialAnimationExternalLayoutGDNodes.const_get(name, false) if GD0SpecialAnimationExternalLayoutGDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
autoload :GD0Game0ExternalLinkLayoutGDNode, "org/allbinary/game/canvas/GD0Game0ExternalLinkLayoutGDNode" unless const_defined?(:GD0Game0ExternalLinkLayoutGDNode, false)
autoload :GD0Game1ExternalLinkLayoutGDNode, "org/allbinary/game/canvas/GD0Game1ExternalLinkLayoutGDNode" unless const_defined?(:GD0Game1ExternalLinkLayoutGDNode, false)
autoload :GD0SpecialAnimationGDResources, "org/allbinary/game/canvas/GD0SpecialAnimationGDResources" unless const_defined?(:GD0SpecialAnimationGDResources, false)
autoload :GD0SpecialAnimationGlobals, "org/allbinary/game/canvas/GD0SpecialAnimationGlobals" unless const_defined?(:GD0SpecialAnimationGlobals, false)
autoload :GD0SpecialAnimationImageResources, "org/allbinary/game/canvas/GD0SpecialAnimationImageResources" unless const_defined?(:GD0SpecialAnimationImageResources, false)

begin
    GD0SpecialAnimationExternalLayoutGDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/special/SpecialAnimation"

module ::Org; module Allbinary; module Game; module Canvas

#LayoutExternalEvent name=Title
class GD1SpecialAnimationExternalLayoutGDNodes &lt; ::Org::Allbinary::Animation::Special::SpecialAnimation
    attr_accessor :globals, :layoutNameList, :layoutGDNodeList

    def jfields_org_allbinary_game_canvas_GD1SpecialAnimationExternalLayoutGDNodes
        @globals = GD1SpecialAnimationGlobals.getInstance()
        @layoutNameList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @layoutGDNodeList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = GD1SpecialAnimationExternalLayoutGDNodes.new()
        end
        return @@instance
    end
    

    def createSpecialAnimationImageResources()
        begin
            return GD1SpecialAnimationImageResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put((@commonStrings.EXCEPTION_LABEL).java_text + "GD1SpecialAnimationImageResources", self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createSpecialAnimationImageResources, 0
    

    def createSpecialAnimationGDResources()
        begin
            return GD1SpecialAnimationGDResources.getInstanceOrCreate()
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
        return nil
    end
    java_overload :createSpecialAnimationGDResources, 0
    

    def initialize()
        super(::Org::Allbinary::Animation::AnimationBehavior.getInstance())
        jfields_org_allbinary_game_canvas_GD1SpecialAnimationExternalLayoutGDNodes
        begin
            @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
            imageResources = self.createSpecialAnimationImageResources()
            resources = self.createSpecialAnimationGDResources()
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD1SpecialAnimationExternalLayoutGDNodes.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GD1SpecialAnimationExternalLayoutGDNodes.java_static_fields unless @java_static_fields_started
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
            GD1SpecialAnimationExternalLayoutGDNodes.java_static_fields
            return GD1SpecialAnimationExternalLayoutGDNodes.const_get(name, false) if GD1SpecialAnimationExternalLayoutGDNodes.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
autoload :GD1SpecialAnimationGDResources, "org/allbinary/game/canvas/GD1SpecialAnimationGDResources" unless const_defined?(:GD1SpecialAnimationGDResources, false)
autoload :GD1SpecialAnimationGlobals, "org/allbinary/game/canvas/GD1SpecialAnimationGlobals" unless const_defined?(:GD1SpecialAnimationGlobals, false)
autoload :GD1SpecialAnimationImageResources, "org/allbinary/game/canvas/GD1SpecialAnimationImageResources" unless const_defined?(:GD1SpecialAnimationImageResources, false)

begin
    GD1SpecialAnimationExternalLayoutGDNodes.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
