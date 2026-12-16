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
package org.allbinary.game.canvas

import _root_.javax.microedition.lcdui.Image
import _root_.org.allbinary.animation.AnimationBehavior
import _root_.org.allbinary.animation.special.SpecialAnimation
import _root_.org.allbinary.game.gd.resource.GDResources
import _root_.org.allbinary.graphics.{PointFactory,Rectangle}
import _root_.org.allbinary.image.ImageCacheFactory
import _root_.org.allbinary.util.{BasicArrayList,BasicArrayListD}

class </xsl:text><xsl:value-of select="$class" /><xsl:text>() extends SpecialAnimation(AnimationBehavior.getInstance()) {
</xsl:text>
        <xsl:if test="$selected">
        <xsl:text>    private val origin = PointFactory.getInstance().ZERO_ZERO
</xsl:text>
        </xsl:if>
        <xsl:if test="$sprites">
        <xsl:text>    private val resources = GDResources.getInstance()
    private val keys = </xsl:text><xsl:value-of select="$resources" /><xsl:text>.getInstance()
    private val cache = ImageCacheFactory.getInstance()
    private val table = cache.getHashtableP()
</xsl:text>
        </xsl:if>
        <xsl:for-each select="$selected">
            <xsl:variable name="object" select="name" />
            <xsl:choose>
                <xsl:when test="type = 'Sprite'">
        <xsl:text>    val </xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray = Array[String](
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
        <xsl:text>        resources.</xsl:text><xsl:value-of select="translate($key, $scala-lower, $scala-upper)" /><xsl:text>,
</xsl:text>
                    </xsl:for-each>
                    <xsl:if test="not(animations)">
        <xsl:text>        resources.BLANK,
</xsl:text>
                    </xsl:if>
        <xsl:text>    )
    private val </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray: Array[Image] = </xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray.map(key => cache.getWithKey(key))
    table.put(keys.</xsl:text><xsl:value-of select="translate(name, $scala-lower, $scala-upper)" /><xsl:text>_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray)
    def </xsl:text><xsl:value-of select="name" /><xsl:text>Width(index: Int): Int = </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray(index).getWidth()
    def </xsl:text><xsl:value-of select="name" /><xsl:text>Height(index: Int): Int = </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray(index).getHeight()
    var </xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle: Rectangle = new Rectangle(origin, </xsl:text><xsl:value-of select="name" /><xsl:text>Width(0), </xsl:text><xsl:value-of select="name" /><xsl:text>Height(0))
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    var </xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle: Rectangle = new Rectangle(origin, 0, 0)
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="$groups">
            <xsl:variable name="group" select="name" />
        <xsl:text>    val </xsl:text><xsl:value-of select="$group" /><xsl:text>ImageArrayList: BasicArrayList = new BasicArrayListD()
</xsl:text>
            <xsl:for-each select="objects[name = $sprites/name]">
        <xsl:text>    </xsl:text><xsl:value-of select="$group" /><xsl:text>ImageArrayList.add(</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray)
</xsl:text>
            </xsl:for-each>
            <xsl:choose>
                <xsl:when test="objects[1]/name = $sprites/name">
        <xsl:text>    def get</xsl:text><xsl:value-of select="name" /><xsl:text>Width(index: Int): Int = </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList.get(index).asInstanceOf[Array[Image]](0).getWidth()
    def get</xsl:text><xsl:value-of select="name" /><xsl:text>Height(index: Int): Int = </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList.get(index).asInstanceOf[Array[Image]](0).getHeight()
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    def get</xsl:text><xsl:value-of select="name" /><xsl:text>Width(index: Int): Int = 0
    def get</xsl:text><xsl:value-of select="name" /><xsl:text>Height(index: Int): Int = 0
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:text>
    def validateSprites(name: String, resourceArray: Array[String], imageArray: Array[Image]): Unit = {
        var i = 0
        while (i &lt; imageArray.length) {
            val width = imageArray(i).getWidth()
            val height = imageArray(i).getHeight()
            if (height &lt;= 0 || (width > height &amp;&amp; width % height != 0)) {
                logUtil.put(s"$i$name$width:$height", this, commonStrings.PROCESS, new Exception())
            }
            i += 1
        }
    }
}
</xsl:text>
        <xsl:call-template name="scala-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
    </xsl:template>
</xsl:stylesheet>
