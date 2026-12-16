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
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.system.SoftwareInformation
# java-import org.allbinary.logic.system.security.licensing.ClientInformation

mutable struct GDGameSoftwareInfo &lt;: JObject
    GDGameSoftwareInfo() = new()
end

const GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATIONValue = Ref{Any}(nothing)
const GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATIONSet = Ref(false)
function staticGet_TEMP_HACK_CLIENT_INFORMATION(::Type{GDGameSoftwareInfo})
    if !GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATIONSet[]
        GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATIONSet[] = true
        GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATIONValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATIONValue[]
end
function staticSet_TEMP_HACK_CLIENT_INFORMATION(::Type{GDGameSoftwareInfo}, value)
    GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATIONSet[] = true
    GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATIONValue[] = value
end
const GDGameSoftwareInfo_SINGLETONValue = Ref{Any}(nothing)
const GDGameSoftwareInfo_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{GDGameSoftwareInfo})
    if !GDGameSoftwareInfo_SINGLETONSet[]
        GDGameSoftwareInfo_SINGLETONSet[] = true
        GDGameSoftwareInfo_SINGLETONValue[] = AllBinary.newSoftwareInformation("</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame", "1.2.0", "</xsl:text><xsl:value-of select="$shortName"/><xsl:text>")
    end
    GDGameSoftwareInfo_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{GDGameSoftwareInfo}, value)
    GDGameSoftwareInfo_SINGLETONSet[] = true
    GDGameSoftwareInfo_SINGLETONValue[] = value
end

function initFieldsGDGameSoftwareInfo(this::GDGameSoftwareInfo)
    nothing
end

function initGDGameSoftwareInfo(this::GDGameSoftwareInfo)
    initFieldsGDGameSoftwareInfo(this)
end

function newGDGameSoftwareInfo()
    this = GDGameSoftwareInfo()
    initGDGameSoftwareInfo(this)
    this
end


function setTempClientInformation(::Type{GDGameSoftwareInfo}, clientInformation::jOverloadType(:ClientInformation))
        staticSet_TEMP_HACK_CLIENT_INFORMATION(GDGameSoftwareInfo, clientInformation)
        nothing
end


function getInstance(::Type{GDGameSoftwareInfo})
        return staticGet_SINGLETON(GDGameSoftwareInfo)
end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
