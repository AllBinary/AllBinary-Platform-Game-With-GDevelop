<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/replace.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectClassPropertyGDObjectsCs.xsl" />

    <xsl:output method="text" />

    <xsl:template match="/game">
        <xsl:for-each select="layouts">
            <xsl:variable name="layoutIndex" select="position() - 1" />
            <xsl:if test="$layoutIndex = <GD_CURRENT_INDEX>">
                <xsl:call-template name="object-factory">
                    <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                </xsl:call-template>
            </xsl:if>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>

