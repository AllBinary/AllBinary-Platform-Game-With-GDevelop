<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:choose>
<xsl:when test="true()"><xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.logic.NullUtil;
import org.allbinary.logic.system.SoftwareInformation;
import org.allbinary.logic.system.security.licensing.ClientInformation;

@groovy.transform.CompileStatic
public class GDGameSoftwareInfo {
    public static Object TEMP_HACK_CLIENT_INFORMATION = NullUtil.getInstance().@NULL_OBJECT;

    public static void setTempClientInformation(final ClientInformation clientInformation) {
        GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = clientInformation;
    }

    private static final SoftwareInformation SINGLETON = new SoftwareInformation('com.zat.invaders.GDGame', '1.2.0', 'invaders');

    public static SoftwareInformation getInstance() {
        return GDGameSoftwareInfo.SINGLETON;
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGameSoftwareInfo</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
