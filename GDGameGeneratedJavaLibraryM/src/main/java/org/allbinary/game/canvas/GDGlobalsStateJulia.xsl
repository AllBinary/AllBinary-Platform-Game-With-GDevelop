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
<xsl:key name="jl-object-types" match="objects/type" use="." />
    <xsl:template name="globals-fields">
        <xsl:for-each select="objectsGroups">
        <xsl:text>    </xsl:text><xsl:value-of select="translate(name, $jl-lower, $jl-upper)" /><xsl:text>_OBJECT_GROUPS_NAME::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerListOfList::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerRemoveListOfList::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerListOfList::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>GDConditionWithGroupActionsList::Any
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList::Any
</xsl:text>
            <xsl:if test="parent::layouts or type = 'TextObject::Text'">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList::Any
</xsl:text>
            </xsl:if>
            <xsl:for-each select="animations[string(name)]">
        <xsl:text>    </xsl:text><xsl:value-of select="translate(name, concat($jl-lower, ' '), concat($jl-upper, '_'))" /><xsl:text>::Any
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:if test="objects/behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>    destroyOutsideBehavior::Any
</xsl:text>
        </xsl:if>
        <xsl:for-each select="objects">
        <xsl:text>    </xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList::Any
    </xsl:text><xsl:value-of select="translate(name, $jl-lower, $jl-upper)" /><xsl:text>_OBJECT_NAME::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface::Any
    </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList::Any
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="/game//objects/type[generate-id() = generate-id(key('jl-object-types', .)[1])]">
        <xsl:text>    </xsl:text><xsl:value-of select="translate(., concat($jl-lower, ':'), concat($jl-upper, '_'))" /><xsl:text>::Any
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="globals-init">
        <xsl:variable name="scene" select="self::layouts" />
        <xsl:text>    this.eventListenerInterfaceLastPoint = staticGet_NULL_GD_MOTION_GESTURE_EVENT_LISTENER(GDMotionGestureEventListener)
</xsl:text>
        <xsl:for-each select="objectsGroups">
            <xsl:variable name="constant" select="concat(translate(name, $jl-lower, $jl-upper), '_OBJECT_GROUPS_NAME')" />
        <xsl:text>    this.</xsl:text><xsl:value-of select="$constant" /><xsl:text> = "</xsl:text><xsl:value-of select="name" /><xsl:text>"
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface = AllBinary.getNextGroupByName(this.groupFactory, this.</xsl:text><xsl:value-of select="$constant" /><xsl:text>)
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerListOfList = AllBinary.newBasicArrayListD()
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerRemoveListOfList = AllBinary.newBasicArrayListD()
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerListOfList = AllBinary.newBasicArrayListD()
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDConditionWithGroupActionsList = AllBinary.newBasicArrayListD()
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="constant" select="concat(translate(name, $jl-lower, $jl-upper), '_OBJECT_NAME')" />
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList = AllBinary.newBasicArrayListD()
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList = AllBinary.newBasicArrayListD()
</xsl:text>
            <xsl:if test="$scene or type = 'TextObject::Text'">
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList = AllBinary.newBasicArrayListD()
</xsl:text>
            </xsl:if>
            <xsl:for-each select="animations[string(name)]">
        <xsl:text>    this.</xsl:text><xsl:value-of select="translate(name, concat($jl-lower, ' '), concat($jl-upper, '_'))" /><xsl:text> = "</xsl:text><xsl:value-of select="name" /><xsl:text>"
</xsl:text>
            </xsl:for-each>
        <xsl:text>    this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList = AllBinary.newBasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY)
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList = AllBinary.newBasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY)
    this.</xsl:text><xsl:value-of select="$constant" /><xsl:text> = "</xsl:text><xsl:value-of select="name" /><xsl:text>"
    this.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface = AllBinary.getNextGroupByName(this.groupFactory, this.</xsl:text><xsl:value-of select="$constant" /><xsl:text>)
</xsl:text>
        </xsl:for-each>
        <xsl:if test="objects/behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>    this.destroyOutsideBehavior = AllBinary.newDestroyOutsideBehavior()
</xsl:text>
        </xsl:if>
        <xsl:for-each select="/game//objects/type[generate-id() = generate-id(key('jl-object-types', .)[1])]">
            <xsl:variable name="key" select="translate(., concat($jl-lower, ':'), concat($jl-upper, '_'))" />
            <xsl:choose>
                <xsl:when test="$scene">
        <xsl:text>    this.</xsl:text><xsl:value-of select="$key" /><xsl:text> = this.sceneGameGlobals.</xsl:text><xsl:value-of select="$key" /><xsl:text>
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    this.</xsl:text><xsl:value-of select="$key" /><xsl:text> = "</xsl:text><xsl:value-of select="." /><xsl:text>"
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
        <xsl:text>    AllBinary.add(this.</xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerListOfList, this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList)
</xsl:text>
            <xsl:if test="$scene">
        <xsl:text>    AllBinary.add(this.</xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerRemoveListOfList, this.</xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList)
</xsl:text>
            </xsl:if>
        <xsl:text>    AllBinary.add(this.</xsl:text><xsl:value-of select="../name" /><xsl:text>CacheGDGameLayerListOfList, this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList)
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="globals-listener">
        <xsl:param name="class" />
        <xsl:text># extends LayerManagerEventListener: scene layer reclamation
mutable struct </xsl:text><xsl:value-of select="$class" /><xsl:text>_LayerListener &lt;: JObject
    owner::Any
    </xsl:text><xsl:value-of select="$class" /><xsl:text>_LayerListener() = new(nothing)
end

function new</xsl:text><xsl:value-of select="$class" /><xsl:text>_LayerListener(owner)
    initializeJavaClass(</xsl:text><xsl:value-of select="$class" /><xsl:text>_LayerListener)
    listener = </xsl:text><xsl:value-of select="$class" /><xsl:text>_LayerListener()
    jInitBase(:LayerManagerEventListener, listener)
    listener.owner = owner
    listener
end

function onDeleteLayerManagerEvent(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>_LayerListener, event::jOverloadType(:LayerManagerEvent))
    AllBinary.layerManagerEventListenerRemove(this.owner, AllBinary.getLayerInterface(event))
    nothing
end

function layerManagerEventListenerRemove(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, layer::jOverloadType(:AllBinaryLayer))
</xsl:text>
        <xsl:for-each select="objects[type = 'Sprite' or type = 'ParticleSystem::ParticleEmitter']">
        <xsl:text>    if AllBinary.contains(this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList, layer)
        AllBinary.remove(this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList, layer)
        if !AllBinary.contains(this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList, layer)
            AllBinary.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList, layer)
        end
    end
</xsl:text>
        </xsl:for-each>
        <xsl:text>    nothing
end
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
