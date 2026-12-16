<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
 
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
 
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 
  Created By: Travis Berthelot
  
=#
# Generated Code Do Not Modify
# package org.allbinary.game
# java-import javax.microedition.lcdui.Command
# java-import org.allbinary.logic.string.StringUtil

mutable struct GDGameCommandFactory &lt;: JObject
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    </xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT::Any
</xsl:text></xsl:for-each>
<xsl:text>    GDGameCommandFactory() = new(</xsl:text>
<xsl:for-each select="layouts"><xsl:text></xsl:text>
<xsl:if test="position()!=1"><xsl:text>, </xsl:text></xsl:if>
<xsl:text>nothing</xsl:text></xsl:for-each>
<xsl:text>)
end

const GDGameCommandFactory_instanceValue = Ref{Any}(nothing)
const GDGameCommandFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDGameCommandFactory})
    if !GDGameCommandFactory_instanceSet[]
        GDGameCommandFactory_instanceSet[] = true
        GDGameCommandFactory_instanceValue[] = AllBinary.newGDGameCommandFactory()
    end
    GDGameCommandFactory_instanceValue[]
end
function staticSet_instance(::Type{GDGameCommandFactory}, value)
    GDGameCommandFactory_instanceSet[] = true
    GDGameCommandFactory_instanceValue[] = value
end

function initFieldsGDGameCommandFactory(this::GDGameCommandFactory)
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    this.</xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT = AllBinary.newCommand("</xsl:text><xsl:value-of select="name"/><xsl:text>", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
</xsl:text></xsl:for-each>
<xsl:text>    nothing
end

function initGDGameCommandFactory(this::GDGameCommandFactory)
    initFieldsGDGameCommandFactory(this)
end

function newGDGameCommandFactory()
    this = GDGameCommandFactory()
    initGDGameCommandFactory(this)
    this
end


function getInstance(::Type{GDGameCommandFactory})
        return staticGet_instance(GDGameCommandFactory)
end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
