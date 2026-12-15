<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />

    <xsl:template name="render-audio-factory">
        <xsl:param name="layoutIndex" />
        <xsl:param name="classSuffix" />
        <xsl:param name="musicOrSound" />

        <xsl:variable name="className" select="concat('GD', $layoutIndex, $classSuffix)" />
        <xsl:variable name="registration">
            <xsl:call-template name="playsoundloading">
                <xsl:with-param name="layoutIndex" select="$layoutIndex" />
                <xsl:with-param name="musicOrSound" select="$musicOrSound" />
            </xsl:call-template>
        </xsl:variable>

<xsl:text>// Generated Code Do Not Modify
using System;
using CommonStrings = org.allbinary.@string.CommonStrings;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
</xsl:text>
        <xsl:if test="contains($registration, 'this.soundList.add(')">
            <xsl:text>using org.allbinary.game.gd.resource;
</xsl:text>
        </xsl:if>
<xsl:text>
namespace org.allbinary.media.audio;

public class </xsl:text><xsl:value-of select="$className" /><xsl:text>
{
    private static readonly </xsl:text><xsl:value-of select="$className" /><xsl:text> instance = new </xsl:text><xsl:value-of select="$className" /><xsl:text>();

    public static </xsl:text><xsl:value-of select="$className" /><xsl:text> getInstance()
    {
        return </xsl:text><xsl:value-of select="$className" /><xsl:text>.instance;
    }

    private readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly CommonStrings commonStrings = CommonStrings.getInstance();

    public readonly BasicArrayList soundList = new BasicArrayListD();

    public </xsl:text><xsl:value-of select="$className" /><xsl:text>()
    {
        try
        {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
</xsl:text>
        <xsl:value-of select="$registration" />
<xsl:text>
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
