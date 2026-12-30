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
package org.allbinary.game.layer;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.game.TiledLayer;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.Animation;
import org.allbinary.animation.AnimationInterfaceFactoryInterface;
import org.allbinary.animation.IndexedAnimationInterface;
import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
import org.allbinary.animation.text.TextInterface;
import org.allbinary.direction.Direction;
import org.allbinary.direction.DirectionFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.GameTypeFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.InputFeatureFactory;
import org.allbinary.game.identification.Group;
import org.allbinary.game.identification.GroupCommonFactory;
import org.allbinary.game.layer.form.GDSliderAnimationBehavior;
import org.allbinary.game.layer.form.GDTextInputAnimationBehavior;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.GameInputProcessorUtil;
import org.allbinary.game.input.GameKeyEventSourceInterface;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.input.PlayerGameInput;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.input.event.GameKeyEventHandler;
import org.allbinary.game.layer.special.Special1GameInputProcessor;
import org.allbinary.game.layer.special.Special2GameInputProcessor;
import org.allbinary.game.layer.special.SpecialFireGameInputProcessor;
import org.allbinary.game.layer.special.SpecialLeftGameInputProcessor;
import org.allbinary.game.layer.special.SpecialRightGameInputProcessor;
import org.allbinary.game.layer.special.SpecialUpGameInputProcessor;
import org.allbinary.game.layer.special.TempMapMovementBehavior;
import org.allbinary.game.layer.special.TempMovementBehaviorFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.multiplayer.layer.RemoteInfo;
import org.allbinary.game.physics.acceleration.BasicAccelerationProperties;
import org.allbinary.game.physics.velocity.VelocityProperties;
import org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCellType;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.media.graphics.geography.map.GeographicMapEventHandler;
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.view.ViewPosition;
import org.allbinary.view.ViewPositionBase;
import org.allbinary.util.ABHashtable;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD1LayoutUtil;

class GDCustomGameLayer extends GDGameLayer implements org.allbinary.game.behavior.topview.TopViewCharacterInterface {
    private final basicGeographicMapUtil : BasicGeographicMapUtil;
    private final gdBehaviorUtil : GDBehaviorUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final groupCommonFactory : GroupCommonFactory;
    private var scale : Float = 0.0;
    public function new(layoutIndex : Int, primitiveDrawing : Animation, gameLayerList : BasicArrayList, gameLayerDestroyedList : BasicArrayList, behaviorList : BasicArrayList, remoteInfo : RemoteInfo, groupInterface : haxe.ds.Vector&lt;Group&gt;, gdName : String, animationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;AnimationInterfaceFactoryInterface&gt;, proceduralAnimationInterfaceFactoryInterfaceArray : haxe.ds.Vector&lt;BasicAnimationInterfaceFactoryInterface&gt;, layerInfo : Rectangle, rectangleArrayOfArrays : haxe.ds.Vector&lt;haxe.ds.Vector&lt;Rectangle&gt;&gt;, gdObject : GDObject, animationBehavior : GDAnimationBehaviorBase, resetAnimationBehavior : Bool) {
        super(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, new VelocityProperties(9600, 9600), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, animationBehavior, resetAnimationBehavior);
        this.basicGeographicMapUtil = BasicGeographicMapUtil.getInstance();
        this.gdBehaviorUtil = GDBehaviorUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.groupCommonFactory = GroupCommonFactory.getInstance();
        final features : Features = Features.getInstance();
        final openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        var isThreed : Bool = false;
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            isThreed = true;
        }
        if (layoutIndex == 0) {
            this.handleLayout0();
            this.scale = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getScaleThreed(GD0LayoutUtil.getInstance().scale));
        }
        if (layoutIndex == 1) {
            this.handleLayout1();
            this.scale = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getScaleThreed(GD1LayoutUtil.getInstance().scale));
        }
    }

    public override function onMeasure() : Void {
        final textInterface : TextInterface = ((cast this.initIndexedAnimationInterfaceArrayP[0] : TextInterface));
        this.gdObject.width = jre.lang.JavaNumber.toInt((jre.lang.JavaNumber.toFloat(textInterface.getWidth()) /this.scale));
        this.gdObject.height = textInterface.getFontHeight();
        this.setWidth(this.gdObject.width);
        this.setHeight(this.gdObject.height);
    }

    public function upp() : Void {
    }

    public function leftp() : Void {
    }

    public function rightp() : Void {
    }

    // throws Exception
    public function reset() : Void {
    }

    public function terrainMove(geographicMapInterfaceArray : haxe.ds.Vector&lt;BasicGeographicMap&gt;, geographicMapCellTypeArray : haxe.ds.Vector&lt;GeographicMapCellType&gt;, dx : Int, dy : Int) : Void {
    }

    // throws Exception
    public function terrainEvent(dx : Int, dy : Int, geographicMapInterfaceArray : haxe.ds.Vector&lt;BasicGeographicMap&gt;, geographicMapCellTypeArray : haxe.ds.Vector&lt;GeographicMapCellType&gt;, geographicMapCellPosition : GeographicMapCellPosition) : Void {
    }

    public override function setValue(value : Int) : Void {
        ((cast this.getDimensionalBehavior().getAnimationBehavior() : GDSliderAnimationBehavior)).setValue(value);
    }

    public override function Value() : Int {
        return ((cast this.getDimensionalBehavior().getAnimationBehavior() : GDSliderAnimationBehavior)).Value();
    }

    public function handleLayout0() : Void {
    }

    public function handleLayout1() : Void {
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
