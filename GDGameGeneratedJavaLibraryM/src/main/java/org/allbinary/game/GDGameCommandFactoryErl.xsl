<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/><xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/><xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/game">
<xsl:text>%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
%
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
%
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
%
% Created By: Travis Berthelot
% 
% Generated Code Do Not Modify
% package org.allbinary.game
% import javax.microedition.lcdui.Command
% import org.allbinary.logic.string.StringUtil

-module('GDGameCommandFactory').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, 'GDGameCommandFactory':new()),
    ok.

init_fields(This) -&gt;
</xsl:text><xsl:for-each select="layouts"><xsl:text>    erlang:put({This, '</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT'}, 'Command':new("</xsl:text><xsl:value-of select="name"/><xsl:text>", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
</xsl:text></xsl:for-each><xsl:text>    ok.

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This).


getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GDGameCommandFactory', instance)).

</xsl:text>
</xsl:template></xsl:stylesheet>
