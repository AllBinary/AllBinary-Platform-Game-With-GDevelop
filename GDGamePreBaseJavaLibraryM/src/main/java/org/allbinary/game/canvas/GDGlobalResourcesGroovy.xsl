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
<xsl:when test="true()"><xsl:text>//instancesAsString=,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

//Game name=</xsl:text><xsl:value-of select="properties/name"/><xsl:text>
@groovy.transform.CompileStatic
public class GDGlobalSpecialAnimationResources extends SpecialAnimation {
    private static GDGlobalSpecialAnimationResources instance = new GDGlobalSpecialAnimationResources();

    public static GDGlobalSpecialAnimationResources getInstance() {
        return GDGlobalSpecialAnimationResources.instance;
    }

    private GDGlobalSpecialAnimationResources() {
        super(AnimationBehavior.getInstance());
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGlobalResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
