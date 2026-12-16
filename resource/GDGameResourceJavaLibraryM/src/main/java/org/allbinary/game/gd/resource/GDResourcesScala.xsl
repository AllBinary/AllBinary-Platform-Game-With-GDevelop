<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.gd.resource


/**  *  * @author User  */
class GDResources {
    import _root_.org.allbinary.game.gd.resource.GDResources.{*}

    var currentLayoutRequiredTotal : Int = scala.compiletime.uninitialized

    val BLANK : String = "blank.png"

    //GD
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    val </xsl:text><xsl:value-of select="@name"/><xsl:text> : String = "</xsl:text><xsl:value-of select="@value"/><xsl:text>"
</xsl:text></xsl:for-each>
<xsl:text>    val resourceStringArray : Array[String] = Array[String](this.BLANK</xsl:text>
<xsl:for-each select="arrayResource[not(starts-with(@prefix, '//'))]"><xsl:text>, this.</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>)

}

object GDResources {
    private val instance : GDResources = new GDResources()

    /**      * @return the instance      */
    def getInstance() : GDResources = {
        return GDResources.instance
    }

}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
