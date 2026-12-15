<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:text>// Generated Code Do Not Modify
using System;
using Graphics = javax.microedition.lcdui.Graphics;
using org.allbinary.game.layer;
using org.allbinary.game.layout;
using org.allbinary.graphics;
using org.allbinary.graphics.color;
using org.allbinary.logic;
using org.allbinary.util;

namespace org.allbinary.game.canvas;

public class GDGlobalsSpecialAnimation : GDSpecialAnimation
{
    private static readonly GDGlobalsSpecialAnimation instance = new GDGlobalsSpecialAnimation();
    public new static GDGlobalsSpecialAnimation getInstance()
    {
        return instance;
    }

    private readonly NullUtil nullUtil = NullUtil.getInstance();
    private readonly ArrayUtil arrayUtil = ArrayUtil.getInstance();
    private readonly PointFactory pointFactory = PointFactory.getInstance();
    private readonly GDUtil gdUtil = GDUtil.getInstance();
    private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
    private readonly GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    public GDGlobalsSpecialAnimation()
    {
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
    }

    public virtual void process(long timeDelta)
    {
        try {
</xsl:text>
        <xsl:call-template name="animate-objects"><xsl:with-param name="state" select="'gameGlobals'" /></xsl:call-template>
        <xsl:text>        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }

    public virtual void paint(Graphics graphics, int x, int y)
    {
</xsl:text>
        <xsl:call-template name="animation-paint-color" />
        <xsl:text>    }
}
</xsl:text>
    </xsl:template>

    <xsl:template name="animation-paint-color">
        <xsl:text>        var red = BasicColorFactory.getInstance().RED;
        BasicColorSetUtil.getInstance().setBasicColorP3(graphics, red, global::java.lang.JavaNumber.intValue(red));
</xsl:text>
    </xsl:template>

    <xsl:template name="animate-objects">
        <xsl:param name="state" select="'globals'" />
        <xsl:for-each select="objects">
            <xsl:variable name="list" select="concat('this.', $state, '.', name, 'GDGameLayerList')" />
            <xsl:text>            if (</xsl:text><xsl:value-of select="$list" /><xsl:text>.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                var layers = </xsl:text><xsl:value-of select="$list" /><xsl:text>;
                int size = layers.size();
</xsl:text>
            <xsl:if test="behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
                <xsl:text>                BasicArrayList removed = new BasicArrayListD();
                for (int i = 0; i &lt; size; i++) {
                    if (this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.destroyOutsideBehavior.process(layers, i, this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.graphics)) {
                        removed.add(layers.get(i));
                    }
                }
                for (int i = 0; i &lt; removed.size(); i++) {
                    ((GDGameLayer) removed.get(i)).setDestroyed(true);
                }
                size = layers.size();
</xsl:text>
            </xsl:if>
            <xsl:text>                for (int i = 0; i &lt; size; i++) {
                    var layer = (GDGameLayer) layers.get(i);
</xsl:text>
            <xsl:if test="$state = 'globals' or behaviors">
                <xsl:text>                    layer.process(timeDelta);
</xsl:text>
            </xsl:if>
            <xsl:text>                    layer.animate(timeDelta);
                }
            }
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
