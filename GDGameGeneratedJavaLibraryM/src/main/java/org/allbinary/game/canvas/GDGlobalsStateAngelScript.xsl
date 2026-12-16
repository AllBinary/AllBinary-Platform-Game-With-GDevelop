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
<xsl:key name="as-object-types" match="objects/type" use="." />
    <xsl:template name="globals-fields">
        <xsl:for-each select="objectsGroups">
        <xsl:text>    string </xsl:text><xsl:value-of select="translate(name, $as-lower, $as-upper)" /><xsl:text>_OBJECT_GROUPS_NAME;
    Group@ </xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface;
    BasicArrayList@ </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerListOfList;
    BasicArrayList@ </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerRemoveListOfList;
    BasicArrayList@ </xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerListOfList;
    BasicArrayList@ </xsl:text><xsl:value-of select="name" /><xsl:text>GDConditionWithGroupActionsList;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>    BasicArrayList@ </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList;
    BasicArrayList@ </xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList;
</xsl:text>
            <xsl:if test="parent::layouts or type = 'TextObject::Text'">
        <xsl:text>    BasicArrayList@ </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList;
</xsl:text>
            </xsl:if>
            <xsl:for-each select="animations[string(name)]">
        <xsl:text>    string </xsl:text><xsl:value-of select="translate(name, concat($as-lower, ' '), concat($as-upper, '_'))" /><xsl:text>;
</xsl:text>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:if test="objects/behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>    GDBehavior@ destroyOutsideBehavior;
</xsl:text>
        </xsl:if>
        <xsl:for-each select="objects">
        <xsl:text>    BasicArrayList@ </xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList;
    string </xsl:text><xsl:value-of select="translate(name, $as-lower, $as-upper)" /><xsl:text>_OBJECT_NAME;
    Group@ </xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface;
    BasicArrayList@ </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="/game//objects/type[generate-id() = generate-id(key('as-object-types', .)[1])]">
        <xsl:text>    string </xsl:text><xsl:value-of select="translate(., concat($as-lower, ':'), concat($as-upper, '_'))" /><xsl:text>;
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="globals-init">
        <xsl:variable name="scene" select="self::layouts" />
        <xsl:text>        @this.eventListenerInterfaceLastPoint = GDMotionGestureEventListener::NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
</xsl:text>
        <xsl:for-each select="objectsGroups">
            <xsl:variable name="constant" select="concat(translate(name, $as-lower, $as-upper), '_OBJECT_GROUPS_NAME')" />
        <xsl:text>    this.</xsl:text><xsl:value-of select="$constant" /><xsl:text> = "</xsl:text><xsl:value-of select="name" /><xsl:text>";
        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.</xsl:text><xsl:value-of select="$constant" /><xsl:text>);
        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerListOfList = BasicArrayListD().jinit_BasicArrayListD();
        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerRemoveListOfList = BasicArrayListD().jinit_BasicArrayListD();
        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerListOfList = BasicArrayListD().jinit_BasicArrayListD();
        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDConditionWithGroupActionsList = BasicArrayListD().jinit_BasicArrayListD();
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:variable name="constant" select="concat(translate(name, $as-lower, $as-upper), '_OBJECT_NAME')" />
        <xsl:text>        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList = BasicArrayListD().jinit_BasicArrayListD();
        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList = BasicArrayListD().jinit_BasicArrayListD();
</xsl:text>
            <xsl:if test="$scene or type = 'TextObject::Text'">
        <xsl:text>        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList = BasicArrayListD().jinit_BasicArrayListD();
</xsl:text>
            </xsl:if>
            <xsl:for-each select="animations[string(name)]">
        <xsl:text>    this.</xsl:text><xsl:value-of select="translate(name, concat($as-lower, ' '), concat($as-upper, '_'))" /><xsl:text> = "</xsl:text><xsl:value-of select="name" /><xsl:text>";
</xsl:text>
            </xsl:for-each>
        <xsl:text>        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList = BasicArrayList().jinit_BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList = BasicArrayList().jinit_BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY);
    this.</xsl:text><xsl:value-of select="$constant" /><xsl:text> = "</xsl:text><xsl:value-of select="name" /><xsl:text>";
        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface = this.groupFactory.getNextGroupByName(this.</xsl:text><xsl:value-of select="$constant" /><xsl:text>);
</xsl:text>
        </xsl:for-each>
        <xsl:if test="objects/behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>        @this.destroyOutsideBehavior = DestroyOutsideBehavior().jinit_DestroyOutsideBehavior();
</xsl:text>
        </xsl:if>
        <xsl:for-each select="/game//objects/type[generate-id() = generate-id(key('as-object-types', .)[1])]">
            <xsl:variable name="key" select="translate(., concat($as-lower, ':'), concat($as-upper, '_'))" />
            <xsl:choose>
                <xsl:when test="$scene">
        <xsl:text>    this.</xsl:text><xsl:value-of select="$key" /><xsl:text> = this.gameGlobals.</xsl:text><xsl:value-of select="$key" /><xsl:text>;
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    this.</xsl:text><xsl:value-of select="$key" /><xsl:text> = "</xsl:text><xsl:value-of select="." /><xsl:text>";
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
        <xsl:text>    this.</xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList);
</xsl:text>
            <xsl:if test="$scene">
        <xsl:text>    this.</xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerRemoveListOfList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList);
</xsl:text>
            </xsl:if>
        <xsl:text>    this.</xsl:text><xsl:value-of select="../name" /><xsl:text>CacheGDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList);
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="globals-listener">
        <xsl:param name="class" />
        <xsl:text>    void layerManagerEventListenerRemove(AllBinaryLayer@ layer)
    {
</xsl:text>
        <xsl:for-each select="objects[type = 'Sprite' or type = 'ParticleSystem::ParticleEmitter']">
        <xsl:text>        if (this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList.contains(layer)) {
            this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList.remove(layer);
            if (!this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList.contains(layer)) this.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList.add(layer);
        }
</xsl:text>
        </xsl:for-each>
        <xsl:text>    }
}

class </xsl:text><xsl:value-of select="$class" /><xsl:text>_LayerListener : LayerManagerEventListener
{
    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ owner;

    </xsl:text><xsl:value-of select="$class" /><xsl:text>_LayerListener@ bind(</xsl:text><xsl:value-of select="$class" /><xsl:text>@ globals)
    {
        this.jinit_LayerManagerEventListener();
        @this.owner = globals;
        return this;
    }

    void onDeleteLayerManagerEvent(LayerManagerEvent@ event)
    {
        this.owner.layerManagerEventListenerRemove(event.getLayerInterface());
    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
