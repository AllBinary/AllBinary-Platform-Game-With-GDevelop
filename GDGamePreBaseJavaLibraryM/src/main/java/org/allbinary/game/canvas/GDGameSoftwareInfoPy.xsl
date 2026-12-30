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
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDGameSoftwareInfo:
    USES_RIGHT_MOUSE_BUTTON: bool = False
    TEMP_HACK_CLIENT_INFORMATION: object = None
    SINGLETON: SoftwareInformation = None
    

    @staticmethod
    def setTempClientInformation(clientInformation: ClientInformation) -&gt; None:
        from org.allbinary.logic.system.security.licensing.ClientInformation import ClientInformation
        GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = clientInformation
    

    @staticmethod
    def getInstance() -&gt; SoftwareInformation:
        from org.allbinary.logic.system.SoftwareInformation import SoftwareInformation
        return GDGameSoftwareInfo.SINGLETON
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.system.SoftwareInformation import SoftwareInformation
# from org.allbinary.logic.system.security.licensing.ClientInformation import ClientInformation


def _GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GDGameSoftwareInfo, "TEMP_HACK_CLIENT_INFORMATION", _GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION)

def _GDGameSoftwareInfo_SINGLETON() -&gt; object:
    from org.allbinary.logic.system.SoftwareInformation import SoftwareInformation
    return SoftwareInformation("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame", "1.2.0", "invaders")

lazy_static(GDGameSoftwareInfo, "SINGLETON", _GDGameSoftwareInfo_SINGLETON)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
