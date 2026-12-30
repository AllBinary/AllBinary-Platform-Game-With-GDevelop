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
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GD0LayoutUtil:
    instance: GD0LayoutUtil = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDConfig import GDConfig
        self.scale: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
    

    @staticmethod
    def getInstance() -&gt; GD0LayoutUtil:
        return GD0LayoutUtil.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig


def _GD0LayoutUtil_instance() -&gt; object:
    return GD0LayoutUtil()

lazy_static(GD0LayoutUtil, "instance", _GD0LayoutUtil_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GD1LayoutUtil:
    instance: GD1LayoutUtil = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDConfig import GDConfig
        self.scale: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
    

    @staticmethod
    def getInstance() -&gt; GD1LayoutUtil:
        return GD1LayoutUtil.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig


def _GD1LayoutUtil_instance() -&gt; object:
    return GD1LayoutUtil()

lazy_static(GD1LayoutUtil, "instance", _GD1LayoutUtil_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
