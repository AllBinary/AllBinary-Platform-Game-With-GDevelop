<?xml version="1.0" encoding="UTF-8"?>
<!-- AllBinary Open License Version 1. Copyright (c) 2011 AllBinary. -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="text" encoding="UTF-8"/>

    <xsl:template name="image-resources">
        <xsl:param name="layout" select="'Global'"/>
        <xsl:param name="touch" select="false()"/>
        <xsl:variable name="kind"><xsl:if test="$touch">Touch</xsl:if></xsl:variable>
        <xsl:variable name="class" select="concat('GD',$layout,'SpecialAnimation',$kind,'ImageResources')"/>
        <xsl:variable name="selected" select="objects[contains(name, 'btn_') = $touch]"/>
        <xsl:variable name="sprites" select="$selected[type='Sprite']"/>
        <xsl:variable name="groups" select="objectsGroups[not($touch)]"/>
// Generated Code Do Not Modify
using System;
using Image = javax.microedition.lcdui.Image;
using org.allbinary.animation;
using org.allbinary.animation.special;
using org.allbinary.game.gd.resource;
using org.allbinary.graphics;
using org.allbinary.image;
using org.allbinary.util;

namespace org.allbinary.game.canvas;

public class <xsl:value-of select="$class"/> : SpecialAnimation
{
    private static <xsl:value-of select="$class"/> instance;

    public static <xsl:value-of select="$class"/> getInstanceOrCreate()
    {
        return instance ??= new <xsl:value-of select="$class"/>();
    }

    public new static <xsl:value-of select="$class"/> getInstance()
    {
        return instance;
    }
<xsl:for-each select="$groups">
    <xsl:variable name="group" select="name"/>
    public BasicArrayList <xsl:value-of select="$group"/>ImageArrayList = new BasicArrayListD();
<xsl:for-each select="objects[1]">
    <xsl:variable name="images" select="name = $sprites/name"/>
    public virtual int get<xsl:value-of select="$group"/>Width(int createIndex)
    {
        return <xsl:choose><xsl:when test="$images">((Image[]) this.<xsl:value-of select="$group"/>ImageArrayList.get(createIndex))[0].getWidth()</xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>;
    }

    public virtual int get<xsl:value-of select="$group"/>Height(int createIndex)
    {
        return <xsl:choose><xsl:when test="$images">((Image[]) this.<xsl:value-of select="$group"/>ImageArrayList.get(createIndex))[0].getHeight()</xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>;
    }
</xsl:for-each>
</xsl:for-each>
<xsl:for-each select="$selected">
    public Rectangle <xsl:value-of select="name"/>Rectangle;
<xsl:if test="type='Sprite'">    private readonly Image[] <xsl:value-of select="name"/>ImageArray;
    public readonly string[] <xsl:value-of select="name"/>ResourceArray;
    public virtual int <xsl:value-of select="name"/>Width(int index) =&gt; this.<xsl:value-of select="name"/>ImageArray[index].getWidth();
    public virtual int <xsl:value-of select="name"/>Height(int index) =&gt; this.<xsl:value-of select="name"/>ImageArray[index].getHeight();
</xsl:if>
</xsl:for-each>
    public <xsl:value-of select="$class"/>() : base(AnimationBehavior.getInstance())
    {
<xsl:if test="$selected">        var origin = PointFactory.getInstance().ZERO_ZERO;
</xsl:if>
<xsl:if test="$sprites">        var resources = GDResources.getInstance();
        var keys = GD<xsl:value-of select="$layout"/>SpecialAnimationResources.getInstance();
        var cache = ImageCacheFactory.getInstance();
        var table = cache.getHashtableP();
</xsl:if>
<xsl:for-each select="$selected">
    <xsl:variable name="name" select="name"/>
    <xsl:choose>
        <xsl:when test="type='Sprite'">
        this.<xsl:value-of select="$name"/>ResourceArray = new string[]
        {
<xsl:for-each select="animations">
    <!-- Each animation is one image or a sprite sheet. The first frame names its resource. -->
    <xsl:variable name="file" select="directions[1]/sprites[1]/image"/>
    <xsl:variable name="stem" select="substring-before(concat($file,'.'),'.')"/>
    <xsl:variable name="key"><xsl:choose>
        <xsl:when test="substring($stem,string-length($stem)-1) = '_0'"><xsl:value-of select="substring($stem,1,string-length($stem)-1)"/>1</xsl:when>
        <xsl:when test="string-length($stem) = 0">BLANK</xsl:when>
        <xsl:otherwise><xsl:value-of select="$stem"/></xsl:otherwise>
    </xsl:choose></xsl:variable>            resources.<xsl:value-of select="translate($key,$lowercase,$uppercase)"/>,
</xsl:for-each>
<xsl:if test="not(animations)">            resources.BLANK,
</xsl:if>        };
        this.<xsl:value-of select="$name"/>ImageArray = Array.ConvertAll(this.<xsl:value-of select="$name"/>ResourceArray, key =&gt; cache.getWithKey(key));
        table.put(keys.<xsl:value-of select="translate(name,$lowercase,$uppercase)"/>_IMAGE_ARRAY_NAME, this.<xsl:value-of select="$name"/>ImageArray);
        this.<xsl:value-of select="$name"/>Rectangle = new Rectangle(origin, this.<xsl:value-of select="$name"/>Width(0), this.<xsl:value-of select="$name"/>Height(0));
</xsl:when>
        <xsl:otherwise>        this.<xsl:value-of select="$name"/>Rectangle = new Rectangle(origin, 0, 0);
</xsl:otherwise>
    </xsl:choose>
</xsl:for-each>
<xsl:for-each select="$groups">
    <xsl:variable name="group" select="name"/>
    <xsl:for-each select="objects[name = $sprites/name]">        this.<xsl:value-of select="$group"/>ImageArrayList.add(this.<xsl:value-of select="name"/>ImageArray);
</xsl:for-each>
</xsl:for-each>    }

    public virtual void validateSprites(string name, string[] resourceArray, Image[] imageArray)
    {
        for (int index = 0; index &lt; imageArray.Length; index++)
        {
            int width = imageArray[index].getWidth();
            int height = imageArray[index].getHeight();
            if (width &gt; height &amp;&amp; width % height != 0)
                this.logUtil.put(index + name + width + ":" + height, this, this.commonStrings.PROCESS, new Exception());
        }
    }
}
    </xsl:template>
</xsl:stylesheet>
