<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:param name="GDNAME"/><xsl:param name="GD_FILE_NAME"/><xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.gd.resource
% import org.allbinary.media.audio.Sound
% import org.allbinary.media.audio.CompositeSound

-module('GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound').
-allbinary_package('org.allbinary.game.gd.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CompositeSound']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('CompositeSound', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, soundInterface}, 'GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound':new()),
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
        'CompositeSound':'$init'(This, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"),
        init_fields(This).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound', soundInterface)).

getDuration(This) -&gt;
        </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>.

</xsl:text>
</xsl:template>
</xsl:stylesheet>
