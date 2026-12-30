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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSoftwareInfo</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

class GDGameSoftwareInfo
    

    def self.setTempClientInformation(clientInformation)
        (GDGameSoftwareInfo.instance_exec(clientInformation) { |java_value| remove_const(:TEMP_HACK_CLIENT_INFORMATION) if const_defined?(:TEMP_HACK_CLIENT_INFORMATION, false); const_set(:TEMP_HACK_CLIENT_INFORMATION, java_value) })
    end
    

    def self.getInstance()
        return SINGLETON
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:USES_RIGHT_MOUSE_BUTTON, false)
        begin
            const_set(:TEMP_HACK_CLIENT_INFORMATION, ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT)
            const_set(:SINGLETON, ::Org::Allbinary::Logic::System::SoftwareInformation.new("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame", "1.2.0", "invaders"))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:USES_RIGHT_MOUSE_BUTTON, :TEMP_HACK_CLIENT_INFORMATION, :SINGLETON].include?(name)
            GDGameSoftwareInfo.java_static_fields
            return GDGameSoftwareInfo.const_get(name, false) if GDGameSoftwareInfo.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module System; autoload :SoftwareInformation, "org/allbinary/logic/system/SoftwareInformation" unless const_defined?(:SoftwareInformation, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :ClientInformation, "org/allbinary/logic/system/security/licensing/ClientInformation" unless const_defined?(:ClientInformation, false); end; end; end; end; end; end

begin
    GDGameSoftwareInfo.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
