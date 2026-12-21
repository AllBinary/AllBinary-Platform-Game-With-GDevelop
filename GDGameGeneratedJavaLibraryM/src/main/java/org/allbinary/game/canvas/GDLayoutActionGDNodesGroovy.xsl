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
<xsl:variable name="symbolEnemy" select="(//objectsGroups)[1]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//objectsGroupsAsString=,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.GameInfo;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.physics.velocity.DragVelocityBehavior;
import org.allbinary.game.physics.velocity.NoDragVelocityBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.HighScore;
import org.allbinary.game.score.HighScoreNamePersistanceSingleton;
import org.allbinary.game.score.HighScores;
import org.allbinary.game.score.HighScoresHelper</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
import org.allbinary.game.score.HighScoresResultsListener;
import org.allbinary.game.score.displayable.HighScoreUtil;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.input.event.VirtualKeyboardEventHandler;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.media.audio.Sound;
import org.allbinary.math.NoDecimalTrigTable;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.thread.SecondaryThreadPool;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;

//LayoutAction name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0SpecialAnimationActionGDNodes extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0SpecialAnimationActionGDNodes getInstance() {
        if (GD0SpecialAnimationActionGDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0SpecialAnimationActionGDNodes.instance = new GD0SpecialAnimationActionGDNodes();
        }
        return ((GD0SpecialAnimationActionGDNodes) GD0SpecialAnimationActionGDNodes.instance);
    }

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    //private final GD0ActionGDNodes gd0ActionGDNodes = GD0ActionGDNodes.getInstance();
    private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

    private GD0SpecialAnimationActionGDNodes() {
        super(AnimationBehavior.getInstance());
        try {
            this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
            //final int scale = scale2;
            final float scale = GD0LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = 1.0f;
            //this.logUtil.putF(new StringMaker().append("scaleTouchButtons - scale: ").appendfloat(scaleTouchButtons).toString(), this, this.commonStrings.CONSTRUCTOR);            
            final GDGlobalSpecialAnimationImageResources globalImageResources = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate();
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17130] != null) {
                throw new RuntimeException('17130');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17130] = GD0Action0GDNodes.getInstance().@NODE_17130;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17144] != null) {
                throw new RuntimeException('17144');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17144] = GD0Action0GDNodes.getInstance().@NODE_17144;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17158] != null) {
                throw new RuntimeException('17158');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17158] = GD0Action1GDNodes.getInstance().@NODE_17158;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17176] != null) {
                throw new RuntimeException('17176');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17176] = GD0Action1GDNodes.getInstance().@NODE_17176;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17194] != null) {
                throw new RuntimeException('17194');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17194] = GD0Action0GDNodes.getInstance().@NODE_17194;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17212] != null) {
                throw new RuntimeException('17212');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17212] = GD0Action0GDNodes.getInstance().@NODE_17212;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17230] != null) {
                throw new RuntimeException('17230');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17230] = GD0Action0GDNodes.getInstance().@NODE_17230;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17248] != null) {
                throw new RuntimeException('17248');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17248] = GD0Action1GDNodes.getInstance().@NODE_17248;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17266] != null) {
                throw new RuntimeException('17266');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17266] = GD0Action1GDNodes.getInstance().@NODE_17266;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17284] != null) {
                throw new RuntimeException('17284');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17284] = GD0Action0GDNodes.getInstance().@NODE_17284;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17302] != null) {
                throw new RuntimeException('17302');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17302] = GD0Action0GDNodes.getInstance().@NODE_17302;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17320] != null) {
                throw new RuntimeException('17320');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17320] = GD0Action0GDNodes.getInstance().@NODE_17320;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17338] != null) {
                throw new RuntimeException('17338');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17338] = GD0Action1GDNodes.getInstance().@NODE_17338;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17421] != null) {
                throw new RuntimeException('17421');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17421] = GD0Action0GDNodes.getInstance().@NODE_17421;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17439] != null) {
                throw new RuntimeException('17439');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17439] = GD0Action1GDNodes.getInstance().@NODE_17439;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17466] != null) {
                throw new RuntimeException('17466');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17466] = GD0Action1GDNodes.getInstance().@NODE_17466;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17484] != null) {
                throw new RuntimeException('17484');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17484] = GD0Action0GDNodes.getInstance().@NODE_17484;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=5 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17511] != null) {
                throw new RuntimeException('17511');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17511] = GD0Action0GDNodes.getInstance().@NODE_17511;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=5 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17529] != null) {
                throw new RuntimeException('17529');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17529] = GD0Action1GDNodes.getInstance().@NODE_17529;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=6 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17556] != null) {
                throw new RuntimeException('17556');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17556] = GD0Action1GDNodes.getInstance().@NODE_17556;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=6 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17574] != null) {
                throw new RuntimeException('17574');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17574] = GD0Action0GDNodes.getInstance().@NODE_17574;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=8 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17634] != null) {
                throw new RuntimeException('17634');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17634] = GD0Action0GDNodes.getInstance().@NODE_17634;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=10 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17699] != null) {
                throw new RuntimeException('17699');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17699] = GD0Action1GDNodes.getInstance().@NODE_17699;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=10
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17727] != null) {
                throw new RuntimeException('17727');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17727] = GD0Action1GDNodes.getInstance().@NODE_17727;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=10
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17748] != null) {
                throw new RuntimeException('17748');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17748] = GD0Action1GDNodes.getInstance().@NODE_17748;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=10
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17778] != null) {
                throw new RuntimeException('17778');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17778] = GD0Action1GDNodes.getInstance().@NODE_17778;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=12 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17836] != null) {
                throw new RuntimeException('17836');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17836] = GD0Action1GDNodes.getInstance().@NODE_17836;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=12
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17864] != null) {
                throw new RuntimeException('17864');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17864] = GD0Action0GDNodes.getInstance().@NODE_17864;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=12
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17885] != null) {
                throw new RuntimeException('17885');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17885] = GD0Action1GDNodes.getInstance().@NODE_17885;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=12
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17915] != null) {
                throw new RuntimeException('17915');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17915] = GD0Action1GDNodes.getInstance().@NODE_17915;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=12
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17933] != null) {
                throw new RuntimeException('17933');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17933] = GD0Action0GDNodes.getInstance().@NODE_17933;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18005] != null) {
                throw new RuntimeException('18005');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18005] = GD0Action1GDNodes.getInstance().@NODE_18005;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18027] != null) {
                throw new RuntimeException('18027');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18027] = GD0Action1GDNodes.getInstance().@NODE_18027;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18045] != null) {
                throw new RuntimeException('18045');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18045] = GD0Action1GDNodes.getInstance().@NODE_18045;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18067] != null) {
                throw new RuntimeException('18067');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18067] = GD0Action1GDNodes.getInstance().@NODE_18067;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18085] != null) {
                throw new RuntimeException('18085');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18085] = GD0Action1GDNodes.getInstance().@NODE_18085;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18107] != null) {
                throw new RuntimeException('18107');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18107] = GD0Action1GDNodes.getInstance().@NODE_18107;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=14 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18132] != null) {
                throw new RuntimeException('18132');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18132] = GD0Action0GDNodes.getInstance().@NODE_18132;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=14 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18150] != null) {
                throw new RuntimeException('18150');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18150] = GD0Action0GDNodes.getInstance().@NODE_18150;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=14 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18168] != null) {
                throw new RuntimeException('18168');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18168] = GD0Action1GDNodes.getInstance().@NODE_18168;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=5 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18264] != null) {
                throw new RuntimeException('18264');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18264] = GD0Action0GDNodes.getInstance().@NODE_18264;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=5 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18282] != null) {
                throw new RuntimeException('18282');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18282] = GD0Action0GDNodes.getInstance().@NODE_18282;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18324] != null) {
                throw new RuntimeException('18324');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18324] = GD0Action0GDNodes.getInstance().@NODE_18324;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18338] != null) {
                throw new RuntimeException('18338');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18338] = GD0Action1GDNodes.getInstance().@NODE_18338;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18350] != null) {
                throw new RuntimeException('18350');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18350] = GD0Action0GDNodes.getInstance().@NODE_18350;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18362] != null) {
                throw new RuntimeException('18362');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18362] = GD0Action0GDNodes.getInstance().@NODE_18362;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=7
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18402] != null) {
                throw new RuntimeException('18402');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18402] = GD0Action0GDNodes.getInstance().@NODE_18402;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=7
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18420] != null) {
                throw new RuntimeException('18420');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18420] = GD0Action0GDNodes.getInstance().@NODE_18420;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=7
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18438] != null) {
                throw new RuntimeException('18438');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18438] = GD0Action1GDNodes.getInstance().@NODE_18438;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18506] != null) {
                throw new RuntimeException('18506');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18506] = GD0Action1GDNodes.getInstance().@NODE_18506;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18528] != null) {
                throw new RuntimeException('18528');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18528] = GD0Action1GDNodes.getInstance().@NODE_18528;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=2 conditionEventPosition=7
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18556] != null) {
                throw new RuntimeException('18556');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18556] = GD0Action1GDNodes.getInstance().@NODE_18556;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=2 conditionEventPosition=7
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18574] != null) {
                throw new RuntimeException('18574');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18574] = GD0Action0GDNodes.getInstance().@NODE_18574;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=2 conditionEventPosition=7
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18592] != null) {
                throw new RuntimeException('18592');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18592] = GD0Action0GDNodes.getInstance().@NODE_18592;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18660] != null) {
                throw new RuntimeException('18660');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18660] = GD0Action0GDNodes.getInstance().@NODE_18660;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18682] != null) {
                throw new RuntimeException('18682');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18682] = GD0Action0GDNodes.getInstance().@NODE_18682;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=7
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18716] != null) {
                throw new RuntimeException('18716');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18716] = GD0Action1GDNodes.getInstance().@NODE_18716;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=7
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18734] != null) {
                throw new RuntimeException('18734');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18734] = GD0Action0GDNodes.getInstance().@NODE_18734;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=7
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18752] != null) {
                throw new RuntimeException('18752');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18752] = GD0Action0GDNodes.getInstance().@NODE_18752;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18820] != null) {
                throw new RuntimeException('18820');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18820] = GD0Action0GDNodes.getInstance().@NODE_18820;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18842] != null) {
                throw new RuntimeException('18842');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18842] = GD0Action0GDNodes.getInstance().@NODE_18842;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18860] != null) {
                throw new RuntimeException('18860');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18860] = GD0Action0GDNodes.getInstance().@NODE_18860;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=7
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18895] != null) {
                throw new RuntimeException('18895');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18895] = GD0Action1GDNodes.getInstance().@NODE_18895;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=7
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18909] != null) {
                throw new RuntimeException('18909');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18909] = GD0Action1GDNodes.getInstance().@NODE_18909;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=6
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18993] != null) {
                throw new RuntimeException('18993');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18993] = GD0Action0GDNodes.getInstance().@NODE_18993;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=6
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19011] != null) {
                throw new RuntimeException('19011');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19011] = GD0Action0GDNodes.getInstance().@NODE_19011;
            //Action - GDNode - for Condition totalRecursions=3 eventPosition=1 conditionEventPosition=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19052] != null) {
                throw new RuntimeException('19052');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19052] = GD0Action0GDNodes.getInstance().@NODE_19052;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=6
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19095] != null) {
                throw new RuntimeException('19095');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19095] = GD0Action1GDNodes.getInstance().@NODE_19095;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=6
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19113] != null) {
                throw new RuntimeException('19113');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19113] = GD0Action0GDNodes.getInstance().@NODE_19113;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=8 conditionEventPosition=7
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19190] != null) {
                throw new RuntimeException('19190');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19190] = GD0Action0GDNodes.getInstance().@NODE_19190;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=9 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19259] != null) {
                throw new RuntimeException('19259');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19259] = GD0Action1GDNodes.getInstance().@NODE_19259;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=9 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19277] != null) {
                throw new RuntimeException('19277');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19277] = GD0Action1GDNodes.getInstance().@NODE_19277;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=10 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19319] != null) {
                throw new RuntimeException('19319');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19319] = GD0Action1GDNodes.getInstance().@NODE_19319;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=10 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19337] != null) {
                throw new RuntimeException('19337');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19337] = GD0Action1GDNodes.getInstance().@NODE_19337;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=11 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19379] != null) {
                throw new RuntimeException('19379');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19379] = GD0Action1GDNodes.getInstance().@NODE_19379;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=11 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19397] != null) {
                throw new RuntimeException('19397');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19397] = GD0Action1GDNodes.getInstance().@NODE_19397;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=12 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19439] != null) {
                throw new RuntimeException('19439');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19439] = GD0Action1GDNodes.getInstance().@NODE_19439;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=12 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19457] != null) {
                throw new RuntimeException('19457');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19457] = GD0Action1GDNodes.getInstance().@NODE_19457;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=13 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19499] != null) {
                throw new RuntimeException('19499');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19499] = GD0Action1GDNodes.getInstance().@NODE_19499;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=13 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19517] != null) {
                throw new RuntimeException('19517');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19517] = GD0Action1GDNodes.getInstance().@NODE_19517;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19578] != null) {
                throw new RuntimeException('19578');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19578] = GD0Action1GDNodes.getInstance().@NODE_19578;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19592] != null) {
                throw new RuntimeException('19592');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19592] = GD0Action0GDNodes.getInstance().@NODE_19592;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19606] != null) {
                throw new RuntimeException('19606');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19606] = GD0Action1GDNodes.getInstance().@NODE_19606;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19620] != null) {
                throw new RuntimeException('19620');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19620] = GD0Action0GDNodes.getInstance().@NODE_19620;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19634] != null) {
                throw new RuntimeException('19634');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19634] = GD0Action0GDNodes.getInstance().@NODE_19634;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19699] != null) {
                throw new RuntimeException('19699');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19699] = GD0Action1GDNodes.getInstance().@NODE_19699;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19766] != null) {
                throw new RuntimeException('19766');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19766] = GD0Action1GDNodes.getInstance().@NODE_19766;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19833] != null) {
                throw new RuntimeException('19833');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19833] = GD0Action0GDNodes.getInstance().@NODE_19833;
            //Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19855] != null) {
                throw new RuntimeException('19855');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19855] = GD0Action1GDNodes.getInstance().@NODE_19855;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=17
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19948] != null) {
                throw new RuntimeException('19948');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19948] = GD0Action1GDNodes.getInstance().@NODE_19948;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=18
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20010] != null) {
                throw new RuntimeException('20010');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20010] = GD0Action0GDNodes.getInstance().@NODE_20010;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=19
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20072] != null) {
                throw new RuntimeException('20072');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20072] = GD0Action0GDNodes.getInstance().@NODE_20072;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=19
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20094] != null) {
                throw new RuntimeException('20094');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20094] = GD0Action0GDNodes.getInstance().@NODE_20094;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20168] != null) {
                throw new RuntimeException('20168');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20168] = GD0Action1GDNodes.getInstance().@NODE_20168;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20182] != null) {
                throw new RuntimeException('20182');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20182] = GD0Action0GDNodes.getInstance().@NODE_20182;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20196] != null) {
                throw new RuntimeException('20196');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20196] = GD0Action1GDNodes.getInstance().@NODE_20196;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20214] != null) {
                throw new RuntimeException('20214');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20214] = GD0Action0GDNodes.getInstance().@NODE_20214;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20232] != null) {
                throw new RuntimeException('20232');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20232] = GD0Action0GDNodes.getInstance().@NODE_20232;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20282] != null) {
                throw new RuntimeException('20282');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20282] = GD0Action0GDNodes.getInstance().@NODE_20282;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20296] != null) {
                throw new RuntimeException('20296');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20296] = GD0Action1GDNodes.getInstance().@NODE_20296;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20310] != null) {
                throw new RuntimeException('20310');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20310] = GD0Action0GDNodes.getInstance().@NODE_20310;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20328] != null) {
                throw new RuntimeException('20328');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20328] = GD0Action1GDNodes.getInstance().@NODE_20328;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=23 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20378] != null) {
                throw new RuntimeException('20378');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20378] = GD0Action1GDNodes.getInstance().@NODE_20378;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=23 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20392] != null) {
                throw new RuntimeException('20392');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20392] = GD0Action0GDNodes.getInstance().@NODE_20392;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=23 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20406] != null) {
                throw new RuntimeException('20406');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20406] = GD0Action1GDNodes.getInstance().@NODE_20406;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=24 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20437] != null) {
                throw new RuntimeException('20437');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20437] = GD0Action1GDNodes.getInstance().@NODE_20437;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=24
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20478] != null) {
                throw new RuntimeException('20478');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20478] = GD0Action1GDNodes.getInstance().@NODE_20478;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=26 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20525] != null) {
                throw new RuntimeException('20525');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20525] = GD0Action1GDNodes.getInstance().@NODE_20525;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=26
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20566] != null) {
                throw new RuntimeException('20566');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20566] = GD0Action1GDNodes.getInstance().@NODE_20566;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=26
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20580] != null) {
                throw new RuntimeException('20580');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20580] = GD0Action0GDNodes.getInstance().@NODE_20580;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20627] != null) {
                throw new RuntimeException('20627');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20627] = GD0Action1GDNodes.getInstance().@NODE_20627;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20641] != null) {
                throw new RuntimeException('20641');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20641] = GD0Action0GDNodes.getInstance().@NODE_20641;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20655] != null) {
                throw new RuntimeException('20655');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20655] = GD0Action1GDNodes.getInstance().@NODE_20655;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20673] != null) {
                throw new RuntimeException('20673');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20673] = GD0Action0GDNodes.getInstance().@NODE_20673;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=29
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20767] != null) {
                throw new RuntimeException('20767');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20767] = GD0Action1GDNodes.getInstance().@NODE_20767;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=29
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20789] != null) {
                throw new RuntimeException('20789');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20789] = GD0Action1GDNodes.getInstance().@NODE_20789;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=30 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20810] != null) {
                throw new RuntimeException('20810');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20810] = GD0Action0GDNodes.getInstance().@NODE_20810;
            //Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=30
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20847] != null) {
                throw new RuntimeException('20847');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20847] = GD0Action1GDNodes.getInstance().@NODE_20847;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20901] != null) {
                throw new RuntimeException('20901');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20901] = GD0Action0GDNodes.getInstance().@NODE_20901;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20915] != null) {
                throw new RuntimeException('20915');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20915] = GD0Action1GDNodes.getInstance().@NODE_20915;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20929] != null) {
                throw new RuntimeException('20929');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20929] = GD0Action1GDNodes.getInstance().@NODE_20929;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20947] != null) {
                throw new RuntimeException('20947');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20947] = GD0Action1GDNodes.getInstance().@NODE_20947;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20965] != null) {
                throw new RuntimeException('20965');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20965] = GD0Action1GDNodes.getInstance().@NODE_20965;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=33 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21037] != null) {
                throw new RuntimeException('21037');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21037] = GD0Action1GDNodes.getInstance().@NODE_21037;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=33 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21053] != null) {
                throw new RuntimeException('21053');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21053] = GD0Action0GDNodes.getInstance().@NODE_21053;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=35 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21100] != null) {
                throw new RuntimeException('21100');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21100] = GD0Action0GDNodes.getInstance().@NODE_21100;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=38 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21224] != null) {
                throw new RuntimeException('21224');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21224] = GD0Action0GDNodes.getInstance().@NODE_21224;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=40 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21272] != null) {
                throw new RuntimeException('21272');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21272] = GD0Action0GDNodes.getInstance().@NODE_21272;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=40 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21290] != null) {
                throw new RuntimeException('21290');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21290] = GD0Action0GDNodes.getInstance().@NODE_21290;
            //actionLayout - //eventsCreateAssignGDObjectGDNodesAction - END                    
            this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//objectsGroupsAsString=,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.GameInfo;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.physics.velocity.DragVelocityBehavior;
