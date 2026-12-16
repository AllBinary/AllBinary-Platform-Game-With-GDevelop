<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:variable name="reset" select="properties/resetAnimationBehavior" />
        <xsl:if test="$reset and not($reset = 'true' or $reset = 'false')">
            <xsl:message terminate="yes">resetAnimationBehavior must be true or false.</xsl:message>
        </xsl:if>
<xsl:text>// Generated Code Do Not Modify
using System;
using org.allbinary.animation;
using org.allbinary.game.identification;
using org.allbinary.game.layer.special;
using org.allbinary.game.layout;
using org.allbinary.game.multiplayer.layer;
using org.allbinary.graphics;
using org.allbinary.logic.@string;
using org.allbinary.util;

namespace org.allbinary.game.layer;

public class GDCustomGameLayerFactory : GDGameLayerFactory
{
    private readonly AnimationInterfaceFactoryInterface primitiveDrawingAnimationFactory;
    private readonly int width;
    private readonly int height;

    public GDCustomGameLayerFactory(AnimationInterfaceFactoryInterface primitiveDrawingAnimationFactory,
        BasicArrayList gameLayerList, BasicArrayList gameLayerDestroyedList, Group[] groupInterface,
        BasicArrayList behaviorList, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray,
        BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray,
        Rectangle layerInfo, Rectangle[][] rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory animationBehaviorFactory)
        : base(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList,
            animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray,
            layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, </xsl:text><xsl:value-of select="not($reset = 'false')" /><xsl:text>)
    {
        this.primitiveDrawingAnimationFactory = primitiveDrawingAnimationFactory;
        this.width = layerInfo.getWidth();
        this.height = layerInfo.getHeight();
    }

    public override GDGameLayer create(int layoutIndex, string name, GDObject gdObject,
        float scaleX, float scaleY, GDConditionWithGroupActions collidableBehavior)
    {
        if (!name.StartsWith(gdObject.name))
        {
            var stringUtil = StringUtil.getInstance();
            this.logUtil.put(new StringMaker().append(name).append(" 0GDObject name: ").append(gdObject.name)
                .append(" animationInterfaceFactoryInterfaceArray size: ").appendint(this.animationInterfaceFactoryInterfaceArray.Length)
                .append(" animationInterfaceFactoryInterfaceArray[0]: ").append(stringUtil.toString(this.animationInterfaceFactoryInterfaceArray[0]))
                .ToString(), this, "create", new Exception());
        }

        int gdObjectWidth = gdObject.Width(null);
        int gdObjectHeight = gdObject.Height(null);
        if (gdObjectWidth != 0 &amp;&amp; gdObjectHeight != 0 &amp;&amp; (this.width != gdObjectWidth || this.height != gdObjectHeight))
        {
            this.layerInfo.setWidth(gdObjectWidth);
            this.layerInfo.setHeight(gdObjectHeight);
        }
        else
        {
            this.layerInfo.setWidth(this.width);
            this.layerInfo.setHeight(this.height);
        }

        Rectangle rectangle = this.init(gdObject, scaleX, scaleY);
        var gameLayer = new GDCustomGameLayer(layoutIndex, this.primitiveDrawingAnimationFactory.getInstance(0),
            this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, RemoteInfo.REMOTE_INFO,
            this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray,
            this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays,
            gdObject, this.animationBehaviorFactory.create(), this.resetAnimationBehavior);
        if (gameLayer.hasCollisionMask())
        {
            gameLayer.setCollidableInferface(new GDCustomMaskCollidableBehavior(collidableBehavior, true));
        }
        else
        {
            gameLayer.setCollidableInferface(new GDCustomCollidableBehavior(collidableBehavior, true));
        }
        return gameLayer;
    }

    public virtual Rectangle init(GDObject gdObject, float scaleX, float scaleY)
    {
        gdObject.updateScale(scaleX, scaleY);
        return new Rectangle(PointFactory.getInstance().ZERO_ZERO,
            (int) (this.layerInfo.getWidth() * scaleX), (int) (this.layerInfo.getHeight() * scaleY));
    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
