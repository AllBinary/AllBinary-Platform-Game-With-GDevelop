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
<xsl:variable name="symbolBackground" select="(//objects)[8]/name"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolBomb" select="(//objects)[16]/name"/>
<xsl:variable name="symbolBullet" select="(//objects)[9]/name"/>
<xsl:variable name="symbolCount" select="(//objects)[17]/name"/>
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolInstruction1" select="(//objects)[22]/name"/>
<xsl:variable name="symbolInstruction2" select="(//objects)[23]/name"/>
<xsl:variable name="symbolInvader1" select="(//objects)[1]/name"/>
<xsl:variable name="symbolInvader2" select="(//objects)[2]/name"/>
<xsl:variable name="symbolInvader3" select="(//objects)[3]/name"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolScoreNUM" select="(//objects)[14]/name"/>
<xsl:variable name="symbolScoreTEXT" select="(//objects)[13]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//layoutName=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.input.event.RawKeyEventHandler;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.form.GDFormInputProcessor;
import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.BasicColorSetUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler;
import org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

//Layout name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0SpecialAnimation extends GDSpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0SpecialAnimation getInstance(final MyCanvas abCanvas, final AllBinaryGameLayerManager allBinaryGameLayerManager) throws Exception {
        final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
        abToGBUtil.@abCanvas = abCanvas;
        abToGBUtil.@allBinaryGameLayerManager = allBinaryGameLayerManager;
        if (GD0SpecialAnimation.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0SpecialAnimation.instance = new GD0SpecialAnimation();
        } else {
            final GD0SpecialAnimation myInstance = ((GD0SpecialAnimation) GD0SpecialAnimation.instance);
            myInstance.reinitInstances();
        }
        return ((GD0SpecialAnimation) GD0SpecialAnimation.instance);
    }

    public static GD0SpecialAnimation getInstance() {
        return ((GD0SpecialAnimation) GD0SpecialAnimation.instance);
    }

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

    private final StringMaker stringBuilder = new StringMaker();

    private final GDNodes gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(0);

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GDGlobalsSpecialAnimation gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance();

    private final GD0SpecialAnimationGlobals globals;

    private final GD0SpecialAnimationBuilder builder;

    //behaviorsSharedData=type=AnimatableCapability::AnimatableBehavior,type=EffectCapability::EffectBehavior,type=FlippableCapability::FlippableBehavior,type=OpacityCapability::OpacityBehavior,type=ResizableCapability::ResizableBehavior,type=ScalableCapability::ScalableBehavior,type=TextContainerCapability::TextContainerBehavior,
    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

    private boolean clear = false;

    private GD0SpecialAnimation() {
        this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
        //final int scale = scale2;
        final float scale = GD0LayoutUtil.getInstance().@scale;
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        final int scaleLayout = 1;
        final float scaleTouchButtons = 1.0f;
        //this.logUtil.putF(new StringMaker().append("scaleTouchButtons - scale: ").appendfloat(scaleTouchButtons).toString(), this, this.commonStrings.CONSTRUCTOR);            
        this.gdNodeStatsFactory.reset();
        this.@globals = GD0SpecialAnimationGlobals.getInstanceOrCreate();
        GD0GDObjectsFactory.getInstanceOrCreate();
        this.@builder = new GD0SpecialAnimationBuilder();
        //groupLayerManagerListener.log();
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
        this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
    }

    private void processMotionEvents() throws Exception {
        final BasicArrayList motionEventList = ((BasicArrayList) this.globals.@motionEventListOfList[this.globals.@processingMotionEventListIndex]);
        int motionEventSize = motionEventList.size();
        MotionGestureEvent motionGestureEvent;
        MotionGestureInput motionGestureInput;
        boolean pressedAlready = false;
        for (int index = 0; index &lt; motionEventSize; index++) {
            motionGestureEvent = ((MotionGestureEvent) motionEventList.get(index));
            motionGestureInput = motionGestureEvent.getMotionGesture();
            if (motionGestureInput === this.touchMotionGestureFactory.@PRESSED) {
                this.globals.@lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if (motionGestureInput === this.touchMotionGestureFactory.@RELEASED) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals.@lastMotionGestureInput = motionGestureInput;
            }
            //final MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
            this.globals.@lastPointGDNode.processMotion(motionGestureEvent, this.globals.@lastMotionGestureInput);
            //MouseButton - //SourisBouton - eventListener
            this.globals.@mouseButtonGDNode_19564.processMotion(motionGestureEvent, this.globals.@lastMotionGestureInput);
            if (motionGestureInput === this.touchMotionGestureFactory.@RELEASED) {
                this.globals.@mouseButtonGDNode_19564.processReleased();
            }
        }
        for (int index = 0; index &lt; motionEventSize; index++) {
            motionEventList.removeAt(0);
        }
        //Scrolling - START
        final BasicArrayList scrollingMotionEventList = ((BasicArrayList) this.globals.@scrollingMotionEventListOfList[this.globals.@processingMotionEventListIndex]);
        motionEventSize = scrollingMotionEventList.size();
        pressedAlready = false;
        for (int index = 0; index &lt; motionEventSize; index++) {
            motionGestureEvent = ((MotionGestureEvent) scrollingMotionEventList.get(index));
            motionGestureInput = motionGestureEvent.getMotionGesture();
            if (motionGestureInput === this.touchMotionGestureFactory.@PRESSED) {
                this.globals.@lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if (motionGestureInput === this.touchMotionGestureFactory.@RELEASED) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals.@lastScrollingMotionGestureInput = motionGestureInput;
            }
        }
        for (int index = 0; index &lt; motionEventSize; index++) {
            scrollingMotionEventList.removeAt(0);
        }
    }

    @Override
    public void process() {
        try {
            this.gdUtil.@globalsGameTickTimeDelayHelper.loop();
            if (this.globals.@processingMotionEventListIndex == 0) {
                this.globals.@processingMotionEventListIndex = 1;
                this.globals.@inUseMotionEventListIndex = 0;
            } else {
                this.globals.@processingMotionEventListIndex = 0;
                this.globals.@inUseMotionEventListIndex = 1;
            }
            if (this.globals.@processingScrollingMotionEventListIndex == 0) {
                this.globals.@processingScrollingMotionEventListIndex = 1;
                this.globals.@inUseScrollingMotionEventListIndex = 0;
            } else {
                this.globals.@processingScrollingMotionEventListIndex = 0;
                this.globals.@inUseScrollingMotionEventListIndex = 1;
            }
            //PrimitiveDrawing::Drawer - clearBetweenFrames - END
            this.processMotionEvents();
            this.gdNodes.process();
            this.gdGlobalsSpecialAnimation.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
            //Event - //BuiltinCommonInstructions::Group - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17091].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17114].process();
            //Event - //BuiltinCommonInstructions::Group - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18188].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18241].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18301].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18375].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19236].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19296].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19356].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19416].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19476].process();
            //Event - //BuiltinCommonInstructions::Group - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19536].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19559].process();
            //Event - //BuiltinCommonInstructions::Group - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19883].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19906].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19968].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20030].process();
            //Event - //BuiltinCommonInstructions::Group - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20121].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20144].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20258].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20354].process();
            //Event - //BuiltinCommonInstructions::ForEach - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20432].process();
            //Event - //BuiltinCommonInstructions::Group - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20497].process();
            //Event - //BuiltinCommonInstructions::ForEach - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20520].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20603].process();
            //Event - //BuiltinCommonInstructions::Group - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20699].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20722].process();
            //Event - //BuiltinCommonInstructions::ForEach - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20805].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20877].process();
            //Event - //BuiltinCommonInstructions::Group - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20991].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21014].process();
            //Event - //BuiltinCommonInstructions::Group - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21072].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21095].process();
            //Event - //BuiltinCommonInstructions::Group - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21119].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21172].process();
            //Event - //BuiltinCommonInstructions::Group - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21241].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21267].process();
            //eventsProcess - END
            int size;
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //if(this.globals.</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList != null) {
                final BasicArrayList removeList = new BasicArrayListD();
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.size();
                for (int index = 0; index &lt; size; index++) {
                    //this.logUtil.putF("Behavior objectName=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> name=DestroyOutside as DestroyOutsideBehavior::DestroyOutside extraBorder=0: check", this, this.commonStrings.PROCESS);
                    if (this.globals.@destroyOutsideBehavior.process(this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList, index, this.globals.@graphics)) {
                        //this.logUtil.putF("Behavior objectName=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> name=DestroyOutside as DestroyOutsideBehavior::DestroyOutside extraBorder=0: remove", this, this.commonStrings.PROCESS);
                        removeList.add(this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.get(index));
                    }
                }
                GDGameLayer gdGameLayer;
                for (int index = 0; index &lt; removeList.size(); index++) {
                    gdGameLayer = ((GDGameLayer) removeList.get(index));
                    //This removes itself from the list
                    gdGameLayer.setDestroyed(true);
                }
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@UFOGDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //if(this.globals.UFOGDGameLayerList != null) {
                final BasicArrayList removeList = new BasicArrayListD();
                size = this.globals.@UFOGDGameLayerList.size();
                for (int index = 0; index &lt; size; index++) {
                    //this.logUtil.putF("Behavior objectName=UFO name=DestroyOutside as DestroyOutsideBehavior::DestroyOutside extraBorder=0: check", this, this.commonStrings.PROCESS);
                    if (this.globals.@destroyOutsideBehavior.process(this.globals.@UFOGDGameLayerList, index, this.globals.@graphics)) {
                        //this.logUtil.putF("Behavior objectName=UFO name=DestroyOutside as DestroyOutsideBehavior::DestroyOutside extraBorder=0: remove", this, this.commonStrings.PROCESS);
                        removeList.add(this.globals.@UFOGDGameLayerList.get(index));
                    }
                }
                GDGameLayer gdGameLayer;
                for (int index = 0; index &lt; removeList.size(); index++) {
                    gdGameLayer = ((GDGameLayer) removeList.get(index));
                    //This removes itself from the list
                    gdGameLayer.setDestroyed(true);
                }
                size = this.globals.@UFOGDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@UFOGDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            this.gdUtil.@globalsGameTickTimeDelayHelper.@lastStartTime = this.gameTickTimeDelayHelper.@startTime;
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.PROCESS, e);
        }
    }

    public void paint(Graphics graphics, int x, int y) {
        //caller=paint - //paintDebugButtons - START
        final BasicColorSetUtil basicColorUtil = BasicColorSetUtil.getInstance();
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().@RED, BasicColorFactory.getInstance().@RED.intValue());
        //TextObject::Text instance - layout
        this.textObjectText5(x, y);
        //TextObject::Text instance - layout
        this.textObjectText6(x, y);
        //TextObject::Text instance - layout
        this.textObjectText7(x, y);
        //TextObject::Text instance - layout
        this.textObjectText8(x, y);
    }

    //TextObject::Text instance - layout
    private void textObjectText5(final int x, final int y) {
        final int </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Size = this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>RectangleList.size();
        if (</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Size != 0) {
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDobject = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer.@gdObject);
            final int </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDobject.@xP;
            final int </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDobject.@yP;
            //Rectangle 2
            final Rectangle </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Rectangle = new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Y), </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDobject.Width(this.globals.@graphics), </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDobject.Height(this.globals.@graphics));
            this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Rectangle);
        }
    }

    //TextObject::Text instance - layout
    private void textObjectText6(final int x, final int y) {
        final int </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>Size = this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>RectangleList.size();
        if (</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>Size != 0) {
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDobject = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer.@gdObject);
            final int </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDobject.@xP;
            final int </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDobject.@yP;
            //Rectangle 2
            final Rectangle </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>Rectangle = new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>Y), </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDobject.Width(this.globals.@graphics), </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDobject.Height(this.globals.@graphics));
            this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>Rectangle);
        }
    }

    //TextObject::Text instance - layout
    private void textObjectText7(final int x, final int y) {
        final int </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Size = this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>RectangleList.size();
        if (</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Size != 0) {
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text> </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDobject = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayer.@gdObject);
            final int </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDobject.@xP;
            final int </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDobject.@yP;
            //Rectangle 2
            final Rectangle </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Rectangle = new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Y), </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDobject.Width(this.globals.@graphics), </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDobject.Height(this.globals.@graphics));
            this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Rectangle);
        }
    }

    //TextObject::Text instance - layout
    private void textObjectText8(final int x, final int y) {
        final int </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMSize = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangleList.size();
        if (</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMSize != 0) {
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.get(0));
            final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDobject = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM) </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer.@gdObject);
            final int </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMX = x + </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDobject.@xP;
            final int </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMY = y + </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDobject.@yP;
            //Rectangle 2
            final Rectangle </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangle = new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMX, </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMY), </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDobject.Width(this.globals.@graphics), </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDobject.Height(this.globals.@graphics));
            this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangleList.add(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangle);
        }
    }

    //instances - END - layout
    @Override
    public void open() {
        //this.logUtil.putF("scene - open", this, this.commonStrings.PROCESS);
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.globals.@eventListenerInterfaceLastPoint);
        MovedMotionGesturesHandler.getInstance().addListenerInterface(this.globals.@eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(this.globals.@eventListenerInterfaceLastPoint);
        GDFormInputProcessor.getInstance().open();
    }

    @Override
    public void close() {
        //this.logUtil.putF("scene - close", this, this.commonStrings.PROCESS);
        GDFormInputProcessor.getInstance().close();
        MovedMotionGesturesHandler.getInstance().removeListener(this.globals.@eventListenerInterfaceLastPoint);
        BasicMotionGesturesHandler.getInstance().removeListener(this.globals.@eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().removeListener(this.globals.@eventListenerInterfaceLastPoint);
        final BasicArrayList[] motionEventListOfList = this.globals.@motionEventListOfList;
        final int size = motionEventListOfList.length;
        for (int index = 0; index &lt; size; index++) {
            final BasicArrayList motionEventList = motionEventListOfList[index];
            motionEventList.clear();
        }
        this.globals.@lastMotionGestureInput = this.touchMotionGestureFactory.@NO_MOTION;
    }

    public void reinitInstances() throws Exception {
        if (!this.clear) {
            //throw new RuntimeException();
            return;
        }
        //this.logUtil.putF("scene - reinitInstances", this, this.commonStrings.PROCESS);
        this.globals.reset();
        final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
        final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
        int size;
        GDGameLayer gameLayer;
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDInstanceGDGameLayerList);
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDInstanceGDGameLayerList);
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDInstanceGDGameLayerList);
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDInstanceGDGameLayerList);
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDInstanceGDGameLayerList);
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDInstanceGDGameLayerList);
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDInstanceGDGameLayerList);
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDInstanceGDGameLayerList);
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDInstanceGDGameLayerList);
        this.builder.build();
        //This layout should not be the highscore layout
        this.@logUtil.putF('This layout should not be the highscore layout', this, this.@commonStrings.PROCESS);
        this.globals.@highscoreSubmissionComplete = false;
        this.@clear = false;
    }

    @Override
    public void reset() {
        //this.logUtil.putF("scene - clear", this, this.commonStrings.PROCESS);
        this.@clear = true;
        GDFormInputProcessor.getInstance().reset();
        //</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>RectangleList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>RectangleList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>CacheGDGameLayerList.clear();
        //UFOGDObjectList.clear();
        this.globals.@UFOGDGameLayerList.clear();
        this.globals.@UFOCacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>RectangleList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangleList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMCacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>CacheGDGameLayerList.clear();
        this.gdNodes.clear();
    }

    @Override
    public GDSceneGlobals getGlobals() {
        return this.globals;
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//layoutName=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.input.event.RawKeyEventHandler;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.form.GDFormInputProcessor;
import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObject;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.BasicColorSetUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler;
import org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;

//Layout name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1SpecialAnimation extends GDSpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1SpecialAnimation getInstance(final MyCanvas abCanvas, final AllBinaryGameLayerManager allBinaryGameLayerManager) throws Exception {
        final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
        abToGBUtil.@abCanvas = abCanvas;
        abToGBUtil.@allBinaryGameLayerManager = allBinaryGameLayerManager;
        if (GD1SpecialAnimation.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1SpecialAnimation.instance = new GD1SpecialAnimation();
        } else {
            final GD1SpecialAnimation myInstance = ((GD1SpecialAnimation) GD1SpecialAnimation.instance);
            myInstance.reinitInstances();
        }
        return ((GD1SpecialAnimation) GD1SpecialAnimation.instance);
    }

    public static GD1SpecialAnimation getInstance() {
        return ((GD1SpecialAnimation) GD1SpecialAnimation.instance);
    }

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

    private final StringMaker stringBuilder = new StringMaker();

    private final GDNodes gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(1);

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GDGlobalsSpecialAnimation gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance();

    private final GD1SpecialAnimationGlobals globals;

    private final GD1SpecialAnimationBuilder builder;

    //behaviorsSharedData=type=AnimatableCapability::AnimatableBehavior,type=EffectCapability::EffectBehavior,type=FlippableCapability::FlippableBehavior,type=OpacityCapability::OpacityBehavior,type=ResizableCapability::ResizableBehavior,type=ScalableCapability::ScalableBehavior,type=TextContainerCapability::TextContainerBehavior,
    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

    private boolean clear = false;

    private GD1SpecialAnimation() {
        this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
        //final int scale = scale2;
        final float scale = GD1LayoutUtil.getInstance().@scale;
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        final int scaleLayout = 1;
        final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
        //this.logUtil.putF(new StringMaker().append("scaleTouchButtons - scale: ").appendfloat(scaleTouchButtons).toString(), this, this.commonStrings.CONSTRUCTOR);            
        this.gdNodeStatsFactory.reset();
        this.@globals = GD1SpecialAnimationGlobals.getInstanceOrCreate();
        GD1GDObjectsFactory.getInstanceOrCreate();
        this.@builder = new GD1SpecialAnimationBuilder();
        //groupLayerManagerListener.log();
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
        this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
    }

    private void processMotionEvents() throws Exception {
        final BasicArrayList motionEventList = ((BasicArrayList) this.globals.@motionEventListOfList[this.globals.@processingMotionEventListIndex]);
        int motionEventSize = motionEventList.size();
        MotionGestureEvent motionGestureEvent;
        MotionGestureInput motionGestureInput;
        boolean pressedAlready = false;
        for (int index = 0; index &lt; motionEventSize; index++) {
            motionGestureEvent = ((MotionGestureEvent) motionEventList.get(index));
            motionGestureInput = motionGestureEvent.getMotionGesture();
            if (motionGestureInput === this.touchMotionGestureFactory.@PRESSED) {
                this.globals.@lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if (motionGestureInput === this.touchMotionGestureFactory.@RELEASED) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals.@lastMotionGestureInput = motionGestureInput;
            }
            //final MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
            this.globals.@lastPointGDNode.processMotion(motionGestureEvent, this.globals.@lastMotionGestureInput);
            //MouseButton - //SourisBouton - eventListener
            this.globals.@mouseButtonGDNode_22392.processMotion(motionGestureEvent, this.globals.@lastMotionGestureInput);
            if (motionGestureInput === this.touchMotionGestureFactory.@RELEASED) {
                this.globals.@mouseButtonGDNode_22392.processReleased();
            }
        }
        for (int index = 0; index &lt; motionEventSize; index++) {
            motionEventList.removeAt(0);
        }
        //Scrolling - START
        final BasicArrayList scrollingMotionEventList = ((BasicArrayList) this.globals.@scrollingMotionEventListOfList[this.globals.@processingMotionEventListIndex]);
        motionEventSize = scrollingMotionEventList.size();
        pressedAlready = false;
        for (int index = 0; index &lt; motionEventSize; index++) {
            motionGestureEvent = ((MotionGestureEvent) scrollingMotionEventList.get(index));
            motionGestureInput = motionGestureEvent.getMotionGesture();
            if (motionGestureInput === this.touchMotionGestureFactory.@PRESSED) {
                this.globals.@lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if (motionGestureInput === this.touchMotionGestureFactory.@RELEASED) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals.@lastScrollingMotionGestureInput = motionGestureInput;
            }
        }
        for (int index = 0; index &lt; motionEventSize; index++) {
            scrollingMotionEventList.removeAt(0);
        }
    }

    @Override
    public void process() {
        try {
            this.gdUtil.@globalsGameTickTimeDelayHelper.loop();
            if (this.globals.@processingMotionEventListIndex == 0) {
                this.globals.@processingMotionEventListIndex = 1;
                this.globals.@inUseMotionEventListIndex = 0;
            } else {
                this.globals.@processingMotionEventListIndex = 0;
                this.globals.@inUseMotionEventListIndex = 1;
            }
            if (this.globals.@processingScrollingMotionEventListIndex == 0) {
                this.globals.@processingScrollingMotionEventListIndex = 1;
                this.globals.@inUseScrollingMotionEventListIndex = 0;
            } else {
                this.globals.@processingScrollingMotionEventListIndex = 0;
                this.globals.@inUseScrollingMotionEventListIndex = 1;
            }
            //PrimitiveDrawing::Drawer - clearBetweenFrames - END
            this.processMotionEvents();
            this.gdNodes.process();
            this.gdGlobalsSpecialAnimation.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22250].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22387].process();
            //Event - //BuiltinCommonInstructions::Standard - call - //eventsProcess
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22424].process();
            //eventsProcess - END
            int size;
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            if (this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.@objectArray != this.nullUtil.@NULL_OBJECT_ARRAY) {
                //Behavior - animation without behaviors
                size = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.size();
                GDGameLayer gameLayer;
                for (int index = 0; index &lt; size; index++) {
                    gameLayer = (((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.get(index)));
                    gameLayer.process(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                    gameLayer.animate(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                }
            }
            this.gdUtil.@globalsGameTickTimeDelayHelper.@lastStartTime = this.gameTickTimeDelayHelper.@startTime;
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.PROCESS, e);
        }
    }

    public void paint(Graphics graphics, int x, int y) {
        //caller=paint - //paintDebugButtons - START
        final BasicColorSetUtil basicColorUtil = BasicColorSetUtil.getInstance();
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().@RED, BasicColorFactory.getInstance().@RED.intValue());
        //TextObject::Text instance - layout
        this.textObjectText1(x, y);
        //TextObject::Text instance - layout
        this.textObjectText2(x, y);
        //TextObject::Text instance - layout
        this.textObjectText4(x, y);
        //TextObject::Text instance - layout
        this.textObjectText5(x, y);
    }

    //TextObject::Text instance - layout
    private void textObjectText1(final int x, final int y) {
        final int </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Size = this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>RectangleList.size();
        if (</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Size != 0) {
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.get(0));
            final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDobject = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer.@gdObject);
            final int </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDobject.@xP;
            final int </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDobject.@yP;
            //Rectangle 2
            final Rectangle </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Rectangle = new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Y), </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDobject.Width(this.globals.@graphics), </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDobject.Height(this.globals.@graphics));
            this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Rectangle);
        }
    }

    //TextObject::Text instance - layout
    private void textObjectText2(final int x, final int y) {
        final int </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Size = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>RectangleList.size();
        if (</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Size != 0) {
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.get(0));
            final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDobject = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer.@gdObject);
            final int </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDobject.@xP;
            final int </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDobject.@yP;
            //Rectangle 2
            final Rectangle </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Rectangle = new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Y), </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDobject.Width(this.globals.@graphics), </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDobject.Height(this.globals.@graphics));
            this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Rectangle);
        }
    }

    //TextObject::Text instance - layout
    private void textObjectText4(final int x, final int y) {
        final int </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Size = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>RectangleList.size();
        if (</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Size != 0) {
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.get(0));
            final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDobject = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>) </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer.@gdObject);
            final int </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>X = x + </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDobject.@xP;
            final int </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Y = y + </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDobject.@yP;
            //Rectangle 2
            final Rectangle </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Rectangle = new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Y), </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDobject.Width(this.globals.@graphics), </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDobject.Height(this.globals.@graphics));
            this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Rectangle);
        }
    }

    //TextObject::Text instance - layout
    private void textObjectText5(final int x, final int y) {
        final int </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bSize = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangleList.size();
        if (</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bSize != 0) {
            final GDGameLayer </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.get(0));
            final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDobject = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b) </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer.@gdObject);
            final int </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bX = x + </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDobject.@xP;
            final int </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bY = y + </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDobject.@yP;
            //Rectangle 2
            final Rectangle </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangle = new Rectangle(this.pointFactory.createXY(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bX, </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bY), </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDobject.Width(this.globals.@graphics), </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDobject.Height(this.globals.@graphics));
            this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangleList.add(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangle);
        }
    }

    //instances - END - layout
    @Override
    public void open() {
        //this.logUtil.putF("scene - open", this, this.commonStrings.PROCESS);
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.globals.@eventListenerInterfaceLastPoint);
        MovedMotionGesturesHandler.getInstance().addListenerInterface(this.globals.@eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(this.globals.@eventListenerInterfaceLastPoint);
        GDFormInputProcessor.getInstance().open();
    }

    @Override
    public void close() {
        //this.logUtil.putF("scene - close", this, this.commonStrings.PROCESS);
        GDFormInputProcessor.getInstance().close();
        MovedMotionGesturesHandler.getInstance().removeListener(this.globals.@eventListenerInterfaceLastPoint);
        BasicMotionGesturesHandler.getInstance().removeListener(this.globals.@eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().removeListener(this.globals.@eventListenerInterfaceLastPoint);
        final BasicArrayList[] motionEventListOfList = this.globals.@motionEventListOfList;
        final int size = motionEventListOfList.length;
        for (int index = 0; index &lt; size; index++) {
            final BasicArrayList motionEventList = motionEventListOfList[index];
            motionEventList.clear();
        }
        this.globals.@lastMotionGestureInput = this.touchMotionGestureFactory.@NO_MOTION;
    }

    public void reinitInstances() throws Exception {
        if (!this.clear) {
            //throw new RuntimeException();
            return;
        }
        //this.logUtil.putF("scene - reinitInstances", this, this.commonStrings.PROCESS);
        this.globals.reset();
        final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
        final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
        int size;
        GDGameLayer gameLayer;
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDInstanceGDGameLayerList);
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDInstanceGDGameLayerList);
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDInstanceGDGameLayerList);
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDInstanceGDGameLayerList);
        //Layout reinit instance
        size = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDInstanceGDGameLayerList.size();
        for (int index = 0; index &lt; size; index++) {
            gameLayer = ((GDGameLayer) this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDInstanceGDGameLayerList.get(index));
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer);
            gameLayer.@gdObject.reset();
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert(gameLayer);
        }
        this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.addAllList(this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDInstanceGDGameLayerList);
        this.builder.build();
        //This layout should not be the highscore layout
        this.@logUtil.putF('This layout should not be the highscore layout', this, this.@commonStrings.PROCESS);
        this.globals.@highscoreSubmissionComplete = false;
        this.@clear = false;
    }

    @Override
    public void reset() {
        //this.logUtil.putF("scene - clear", this, this.commonStrings.PROCESS);
        this.@clear = true;
        GDFormInputProcessor.getInstance().reset();
        //</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>RectangleList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>RectangleList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>RectangleList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>CacheGDGameLayerList.clear();
        //</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDObjectList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangleList.clear();
        this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bCacheGDGameLayerList.clear();
        this.gdNodes.clear();
    }

    @Override
    public GDSceneGlobals getGlobals() {
        return this.globals;
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
