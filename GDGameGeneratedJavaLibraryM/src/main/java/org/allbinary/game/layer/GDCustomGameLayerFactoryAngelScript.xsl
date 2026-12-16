<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:variable name="reset" select="properties/resetAnimationBehavior" />
        <xsl:if test="$reset and not($reset = 'true' or $reset = 'false')">
            <xsl:message terminate="yes">Invalid resetAnimationBehavior in AngelScript game properties.</xsl:message>
        </xsl:if>
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer

class GDCustomGameLayerFactory : GDGameLayerFactory
{
    AnimationInterfaceFactoryInterface@ primitiveDrawing;
    int defaultWidth;
    int defaultHeight;

    GDCustomGameLayerFactory@ jinit_GDCustomGameLayerFactory(AnimationInterfaceFactoryInterface@ drawing,
        BasicArrayList@ layers, BasicArrayList@ destroyed, Group@[]@ groups, BasicArrayList@ behaviors,
        AnimationInterfaceFactoryInterface@[]@ animations, BasicAnimationInterfaceFactoryInterface@[]@ procedural,
        Rectangle@ info, Rectangle@[]@[]@ masks, GDAnimationBehaviorBaseFactory@ factory)
    {
        this.jinit_GDGameLayerFactory(layers, destroyed, groups, behaviors, animations, procedural, info, masks,
            factory, </xsl:text><xsl:value-of select="not($reset='false')" />);
        @this.primitiveDrawing = drawing;
        this.defaultWidth = info.getWidth();
        this.defaultHeight = info.getHeight();
        return this;
    }

    Rectangle@ init(GDObject@ obj, float sx, float sy)
    {
        obj.updateScale(sx, sy);
        return Rectangle().jinit_Rectangle(PointFactory::getInstance().ZERO_ZERO,
            int(this.layerInfo.getWidth() * sx), int(this.layerInfo.getHeight() * sy));
    }

    GDGameLayer@ create(int index, string name, GDObject@ obj, float sx, float sy, GDConditionWithGroupActions@ actions)
    {
        int width = obj.Width(null);
        int height = obj.Height(null);
        bool sized = width != 0 &amp;&amp; height != 0;
        this.layerInfo.setWidth(sized ? width : this.defaultWidth);
        this.layerInfo.setHeight(sized ? height : this.defaultHeight);
        Rectangle@ bounds = this.init(obj, sx, sy);
        GDCustomGameLayer@ layer = GDCustomGameLayer().jinit_GDCustomGameLayer(index, this.primitiveDrawing.getInstance(0),
            this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, RemoteInfo::REMOTE_INFO, this.groupInterface,
            name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray,
            bounds, this.rectangleArrayOfArrays, obj, this.animationBehaviorFactory.create(), this.resetAnimationBehavior);
        if (layer.hasCollisionMask())
            layer.setCollidableInferface(GDCustomMaskCollidableBehavior().jinit_GDCustomMaskCollidableBehavior(actions, true));
        else
            layer.setCollidableInferface(GDCustomCollidableBehavior().jinit_GDCustomCollidableBehavior(actions, true));
        return layer;
    }
}
    </xsl:template>
</xsl:stylesheet>