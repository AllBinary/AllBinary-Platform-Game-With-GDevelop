<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.gd.resource

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/gd/resource/GDResources.dart';

class GDLazyResources {
    static final GDLazyResources instance = GDLazyResources();
    late GDResources gdResources;
    late List&lt;int&gt; imageResourceWidthArray;
    late List&lt;int&gt; imageResourceHeightArray;
    late List&lt;String?&gt; requiredResourcesBeforeLoadingArray;

    // Java field initializers run after the base constructor
    void initFieldsGDLazyResources() {
    this.gdResources = GDResources.getInstance();
    this.imageResourceWidthArray = jTagJavaArray('INT', &lt;int&gt;[32</xsl:text>
<xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>]);
    this.imageResourceHeightArray = jTagJavaArray('INT', &lt;int&gt;[32</xsl:text>
<xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>]);
    this.requiredResourcesBeforeLoadingArray = &lt;String?&gt;[</xsl:text><xsl:for-each select="required"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>this.gdResources.</xsl:text><xsl:value-of select="@name"/></xsl:for-each><xsl:text>];
    }

    GDLazyResources() {
        this.initFieldsGDLazyResources();
    }
    

    static GDLazyResources getInstance() {
        return GDLazyResources.instance;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
