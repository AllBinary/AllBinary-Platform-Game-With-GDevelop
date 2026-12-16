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
        <xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.game.layout.GDObjectFactory
# java-import org.allbinary.game.layout.GDUtil
# java-import org.allbinary.game.layer.behavior.GDBehaviorUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct </xsl:text><xsl:value-of select="$class" /><xsl:text> &lt;: JObject
    logUtil::Any
    sceneState::Any
</xsl:text>
        <xsl:for-each select="objects">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory::Any
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactoryList::Any
</xsl:text>
        </xsl:for-each>
        <xsl:text>    </xsl:text><xsl:value-of select="$class" /><xsl:text>() = new()
end

</xsl:text>
        <xsl:call-template name="jl-singleton">
            <xsl:with-param name="class" select="$class" />
            <xsl:with-param name="eager" select="boolean(self::game)" />
        </xsl:call-template>
        <xsl:text>function init</xsl:text><xsl:value-of select="$class" /><xsl:text>(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>)
    this.logUtil = AllBinary.getInstance(LogUtil)
    AllBinary.getInstance(GDBehaviorUtil)
    AllBinary.getInstance(GDUtil)
    this.sceneState = AllBinary.getInstance(</xsl:text><xsl:value-of select="$state" /><xsl:text>)
    AllBinary.getInstance(GDExtensionGDNodes)
</xsl:text>
        <xsl:for-each select="objects">
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory = AllBinary.new</xsl:text><xsl:value-of select="$class" /><xsl:text>_</xsl:text><xsl:value-of select="name" /><xsl:text>Factory()
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactoryList = AllBinary.newBasicArrayListD()
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>    AllBinary.add(this.</xsl:text><xsl:value-of select="../name" /><xsl:text>GDObjectFactoryList, this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDObjectFactory)
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:text>    nothing
end
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>function get</xsl:text><xsl:value-of select="name" /><xsl:text>Index(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, name)
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>    name == this.sceneState.</xsl:text><xsl:value-of select="translate(name, $jl-lower, $jl-upper)" /><xsl:text>_OBJECT_NAME &amp;&amp; return Int32(</xsl:text><xsl:value-of select="position()-1" /><xsl:text>)
</xsl:text>
            </xsl:for-each>
        <xsl:text>    throw(jNewException("RuntimeException", "Missing index for Name: " * jstr(name)))
end

function get</xsl:text><xsl:value-of select="name" /><xsl:text>Name(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, name)
</xsl:text>
            <xsl:for-each select="objects">
                <xsl:variable name="key" select="concat(translate(name, $jl-lower, $jl-upper), '_OBJECT_NAME')" />
        <xsl:text>    name == this.sceneState.</xsl:text><xsl:value-of select="$key" /><xsl:text> &amp;&amp; return this.sceneState.</xsl:text><xsl:value-of select="$key" /><xsl:text>
</xsl:text>
            </xsl:for-each>
        <xsl:text>    throw(jNewException("RuntimeException", "Missing Name: " * jstr(name)))
end
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups | layouts/objectsGroups[not(name = preceding::objectsGroups/name)]">
            <xsl:variable name="group" select="concat($class, '_', name)" />
        <xsl:text># extends GDObject: group base
mutable struct </xsl:text><xsl:value-of select="$group" /><xsl:text> &lt;: JObject
    </xsl:text><xsl:value-of select="$group" /><xsl:text>() = new()
end
function init</xsl:text><xsl:value-of select="$group" /><xsl:text>(this::</xsl:text><xsl:value-of select="$group" /><xsl:text>, width, height, name, objectType)
    jInitBase(:GDObject, this, width, height, name, objectType)
    nothing
end
function new</xsl:text><xsl:value-of select="$group" /><xsl:text>(width, height, name, objectType)
    initializeJavaClass(</xsl:text><xsl:value-of select="$group" /><xsl:text>)
    this = </xsl:text><xsl:value-of select="$group" /><xsl:text>()
    init</xsl:text><xsl:value-of select="$group" /><xsl:text>(this, width, height, name, objectType)
    this
end
function reset(this::</xsl:text><xsl:value-of select="$group" /><xsl:text>)
    AllBinary.reset(this.initialVariables)
    nothing
