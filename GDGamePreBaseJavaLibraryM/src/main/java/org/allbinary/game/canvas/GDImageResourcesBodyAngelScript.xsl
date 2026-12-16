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
<xsl:template name="image-resources">
        <xsl:param name="layout" select="'Global'" />
        <xsl:param name="touch" select="false()" />
        <xsl:variable name="kind"><xsl:if test="$touch">Touch</xsl:if></xsl:variable>
        <xsl:variable name="class" select="concat('GD', $layout, 'SpecialAnimation', $kind, 'ImageResources')" />
        <xsl:variable name="resources" select="concat('GD', $layout, 'SpecialAnimationResources')" />
        <xsl:variable name="selected" select="objects[contains(name, 'btn_') = $touch]" />
        <xsl:variable name="sprites" select="$selected[type = 'Sprite']" />
        <xsl:variable name="groups" select="objectsGroups[not($touch)]" />
        <xsl:text>// Generated Code Do Not Modify
class </xsl:text><xsl:value-of select="$class" /><xsl:text> : SpecialAnimation
{
</xsl:text>
        <xsl:for-each select="$groups">
        <xsl:text>    BasicArrayList@ </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="$selected">
        <xsl:text>    Rectangle@ </xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle;
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    Image@[]@ </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray;
    string[]@ </xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray;
</xsl:text>
            </xsl:if>
        </xsl:for-each>
        <xsl:text>
    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ jinit_</xsl:text><xsl:value-of select="$class" /><xsl:text>()
    {
        this.jinit_SpecialAnimation(AnimationBehavior::getInstance());
</xsl:text>
        <xsl:if test="$selected">
        <xsl:text>        PointFactory@ points = PointFactory::getInstance();
</xsl:text>
        </xsl:if>
        <xsl:if test="$sprites">
        <xsl:text>        GDResources@ resources = GDResources::getInstance();
        </xsl:text><xsl:value-of select="$resources" /><xsl:text>@ keys = </xsl:text><xsl:value-of select="$resources" /><xsl:text>::getInstance();
        ImageCache@ cache = ImageCacheFactory::getInstance();
        ABHashtable@ table = cache.getHashtableP();
</xsl:text>
        </xsl:if>
        <xsl:for-each select="$selected">
            <xsl:variable name="object" select="name" />
            <xsl:choose>
                <xsl:when test="type = 'Sprite'">
                    <xsl:variable name="size" select="count(animations) + number(not(animations))" />
        <xsl:text>        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray = array&lt;string>(</xsl:text><xsl:value-of select="$size" /><xsl:text>);
        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray = array&lt;Image@>(</xsl:text><xsl:value-of select="$size" /><xsl:text>);
</xsl:text>
                    <xsl:for-each select="animations">
                        <xsl:variable name="stem" select="substring-before(concat(directions[1]/sprites[1]/image, '.'), '.')" />
                        <xsl:variable name="key">
                            <xsl:choose>
                                <xsl:when test="substring($stem, string-length($stem) - 1) = '_0'"><xsl:value-of select="substring($stem, 1, string-length($stem) - 1)" />1</xsl:when>
                                <xsl:when test="not(string($stem))">BLANK</xsl:when>
                                <xsl:otherwise><xsl:value-of select="$stem" /></xsl:otherwise>
                            </xsl:choose>
                        </xsl:variable>
        <xsl:text>        this.</xsl:text><xsl:value-of select="$object" /><xsl:text>ResourceArray[</xsl:text><xsl:value-of select="position()-1" /><xsl:text>] = resources.</xsl:text><xsl:value-of select="translate($key, $as-lower, $as-upper)" /><xsl:text>;
</xsl:text>
                    </xsl:for-each>
                    <xsl:if test="not(animations)">
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray[0] = resources.BLANK;
</xsl:text>
                    </xsl:if>
        <xsl:text>        for (int i = 0; i &lt; </xsl:text><xsl:value-of select="$size" /><xsl:text>; ++i) {
            @this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray[i] = cache.getWithKey(jbox(this.</xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray[i]));
        }
        table.put(keys.</xsl:text><xsl:value-of select="translate(name, $as-lower, $as-upper)" /><xsl:text>_IMAGE_ARRAY_NAME, jboxRef(ref(@this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray)));
        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle = Rectangle().jinit_Rectangle(points.ZERO_ZERO, this.</xsl:text><xsl:value-of select="name" /><xsl:text>Width(0), this.</xsl:text><xsl:value-of select="name" /><xsl:text>Height(0));
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle = Rectangle().jinit_Rectangle(points.ZERO_ZERO, 0, 0);
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="$groups">
            <xsl:variable name="group" select="name" />
        <xsl:text>        @this.</xsl:text><xsl:value-of select="$group" /><xsl:text>ImageArrayList = BasicArrayListD().jinit_BasicArrayListD();
</xsl:text>
            <xsl:for-each select="objects[name = $sprites/name]">
        <xsl:text>        this.</xsl:text><xsl:value-of select="$group" /><xsl:text>ImageArrayList.add(jboxRef(ref(@this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray)));
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:text>        return this;
    }
</xsl:text>
        <xsl:for-each select="$groups[objects]">
        <xsl:text>    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Width(int index)
    {
</xsl:text>
            <xsl:choose>
                <xsl:when test="objects[1]/name = $sprites/name">
        <xsl:text>        Image@[]@ images = cast&lt;array&lt;Image@>>(jrefOf(this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList.get(index)));
        return images[0].getWidth();
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>        return 0;
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>    }
    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Height(int index)
    {
</xsl:text>
            <xsl:choose>
                <xsl:when test="objects[1]/name = $sprites/name">
        <xsl:text>        Image@[]@ images = cast&lt;array&lt;Image@>>(jrefOf(this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList.get(index)));
        return images[0].getHeight();
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>        return 0;
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>    }
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="$sprites">
        <xsl:text>    int </xsl:text><xsl:value-of select="name" /><xsl:text>Width(int index) { return this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray[index].getWidth(); }
    int </xsl:text><xsl:value-of select="name" /><xsl:text>Height(int index) { return this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray[index].getHeight(); }
</xsl:text>
        </xsl:for-each>
        <xsl:text>
    void validateSprites(string name, string[]@ resourceArray, Image@[]@ imageArray)
    {
        for (int index = 0; index &lt; int(imageArray.length()); ++index) {
            int width = imageArray[index].getWidth();
            int height = imageArray[index].getHeight();
            if (height &lt;= 0 || (width > height &amp;&amp; width % height != 0)) {
                LogUtil::getInstance().put(name + " " + width + "x" + height, this, CommonStrings::getInstance().PROCESS, Exception().jinit_Exception());
            }
        }
    }
}
</xsl:text>
        <xsl:call-template name="as-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
    </xsl:template>
</xsl:stylesheet>
