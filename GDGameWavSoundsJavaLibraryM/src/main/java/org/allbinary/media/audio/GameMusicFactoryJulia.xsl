<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:variable name="used" select=".//events/actions[type/value = 'PlayMusic' or type/value = 'PlayMusicCanal']/parameters[2]"/>
<xsl:text>#=
 game
=#
# Generated Code Do Not Modify
# package org.allbinary.media.audio
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.communication.log.LogFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.ArrayUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
    <xsl:variable name="fileName">
        <xsl:call-template name="after-lastIndexOf">
            <xsl:with-param name="string" select="file"/>
            <xsl:with-param name="char" select="'/'"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="camel">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
    <xsl:if test="$sound != 'Select' and $sound != 'Error'">
        <xsl:text># java-import org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>
mutable struct GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory &lt;: JObject
    logUtil_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory::Any
    commonStrings_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory::Any
    soundList::Any
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory() = new(nothing, nothing, nothing)
end

const GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory_instanceValue = Ref{Any}(nothing)
const GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory})
    if !GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory_instanceSet[]
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory_instanceSet[] = true
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory_instanceValue[] = AllBinary.newGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory()
    end
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory_instanceValue[]
end
function staticSet_instance(::Type{GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory}, value)
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory_instanceSet[] = true
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory_instanceValue[] = value
end

function initFieldsGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory(this::GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory)
    this.logUtil_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = AllBinary.getInstance(LogUtil)
    this.commonStrings_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = AllBinary.getInstance(CommonStrings)
    this.soundList = AllBinary.newBasicArrayListD()
    nothing
end


function getInstance(::Type{GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory})
        return staticGet_instance(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory)
end


function initGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory(this::GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory)
        initFieldsGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory(this)
        try
            AllBinary.putF(this.logUtil_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory, this.commonStrings_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.CONSTRUCTOR, this, this.commonStrings_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.CONSTRUCTOR)
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
    <xsl:variable name="fileName">
        <xsl:call-template name="after-lastIndexOf">
            <xsl:with-param name="string" select="file"/>
            <xsl:with-param name="char" select="'/'"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="camel">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
    <xsl:if test="$sound != 'Select' and $sound != 'Error'">
        <xsl:text>            if !AllBinary.contains(this.soundList, AllBinary.getInstance(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound))
                AllBinary.add(this.soundList, AllBinary.getInstance(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound))
            end
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>        catch e
            AllBinary.put(this.logUtil_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory, this.commonStrings_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.EXCEPTION, this, this.commonStrings_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.CONSTRUCTOR, e)
        end
        nothing
end

function newGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory()
    initializeJavaClass(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory)
    this = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory()
    initGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory(this)
    this
end

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
