<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:variable name="shortName">
    <xsl:choose>
        <xsl:when test="properties/shortName"><xsl:value-of select="properties/shortName"/></xsl:when>
        <xsl:otherwise>
            <xsl:call-template name="after-lastIndexOf">
                <xsl:with-param name="string" select="properties/packageName"/>
                <xsl:with-param name="char" select="'.'"/>
            </xsl:call-template>
        </xsl:otherwise>
    </xsl:choose>
</xsl:variable>
<xsl:if test="string-length($shortName) = 0 or string-length($shortName) &gt; 8">
    <xsl:message terminate="yes">Expected a short name of 1 to 8 characters.</xsl:message>
</xsl:if>
<xsl:text>// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/logic/system/SoftwareInformation.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/ClientInformation.dart';

class GDGameSoftwareInfo {
    static Object TEMP_HACK_CLIENT_INFORMATION = NullUtil.getInstance().NULL_OBJECT;
    static final SoftwareInformation SINGLETON = SoftwareInformation("</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame", "1.2.0", "</xsl:text><xsl:value-of select="$shortName"/><xsl:text>");
    

    static void setTempClientInformation(dynamic clientInformation) {
        GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = clientInformation;
    }
    

    static SoftwareInformation getInstance() {
        return GDGameSoftwareInfo.SINGLETON;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
