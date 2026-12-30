<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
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

class GDCustomGameLayerFactory extends GDGameLayerFactory {
    private final primitiveDrawingAnimationFactory : AnimationInterfaceFactoryInterface;
    private final width : Int;
    private final height : Int;
    public function new(primitiveDrawingAnimationFactory : AnimationInterfaceFactoryInterface, gameLayerList : BasicArrayList, gameLayerDestroyedList : BasicArrayList, groupInterface : haxe.ds.Vector&lt;Group&gt;, behaviorList : BasicArrayList, animationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;, proceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;, layerInfo : Rectangle, rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;, animationBehaviorFactory : GDAnimationBehaviorBaseFactory) {
        super(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, true);
        this.primitiveDrawingAnimationFactory = primitiveDrawingAnimationFactory;
        this.width = layerInfo.getWidth();
        this.height = layerInfo.getHeight();
    }

    // throws Exception
    public override function create_int_String_GDObject_float_float_GDConditionWithGroupActions(layoutIndex : Int, name : String, gdObject : GDObject, scaleX : Float, scaleY : Float, collidableBehavior : GDConditionWithGroupActions) : GDGameLayer {
        if (!StringTools.startsWith(name, gdObject.name)) {
            final stringUtil : StringUtil = StringUtil.getInstance();
            this.logUtil.put(Std.string(new StringMaker().append(name).append(" 0GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(this.animationInterfaceFactoryInterfaceArray.length).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(stringUtil.toString(this.animationInterfaceFactoryInterfaceArray[0]))), this, "create", new jre.lang.JavaException());
        }
        final gdObjectWidth : Int = gdObject.Width(null);
        final gdObjectHeight : Int = gdObject.Height(null);
        if (gdObjectWidth != 0 &amp;&amp; gdObjectHeight != 0 &amp;&amp; (this.width != gdObjectWidth || this.height != gdObjectHeight)) {
            this.layerInfo.setWidth(gdObjectWidth);
            this.layerInfo.setHeight(gdObjectHeight);
        } else {
            this.layerInfo.setWidth(this.width);
            this.layerInfo.setHeight(this.height);
        }
        final rectangle : Rectangle = this.init(gdObject, scaleX, scaleY);
        final gameLayer : GDCustomGameLayer = new GDCustomGameLayer(layoutIndex, this.primitiveDrawingAnimationFactory.getInstanceFor(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, RemoteInfo.REMOTE_INFO, this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, gdObject, this.animationBehaviorFactory.create(), this.resetAnimationBehavior);
        if (gameLayer.hasCollisionMask()) {
            gameLayer.setCollidableInferface(new GDCustomMaskCollidableBehavior(collidableBehavior, true));
        } else {
            gameLayer.setCollidableInferface(new GDCustomCollidableBehavior(collidableBehavior, true));
        }
        return gameLayer;
    }

    public function init(gdObject : GDObject, scaleX : Float, scaleY : Float) : Rectangle {
        gdObject.updateScale(scaleX, scaleY);
        final rectangle : Rectangle = new Rectangle(PointFactory.getInstance().ZERO_ZERO, jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(this.layerInfo.getWidth()) *scaleX)), jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(this.layerInfo.getHeight()) *scaleY)));
        return rectangle;
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
