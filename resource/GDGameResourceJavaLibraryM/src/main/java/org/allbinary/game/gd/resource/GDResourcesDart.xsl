<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.gd.resource

import 'package:allbinary/allbinary_java.dart';

class GDResources {
    static final GDResources instance = GDResources();
    int currentLayoutRequiredTotal = 0;
    late String BLANK;
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    late String </xsl:text><xsl:value-of select="@name"/><xsl:text>;
</xsl:text></xsl:for-each>
<xsl:text>    late List&lt;String?&gt; resourceStringArray;

    // Java field initializers run after the base constructor
    void initFieldsGDResources() {
    this.currentLayoutRequiredTotal = 0;
    this.BLANK = "blank.png";
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    this.</xsl:text><xsl:value-of select="@name"/><xsl:text> = "</xsl:text><xsl:value-of select="@value"/><xsl:text>";
</xsl:text></xsl:for-each>
<xsl:text>    this.resourceStringArray = &lt;String?&gt;[this.BLANK</xsl:text>
<xsl:for-each select="arrayResource[not(starts-with(@prefix, '//'))]"><xsl:text>, this.</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>];
    }

    GDResources() {
        this.initFieldsGDResources();
    }
    

    static GDResources getInstance() {
        return GDResources.instance;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
