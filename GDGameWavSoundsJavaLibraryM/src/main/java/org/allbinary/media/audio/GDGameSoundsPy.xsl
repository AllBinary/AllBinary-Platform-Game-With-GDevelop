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
# package org.allbinary.media.audio

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.media.audio.BaseSoundsFactory import BaseSoundsFactory


@java_inherited_overloads
class GDGameSounds(BaseSoundsFactory):
    def _java_defaults(self):
        vars(self).setdefault("soundInterfaceArray", None)

    def _init_fields(self) -&gt; None:
        self.soundInterfaceArray: list[Sound] = [None] * (0)

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    def init(self) -&gt; None:
        from org.allbinary.media.audio.SelectSound import SelectSound
        from org.allbinary.media.audio.ErrorSound import ErrorSound
        from org.allbinary.media.audio.GD0GameMusicFactory import GD0GameMusicFactory
        from org.allbinary.media.audio.GD0GameSoundsFactory import GD0GameSoundsFactory
        from org.allbinary.media.audio.GD1GameMusicFactory import GD1GameMusicFactory
        from org.allbinary.media.audio.GD1GameSoundsFactory import GD1GameSoundsFactory
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        index: int = 0
        list_: BasicArrayList = BasicArrayListD()
        list_.add(SelectSound.getInstance())
        list_.add(ErrorSound.getInstance())
        gd0GameMusicFactory: GD0GameMusicFactory = GD0GameMusicFactory.getInstance()
        list_.addAllList(gd0GameMusicFactory.soundList)
        gd0GameSoundsFactory: GD0GameSoundsFactory = GD0GameSoundsFactory.getInstance()
        list_.addAllList(gd0GameSoundsFactory.soundList)
        gd1GameMusicFactory: GD1GameMusicFactory = GD1GameMusicFactory.getInstance()
        list_.addAllList(gd1GameMusicFactory.soundList)
        gd1GameSoundsFactory: GD1GameSoundsFactory = GD1GameSoundsFactory.getInstance()
        list_.addAllList(gd1GameSoundsFactory.soundList)
        size: int = list_.size()
        self.soundInterfaceArray = [None] * (size)
        for index2 in range(0, size):
            self.soundInterfaceArray.__setitem__(index2, list_.get(index2))
    

    # throws Exception
    def getSoundInterfaceArray(self) -&gt; list[Sound]:
        return self.soundInterfaceArray
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD


</xsl:text>
</xsl:template>
</xsl:stylesheet>