end
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="object" select="concat($class, '_', name)" />
            <xsl:variable name="group" select="../objectsGroups[objects/name = current()/name][1]/name" />
            <xsl:variable name="base"><xsl:choose><xsl:when test="$group"><xsl:value-of select="concat($class, '_', $group)" /></xsl:when><xsl:otherwise>GDObject</xsl:otherwise></xsl:choose></xsl:variable>
            <xsl:variable name="type"><xsl:choose><xsl:when test="type = 'Sprite'">AllBinary.getInstance(<xsl:value-of select="$state" />).SPRITE</xsl:when><xsl:otherwise>AllBinary.getInstance(StringUtil).EMPTY_STRING</xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:text># extends </xsl:text><xsl:value-of select="$base" /><xsl:text>: object
mutable struct </xsl:text><xsl:value-of select="$object" /><xsl:text> &lt;: JObject
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    ANIMATION_NAMES::Any
</xsl:text>
            </xsl:if>
            <xsl:call-template name="jl-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
        <xsl:text>    </xsl:text><xsl:value-of select="$object" /><xsl:text>() = new()
end
function init</xsl:text><xsl:value-of select="$object" /><xsl:text>(this::</xsl:text><xsl:value-of select="$object" /><xsl:text>, width, height, name)
    jInitBase(:</xsl:text><xsl:value-of select="$base" /><xsl:text>, this, width, height, name, </xsl:text><xsl:value-of select="$type" /><xsl:text>)
</xsl:text>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>    this.ANIMATION_NAMES = Any[
</xsl:text>
                <xsl:for-each select="animations[string(name)]">
        <xsl:text>        AllBinary.getInstance(</xsl:text><xsl:value-of select="$state" /><xsl:text>).</xsl:text><xsl:value-of select="translate(name, concat($jl-lower, ' '), concat($jl-upper, '_'))" /><xsl:text>,
</xsl:text>
                </xsl:for-each>
        <xsl:text>    ]
</xsl:text>
            </xsl:if>
            <xsl:call-template name="jl-variables" />
        <xsl:text>    nothing
end
function new</xsl:text><xsl:value-of select="$object" /><xsl:text>(width, height, name)
    initializeJavaClass(</xsl:text><xsl:value-of select="$object" /><xsl:text>)
    this = </xsl:text><xsl:value-of select="$object" /><xsl:text>()
    init</xsl:text><xsl:value-of select="$object" /><xsl:text>(this, width, height, name)
    this
end
</xsl:text>
            <xsl:if test="not($group) or variables">
        <xsl:text>function reset(this::</xsl:text><xsl:value-of select="$object" /><xsl:text>)
    AllBinary.reset(this.initialVariables)
</xsl:text>
                <xsl:call-template name="jl-variables" />
        <xsl:text>    nothing
end
</xsl:text>
            </xsl:if>
            <xsl:if test="type = 'Sprite'">
        <xsl:text>function getAnimationFromIndex(this::</xsl:text><xsl:value-of select="$object" /><xsl:text>, index)
    if index &lt; 0 || index >= jArrayLength(this.ANIMATION_NAMES)
        return ""
    end
    this.ANIMATION_NAMES[index + 1]
end

function getAnimation(this::</xsl:text><xsl:value-of select="$object" /><xsl:text>, animationName)
    for value in this.ANIMATION_NAMES
        value == animationName &amp;&amp; return value
    end
    throw(jNewException("RuntimeException", animationName))
end

function setAnimation(this::</xsl:text><xsl:value-of select="$object" /><xsl:text>, animationName)
    for i in Base.eachindex(this.ANIMATION_NAMES)
        if this.ANIMATION_NAMES[i] == animationName
            index = Int32(i - 1)
            changed = this.animation != index
            this.animation = index
            return changed || jArrayLength(this.ANIMATION_NAMES) == 1
        end
    end
    false
end
</xsl:text>
            </xsl:if>
        <xsl:text>
# extends GDObjectFactory: object creator
mutable struct </xsl:text><xsl:value-of select="$object" /><xsl:text>Factory &lt;: JObject
    </xsl:text><xsl:value-of select="$object" /><xsl:text>Factory() = new()
end
function new</xsl:text><xsl:value-of select="$object" /><xsl:text>Factory()
    initializeJavaClass(</xsl:text><xsl:value-of select="$object" /><xsl:text>Factory)
    this = </xsl:text><xsl:value-of select="$object" /><xsl:text>Factory()
    jInitBase(:GDObjectFactory, this)
    this
end
function get(this::</xsl:text><xsl:value-of select="$object" /><xsl:text>Factory, width, height, name)
    AllBinary.new</xsl:text><xsl:value-of select="$object" /><xsl:text>(width, height, name)
end
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
