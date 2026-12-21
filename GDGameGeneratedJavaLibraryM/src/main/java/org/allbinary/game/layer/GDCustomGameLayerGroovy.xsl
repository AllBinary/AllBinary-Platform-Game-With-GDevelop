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
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:choose>
<xsl:when test="true()"><xsl:text>/* Generated Code Do Not Modify */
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
import org.allbinary.game.layer.special.Special</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GameInputProcessor;
import org.allbinary.game.layer.special.Special</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GameInputProcessor;
import org.allbinary.game.layer.special.Special</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GameInputProcessor;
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
import org.allbinary.view.ViewPosition</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
import org.allbinary.util.ABHashtable;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD1LayoutUtil;

@groovy.transform.CompileStatic
public class GDCustomGameLayer extends GDGameLayer implements org.allbinary.game.behavior.topview.TopViewCharacterInterface {
    private final BasicGeographicMapUtil basicGeographicMapUtil = BasicGeographicMapUtil.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GroupCommonFactory groupCommonFactory = GroupCommonFactory.getInstance();

    private float scale;

    //Behavior name=DestroyOutside as DestroyOutsideBehavior::DestroyOutside
    public GDCustomGameLayer(final int layoutIndex, final Animation primitiveDrawing, final BasicArrayList gameLayerList, final BasicArrayList gameLayerDestroyedList, final BasicArrayList behaviorList, final RemoteInfo remoteInfo, final Group[] groupInterface, final String gdName, final AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray, final BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray, final Rectangle layerInfo, final Rectangle[][] rectangleArrayOfArrays, final GDObject gdObject, final GDAnimationBehavior</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> animationBehavior, final boolean resetAnimationBehavior) throws Exception {
        super(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, new VelocityProperties(9600, 9600), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, animationBehavior, resetAnimationBehavior);
        //                        );
        final Features features = Features.getInstance();
        final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        boolean isThreed = false;
        if (features.isFeature(openGLFeatureFactory.@OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.@OPENGL_3D)) {
            isThreed = true;
        }
        if (layoutIndex == 0) {
            this.handleLayout0();
            this.@scale = GDConfig.getInstance().getScaleThreed(GD0LayoutUtil.getInstance().@scale);
        }
        if (layoutIndex == 1) {
            this.handleLayout1();
            this.@scale = GDConfig.getInstance().getScaleThreed(GD1LayoutUtil.getInstance().@scale);
        }
    }

    @Override
    public void onMeasure() {
        final TextInterface textInterface = (((TextInterface) this.@initIndexedAnimationInterfaceArrayP[0]));
        this.@gdObject.@width = ((int) (textInterface.getWidth() / this.scale));
        this.@gdObject.@height = textInterface.getFontHeight();
        this.setWidth(this.@gdObject.@width);
        this.setHeight(this.@gdObject.@height);
    }

    @Override
    public void upp() {
    }

    @Override
    public void leftp() {
    }

    @Override
    public void rightp() {
    }

    @Override
    public void reset() throws Exception {
    }

    @Override
    public void terrainMove(final BasicGeographicMap[] geographicMapInterfaceArray, final GeographicMapCellType[] geographicMapCellTypeArray, final int dx, final int dy) {
    }

    @Override
    public void terrainEvent(final int dx, final int dy, final BasicGeographicMap[] geographicMapInterfaceArray, final GeographicMapCellType[] geographicMapCellTypeArray, final GeographicMapCellPosition geographicMapCellPosition) throws Exception {
    }

    //Behavior name=DestroyOutside as DestroyOutsideBehavior::DestroyOutside - END
    @Override
    public void setValue(final int value) {
        (((GDSliderAnimationBehavior) this.getDimensionalBehavior().getAnimationBehavior())).setValue(value);
    }

    @Override
    public int Value() {
        return (((GDSliderAnimationBehavior) this.getDimensionalBehavior().getAnimationBehavior())).Value();
    }

    public void handleLayout0() {
    }

    public void handleLayout1() {
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
