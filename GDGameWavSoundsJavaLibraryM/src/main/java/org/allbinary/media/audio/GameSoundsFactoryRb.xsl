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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#game
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.media.audio

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Media; module Audio

#Layout name=Phase1
class GD0GameSoundsFactory
    attr_accessor :logUtil, :commonStrings, :soundList

    def jfields_org_allbinary_media_audio_GD0GameSoundsFactory
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @soundList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_audio_GD0GameSoundsFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_media_audio_GD0GameSoundsFactory
        begin
            @logUtil.putF(@commonStrings.CONSTRUCTOR, self, @commonStrings.CONSTRUCTOR)
            @soundList.add(::Org::Allbinary::Game::Gd::Resource::GDLowrandomSound.getInstance())
            @soundList.add(::Org::Allbinary::Game::Gd::Resource::GDLaserretro004Sound.getInstance())
            @soundList.add(::Org::Allbinary::Game::Gd::Resource::GDBombLaserretro003Sound.getInstance())
            @soundList.add(::Org::Allbinary::Game::Gd::Resource::GDTwotone2Sound.getInstance())
            @soundList.add(::Org::Allbinary::Game::Gd::Resource::GDRetroExplosionShort07Sound.getInstance())
            @soundList.add(::Org::Allbinary::Game::Gd::Resource::GDRetroExplosionShort08Sound.getInstance())
            @soundList.add(::Org::Allbinary::Game::Gd::Resource::GDRetroExplosionShort10Sound.getInstance())
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD0GameSoundsFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_audio_GD0GameSoundsFactory_instance) ? @@jfields_org_allbinary_media_audio_GD0GameSoundsFactory_instance : nil
    end

    def self.instance=(value)
        GD0GameSoundsFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_audio_GD0GameSoundsFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_audio_GD0GameSoundsFactory_instance = GD0GameSoundsFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD0GameSoundsFactory.java_static_fields
            return GD0GameSoundsFactory.const_get(name, false) if GD0GameSoundsFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogFactory, "org/allbinary/logic/communication/log/LogFactory" unless const_defined?(:LogFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDLowrandomSound, "org/allbinary/game/gd/resource/GDLowrandomSound" unless const_defined?(:GDLowrandomSound, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDLaserretro004Sound, "org/allbinary/game/gd/resource/GDLaserretro004Sound" unless const_defined?(:GDLaserretro004Sound, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDBombLaserretro003Sound, "org/allbinary/game/gd/resource/GDBombLaserretro003Sound" unless const_defined?(:GDBombLaserretro003Sound, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDTwotone2Sound, "org/allbinary/game/gd/resource/GDTwotone2Sound" unless const_defined?(:GDTwotone2Sound, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDRetroExplosionShort07Sound, "org/allbinary/game/gd/resource/GDRetroExplosionShort07Sound" unless const_defined?(:GDRetroExplosionShort07Sound, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDRetroExplosionShort08Sound, "org/allbinary/game/gd/resource/GDRetroExplosionShort08Sound" unless const_defined?(:GDRetroExplosionShort08Sound, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDRetroExplosionShort10Sound, "org/allbinary/game/gd/resource/GDRetroExplosionShort10Sound" unless const_defined?(:GDRetroExplosionShort10Sound, false); end; end; end; end; end

begin
    GD0GameSoundsFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#game
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.media.audio

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Media; module Audio

#Layout name=Title
class GD1GameSoundsFactory
    attr_accessor :logUtil, :commonStrings, :soundList

    def jfields_org_allbinary_media_audio_GD1GameSoundsFactory
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @soundList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_audio_GD1GameSoundsFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_media_audio_GD1GameSoundsFactory
        begin
            @logUtil.putF(@commonStrings.CONSTRUCTOR, self, @commonStrings.CONSTRUCTOR)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, e)
        end
    end

    def self.instance()
        GD1GameSoundsFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_audio_GD1GameSoundsFactory_instance) ? @@jfields_org_allbinary_media_audio_GD1GameSoundsFactory_instance : nil
    end

    def self.instance=(value)
        GD1GameSoundsFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_audio_GD1GameSoundsFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_audio_GD1GameSoundsFactory_instance = GD1GameSoundsFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GD1GameSoundsFactory.java_static_fields
            return GD1GameSoundsFactory.const_get(name, false) if GD1GameSoundsFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogFactory, "org/allbinary/logic/communication/log/LogFactory" unless const_defined?(:LogFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :ArrayUtil, "org/allbinary/util/ArrayUtil" unless const_defined?(:ArrayUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end

begin
    GD1GameSoundsFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
