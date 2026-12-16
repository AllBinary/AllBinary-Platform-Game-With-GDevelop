<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonAngelScript.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectClassPropertyGDObjectsAngelScript.xsl" />
    <xsl:template match="/game">
        <xsl:call-template name="object-factory">
            <xsl:with-param name="class" select="'GDGlobalsGDObjectsFactory'" />
            <xsl:with-param name="state" select="'GDGameGlobals'" />
        </xsl:call-template>
    </xsl:template>
</xsl:stylesheet>
