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
// package org.allbinary.game.layer
// import org.allbinary.animation.Animation
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// import org.allbinary.game.identification.Group
// import org.allbinary.game.layer.special.GDCustomCollidableBehavior
// import org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.multiplayer.layer.RemoteInfo
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

@global export class GDCustomGameLayerFactory extends GDGameLayerFactory {

    jclassName(): string {
        return "org.allbinary.game.layer.GDCustomGameLayerFactory";
    }
    primitiveDrawingAnimationFactory: AnimationInterfaceFactoryInterface | null = null;
    width: i32 = 0;
    height: i32 = 0;

    jfields_GDCustomGameLayerFactory(): void {
    
    
    
    }
    

    jinit_GDCustomGameLayerFactory_10(primitiveDrawingAnimationFactory: AnimationInterfaceFactoryInterface | null, gameLayerList: BasicArrayList | null, gameLayerDestroyedList: BasicArrayList | null, groupInterface: StaticArray&lt;Group | null&gt; | null, behaviorList: BasicArrayList | null, animationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null, proceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null, layerInfo: Rectangle | null, rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null, animationBehaviorFactory: GDAnimationBehaviorBaseFactory | null): GDCustomGameLayerFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDGameLayerFactory_10(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, true);
        this.jfields_GDCustomGameLayerFactory();
        this.primitiveDrawingAnimationFactory = primitiveDrawingAnimationFactory;
        { const jt = layerInfo!.getWidth(); if (JThrowable.pending !== null) return this; this.width = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = layerInfo!.getHeight(); if (JThrowable.pending !== null) return this; this.height = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    create(layoutIndex: i32, name: string | null, gdObject: GDObject | null, scaleX: f32, scaleY: f32, collidableBehavior: GDConditionWithGroupActions | null): GDGameLayer | null {
        if (JThrowable.pending !== null) return null;
        if (!JString.startsWith1(name, gdObject!.name)) { if (JThrowable.pending !== null) return null;
            let stringUtil: StringUtil | null = StringUtil.getInstance(); if (JThrowable.pending !== null) return null;
            this.logUtil!.put(JObject.jtoString(jnp(jnp(jnp(jnp(jnp(jnp(new StringMaker().jinit_StringMaker_0()!.append(name)).append(" 0GDObject name: ")).append(gdObject!.name)).append(" animationInterfaceFactoryInterfaceArray size: ")).appendint(this.animationInterfaceFactoryInterfaceArray!.length)).append(" animationInterfaceFactoryInterfaceArray[0]: ")).append(stringUtil!.toString1(JArrays.get(this.animationInterfaceFactoryInterfaceArray, 0)))), this, "create", new JException().jinit_JException_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        let gdObjectWidth: i32 = gdObject!.Width(null); if (JThrowable.pending !== null) return null;
        let gdObjectHeight: i32 = gdObject!.Height(null); if (JThrowable.pending !== null) return null;
        if (gdObjectWidth != 0 &amp;&amp; gdObjectHeight != 0 &amp;&amp; (this.width != gdObjectWidth || this.height != gdObjectHeight)) {
            this.layerInfo!.setWidth(gdObjectWidth); if (JThrowable.pending !== null) return null;
            this.layerInfo!.setHeight(gdObjectHeight); if (JThrowable.pending !== null) return null;
        } else {
            this.layerInfo!.setWidth(this.width); if (JThrowable.pending !== null) return null;
            this.layerInfo!.setHeight(this.height); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        let rectangle: Rectangle | null = this.init(gdObject, scaleX, scaleY); if (JThrowable.pending !== null) return null;
        let gameLayer: GDCustomGameLayer | null = new GDCustomGameLayer().jinit_GDCustomGameLayer_15(layoutIndex, this.primitiveDrawingAnimationFactory!.getInstance1(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, RemoteInfo.REMOTE_INFO, this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, gdObject, this.animationBehaviorFactory!.create(), this.resetAnimationBehavior); if (JThrowable.pending !== null) return null;
        if (gameLayer!.hasCollisionMask()) { if (JThrowable.pending !== null) return null;
            gameLayer!.setCollidableInferface(new GDCustomMaskCollidableBehavior().jinit_GDCustomMaskCollidableBehavior_2(collidableBehavior, true)); if (JThrowable.pending !== null) return null;
        } else { if (JThrowable.pending !== null) return null;
            gameLayer!.setCollidableInferface(new GDCustomCollidableBehavior().jinit_GDCustomCollidableBehavior_2(collidableBehavior, true)); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return gameLayer;
    }
    

    init(gdObject: GDObject | null, scaleX: f32, scaleY: f32): Rectangle | null {
        if (JThrowable.pending !== null) return null;
        gdObject!.updateScale(scaleX, scaleY); if (JThrowable.pending !== null) return null;
        let rectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(jnp(PointFactory.getInstance()).ZERO_ZERO, (&lt;i32&gt;((f32(this.layerInfo!.getWidth()) * scaleX))), (&lt;i32&gt;((f32(this.layerInfo!.getHeight()) * scaleY)))); if (JThrowable.pending !== null) return null;
        return rectangle;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
