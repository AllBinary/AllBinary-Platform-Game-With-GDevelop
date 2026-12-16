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
module org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$class" /><xsl:text>;
import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_special_SpecialAnimation;
static import org_allbinary_game_gd_resource_GDResources;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$resources" /><xsl:text>;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class </xsl:text><xsl:value-of select="$class" /><xsl:text> : org_allbinary_animation_special_SpecialAnimation.SpecialAnimation {
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias SpecialAnimation = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation;
    alias GDResources = org_allbinary_game_gd_resource_GDResources.GDResources;
    alias </xsl:text><xsl:value-of select="$resources" /><xsl:text> = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$resources" /><xsl:text>.</xsl:text><xsl:value-of select="$resources" /><xsl:text>;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;

</xsl:text>
        <xsl:call-template name="d-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:for-each select="$groups">
        <xsl:text>    BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="$selected">
        <xsl:text>    Rectangle </xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle;
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    private Image[] </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray;
    string[] </xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray;
</xsl:text>
            </xsl:if>
        </xsl:for-each>
        <xsl:text>
    this() {
        super(AnimationBehavior.getInstance());
</xsl:text>
        <xsl:if test="$selected">
        <xsl:text>        auto origin = PointFactory.getInstance().ZERO_ZERO;
</xsl:text>
        </xsl:if>
        <xsl:if test="$sprites">
        <xsl:text>        auto resources = GDResources.getInstance();
        auto keys = </xsl:text><xsl:value-of select="$resources" /><xsl:text>.getInstance();
        auto cache = ImageCacheFactory.getInstance();
        auto table = cache.getHashtableP();
</xsl:text>
        </xsl:if>
        <xsl:for-each select="$selected">
            <xsl:variable name="object" select="name" />
            <xsl:choose>
                <xsl:when test="type = 'Sprite'">
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray = jtyped(cast(string[])[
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
        <xsl:text>            resources.</xsl:text><xsl:value-of select="translate($key, $d-lower, $d-upper)" /><xsl:text>,
</xsl:text>
                    </xsl:for-each>
                    <xsl:if test="not(animations)">
        <xsl:text>            resources.BLANK,
</xsl:text>
                    </xsl:if>
        <xsl:text>        ]);
        this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray = new Image[](this.</xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray.length);
        foreach (i, key; this.</xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray) {
            this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray[i] = cache.getWithKey(jbox(key));
        }
        table.put(keys.</xsl:text><xsl:value-of select="translate(name, $d-lower, $d-upper)" /><xsl:text>_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray);
        this.</xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle = new Rectangle(origin, this.</xsl:text><xsl:value-of select="name" /><xsl:text>Width(0), this.</xsl:text><xsl:value-of select="name" /><xsl:text>Height(0));
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle = new Rectangle(origin, 0, 0);
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="$groups">
            <xsl:variable name="group" select="name" />
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList = new BasicArrayListD();
</xsl:text>
            <xsl:for-each select="objects[name = $sprites/name]">
        <xsl:text>        this.</xsl:text><xsl:value-of select="$group" /><xsl:text>ImageArrayList.add(jbox(this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray));
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:text>    }

</xsl:text>
        <xsl:for-each select="$groups[objects]">
            <xsl:choose>
                <xsl:when test="objects[1]/name = $sprites/name">
        <xsl:text>    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Width(int index) { return jarrayOf!(Image[])(this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList.get(index))[0].getWidth(); }
    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Height(int index) { return jarrayOf!(Image[])(this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList.get(index))[0].getHeight(); }
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Width(int index) { return 0; }
    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Height(int index) { return 0; }
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="$sprites">
        <xsl:text>    int </xsl:text><xsl:value-of select="name" /><xsl:text>Width(int index) { return this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray[index].getWidth(); }
    int </xsl:text><xsl:value-of select="name" /><xsl:text>Height(int index) { return this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray[index].getHeight(); }
</xsl:text>
        </xsl:for-each>
        <xsl:text>
    void validateSprites(string name, string[] resourceArray, Image[] imageArray) {
        foreach (i, image; imageArray) {
            int width = image.getWidth();
            int height = image.getHeight();
            if (height &lt;= 0 || (width > height &amp;&amp; width % height != 0)) {
                this.logUtil.put(name ~ " " ~ jstr(width) ~ ":" ~ jstr(height), this, this.commonStrings.PROCESS, new JException());
            }
        }
    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
