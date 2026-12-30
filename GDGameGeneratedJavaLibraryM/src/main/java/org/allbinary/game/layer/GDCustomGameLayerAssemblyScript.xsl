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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import javax.microedition.lcdui.Canvas
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.game.TiledLayer
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.Animation
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.IndexedAnimationInterface
// import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// import org.allbinary.animation.text.TextInterface
// import org.allbinary.direction.Direction
// import org.allbinary.direction.DirectionFactory
// import org.allbinary.game.canvas.GDGameGlobals
// import org.allbinary.game.GameTypeFactory
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.feature.InputFeatureFactory
// import org.allbinary.game.identification.Group
// import org.allbinary.game.identification.GroupCommonFactory
// import org.allbinary.game.layer.form.GDSliderAnimationBehavior
// import org.allbinary.game.layer.form.GDTextInputAnimationBehavior
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.game.input.GameInputProcessor
// import org.allbinary.game.input.GameInputProcessorUtil
// import org.allbinary.game.input.GameKeyEventSourceInterface
// import org.allbinary.game.input.InputFactory
// import org.allbinary.game.input.PlayerGameInput
// import org.allbinary.game.input.event.GameKeyEvent
// import org.allbinary.game.input.event.GameKeyEventHandler
// import org.allbinary.game.layer.special.Special1GameInputProcessor
// import org.allbinary.game.layer.special.Special2GameInputProcessor
// import org.allbinary.game.layer.special.SpecialFireGameInputProcessor
// import org.allbinary.game.layer.special.SpecialLeftGameInputProcessor
// import org.allbinary.game.layer.special.SpecialRightGameInputProcessor
// import org.allbinary.game.layer.special.SpecialUpGameInputProcessor
// import org.allbinary.game.layer.special.TempMapMovementBehavior
// import org.allbinary.game.layer.special.TempMovementBehaviorFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.multiplayer.layer.RemoteInfo
// import org.allbinary.game.physics.acceleration.BasicAccelerationProperties
// import org.allbinary.game.physics.velocity.VelocityProperties
// import org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.layer.AllBinaryLayerManager
// import org.allbinary.string.CommonSeps
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.media.graphics.geography.map.BasicGeographicMap
// import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
// import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// import org.allbinary.media.graphics.geography.map.GeographicMapCellType
// import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// import org.allbinary.media.graphics.geography.map.GeographicMapEventHandler
// import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.view.ViewPosition
// import org.allbinary.view.ViewPositionBase
// import org.allbinary.util.ABHashtable
// import org.allbinary.game.canvas.GD0LayoutUtil
// import org.allbinary.game.canvas.GD1LayoutUtil

@global export class GDCustomGameLayer extends GDGameLayer implements TopViewCharacterInterface {

    jclassName(): string {
        return "org.allbinary.game.layer.GDCustomGameLayer";
    }
    basicGeographicMapUtil: BasicGeographicMapUtil | null = null;
    gdBehaviorUtil: GDBehaviorUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    groupCommonFactory: GroupCommonFactory | null = null;
    scale: f32 = 0.0;

    jfields_GDCustomGameLayer(): void {
    this.basicGeographicMapUtil = BasicGeographicMapUtil.getInstance();
    this.gdBehaviorUtil = GDBehaviorUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.groupCommonFactory = GroupCommonFactory.getInstance();
    this.scale = 0.0;
    }
    

    jinit_GDCustomGameLayer_15(layoutIndex: i32, primitiveDrawing: Animation | null, gameLayerList: BasicArrayList | null, gameLayerDestroyedList: BasicArrayList | null, behaviorList: BasicArrayList | null, remoteInfo: RemoteInfo | null, groupInterface: StaticArray&lt;Group | null&gt; | null, gdName: string | null, animationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null, proceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null, layerInfo: Rectangle | null, rectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null, gdObject: GDObject | null, animationBehavior: GDAnimationBehaviorBase | null, resetAnimationBehavior: bool): GDCustomGameLayer {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDGameLayer_16(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, new VelocityProperties().jinit_VelocityProperties_2(9600, 9600), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, animationBehavior, resetAnimationBehavior);
        this.jfields_GDCustomGameLayer(); if (JThrowable.pending !== null) return this;
        let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) return this;
        let openGLFeatureFactory: OpenGLFeatureFactory | null = OpenGLFeatureFactory.getInstance(); if (JThrowable.pending !== null) return this;
        let isThreed: bool = false;
        if (features!.isFeature(openGLFeatureFactory!.OPENGL_2D_AND_3D) || features!.isFeature(openGLFeatureFactory!.OPENGL_3D)) { if (JThrowable.pending !== null) return this;
            isThreed = true;
        } if (JThrowable.pending !== null) return this;
        if (layoutIndex == 0) {
            this.handleLayout0(); if (JThrowable.pending !== null) return this;
            { const jt = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getScaleThreed(jnp&lt;GD0LayoutUtil | null&gt;(GD0LayoutUtil.getInstance()).scale); if (JThrowable.pending !== null) return this; this.scale = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        if (layoutIndex == 1) {
            this.handleLayout1(); if (JThrowable.pending !== null) return this;
            { const jt = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getScaleThreed(jnp&lt;GD1LayoutUtil | null&gt;(GD1LayoutUtil.getInstance()).scale); if (JThrowable.pending !== null) return this; this.scale = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
    

    onMeasure(): void {
        if (JThrowable.pending !== null) return;
        let textInterface: TextInterface | null = (changetype&lt;TextInterface | null&gt;(JArrays.get(this.initIndexedAnimationInterfaceArrayP, 0))); if (JThrowable.pending !== null) return;
        { const jo = this.gdObject; const jt = JMath.toInt(((&lt;f32&gt;((&lt;f32&gt;(textInterface!.getWidth())))) / this.scale)); if (JThrowable.pending !== null) return; jo!.width = jt; }; if (JThrowable.pending !== null) return;
        { const jo = this.gdObject; const jt = textInterface!.getFontHeight(); if (JThrowable.pending !== null) return; jo!.height = jt; }; if (JThrowable.pending !== null) return;
        this.setWidth(this.gdObject!.width); if (JThrowable.pending !== null) return;
        this.setHeight(this.gdObject!.height); if (JThrowable.pending !== null) return;
    }
    

    upp(): void {
    }
    

    leftp(): void {
    }
    

    rightp(): void {
    }
    

    reset(): void {
    }
    

    terrainMove(geographicMapInterfaceArray: StaticArray&lt;BasicGeographicMap | null&gt; | null, geographicMapCellTypeArray: StaticArray&lt;GeographicMapCellType | null&gt; | null, dx: i32, dy: i32): void {
    }
    

    terrainEvent(dx: i32, dy: i32, geographicMapInterfaceArray: StaticArray&lt;BasicGeographicMap | null&gt; | null, geographicMapCellTypeArray: StaticArray&lt;GeographicMapCellType | null&gt; | null, geographicMapCellPosition: GeographicMapCellPosition | null): void {
    }
    

    setValue(value: i32): void {
        if (JThrowable.pending !== null) return;
        jnp((changetype&lt;GDSliderAnimationBehavior | null&gt;(jnp(this.getDimensionalBehavior()).getAnimationBehavior()))).setValue(value); if (JThrowable.pending !== null) return;
    }
    

    Value(): i32 {
        if (JThrowable.pending !== null) return 0;
        return jnp((changetype&lt;GDSliderAnimationBehavior | null&gt;(jnp(this.getDimensionalBehavior()).getAnimationBehavior()))).Value();
    }
    

    handleLayout0(): void {
    }
    

    handleLayout1(): void {
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
