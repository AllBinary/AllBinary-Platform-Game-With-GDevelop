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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutUtil</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

class GD0LayoutUtil
    attr_accessor :scale

    def jfields_org_allbinary_game_canvas_GD0LayoutUtil
        @scale = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_canvas_GD0LayoutUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_GD0LayoutUtil
    end

    def self.instance()
        GD0LayoutUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_canvas_GD0LayoutUtil_instance) ? @@jfields_org_allbinary_game_canvas_GD0LayoutUtil_instance : nil
    end

    def self.instance=(value)
        GD0LayoutUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_canvas_GD0LayoutUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_canvas_GD0LayoutUtil_instance = GD0LayoutUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD0LayoutUtil.java_static_fields
            return GD0LayoutUtil.const_get(name, false) if GD0LayoutUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end

begin
    GD0LayoutUtil.java_static_fields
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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

class GD1LayoutUtil
    attr_accessor :scale

    def jfields_org_allbinary_game_canvas_GD1LayoutUtil
        @scale = ::Org::Allbinary::Game::Layout::GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_canvas_GD1LayoutUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_GD1LayoutUtil
    end

    def self.instance()
        GD1LayoutUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_canvas_GD1LayoutUtil_instance) ? @@jfields_org_allbinary_game_canvas_GD1LayoutUtil_instance : nil
    end

    def self.instance=(value)
        GD1LayoutUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_canvas_GD1LayoutUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_canvas_GD1LayoutUtil_instance = GD1LayoutUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD1LayoutUtil.java_static_fields
            return GD1LayoutUtil.const_get(name, false) if GD1LayoutUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end

begin
    GD1LayoutUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
