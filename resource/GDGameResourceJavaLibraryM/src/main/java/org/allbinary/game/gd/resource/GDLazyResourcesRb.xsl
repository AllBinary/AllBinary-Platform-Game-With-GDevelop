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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLazyResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.gd.resource

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Gd; module Resource

class GDLazyResources
    attr_accessor :gdResources, :imageResourceWidthArray, :imageResourceHeightArray, :requiredResourcesBeforeLoadingArray

    def jfields_org_allbinary_game_gd_resource_GDLazyResources
        @gdResources = GDResources.getInstance()
        @imageResourceWidthArray = [32</xsl:text><xsl:for-each select="/template/width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>]
        @imageResourceHeightArray = [32</xsl:text><xsl:for-each select="/template/height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>]
        @requiredResourcesBeforeLoadingArray = [</xsl:text><xsl:for-each select="/template/required"><xsl:text></xsl:text><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>@gdResources.</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each><xsl:text>]
    end

    def initialize
        jfields_org_allbinary_game_gd_resource_GDLazyResources
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_gd_resource_GDLazyResources_instance
    end

    def self.instance()
        GDLazyResources.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_gd_resource_GDLazyResources_instance) ? @@jfields_org_allbinary_game_gd_resource_GDLazyResources_instance : nil
    end

    def self.instance=(value)
        GDLazyResources.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_gd_resource_GDLazyResources_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_gd_resource_GDLazyResources_instance = GDLazyResources.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDLazyResources.java_static_fields
            return GDLazyResources.const_get(name, false) if GDLazyResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :GDResources, "org/allbinary/game/gd/resource/GDResources" unless const_defined?(:GDResources, false)

begin
    GDLazyResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
