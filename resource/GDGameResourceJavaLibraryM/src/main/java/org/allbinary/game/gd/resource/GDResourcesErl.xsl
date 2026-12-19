<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/template">
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.gd.resource

-module('GDResources').
-allbinary_package('org.allbinary.game.gd.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, 'GDResources':new()),
    ok.

init_fields(This) -&gt;
    allbinary_java:init_field(This, currentLayoutRequiredTotal, 0),
    erlang:put({This, 'BLANK'}, "blank.png"),
</xsl:text><xsl:for-each select="resource[not(@icon='true') and not(starts-with(@prefix,'//'))]"><xsl:text>    erlang:put({This, '</xsl:text><xsl:value-of select="@name"/><xsl:text>'}, "</xsl:text><xsl:value-of select="@value"/><xsl:text>"),
</xsl:text></xsl:for-each><xsl:text>    erlang:put({This, resourceStringArray}, array:from_list([erlang:get({This, 'BLANK'})</xsl:text><xsl:for-each select="arrayResource[not(starts-with(@prefix,'//'))]"><xsl:text>, erlang:get({This, '</xsl:text><xsl:value-of select="@name"/><xsl:text>'})</xsl:text></xsl:for-each><xsl:text>])),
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
        erlang:get(allbinary_java:static_key('GDResources', instance)).

</xsl:text>
</xsl:template></xsl:stylesheet>
