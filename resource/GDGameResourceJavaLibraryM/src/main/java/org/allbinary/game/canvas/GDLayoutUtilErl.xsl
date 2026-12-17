<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig

-module('GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, 'GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil':new()),
    ok.

init_fields(This) -&gt;
    erlang:put({This, scale}, (fun(Target_N65772) -&gt; (erlang:get({Target_N65772, '$class'})):getGameScale(Target_N65772, </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>) end)('GDConfig':getInstance())),
    ok.


getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This),
        ok.

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
