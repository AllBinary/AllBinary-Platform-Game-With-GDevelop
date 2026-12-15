<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />

    <xsl:template name="render-animation-resources">
        <xsl:param name="className" />
        <xsl:param name="readonlyInstance" select="true()" />

<xsl:text>// Generated Code Do Not Modify
using AnimationBehavior = org.allbinary.animation.AnimationBehavior;
using SpecialAnimation = org.allbinary.animation.special.SpecialAnimation;

namespace org.allbinary.game.canvas;

public class </xsl:text><xsl:value-of select="$className" /><xsl:text> : SpecialAnimation
{
    private static </xsl:text><xsl:if test="$readonlyInstance"><xsl:text>readonly </xsl:text></xsl:if><xsl:value-of select="$className" /><xsl:text> instance = new </xsl:text><xsl:value-of select="$className" /><xsl:text>();

    public new static </xsl:text><xsl:value-of select="$className" /><xsl:text> getInstance()
    {
        return </xsl:text><xsl:value-of select="$className" /><xsl:text>.instance;
    }

    private </xsl:text><xsl:value-of select="$className" /><xsl:text>() : base(AnimationBehavior.getInstance())
    {
    }
</xsl:text>
        <xsl:for-each select="objects">
            <xsl:variable name="name" select="name" />
            <xsl:variable name="identifier">
                <xsl:call-template name="upper-case">
                    <xsl:with-param name="text" select="$name" />
                </xsl:call-template>
            </xsl:variable>
<xsl:text>
    public readonly string </xsl:text><xsl:value-of select="$identifier" /><xsl:text>_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name" /><xsl:text>_image_array";
    public readonly string </xsl:text><xsl:value-of select="$identifier" /><xsl:text>_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name" /><xsl:text>_animation";
    public readonly string </xsl:text><xsl:value-of select="$identifier" /><xsl:text>_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name" /><xsl:text>_procedural_animation";
    public readonly string </xsl:text><xsl:value-of select="$identifier" /><xsl:text>_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name" /><xsl:text>_rectangle";
</xsl:text>
        </xsl:for-each>
        <xsl:text>}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
