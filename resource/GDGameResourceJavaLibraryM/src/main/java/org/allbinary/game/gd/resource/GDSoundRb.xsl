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
<xsl:when test="$GDNAME='BombLaserretro003'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$GDNAME='Laserretro004'"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$GDNAME='Lowrandom'"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort07'"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort08'"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort10'"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$GDNAME='Twotone2'"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.gd.resource

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/audio/CompositeSound"

module ::Org; module Allbinary; module Game; module Gd; module Resource

class GDBombLaserretro003Sound &lt; ::Org::Allbinary::Media::Audio::CompositeSound
    

    def initialize()
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    end
    

    def self.getInstance()
        return @@soundInterface
    end
    

    def getDuration()
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
    end
    java_overload :getDuration, 0

    def self.soundInterface()
        GDBombLaserretro003Sound.java_static_fields unless @java_static_fields_started
        return defined?(@@soundInterface) ? @@soundInterface : nil
    end

    def self.soundInterface=(value)
        GDBombLaserretro003Sound.java_static_fields unless @java_static_fields_started
        @@soundInterface = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@soundInterface = GDBombLaserretro003Sound.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDBombLaserretro003Sound.java_static_fields
            return GDBombLaserretro003Sound.const_get(name, false) if GDBombLaserretro003Sound.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end

begin
    GDBombLaserretro003Sound.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.gd.resource

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/audio/CompositeSound"

module ::Org; module Allbinary; module Game; module Gd; module Resource

class GDLaserretro004Sound &lt; ::Org::Allbinary::Media::Audio::CompositeSound
    

    def initialize()
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    end
    

    def self.getInstance()
        return @@soundInterface
    end
    

    def getDuration()
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
    end
    java_overload :getDuration, 0

    def self.soundInterface()
        GDLaserretro004Sound.java_static_fields unless @java_static_fields_started
        return defined?(@@soundInterface) ? @@soundInterface : nil
    end

    def self.soundInterface=(value)
        GDLaserretro004Sound.java_static_fields unless @java_static_fields_started
        @@soundInterface = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@soundInterface = GDLaserretro004Sound.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDLaserretro004Sound.java_static_fields
            return GDLaserretro004Sound.const_get(name, false) if GDLaserretro004Sound.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end

begin
    GDLaserretro004Sound.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.gd.resource

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/audio/CompositeSound"

module ::Org; module Allbinary; module Game; module Gd; module Resource

class GDLowrandomSound &lt; ::Org::Allbinary::Media::Audio::CompositeSound
    

    def initialize()
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    end
    

    def self.getInstance()
        return @@soundInterface
    end
    

    def getDuration()
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
    end
    java_overload :getDuration, 0

    def self.soundInterface()
        GDLowrandomSound.java_static_fields unless @java_static_fields_started
        return defined?(@@soundInterface) ? @@soundInterface : nil
    end

    def self.soundInterface=(value)
        GDLowrandomSound.java_static_fields unless @java_static_fields_started
        @@soundInterface = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@soundInterface = GDLowrandomSound.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDLowrandomSound.java_static_fields
            return GDLowrandomSound.const_get(name, false) if GDLowrandomSound.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end

begin
    GDLowrandomSound.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.gd.resource

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/audio/CompositeSound"

module ::Org; module Allbinary; module Game; module Gd; module Resource

class GDRetroExplosionShort07Sound &lt; ::Org::Allbinary::Media::Audio::CompositeSound
    

    def initialize()
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    end
    

    def self.getInstance()
        return @@soundInterface
    end
    

    def getDuration()
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
    end
    java_overload :getDuration, 0

    def self.soundInterface()
        GDRetroExplosionShort07Sound.java_static_fields unless @java_static_fields_started
        return defined?(@@soundInterface) ? @@soundInterface : nil
    end

    def self.soundInterface=(value)
        GDRetroExplosionShort07Sound.java_static_fields unless @java_static_fields_started
        @@soundInterface = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@soundInterface = GDRetroExplosionShort07Sound.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDRetroExplosionShort07Sound.java_static_fields
            return GDRetroExplosionShort07Sound.const_get(name, false) if GDRetroExplosionShort07Sound.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end

begin
    GDRetroExplosionShort07Sound.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.gd.resource

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/audio/CompositeSound"

module ::Org; module Allbinary; module Game; module Gd; module Resource

class GDRetroExplosionShort08Sound &lt; ::Org::Allbinary::Media::Audio::CompositeSound
    

    def initialize()
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    end
    

    def self.getInstance()
        return @@soundInterface
    end
    

    def getDuration()
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
    end
    java_overload :getDuration, 0

    def self.soundInterface()
        GDRetroExplosionShort08Sound.java_static_fields unless @java_static_fields_started
        return defined?(@@soundInterface) ? @@soundInterface : nil
    end

    def self.soundInterface=(value)
        GDRetroExplosionShort08Sound.java_static_fields unless @java_static_fields_started
        @@soundInterface = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@soundInterface = GDRetroExplosionShort08Sound.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDRetroExplosionShort08Sound.java_static_fields
            return GDRetroExplosionShort08Sound.const_get(name, false) if GDRetroExplosionShort08Sound.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end

begin
    GDRetroExplosionShort08Sound.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.gd.resource

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/audio/CompositeSound"

module ::Org; module Allbinary; module Game; module Gd; module Resource

class GDRetroExplosionShort10Sound &lt; ::Org::Allbinary::Media::Audio::CompositeSound
    

    def initialize()
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    end
    

    def self.getInstance()
        return @@soundInterface
    end
    

    def getDuration()
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
    end
    java_overload :getDuration, 0

    def self.soundInterface()
        GDRetroExplosionShort10Sound.java_static_fields unless @java_static_fields_started
        return defined?(@@soundInterface) ? @@soundInterface : nil
    end

    def self.soundInterface=(value)
        GDRetroExplosionShort10Sound.java_static_fields unless @java_static_fields_started
        @@soundInterface = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@soundInterface = GDRetroExplosionShort10Sound.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDRetroExplosionShort10Sound.java_static_fields
            return GDRetroExplosionShort10Sound.const_get(name, false) if GDRetroExplosionShort10Sound.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end

begin
    GDRetroExplosionShort10Sound.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text># Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.gd.resource

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/audio/CompositeSound"

module ::Org; module Allbinary; module Game; module Gd; module Resource

class GDTwotone2Sound &lt; ::Org::Allbinary::Media::Audio::CompositeSound
    

    def initialize()
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    end
    

    def self.getInstance()
        return @@soundInterface
    end
    

    def getDuration()
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
    end
    java_overload :getDuration, 0

    def self.soundInterface()
        GDTwotone2Sound.java_static_fields unless @java_static_fields_started
        return defined?(@@soundInterface) ? @@soundInterface : nil
    end

    def self.soundInterface=(value)
        GDTwotone2Sound.java_static_fields unless @java_static_fields_started
        @@soundInterface = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@soundInterface = GDTwotone2Sound.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDTwotone2Sound.java_static_fields
            return GDTwotone2Sound.const_get(name, false) if GDTwotone2Sound.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end

begin
    GDTwotone2Sound.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
