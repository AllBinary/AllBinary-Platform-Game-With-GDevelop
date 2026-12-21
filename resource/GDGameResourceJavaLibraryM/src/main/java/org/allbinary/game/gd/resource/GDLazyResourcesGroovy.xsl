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
<xsl:template match="/template">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:choose>
<xsl:when test="true()"><xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.gd.resource;


/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDLazyResources {
    private static final GDLazyResources instance = new GDLazyResources();

    /**      * @return the instance      */
    public static GDLazyResources getInstance() {
        return GDLazyResources.instance;
    }

    //GD
    @groovy.transform.PackageScope final GDResources gdResources = GDResources.getInstance();

    public final int[] imageResourceWidthArray = new int[] {32</xsl:text><xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>};

    public final int[] imageResourceHeightArray = new int[] {32</xsl:text><xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>};

    public final String[] requiredResourcesBeforeLoadingArray = new String[] {</xsl:text><xsl:for-each select="required"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>this.gdResources.</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each><xsl:text>};

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLazyResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
