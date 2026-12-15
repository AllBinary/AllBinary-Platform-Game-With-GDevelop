<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:for-each select="eventsFunctionsExtensions[eventsFunctions or eventsBasedObjects/eventsFunctions]">
            <xsl:message terminate="yes">Unsupported direct C# function extension <xsl:value-of select="name" />.</xsl:message>
        </xsl:for-each>
<xsl:text>// Generated Code Do Not Modify
using org.allbinary.animation;
using org.allbinary.animation.special;

namespace org.allbinary.game.canvas;

public class GDExtensionGDNodes : SpecialAnimation
{
    private static readonly GDExtensionGDNodes instance = new GDExtensionGDNodes();
    public new static GDExtensionGDNodes getInstance() { return instance; }

    private GDExtensionGDNodes() : base(AnimationBehavior.getInstance()) {}

    public virtual int mod(int value, int mod) { return value % mod; }
    public virtual int round(int value) { return value; }
    public virtual long round(long value) { return value; }
    public virtual float round(float value) { return (float) global::java.lang.JavaMath.round(value); }
    public virtual int GetArgumentAsNumber(int value) { return value; }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>