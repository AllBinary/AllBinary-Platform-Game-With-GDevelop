<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/template">
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.gd.resource

-module('GDLazyResources').
-allbinary_package('org.allbinary.game.gd.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, 'GDLazyResources':new()),
    ok.

init_fields(This) -&gt;
    erlang:put({This, gdResources}, 'GDResources':getInstance()),
    erlang:put({This, imageResourceWidthArray}, array:from_list([32</xsl:text><xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>])),
    erlang:put({This, imageResourceHeightArray}, array:from_list([32</xsl:text><xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>])),
    erlang:put({This, requiredResourcesBeforeLoadingArray}, array:from_list([</xsl:text><xsl:for-each select="required"><xsl:text></xsl:text><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>erlang:get({erlang:get({This, gdResources}), '</xsl:text><xsl:value-of select="@name"/><xsl:text>'})</xsl:text></xsl:for-each><xsl:text>])),
    ok.

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This).


getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GDLazyResources', instance)).

</xsl:text>
</xsl:template></xsl:stylesheet>
