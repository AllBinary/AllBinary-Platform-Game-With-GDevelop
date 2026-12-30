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
# package org.allbinary.game.gd.resource

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.media.audio.CompositeSound import CompositeSound


@java_inherited_overloads
class GDBombLaserretro003Sound(CompositeSound):
    soundInterface: Sound = None
    

    def __init__(self) -&gt; None:
        super().__init__("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    

    @staticmethod
    def getInstance() -&gt; Sound:
        from org.allbinary.media.audio.Sound import Sound
        return GDBombLaserretro003Sound.soundInterface
    

    def getDuration(self) -&gt; int:
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
# from org.allbinary.media.audio.Sound import Sound


def _GDBombLaserretro003Sound_soundInterface() -&gt; object:
    from org.allbinary.media.audio.Sound import Sound
    return GDBombLaserretro003Sound()

lazy_static(GDBombLaserretro003Sound, "soundInterface", _GDBombLaserretro003Sound_soundInterface)

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.media.audio.CompositeSound import CompositeSound


@java_inherited_overloads
class GDLaserretro004Sound(CompositeSound):
    soundInterface: Sound = None
    

    def __init__(self) -&gt; None:
        super().__init__("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    

    @staticmethod
    def getInstance() -&gt; Sound:
        from org.allbinary.media.audio.Sound import Sound
        return GDLaserretro004Sound.soundInterface
    

    def getDuration(self) -&gt; int:
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
# from org.allbinary.media.audio.Sound import Sound


def _GDLaserretro004Sound_soundInterface() -&gt; object:
    from org.allbinary.media.audio.Sound import Sound
    return GDLaserretro004Sound()

lazy_static(GDLaserretro004Sound, "soundInterface", _GDLaserretro004Sound_soundInterface)

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.media.audio.CompositeSound import CompositeSound


@java_inherited_overloads
class GDLowrandomSound(CompositeSound):
    soundInterface: Sound = None
    

    def __init__(self) -&gt; None:
        super().__init__("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    

    @staticmethod
    def getInstance() -&gt; Sound:
        from org.allbinary.media.audio.Sound import Sound
        return GDLowrandomSound.soundInterface
    

    def getDuration(self) -&gt; int:
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
# from org.allbinary.media.audio.Sound import Sound


def _GDLowrandomSound_soundInterface() -&gt; object:
    from org.allbinary.media.audio.Sound import Sound
    return GDLowrandomSound()

lazy_static(GDLowrandomSound, "soundInterface", _GDLowrandomSound_soundInterface)

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.media.audio.CompositeSound import CompositeSound


@java_inherited_overloads
class GDRetroExplosionShort07Sound(CompositeSound):
    soundInterface: Sound = None
    

    def __init__(self) -&gt; None:
        super().__init__("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    

    @staticmethod
    def getInstance() -&gt; Sound:
        from org.allbinary.media.audio.Sound import Sound
        return GDRetroExplosionShort07Sound.soundInterface
    

    def getDuration(self) -&gt; int:
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
# from org.allbinary.media.audio.Sound import Sound


def _GDRetroExplosionShort07Sound_soundInterface() -&gt; object:
    from org.allbinary.media.audio.Sound import Sound
    return GDRetroExplosionShort07Sound()

lazy_static(GDRetroExplosionShort07Sound, "soundInterface", _GDRetroExplosionShort07Sound_soundInterface)

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.media.audio.CompositeSound import CompositeSound


@java_inherited_overloads
class GDRetroExplosionShort08Sound(CompositeSound):
    soundInterface: Sound = None
    

    def __init__(self) -&gt; None:
        super().__init__("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    

    @staticmethod
    def getInstance() -&gt; Sound:
        from org.allbinary.media.audio.Sound import Sound
        return GDRetroExplosionShort08Sound.soundInterface
    

    def getDuration(self) -&gt; int:
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
# from org.allbinary.media.audio.Sound import Sound


def _GDRetroExplosionShort08Sound_soundInterface() -&gt; object:
    from org.allbinary.media.audio.Sound import Sound
    return GDRetroExplosionShort08Sound()

lazy_static(GDRetroExplosionShort08Sound, "soundInterface", _GDRetroExplosionShort08Sound_soundInterface)

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.media.audio.CompositeSound import CompositeSound


@java_inherited_overloads
class GDRetroExplosionShort10Sound(CompositeSound):
    soundInterface: Sound = None
    

    def __init__(self) -&gt; None:
        super().__init__("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    

    @staticmethod
    def getInstance() -&gt; Sound:
        from org.allbinary.media.audio.Sound import Sound
        return GDRetroExplosionShort10Sound.soundInterface
    

    def getDuration(self) -&gt; int:
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
# from org.allbinary.media.audio.Sound import Sound


def _GDRetroExplosionShort10Sound_soundInterface() -&gt; object:
    from org.allbinary.media.audio.Sound import Sound
    return GDRetroExplosionShort10Sound()

lazy_static(GDRetroExplosionShort10Sound, "soundInterface", _GDRetroExplosionShort10Sound_soundInterface)

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.media.audio.CompositeSound import CompositeSound


@java_inherited_overloads
class GDTwotone2Sound(CompositeSound):
    soundInterface: Sound = None
    

    def __init__(self) -&gt; None:
        super().__init__("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    

    @staticmethod
    def getInstance() -&gt; Sound:
        from org.allbinary.media.audio.Sound import Sound
        return GDTwotone2Sound.soundInterface
    

    def getDuration(self) -&gt; int:
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
# from org.allbinary.media.audio.Sound import Sound


def _GDTwotone2Sound_soundInterface() -&gt; object:
    from org.allbinary.media.audio.Sound import Sound
    return GDTwotone2Sound()

lazy_static(GDTwotone2Sound, "soundInterface", _GDTwotone2Sound_soundInterface)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
