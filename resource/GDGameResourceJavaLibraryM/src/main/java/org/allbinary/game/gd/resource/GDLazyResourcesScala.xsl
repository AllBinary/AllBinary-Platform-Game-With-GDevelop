<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.gd.resource


/**  *  * @author User  */
class GDLazyResources {
    import _root_.org.allbinary.game.gd.resource.GDLazyResources.{*}

    //GD
    val gdResources : GDResources = GDResources.getInstance()

    val imageResourceWidthArray : Array[Int] = Array[Int](32</xsl:text>
<xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>)

    val imageResourceHeightArray : Array[Int] = Array[Int](32</xsl:text>
<xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>)

    val requiredResourcesBeforeLoadingArray : Array[String] = Array[String](</xsl:text><xsl:for-each select="required"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>this.gdResources.</xsl:text><xsl:value-of select="@name"/></xsl:for-each><xsl:text>)

}

object GDLazyResources {
    private val instance : GDLazyResources = new GDLazyResources()

    /**      * @return the instance      */
    def getInstance() : GDLazyResources = {
        return GDLazyResources.instance
    }

}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
