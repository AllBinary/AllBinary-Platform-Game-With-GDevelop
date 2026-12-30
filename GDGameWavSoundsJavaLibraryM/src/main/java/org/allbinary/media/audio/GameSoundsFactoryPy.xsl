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
# package org.allbinary.media.audio

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


#Layout name=Phase1
class GD0GameSoundsFactory:
    instance: GD0GameSoundsFactory = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.soundList: BasicArrayList = BasicArrayListD()
    

    @staticmethod
    def getInstance() -&gt; GD0GameSoundsFactory:
        return GD0GameSoundsFactory.instance
    

    def __init__(self) -&gt; None:
        from org.allbinary.game.gd.resource.GDLowrandomSound import GDLowrandomSound
        from org.allbinary.game.gd.resource.GDLaserretro004Sound import GDLaserretro004Sound
        from org.allbinary.game.gd.resource.GDBombLaserretro003Sound import GDBombLaserretro003Sound
        from org.allbinary.game.gd.resource.GDTwotone2Sound import GDTwotone2Sound
        from org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound import GDRetroExplosionShort07Sound
        from org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound import GDRetroExplosionShort08Sound
        from org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound import GDRetroExplosionShort10Sound
        __class__._init_fields(self)
        try:
            self.logUtil.putF(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
            self.soundList.add(GDLowrandomSound.getInstance())
            self.soundList.add(GDLaserretro004Sound.getInstance())
            self.soundList.add(GDBombLaserretro003Sound.getInstance())
            self.soundList.add(GDTwotone2Sound.getInstance())
            self.soundList.add(GDRetroExplosionShort07Sound.getInstance())
            self.soundList.add(GDRetroExplosionShort08Sound.getInstance())
            self.soundList.add(GDRetroExplosionShort10Sound.getInstance())
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogFactory import LogFactory
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.game.gd.resource.GDLowrandomSound import GDLowrandomSound
# from org.allbinary.game.gd.resource.GDLaserretro004Sound import GDLaserretro004Sound
# from org.allbinary.game.gd.resource.GDBombLaserretro003Sound import GDBombLaserretro003Sound
# from org.allbinary.game.gd.resource.GDTwotone2Sound import GDTwotone2Sound
# from org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound import GDRetroExplosionShort07Sound
# from org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound import GDRetroExplosionShort08Sound
# from org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound import GDRetroExplosionShort10Sound


def _GD0GameSoundsFactory_instance() -&gt; object:
    return GD0GameSoundsFactory()

lazy_static(GD0GameSoundsFactory, "instance", _GD0GameSoundsFactory_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#game
# Generated Code Do Not Modify
# package org.allbinary.media.audio

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


#Layout name=Title
class GD1GameSoundsFactory:
    instance: GD1GameSoundsFactory = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.soundList: BasicArrayList = BasicArrayListD()
    

    @staticmethod
    def getInstance() -&gt; GD1GameSoundsFactory:
        return GD1GameSoundsFactory.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
        try:
            self.logUtil.putF(self.commonStrings.CONSTRUCTOR, self, self.commonStrings.CONSTRUCTOR)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogFactory import LogFactory
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD


def _GD1GameSoundsFactory_instance() -&gt; object:
    return GD1GameSoundsFactory()

lazy_static(GD1GameSoundsFactory, "instance", _GD1GameSoundsFactory_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
