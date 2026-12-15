<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:import href="../GDGamePreBaseJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDAnimationResourcesCSharpBody.xsl" />

    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:call-template name="render-animation-resources">
                <xsl:with-param name="className" select="concat('GD', count(preceding-sibling::layouts), 'SpecialAnimationResources')" />
            </xsl:call-template>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
