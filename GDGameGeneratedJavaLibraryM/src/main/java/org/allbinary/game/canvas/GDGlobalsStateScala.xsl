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
<xsl:key name="scala-object-types" match="objects/type" use="." />
    <xsl:template name="globals-fields">
        <xsl:variable name="scene" select="self::layouts" />
        <xsl:for-each select="objectsGroups">
            <xsl:variable name="key" select="concat(translate(name, $scala-lower, $scala-upper), '_OBJECT_GROUPS_NAME')" />
        <xsl:text>    val </xsl:text><xsl:value-of select="$key" /><xsl:text>: String = "</xsl:text><xsl:value-of select="name" /><xsl:text>"
    val </xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface: Group = groupFactory.getNextGroupByName(</xsl:text><xsl:value-of select="$key" /><xsl:text>)
    val </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerListOfList: BasicArrayList = new BasicArrayListD()
    val </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerRemoveListOfList: BasicArrayList = new BasicArrayListD()
    val </xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerListOfList: BasicArrayList = new BasicArrayListD()
    val </xsl:text><xsl:value-of select="name" /><xsl:text>GDConditionWithGroupActionsList: BasicArrayList = new BasicArrayListD()
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="key" select="concat(translate(name, $scala-lower, $scala-upper), '_OBJECT_NAME')" />
        <xsl:text>    val </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList: BasicArrayList = new BasicArrayListD()
    val </xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList: BasicArrayList = new BasicArrayListD()
</xsl:text>
            <xsl:if test="$scene or type = 'TextObject::Text'">
        <xsl:text>    val </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList: BasicArrayList = new BasicArrayListD()
</xsl:text>
            </xsl:if>
            <xsl:for-each select="animations[string(name)]">
        <xsl:text>    val </xsl:text><xsl:value-of select="translate(name, concat($scala-lower, ' '), concat($scala-upper, '_'))" /><xsl:text>: String = "</xsl:text><xsl:value-of select="name" /><xsl:text>"
</xsl:text>
            </xsl:for-each>
        <xsl:text>    val </xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList: BasicArrayList = new BasicArrayList(nullUtil.NULL_OBJECT_ARRAY)
    val </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList: BasicArrayList = new BasicArrayList(nullUtil.NULL_OBJECT_ARRAY)
    val </xsl:text><xsl:value-of select="$key" /><xsl:text>: String = "</xsl:text><xsl:value-of select="name" /><xsl:text>"
    val </xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface: Group = groupFactory.getNextGroupByName(</xsl:text><xsl:value-of select="$key" /><xsl:text>)
</xsl:text>
        </xsl:for-each>
        <xsl:if test="objects/behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>    val destroyOutsideBehavior: GDBehavior = new DestroyOutsideBehavior()
</xsl:text>
        </xsl:if>
        <xsl:for-each select="/game//objects/type[generate-id() = generate-id(key('scala-object-types', .)[1])]">
            <xsl:variable name="key" select="translate(., concat($scala-lower, ':'), concat($scala-upper, '_'))" />
            <xsl:choose>
                <xsl:when test="$scene">
        <xsl:text>    val </xsl:text><xsl:value-of select="$key" /><xsl:text>: String = gameGlobals.</xsl:text><xsl:value-of select="$key" /><xsl:text>
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    val </xsl:text><xsl:value-of select="$key" /><xsl:text>: String = "</xsl:text><xsl:value-of select="." /><xsl:text>"
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
        <xsl:text>    </xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerListOfList.add(</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList)
</xsl:text>
            <xsl:if test="$scene">
        <xsl:text>    </xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerRemoveListOfList.add(</xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList)
</xsl:text>
            </xsl:if>
        <xsl:text>    </xsl:text><xsl:value-of select="../name" /><xsl:text>CacheGDGameLayerListOfList.add(</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList)
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="globals-listener">
        <xsl:param name="class" />
        <xsl:text>    private val layerManagerEventListener = new LayerManagerEventListener() {
        override def onDeleteLayerManagerEvent(event: LayerManagerEvent): Unit = {
            </xsl:text><xsl:value-of select="$class" /><xsl:text>.this.layerManagerEventListenerRemove(event.getLayerInterface())
        }
    }
    LayerManagerEventHandler.getInstance().addListener(layerManagerEventListener)

    def layerManagerEventListenerRemove(layer: AllBinaryLayer): Unit = {
</xsl:text>
        <xsl:for-each select="objects[type = 'Sprite' or type = 'ParticleSystem::ParticleEmitter']">
        <xsl:text>        if (</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList.contains(layer)) {
            </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList.remove(layer)
            if (!</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList.contains(layer)) </xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList.add(layer)
        }
</xsl:text>
        </xsl:for-each>
        <xsl:text>    }
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
