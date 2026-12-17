<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:variable name="shortName">
  <xsl:choose>
    <xsl:when test="properties/shortName"><xsl:value-of select="properties/shortName"/></xsl:when>
    <xsl:otherwise><xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="properties/packageName"/>
      <xsl:with-param name="char" select="'.'"/>
    </xsl:call-template></xsl:otherwise>
  </xsl:choose>
</xsl:variable>
<xsl:if test="string-length($shortName) = 0 or string-length($shortName) &gt; 8">
  <xsl:message terminate="yes">Expected a short name of 1 to 8 characters.</xsl:message>
</xsl:if>
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.system.SoftwareInformation
% import org.allbinary.logic.system.security.licensing.ClientInformation

-module('GDGameSoftwareInfo').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, 'TEMP_HACK_CLIENT_INFORMATION'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({?MODULE, 'SINGLETON'}, 'SoftwareInformation':new("</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame", "1.2.0", "</xsl:text><xsl:value-of select="$shortName"/><xsl:text>")),
    ok.

init_fields(This) -&gt;
    ok.

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This).


setTempClientInformation(ClientInformation) -&gt;
        erlang:put(allbinary_java:static_key('GDGameSoftwareInfo', 'TEMP_HACK_CLIENT_INFORMATION'), ClientInformation).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GDGameSoftwareInfo', 'SINGLETON')).

</xsl:text>
</xsl:template>
</xsl:stylesheet>
