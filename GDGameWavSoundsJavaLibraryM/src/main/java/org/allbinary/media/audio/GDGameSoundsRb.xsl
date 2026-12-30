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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSounds</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#game
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.media.audio

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/audio/BaseSoundsFactory"

module ::Org; module Allbinary; module Media; module Audio

class GDGameSounds &lt; BaseSoundsFactory
    attr_accessor :soundInterfaceArray

    def jfields_org_allbinary_media_audio_GDGameSounds
        @soundInterfaceArray = Array.new(0, nil)
    end

    def initialize
        super()
        jfields_org_allbinary_media_audio_GDGameSounds
    end
    

    def init()
        index = 0
        list = ::Org::Allbinary::Util::BasicArrayListD.new()
        list.add(SelectSound.getInstance())
        list.add(ErrorSound.getInstance())
        gd0GameMusicFactory = GD0GameMusicFactory.getInstance()
        list.addAllList(gd0GameMusicFactory.soundList)
        gd0GameSoundsFactory = GD0GameSoundsFactory.getInstance()
        list.addAllList(gd0GameSoundsFactory.soundList)
        gd1GameMusicFactory = GD1GameMusicFactory.getInstance()
        list.addAllList(gd1GameMusicFactory.soundList)
        gd1GameSoundsFactory = GD1GameSoundsFactory.getInstance()
        list.addAllList(gd1GameSoundsFactory.soundList)
        size = list.size()
        @soundInterfaceArray = Array.new(size, nil)
        index2 = 0
        while index2 &lt; size
            @soundInterfaceArray[index2] = list.get(index2)
            index2 += 1
        end
    end
    java_overload :init, 0
    

    # throws Exception
    def getSoundInterfaceArray()
        return @soundInterfaceArray
    end
    java_overload :getSoundInterfaceArray, 0
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :ErrorSound, "org/allbinary/media/audio/ErrorSound" unless const_defined?(:ErrorSound, false)
autoload :GD0GameMusicFactory, "org/allbinary/media/audio/GD0GameMusicFactory" unless const_defined?(:GD0GameMusicFactory, false)
autoload :GD0GameSoundsFactory, "org/allbinary/media/audio/GD0GameSoundsFactory" unless const_defined?(:GD0GameSoundsFactory, false)
autoload :GD1GameMusicFactory, "org/allbinary/media/audio/GD1GameMusicFactory" unless const_defined?(:GD1GameMusicFactory, false)
autoload :GD1GameSoundsFactory, "org/allbinary/media/audio/GD1GameSoundsFactory" unless const_defined?(:GD1GameSoundsFactory, false)
autoload :SelectSound, "org/allbinary/media/audio/SelectSound" unless const_defined?(:SelectSound, false)
autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false)

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