import org.allbinary.game.physics.velocity.NoDragVelocityBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.HighScore;
import org.allbinary.game.score.HighScoreNamePersistanceSingleton;
import org.allbinary.game.score.HighScores;
import org.allbinary.game.score.HighScoresHelper</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>;
import org.allbinary.game.score.HighScoresResultsListener;
import org.allbinary.game.score.displayable.HighScoreUtil;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.input.event.VirtualKeyboardEventHandler;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.media.audio.Sound;
import org.allbinary.math.NoDecimalTrigTable;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.thread.SecondaryThreadPool;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.node.action.GD1Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD1Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD1Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD1Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD1Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD1Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD1Action0GDNodes;

//LayoutAction name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1SpecialAnimationActionGDNodes extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1SpecialAnimationActionGDNodes getInstance() {
        if (GD1SpecialAnimationActionGDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1SpecialAnimationActionGDNodes.instance = new GD1SpecialAnimationActionGDNodes();
        }
        return ((GD1SpecialAnimationActionGDNodes) GD1SpecialAnimationActionGDNodes.instance);
    }

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    //private final GD1ActionGDNodes gd1ActionGDNodes = GD1ActionGDNodes.getInstance();
    private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

    private GD1SpecialAnimationActionGDNodes() {
        super(AnimationBehavior.getInstance());
        try {
            this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
            //final int scale = scale2;
            final float scale = GD1LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
            //this.logUtil.putF(new StringMaker().append("scaleTouchButtons - scale: ").appendfloat(scaleTouchButtons).toString(), this, this.commonStrings.CONSTRUCTOR);            
            final GDGlobalSpecialAnimationImageResources globalImageResources = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate();
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22266] != null) {
                throw new RuntimeException('22266');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22266] = GD1Action1GDNodes.getInstance().@NODE_22266;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22284] != null) {
                throw new RuntimeException('22284');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22284] = GD1Action0GDNodes.getInstance().@NODE_22284;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22302] != null) {
                throw new RuntimeException('22302');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22302] = GD1Action0GDNodes.getInstance().@NODE_22302;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22320] != null) {
                throw new RuntimeException('22320');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22320] = GD1Action0GDNodes.getInstance().@NODE_22320;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22338] != null) {
                throw new RuntimeException('22338');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22338] = GD1Action1GDNodes.getInstance().@NODE_22338;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=3 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22406] != null) {
                throw new RuntimeException('22406');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22406] = GD1Action1GDNodes.getInstance().@NODE_22406;
            //Action - GDNode - for Condition totalRecursions=0 eventPosition=4 conditionEventPosition=
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22440] != null) {
                throw new RuntimeException('22440');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22440] = GD1Action0GDNodes.getInstance().@NODE_22440;
            //actionLayout - //eventsCreateAssignGDObjectGDNodesAction - END                    
            this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
