<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:choose>
<xsl:when test="true()"><xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import org.allbinary.animation.Animation;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.game.identification.Group;
import org.allbinary.game.layer.special.GDCustomCollidableBehavior;
import org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.multiplayer.layer.RemoteInfo;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

@groovy.transform.CompileStatic
public class GDCustomGameLayerFactory extends GDGameLayerFactory {
    private final AnimationInterfaceFactoryInterface primitiveDrawingAnimationFactory;

    private final int width;

    private final int height;

    public GDCustomGameLayerFactory(final AnimationInterfaceFactoryInterface primitiveDrawingAnimationFactory, final BasicArrayList gameLayerList, final BasicArrayList gameLayerDestroyedList, final Group[] groupInterface, final BasicArrayList behaviorList, final AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray, final BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray, final Rectangle layerInfo, final Rectangle[][] rectangleArrayOfArrays, final GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Factory animationBehaviorFactory) {
        super(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, true);
        this.@primitiveDrawingAnimationFactory = primitiveDrawingAnimationFactory;
        this.@width = layerInfo.getWidth();
        this.@height = layerInfo.getHeight();
    }

    @Override
    public GDGameLayer create(final int layoutIndex, final String name, final GDObject gdObject, final float scaleX, final float scaleY, final GDConditionWithGroupActions collidableBehavior) throws Exception {
        if (!name.startsWith(gdObject.@name)) {
            final StringUtil stringUtil = StringUtil.getInstance();
            this.@logUtil.put(new StringMaker().append(name).append(' 0GDObject name: ').append(gdObject.@name).append(' animationInterfaceFactoryInterfaceArray size: ').appendint(this.@animationInterfaceFactoryInterfaceArray.length).append(' animationInterfaceFactoryInterfaceArray[0]: ').append(stringUtil.toString(this.@animationInterfaceFactoryInterfaceArray[0])).toString(), this, 'create', new Exception());
        }
        final int gdObjectWidth = gdObject.Width(null);
        final int gdObjectHeight = gdObject.Height(null);
        ////this.logUtil.put(new StringMaker().append(name).append(" 1GDObject name: ").append(gdObject.name).append(" gdObjectWidth: ").appendint(gdObjectWidth).append("gdObjectHeight: ").appendint(gdObjectHeight).append(" this.width: ").appendint(this.width).append(" this.height: ").appendint(this.height).toString(), this, "create");
        if (gdObjectWidth != 0 &amp;&amp; gdObjectHeight != 0 &amp;&amp; (this.width != gdObjectWidth || this.height != gdObjectHeight)) {
            this.@layerInfo.setWidth(gdObjectWidth);
            this.@layerInfo.setHeight(gdObjectHeight);
        } else {
            this.@layerInfo.setWidth(this.width);
            this.@layerInfo.setHeight(this.height);
        }
        final Rectangle rectangle = this.init(gdObject, scaleX, scaleY);
        final GDCustomGameLayer gameLayer = new GDCustomGameLayer(layoutIndex, this.primitiveDrawingAnimationFactory.getInstance(0), this.@gameLayerList, this.@gameLayerDestroyedList, this.@behaviorList, RemoteInfo.REMOTE_INFO, this.@groupInterface, name, this.@animationInterfaceFactoryInterfaceArray, this.@proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.@rectangleArrayOfArrays, gdObject, this.@animationBehaviorFactory.create(), this.@resetAnimationBehavior);
        //gameLayer.setInitialScale(scaleX, scaleY);
        if (gameLayer.hasCollisionMask()) {
            gameLayer.setCollidableInferface(new GDCustomMaskCollidableBehavior(collidableBehavior, true));
        } else {
            gameLayer.setCollidableInferface(new GDCustomCollidableBehavior(collidableBehavior, true));
        }
        //this.logUtil.put(new StringMaker().append(name).append(" GDObject name: ").append(gdObject.name).append(" w/h/d: ").append(gameLayer.getWidth()).append('/').append(gameLayer.getHeight()).append('/').append(gameLayer.getDepth()).toString(), this, "create");
        return gameLayer;
    }

    public Rectangle init(final GDObject gdObject, final float scaleX, final float scaleY) {
        gdObject.updateScale(scaleX, scaleY);
        final Rectangle rectangle = new Rectangle(PointFactory.getInstance().@ZERO_ZERO, ((int) (this.@layerInfo.getWidth() * scaleX)), ((int) (this.@layerInfo.getHeight() * scaleY)));
        return rectangle;
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
