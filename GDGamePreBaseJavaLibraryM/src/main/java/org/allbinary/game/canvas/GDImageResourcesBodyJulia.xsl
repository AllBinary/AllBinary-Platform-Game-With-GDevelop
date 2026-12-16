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
        <xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.special.SpecialAnimation
# java-import org.allbinary.game.gd.resource.GDResources
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.image.ImageCacheFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends SpecialAnimation: fields supplied by JuliaDesktopClasses
mutable struct </xsl:text><xsl:value-of select="$class" /><xsl:text> &lt;: JObject
</xsl:text>
        <xsl:for-each select="$groups">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList::Any
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="$selected">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle::Any
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray_p</xsl:text><xsl:value-of select="$class" /><xsl:text>::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray::Any
</xsl:text>
            </xsl:if>
        </xsl:for-each>
        <xsl:text>    </xsl:text><xsl:value-of select="$class" /><xsl:text>() = new()
end
</xsl:text>
        <xsl:call-template name="jl-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>function init</xsl:text><xsl:value-of select="$class" /><xsl:text>(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    jInitBase(:SpecialAnimation, this, AllBinary.getInstance(AnimationBehavior))
</xsl:text>
        <xsl:if test="$selected">
        <xsl:text>    origin = AllBinary.getInstance(PointFactory).ZERO_ZERO
</xsl:text>
        </xsl:if>
        <xsl:if test="$sprites">
        <xsl:text>    resources = AllBinary.getInstance(GDResources)
    animationKeys = AllBinary.getInstance(</xsl:text><xsl:value-of select="$resources" /><xsl:text>)
    cache = AllBinary.getInstance(ImageCacheFactory)
    table = AllBinary.getHashtableP(cache)
</xsl:text>
        </xsl:if>
        <xsl:for-each select="$selected">
            <xsl:variable name="object" select="name" />
            <xsl:choose>
                <xsl:when test="type = 'Sprite'">
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray = Any[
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
        <xsl:text>        resources.</xsl:text><xsl:value-of select="translate($key, $jl-lower, $jl-upper)" /><xsl:text>,
</xsl:text>
                    </xsl:for-each>
                    <xsl:if test="not(animations)">
        <xsl:text>        resources.BLANK,
</xsl:text>
                    </xsl:if>
        <xsl:text>    ]
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray_p</xsl:text><xsl:value-of select="$class" /><xsl:text> = Any[AllBinary.getWithKey(cache, key) for key in this.</xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray]
    AllBinary.put(table, animationKeys.</xsl:text><xsl:value-of select="translate(name, $jl-lower, $jl-upper)" /><xsl:text>_IMAGE_ARRAY_NAME, this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray_p</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle = AllBinary.newRectangle(origin, AllBinary.getWidth(this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray_p</xsl:text><xsl:value-of select="$class" /><xsl:text>[1]), AllBinary.getHeight(this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray_p</xsl:text><xsl:value-of select="$class" /><xsl:text>[1]))
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle = AllBinary.newRectangle(origin, Int32(0), Int32(0))
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="$groups">
            <xsl:variable name="group" select="name" />
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList = AllBinary.newBasicArrayListD()
</xsl:text>
            <xsl:for-each select="objects[name = $sprites/name]">
        <xsl:text>    AllBinary.add(this.</xsl:text><xsl:value-of select="$group" /><xsl:text>ImageArrayList, this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray_p</xsl:text><xsl:value-of select="$class" /><xsl:text>)
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:text>    nothing
end

</xsl:text>
        <xsl:for-each select="$groups[objects]">
        <xsl:text>function get</xsl:text><xsl:value-of select="name" /><xsl:text>Width(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, createIndex)
</xsl:text>
            <xsl:choose>
                <xsl:when test="objects[1]/name = $sprites/name">
        <xsl:text>    jNarrow(Int32, AllBinary.getWidth(AllBinary.get(this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList, createIndex)[1]))
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    Int32(0)
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>end
function get</xsl:text><xsl:value-of select="name" /><xsl:text>Height(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, createIndex)
</xsl:text>
            <xsl:choose>
                <xsl:when test="objects[1]/name = $sprites/name">
        <xsl:text>    jNarrow(Int32, AllBinary.getHeight(AllBinary.get(this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList, createIndex)[1]))
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    Int32(0)
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>end
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="$sprites">
        <xsl:text>function </xsl:text><xsl:value-of select="name" /><xsl:text>Width(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, index)
    AllBinary.getWidth(this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray_p</xsl:text><xsl:value-of select="$class" /><xsl:text>[index + 1])
end
function </xsl:text><xsl:value-of select="name" /><xsl:text>Height(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, index)
    AllBinary.getHeight(this.</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray_p</xsl:text><xsl:value-of select="$class" /><xsl:text>[index + 1])
end
</xsl:text>
        </xsl:for-each>
        <xsl:text>function validateSprites(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, name, resourceArray, imageArray)
    for image in imageArray
        width = AllBinary.getWidth(image)
        height = AllBinary.getHeight(image)
        if height &lt;= 0 || (width > height &amp;&amp; Base.rem(width, height) != 0)
            AllBinary.put(AllBinary.getInstance(LogUtil), jstr(name) * " " * jstr(width) * ":" * jstr(height),
                this, AllBinary.getInstance(CommonStrings).PROCESS, jNewException("Exception", ""))
        end
    end
    nothing
end
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
