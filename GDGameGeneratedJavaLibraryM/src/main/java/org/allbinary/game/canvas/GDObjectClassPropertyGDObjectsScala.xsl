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
package org.allbinary.game.canvas

import _root_.org.allbinary.game.layout.{GDObject,GDObjectFactory,GDUtil}
import _root_.org.allbinary.game.layer.behavior.GDBehaviorUtil
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.util.{BasicArrayList,BasicArrayListD}

class </xsl:text><xsl:value-of select="$class" /><xsl:text> private() {
    val logUtil = LogUtil.getInstance()
    private val stringUtil = StringUtil.getInstance()
    private val gdBehaviorUtil = GDBehaviorUtil.getInstance()
    private val gdUtil = GDUtil.getInstance()
    private val globals = </xsl:text><xsl:value-of select="$state" /><xsl:text>.getInstance()
    private val gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
</xsl:text>
        <xsl:for-each select="objects">
        <xsl:text>    val </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory: GDObjectFactory = new </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectClassGDObjectFactory()
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    val </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactoryList: BasicArrayList = new BasicArrayListD()
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>    </xsl:text><xsl:value-of select="../name" /><xsl:text>GDObjectFactoryList.add(</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory)
</xsl:text>
            </xsl:for-each>
        <xsl:text>
    def get</xsl:text><xsl:value-of select="name" /><xsl:text>Index(name: String): Int = {
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>        if (name eq globals.</xsl:text><xsl:value-of select="translate(name, $scala-lower, $scala-upper)" /><xsl:text>_OBJECT_NAME) return </xsl:text><xsl:value-of select="position()-1" /><xsl:text>
</xsl:text>
            </xsl:for-each>
        <xsl:text>        throw new RuntimeException("Missing index for Name: " + name)
    }

    def get</xsl:text><xsl:value-of select="name" /><xsl:text>Name(name: String): String = {
</xsl:text>
            <xsl:for-each select="objects">
                <xsl:variable name="key" select="concat(translate(name, $scala-lower, $scala-upper), '_OBJECT_NAME')" />
        <xsl:text>        if (name == globals.</xsl:text><xsl:value-of select="$key" /><xsl:text>) return globals.</xsl:text><xsl:value-of select="$key" /><xsl:text>
</xsl:text>
            </xsl:for-each>
        <xsl:text>        throw new RuntimeException("Missing Name: " + name)
    }
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups | layouts/objectsGroups[not(name = preceding::objectsGroups/name)]">
        <xsl:text>    class </xsl:text><xsl:value-of select="name" /><xsl:text>(w: Int, h: Int, objectName: String, objectType: String)
        extends GDObject(w, h, objectName, objectType) {
        override def reset(): Unit = initialVariables.reset()
    }
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="group" select="../objectsGroups[objects/name = current()/name][1]/name" />
            <xsl:variable name="base"><xsl:choose><xsl:when test="$group"><xsl:value-of select="$group" /></xsl:when><xsl:otherwise>GDObject</xsl:otherwise></xsl:choose></xsl:variable>
            <xsl:variable name="type"><xsl:choose><xsl:when test="type = 'Sprite'"><xsl:value-of select="$state" />.getInstance().SPRITE</xsl:when><xsl:otherwise>StringUtil.getInstance().EMPTY_STRING</xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:text>    final class </xsl:text><xsl:value-of select="name" /><xsl:text>(w: Int, h: Int, objectName: String)
        extends </xsl:text><xsl:value-of select="$base" /><xsl:text>(w, h, objectName, </xsl:text><xsl:value-of select="$type" /><xsl:text>) {
</xsl:text>
            <xsl:call-template name="scala-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
            <xsl:call-template name="scala-variables" />
            <xsl:if test="not($group) or variables">
        <xsl:text>        override def reset(): Unit = {
            initialVariables.reset()
</xsl:text>
                <xsl:call-template name="scala-variables" />
        <xsl:text>        }
</xsl:text>
            </xsl:if>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>        val ANIMATION_NAMES = Array[String](
</xsl:text>
                <xsl:for-each select="animations[string(name)]">
        <xsl:text>            </xsl:text><xsl:value-of select="$class" /><xsl:text>.this.globals.</xsl:text><xsl:value-of select="translate(name, concat($scala-lower, ' '), concat($scala-upper, '_'))" /><xsl:text>,
</xsl:text>
                </xsl:for-each>
        <xsl:text>        )
        override def getAnimationFromIndex(index: Int): String = {
            if (index &lt; 0 || index >= ANIMATION_NAMES.length) "" else ANIMATION_NAMES(index)
        }
        override def getAnimation(animationName: String): String = {
            val i = ANIMATION_NAMES.indexOf(animationName)
            if (i &lt; 0) throw new RuntimeException(animationName)
            ANIMATION_NAMES(i)
        }
        override def setAnimation(animationName: String): Boolean = {
            var i = 0
            while (i &lt; ANIMATION_NAMES.length) {
                if (ANIMATION_NAMES(i) eq animationName) {
                    val changed = animation != i
                    animation = i
                    return changed || ANIMATION_NAMES.length == 1
                }
                i += 1
            }
            false
        }
</xsl:text>
            </xsl:if>
        <xsl:text>    }

    class </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory {
        override def get(width: Int, height: Int, name: String): GDObject =
            new </xsl:text><xsl:value-of select="name" /><xsl:text>(width, height, name)
    }
</xsl:text>
        </xsl:for-each>
        <xsl:text>}
</xsl:text>
        <xsl:choose>
            <xsl:when test="self::game">
        <xsl:text>object </xsl:text><xsl:value-of select="$class" /><xsl:text> {
    private val instance = new </xsl:text><xsl:value-of select="$class" /><xsl:text>()
    def getInstanceOrCreate(): </xsl:text><xsl:value-of select="$class" /><xsl:text> = instance
    def getInstance(): </xsl:text><xsl:value-of select="$class" /><xsl:text> = instance
}
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:call-template name="scala-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
