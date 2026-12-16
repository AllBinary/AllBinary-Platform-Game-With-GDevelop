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
<xsl:template name="object-factory">
        <xsl:param name="class" />
        <xsl:param name="state" />
        <xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

</xsl:text>
        <xsl:if test="objects or objectsGroups">
        <xsl:text>import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
</xsl:text>
        </xsl:if>
        <xsl:text>import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$state" /><xsl:text>.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
</xsl:text>
        <xsl:if test="objects">
        <xsl:text>import 'package:allbinary/org/allbinary/game/layout/GDObjectFactory.dart';
</xsl:text>
        </xsl:if>
        <xsl:if test="objects[type != 'Sprite']">
        <xsl:text>import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
</xsl:text>
        </xsl:if>
        <xsl:if test="objectsGroups">
        <xsl:text>import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
</xsl:text>
        </xsl:if>
        <xsl:text>
class </xsl:text><xsl:value-of select="$class" /><xsl:text> {
</xsl:text>
        <xsl:call-template name="dart-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>    final LogUtil logUtil = LogUtil.getInstance();
    final </xsl:text><xsl:value-of select="$state" /><xsl:text> globals = </xsl:text><xsl:value-of select="$state" /><xsl:text>.getInstance();
</xsl:text>
        <xsl:for-each select="objects">
        <xsl:text>    late GDObjectFactory </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    final BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactoryList = BasicArrayListD();
</xsl:text>
        </xsl:for-each>
        <xsl:text>
    </xsl:text><xsl:value-of select="$class" /><xsl:text>() {
</xsl:text>
        <xsl:for-each select="objects">
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory = </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectClassGDObjectFactory(this);
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
        <xsl:text>        this.</xsl:text><xsl:value-of select="../name" /><xsl:text>GDObjectFactoryList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory);
</xsl:text>
        </xsl:for-each>
        <xsl:text>    }
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    int get</xsl:text><xsl:value-of select="name" /><xsl:text>Index(String name) {
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>        if (name == globals.</xsl:text><xsl:value-of select="translate(name, $dart-lower, $dart-upper)" /><xsl:text>_OBJECT_NAME) return </xsl:text><xsl:value-of select="position()-1" /><xsl:text>;
</xsl:text>
            </xsl:for-each>
        <xsl:text>        throw JException('RuntimeException', 'Missing index for Name: $name');
    }

    String get</xsl:text><xsl:value-of select="name" /><xsl:text>Name(String name) {
</xsl:text>
            <xsl:for-each select="objects">
                <xsl:variable name="key" select="concat(translate(name, $dart-lower, $dart-upper), '_OBJECT_NAME')" />
        <xsl:text>        if (name == globals.</xsl:text><xsl:value-of select="$key" /><xsl:text>) return globals.</xsl:text><xsl:value-of select="$key" /><xsl:text>;
</xsl:text>
            </xsl:for-each>
        <xsl:text>        throw JException('RuntimeException', 'Missing Name: $name');
    }
</xsl:text>
        </xsl:for-each>
        <xsl:text>}
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>class </xsl:text><xsl:value-of select="name" /><xsl:text> extends GDObject {
    final </xsl:text><xsl:value-of select="$class" /><xsl:text> jouter;
    </xsl:text><xsl:value-of select="name" /><xsl:text>(this.jouter, int width, int height, String name, String type) : super(width, height, name, type);

    @override
    void reset() {
        initialVariables.reset();
    }
}
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="group" select="../objectsGroups[objects/name = current()/name][1]/name" />
            <xsl:variable name="base"><xsl:choose><xsl:when test="$group"><xsl:value-of select="$group" /></xsl:when><xsl:otherwise>GDObject</xsl:otherwise></xsl:choose></xsl:variable>
            <xsl:variable name="type"><xsl:choose><xsl:when test="type = 'Sprite'">jouter.globals.SPRITE</xsl:when><xsl:otherwise>StringUtil.getInstance().EMPTY_STRING</xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:text>class </xsl:text><xsl:value-of select="name" /><xsl:text> extends </xsl:text><xsl:value-of select="$base" /><xsl:text> {
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    late List&lt;String> ANIMATION_NAMES;
</xsl:text>
            </xsl:if>
            <xsl:call-template name="dart-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
            <xsl:choose>
                <xsl:when test="$group">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>(</xsl:text><xsl:value-of select="$class" /><xsl:text> jouter, int width, int height, String name) : super(jouter, width, height, name, </xsl:text><xsl:value-of select="$type" /><xsl:text>) {
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    final </xsl:text><xsl:value-of select="$class" /><xsl:text> jouter;
    </xsl:text><xsl:value-of select="name" /><xsl:text>(this.jouter, int width, int height, String name) : super(width, height, name, </xsl:text><xsl:value-of select="$type" /><xsl:text>) {
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>        ANIMATION_NAMES = &lt;String>[
</xsl:text>
                <xsl:for-each select="animations[string(name)]">
        <xsl:text>            jouter.globals.</xsl:text><xsl:value-of select="translate(name, concat($dart-lower, ' '), concat($dart-upper, '_'))" /><xsl:text>,
</xsl:text>
                </xsl:for-each>
        <xsl:text>        ];
</xsl:text>
            </xsl:if>
            <xsl:call-template name="dart-variables" />
        <xsl:text>    }
</xsl:text>
            <xsl:if test="not($group) or variables">
        <xsl:text>    @override
    void reset() {
        initialVariables.reset();
</xsl:text>
                <xsl:call-template name="dart-variables" />
        <xsl:text>    }
</xsl:text>
            </xsl:if>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    @override
    String getAnimationFromIndex(int index) {
        if (index &lt; 0 || index >= ANIMATION_NAMES.length) return '';
        return ANIMATION_NAMES[index];
    }

    @override
    String getAnimation(covariant String animationName) {
        final index = ANIMATION_NAMES.indexOf(animationName);
        if (index >= 0) return ANIMATION_NAMES[index];
        throw JException('RuntimeException', animationName);
    }

    @override
    bool setAnimation(covariant String animationName) {
        final index = ANIMATION_NAMES.indexOf(animationName);
        if (index &lt; 0) return false;
        final changed = animation != index;
        animation = index;
        return changed || ANIMATION_NAMES.length == 1;
    }
</xsl:text>
            </xsl:if>
        <xsl:text>}

class </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
    final </xsl:text><xsl:value-of select="$class" /><xsl:text> jouter;
    </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectClassGDObjectFactory(this.jouter);

    @override
    GDObject get(int width, int height, covariant String name) => </xsl:text><xsl:value-of select="name" /><xsl:text>(jouter, width, height, name);
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
