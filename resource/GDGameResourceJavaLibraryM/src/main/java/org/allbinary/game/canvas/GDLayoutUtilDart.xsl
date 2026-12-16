<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layout/GDConfig.dart';

class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil {
    static final GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil();
    double scale = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil() {
    this.scale = GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>);
    }
    

    static GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil getInstance() {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.instance;
    }
    

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil() {
        this.initFieldsGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil();
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
