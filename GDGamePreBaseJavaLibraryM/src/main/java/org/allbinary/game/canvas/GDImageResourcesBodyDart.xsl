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
// package org.allbinary.game.canvas

import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/animation/AnimationBehavior.dart';
import 'package:allbinary/org/allbinary/animation/special/SpecialAnimation.dart';
</xsl:text>
        <xsl:if test="$sprites">
        <xsl:text>import 'package:allbinary/org/allbinary/game/gd/resource/GDResources.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$resources" /><xsl:text>.dart';
import 'package:allbinary/org/allbinary/image/ImageCacheFactory.dart';
</xsl:text>
        </xsl:if>
        <xsl:if test="$selected">
        <xsl:text>import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
</xsl:text>
        </xsl:if>
        <xsl:if test="$groups">
        <xsl:text>import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
</xsl:text>
        </xsl:if>
        <xsl:text>
class </xsl:text><xsl:value-of select="$class" /><xsl:text> extends SpecialAnimation {
</xsl:text>
        <xsl:call-template name="dart-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:for-each select="$groups">
        <xsl:text>    final BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList = BasicArrayListD();
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="$selected">
        <xsl:text>    late Rectangle </xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle;
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    late List&lt;Image?> </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray;
    late List&lt;String?> </xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray;
</xsl:text>
            </xsl:if>
        </xsl:for-each>
        <xsl:text>
    </xsl:text><xsl:value-of select="$class" /><xsl:text>() : super(AnimationBehavior.getInstance()) {
</xsl:text>
        <xsl:if test="$selected">
        <xsl:text>        final origin = PointFactory.getInstance().ZERO_ZERO;
</xsl:text>
        </xsl:if>
        <xsl:if test="$sprites">
        <xsl:text>        final resources = GDResources.getInstance();
        final keys = </xsl:text><xsl:value-of select="$resources" /><xsl:text>.getInstance();
        final cache = ImageCacheFactory.getInstance();
        final table = cache.getHashtableP();
</xsl:text>
        </xsl:if>
        <xsl:for-each select="$selected">
            <xsl:variable name="object" select="name" />
            <xsl:choose>
                <xsl:when test="type = 'Sprite'">
        <xsl:text>        </xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray = &lt;String?>[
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
        <xsl:text>            resources.</xsl:text><xsl:value-of select="translate($key, $dart-lower, $dart-upper)" /><xsl:text>,
</xsl:text>
                    </xsl:for-each>
                    <xsl:if test="not(animations)">
        <xsl:text>            resources.BLANK,
</xsl:text>
                    </xsl:if>
        <xsl:text>        ];
        </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray = &lt;Image?>[for (final key in </xsl:text><xsl:value-of select="name" /><xsl:text>ResourceArray) cache.getWithKey(key!)];
        table.put(keys.</xsl:text><xsl:value-of select="translate(name, $dart-lower, $dart-upper)" /><xsl:text>_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray);
        </xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle = Rectangle(origin, </xsl:text><xsl:value-of select="name" /><xsl:text>Width(0), </xsl:text><xsl:value-of select="name" /><xsl:text>Height(0));
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>        </xsl:text><xsl:value-of select="name" /><xsl:text>Rectangle = Rectangle(origin, 0, 0);
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="$groups">
            <xsl:variable name="group" select="name" />
            <xsl:for-each select="objects[name = $sprites/name]">
        <xsl:text>        </xsl:text><xsl:value-of select="$group" /><xsl:text>ImageArrayList.add(</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray);
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:text>    }
</xsl:text>
        <xsl:for-each select="$groups[objects]">
            <xsl:choose>
                <xsl:when test="objects[1]/name = $sprites/name">
        <xsl:text>    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Width(int index) => (</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList.get(index) as List&lt;Image?>)[0]!.getWidth();
    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Height(int index) => (</xsl:text><xsl:value-of select="name" /><xsl:text>ImageArrayList.get(index) as List&lt;Image?>)[0]!.getHeight();
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Width(int index) => 0;
    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Height(int index) => 0;
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="$sprites">
        <xsl:text>    int </xsl:text><xsl:value-of select="name" /><xsl:text>Width(int index) => </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray[index]!.getWidth();
    int </xsl:text><xsl:value-of select="name" /><xsl:text>Height(int index) => </xsl:text><xsl:value-of select="name" /><xsl:text>ImageArray[index]!.getHeight();
</xsl:text>
        </xsl:for-each>
        <xsl:text>    void validateSprites(String name, List&lt;String?> resourceArray, List&lt;Image?> imageArray) {
        for (final image in imageArray) {
            final width = image!.getWidth();
            final height = image.getHeight();
            if (height &lt;= 0 || (width > height &amp;&amp; width % height != 0)) {
                logUtil.put('$name $width:$height', this, commonStrings.PROCESS, Exception());
            }
        }
    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
