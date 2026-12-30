<?xml version="1.0" encoding="UTF-8" ?>

<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/replace.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/reverse.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/split.xsl" />
        
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDGlobalCalls.xsl" />
    
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDScaling.xsl" />
    
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeId.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDExternalEvents.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectClassProperty.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectClassPropertyGDObjects.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectAssign.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectAtIndex.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventClassPropertyActions.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventClassPropertyConditions.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventCreateAssignGDObject.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventWithOnceCondition.xsl" />
        
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventLogicConstruction.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventOpen.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventClose.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventProcess.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/PaintDebugButtons.xsl" />
    
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDPhysicsBindings.xsl"/>
    <xsl:output method="html" indent="yes" />

    <xsl:template name="resetRectForPrimitiveDrawingDrawer" >
        <xsl:param name="layoutIndex" />
        
        <xsl:for-each select="objects" >
            <xsl:variable name="typeValue" select="type" />        
            <xsl:if test="$typeValue = 'PrimitiveDrawing::Drawer'" >
                <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="name" /></xsl:variable>
                //clearBetweenFrames=<xsl:value-of select="clearBetweenFrames" />
                <xsl:if test="clearBetweenFrames = 'true'" >
                </xsl:if>
            </xsl:if>
        </xsl:for-each>

    </xsl:template>

    <xsl:template match="/game" >

        <xsl:for-each select="layouts" >
            <xsl:variable name="layoutIndex" select="position() - 1" />

            <xsl:if test="number($layoutIndex) =
                <GD_CURRENT_INDEX>" >
                <!-- Android images assets need to be enlarged if they are not setup to be inside the cirle area needed -->
                <xsl:variable name="enlargeTheImageBackgroundForRotation" >true</xsl:variable>
                <xsl:variable name="layoutName" select="name" />
                <xsl:variable name="objectsGroupsAsString" >,<xsl:for-each select="objectsGroups" ><xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="instancesAsString" >,<xsl:for-each select="instances" ><xsl:value-of select="layer" />:<xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="objectsAsString" >,<xsl:for-each select="/game/objects" ><xsl:value-of select="type" />:<xsl:value-of select="name" />,</xsl:for-each>,<xsl:for-each select="objects" ><xsl:value-of select="type" />:<xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="createdObjectsAsString" >,<xsl:call-template name="externalEventsCreateActions" ><xsl:with-param name="totalRecursions" ><xsl:value-of select="0" /></xsl:with-param><xsl:with-param name="layoutName" ><xsl:value-of select="$layoutName" /></xsl:with-param></xsl:call-template><xsl:call-template name="createActions" ><xsl:with-param name="totalRecursions" ><xsl:value-of select="0" /></xsl:with-param></xsl:call-template></xsl:variable>
                <xsl:variable name="externalEventActionModVarSceneAsString" >,<xsl:call-template name="externalEventActionModVarScene" ><xsl:with-param name="totalRecursions" ><xsl:value-of select="0" /></xsl:with-param><xsl:with-param name="layoutName" ><xsl:value-of select="$layoutName" /></xsl:with-param></xsl:call-template><xsl:call-template name="externalEventActionModVarScene" ><xsl:with-param name="totalRecursions" ><xsl:value-of select="0" /></xsl:with-param></xsl:call-template></xsl:variable>
                //layoutName=<xsl:value-of select="$layoutName" />
                //objectsGroupsAsString=<xsl:value-of select="$objectsGroupsAsString" />
                //instancesAsString=<xsl:value-of select="$instancesAsString" />
                //createdObjectsAsString=<xsl:value-of select="$createdObjectsAsString" />
                //objectsAsString=<xsl:value-of select="$objectsAsString" />
                //externalEventActionModVarSceneAsString=<xsl:value-of select="$externalEventActionModVarSceneAsString" />
                
                package org.allbinary.game.canvas;

                import javax.microedition.lcdui.Graphics;

                import org.json.me.JSONArray;
                import org.json.me.JSONObject;

                import org.allbinary.animation.special.SpecialAnimation;
                import org.allbinary.game.canvas.GDExtensionGDNodes;
                import org.allbinary.game.input.event.RawKeyEventHandler;
                import org.allbinary.game.layer.AllBinaryGameLayerManager;
                import org.allbinary.game.layer.GDGameLayer;
                <xsl:if test="objects/gdSkeleton">import org.allbinary.game.layer.GDSkeletalSprite;</xsl:if>
                import org.allbinary.game.layer.GDCameraProjection;
                import org.allbinary.game.layer.GDParticleEmitter;
                import org.allbinary.game.layer.form.GDFormInputProcessor;
                import org.allbinary.game.layout.BaseGDNodeStats;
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

                //Layout name=<xsl:value-of select="$layoutName" />
                public class GD<xsl:value-of select="$layoutIndex" />SpecialAnimation extends GDSpecialAnimation
                {
                    private static Object instance = NullUtil.getInstance().NULL_OBJECT;

                    public static GD<xsl:value-of select="$layoutIndex" />SpecialAnimation getInstance(final MyCanvas abCanvas, final AllBinaryGameLayerManager allBinaryGameLayerManager) 
                        throws Exception {

                        final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();

                        abToGBUtil.abCanvas = abCanvas;
                        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager;


                        if(GD<xsl:value-of select="$layoutIndex" />SpecialAnimation.instance == NullUtil.getInstance().NULL_OBJECT) {
                            GD<xsl:value-of select="$layoutIndex" />SpecialAnimation.instance = new GD<xsl:value-of select="$layoutIndex" />SpecialAnimation();
                        } else {
                            final GD<xsl:value-of select="$layoutIndex" />SpecialAnimation myInstance = (GD<xsl:value-of select="$layoutIndex" />SpecialAnimation) GD<xsl:value-of select="$layoutIndex" />SpecialAnimation.instance;
                            myInstance.globals.instructions.layerManager = allBinaryGameLayerManager;
                            myInstance.reinitInstances();
                        }
                        return (GD<xsl:value-of select="$layoutIndex" />SpecialAnimation) GD<xsl:value-of select="$layoutIndex" />SpecialAnimation.instance;

                    }

                        public static GD<xsl:value-of select="$layoutIndex" />SpecialAnimation getInstance()
                        {
                            return (GD<xsl:value-of select="$layoutIndex" />SpecialAnimation) GD<xsl:value-of select="$layoutIndex" />SpecialAnimation.instance;
                        }

                        private final NullUtil nullUtil = NullUtil.getInstance();
                        private final ArrayUtil arrayUtil = ArrayUtil.getInstance();
                        private final PointFactory pointFactory = PointFactory.getInstance();
                        private final RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
                        private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
                        
                        private final BaseGDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

                        private final StringMaker stringBuilder = new StringMaker();

                        private final GDNodes gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(<xsl:value-of select="$layoutIndex" />);

                        private final GDUtil gdUtil = GDUtil.getInstance();
                        <xsl:for-each select="objects[gdSlopeEdges]">
                        private final GDHedgehogMotion.Profile <xsl:value-of select="name"/>Ground = new GDHedgehogMotion.Profile("<xsl:value-of select="gdSlopeEdges"/>");
                        </xsl:for-each>
                        <xsl:for-each select="objects[platformRectangles and behaviors/type = 'PlatformBehavior::PlatformBehavior']">
                        private final int[] <xsl:value-of select="name"/>SurfaceBounds = new int[] {
                            <xsl:for-each select="platformRectangles">
                            <xsl:value-of select="x"/>, <xsl:value-of select="y"/>, <xsl:value-of select="width"/>, <xsl:value-of select="height"/>,
                            </xsl:for-each>
                        };
                        </xsl:for-each>
                        private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
                        private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
                        
                        private final GDGlobalsSpecialAnimation gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance();

                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals;
                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationBuilder builder;
                        
                        //layers=<xsl:for-each select="layers" ><xsl:value-of select="name" />,</xsl:for-each>
                        <xsl:text>&#10;</xsl:text>
                        //behaviorsSharedData=<xsl:for-each select="behaviorsSharedData" >type=<xsl:value-of select="type" />,</xsl:for-each>
                        <xsl:text>&#10;</xsl:text>
                                                
                    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

                    private boolean clear = false;

                    private GD<xsl:value-of select="$layoutIndex" />SpecialAnimation() {

                        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
                    
                        <xsl:call-template name="scale" >
                            <xsl:with-param name="layoutIndex" >
                                <xsl:value-of select="$layoutIndex" />
                            </xsl:with-param>
                            <xsl:with-param name="layoutName" >
                                <xsl:value-of select="$layoutName" />
                            </xsl:with-param>
                        </xsl:call-template>

                        this.gdNodeStatsFactory.reset();

                        this.globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstanceOrCreate();
                        // Scene-start actions can create objects before the builder returns.
                        this.globals.instructions.layerManager = ABToGBUtil.getInstance().allBinaryGameLayerManager;
                        GD<xsl:value-of select="$layoutIndex" />GDObjectsFactory.getInstanceOrCreate();
                        this.builder = new GD<xsl:value-of select="$layoutIndex" />SpecialAnimationBuilder();
                    
<!--                        try {

                        } catch(Exception e) {
                            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
                        }-->

                        //allBinaryGameLayerManager.log();
                        //groupLayerManagerListener.log();
                        
                        this.gdNodeStatsFactory.log(this.stringBuilder, this);
                        
                        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
                    }
                    
                    private void processMotionEvents() throws Exception {

                        <!-- Each joystick iterates its own instance list. -->

                        final BasicArrayList motionEventList = (BasicArrayList) this.globals.motionEventListOfList[this.globals.processingMotionEventListIndex];
                        int motionEventSize = motionEventList.size();
                        MotionGestureEvent motionGestureEvent;
                        MotionGestureInput motionGestureInput;
                        boolean pressedAlready = false;
                        for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> motionEventSize; index++) {

                            if (index <xsl:text disable-output-escaping="yes">&gt;=</xsl:text> motionEventList.size()) { break; }
                            motionGestureEvent = (MotionGestureEvent) motionEventList.get(index);
                            motionGestureInput = motionGestureEvent.getMotionGesture();

                            if (motionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                                this.globals.lastMotionGestureInput = motionGestureInput;
                                pressedAlready = true;
                                this.globals.instructions.startTouch(motionGestureEvent.getId(), motionGestureEvent.getCurrentPoint());
                                <xsl:for-each select="objects/behaviors[type='DraggableBehavior::Draggable'] | /game/objects/behaviors[type='DraggableBehavior::Draggable']">
                                <xsl:variable name="origin" select="../animations[1]/directions[1]/sprites[1]/originPoint"/>
                                this.globals.instructions.beginDrag(motionGestureEvent.getId(),
                                        this.<xsl:choose><xsl:when test="ancestor::layouts">globals</xsl:when><xsl:otherwise>gameGlobals</xsl:otherwise></xsl:choose>.<xsl:value-of select="../name"/>GDGameLayerList, "<xsl:value-of select="name"/>",
                                        <xsl:choose><xsl:when test="$origin/x and $origin/y"><xsl:value-of select="$origin/x"/>, <xsl:value-of select="$origin/y"/></xsl:when><xsl:otherwise>0, 0</xsl:otherwise></xsl:choose>);
                                </xsl:for-each>
                            } else if(motionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                            
                        <xsl:for-each select="objects" >
                            <xsl:if test="type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick'" >
                            for(int index2 = 0; index2 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> this.globals.<xsl:value-of select="name" />GDGameLayerList.size(); index2++) {
                                //SpriteMultitouchJoystick::SpriteMultitouchJoystick
                                final GDGameLayer gameLayer = (GDGameLayer) this.globals.<xsl:value-of select="name" />GDGameLayerList.get(index2);
                                final GD<xsl:value-of select="$layoutIndex" />GDObjectsFactory.<xsl:value-of select="name" /><xsl:text> </xsl:text><xsl:value-of select="name" /> = (GD<xsl:value-of select="$layoutIndex" />GDObjectsFactory.<xsl:value-of select="name" />) gameLayer.gdObject;
                                if(motionGestureEvent.getId() == <xsl:value-of select="name" />.getId()) {
                                    <xsl:value-of select="name" />.setId(-1);
                                    <xsl:value-of select="name" />.setPoint(pointFactory.ZERO_ZERO);
                                    <xsl:if test="/game/properties/fingerControls = 'true'" >
                                    <xsl:value-of select="name" />.setStickForceX(0);
                                    <xsl:value-of select="name" />.setStickForceY(0);
                                    gameLayer.getDimensionalBehavior().getAnimationBehavior().set(gameLayer, <xsl:value-of select="name" />);
                                    </xsl:if>
                                }
                            }
                            </xsl:if>
                        </xsl:for-each>

                                if(pressedAlready) {
                                    motionEventSize = index;
                                    break;
                                }
                                this.globals.lastMotionGestureInput = motionGestureInput;
                            }

                        <xsl:for-each select="objects" >
                            <xsl:if test="type = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick'" >
                            for(int index2 = 0; index2 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> this.globals.<xsl:value-of select="name" />GDGameLayerList.size(); index2++) {
                                //SpriteMultitouchJoystick::SpriteMultitouchJoystick
                                final GDGameLayer gameLayer = (GDGameLayer) this.globals.<xsl:value-of select="name" />GDGameLayerList.get(index2);
                                <xsl:if test="/game/properties/fingerControls = 'true'" >
                                GPoint point = motionGestureEvent.getCurrentPoint();
                                final GD<xsl:value-of select="$layoutIndex" />GDObjectsFactory.<xsl:value-of select="name" /><xsl:text> </xsl:text><xsl:value-of select="name" /> = (GD<xsl:value-of select="$layoutIndex" />GDObjectsFactory.<xsl:value-of select="name" />) gameLayer.gdObject;
                                final boolean isInside = this.rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY());
                                //Only the finger that went down on a free joystick moves it, also when it leaves the picture
                                final boolean isHeld = <xsl:value-of select="name" />.getPoint() != pointFactory.ZERO_ZERO <xsl:text disable-output-escaping="yes" >&amp;&amp;</xsl:text> <xsl:value-of select="name" />.getId() == motionGestureEvent.getId();
                                final boolean isTaken = isInside <xsl:text disable-output-escaping="yes" >&amp;&amp;</xsl:text> motionGestureInput == this.touchMotionGestureFactory.PRESSED <xsl:text disable-output-escaping="yes" >&amp;&amp;</xsl:text> <xsl:value-of select="name" />.getPoint() == pointFactory.ZERO_ZERO;
                                if (motionGestureInput != this.touchMotionGestureFactory.RELEASED <xsl:text disable-output-escaping="yes" >&amp;&amp;</xsl:text> (isTaken || isHeld)) {
                                    if (!isInside) {
                                        point = pointFactory.createXY(Math.max(gameLayer.getXP(), Math.min(gameLayer.getX2(), point.getX())), Math.max(gameLayer.getYP(), Math.min(gameLayer.getY2(), point.getY())));
                                    }
                                </xsl:if>
                                <xsl:if test="not(/game/properties/fingerControls = 'true')" >
                                final GPoint point = motionGestureEvent.getCurrentPoint();
                                if (this.rectangleCollisionUtil.isInside(gameLayer.getXP(), gameLayer.getYP() - 2, gameLayer.getX2(), gameLayer.getY2() + 2, point.getX(), point.getY())) {
                                    final GD<xsl:value-of select="$layoutIndex" />GDObjectsFactory.<xsl:value-of select="name" /><xsl:text> </xsl:text><xsl:value-of select="name" /> = (GD<xsl:value-of select="$layoutIndex" />GDObjectsFactory.<xsl:value-of select="name" />) gameLayer.gdObject;
                                </xsl:if>

                                    <xsl:value-of select="name" />.setId(motionGestureEvent.getId());
                                    <xsl:value-of select="name" />.setPoint(point);
                                    final float portionOfX = ((float) point.getX() - gameLayer.getXP() - gameLayer.getHalfWidth()) / (float) gameLayer.getWidth() * 2;
                                    final float portionOfY = -((float) point.getY() - gameLayer.getYP() - gameLayer.getHalfHeight()) / (float) gameLayer.getHeight() * 2;
                                    //this.logUtil.put(new StringMaker().append(portionOfX).append("portionOfX: ").append(point.getX()).append(" - ").append(gameLayer.getXP()).append(" / ").append(gameLayer.getWidth()).toString(), this, this.commonStrings.CONSTRUCTOR);
                                    //this.logUtil.put(new StringMaker().append(portionOfY).append("portionOfY: ").append(point.getY()).append(" - ").append(gameLayer.getYP()).append(" / ").append(gameLayer.getHeight()).toString(), this, this.commonStrings.CONSTRUCTOR);
                                    <xsl:value-of select="name" />.setStickForceX(portionOfX);
                                    <xsl:value-of select="name" />.setStickForceY(portionOfY);
                                    gameLayer.getDimensionalBehavior().getAnimationBehavior().set(gameLayer, <xsl:value-of select="name" />);
                                }                            
                            }
                            </xsl:if>
                        </xsl:for-each>

                            //final MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
                            this.globals.instructions.moveTouch(motionGestureEvent.getId(), motionGestureEvent.getCurrentPoint(),
                                    motionGestureInput == this.touchMotionGestureFactory.RELEASED);
                            this.globals.lastPointGDNode.processMotion(motionGestureEvent, this.globals.lastMotionGestureInput);

                            //MouseButton
                        <xsl:call-template name="processNodesForMotionGestureEvent" >
                            <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                        </xsl:call-template>

                        }
                    
                        for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> motionEventSize; index++) {
                            if (motionEventList.size() == 0) { break; }
                            motionEventList.removeAt(0);
                        }

                        //Scrolling - START
                        final BasicArrayList scrollingMotionEventList = (BasicArrayList) this.globals.scrollingMotionEventListOfList[this.globals.processingMotionEventListIndex];
                        motionEventSize = scrollingMotionEventList.size();
                        pressedAlready = false;
                        for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> motionEventSize; index++) {

                            if (index <xsl:text disable-output-escaping="yes">&gt;=</xsl:text> scrollingMotionEventList.size()) { break; }
                            motionGestureEvent = (MotionGestureEvent) scrollingMotionEventList.get(index);
                            motionGestureInput = motionGestureEvent.getMotionGesture();

                            if (motionGestureInput == this.touchMotionGestureFactory.PRESSED) {
                                this.globals.lastMotionGestureInput = motionGestureInput;
                                pressedAlready = true;
                            } else if(motionGestureInput == this.touchMotionGestureFactory.RELEASED) {
                            
                                if(pressedAlready) {
                                    motionEventSize = index;
                                    break;
                                }
                                this.globals.lastScrollingMotionGestureInput = motionGestureInput;
                            }

                            //MouseButton
                        <xsl:call-template name="processNodesForScrollingMotionGestureEvent" >
                            <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                        </xsl:call-template>

                        }

                        for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> motionEventSize; index++) {
                            if (scrollingMotionEventList.size() == 0) { break; }
                            scrollingMotionEventList.removeAt(0);
                        }
                        //Scrolling - END

                    }

                    @Override
                    public void process() {

                        try {

                        // During display initialization the first tick may still have the zero timestamp.
                        if (this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime <xsl:text disable-output-escaping="yes">&gt;</xsl:text> 0L) {
                            this.gdUtil.globalsGameTickTimeDelayHelper.loop();
                        } else {
                            this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta = 0L;
                        }
                        this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta = this.globals.instructions.beginFrame(
                                this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta<xsl:if test="number(/game/properties/minFPS) &gt; 0">, <xsl:value-of select="number(/game/properties/minFPS)"/></xsl:if>);

                        <xsl:variable name="barrierNames" select=".//actions[type/value='SeparateFromObjects']/parameters[position()=1 or position()=2]"/>
                        <xsl:variable name="barrierSprites" select="(objects | /game/objects)[name=$barrierNames]/animations/directions[1]/sprites[1][hasCustomCollisionMask='true' and customCollisionMask/array]"/>
                        <xsl:if test="$barrierSprites">
                        if (this.globals.instructions.topDown.needsBounds()) {
                            <xsl:for-each select="$barrierSprites">
                            this.globals.instructions.topDown.registerBounds("<xsl:value-of select="ancestor::objects[1]/name"/>", <xsl:value-of select="count(ancestor::animations[1]/preceding-sibling::animations)"/>,
                                <xsl:choose><xsl:when test="originPoint/x"><xsl:value-of select="originPoint/x"/>, <xsl:value-of select="originPoint/y"/></xsl:when><xsl:otherwise>0, 0</xsl:otherwise></xsl:choose>, new double[][]{
                                <xsl:for-each select="customCollisionMask">
                                    {<xsl:for-each select="array"><xsl:value-of select="x"/>, <xsl:value-of select="y"/>, </xsl:for-each>},
                                </xsl:for-each>
                            });
                            </xsl:for-each>
                        }
                        </xsl:if>
                        <xsl:for-each select="objects[type='SpriteMultitouchJoystick::SpriteMultitouchJoystick']">
                            this.globals.instructions.registerTouchStick(
                                <xsl:choose><xsl:when test="string-length(content/ControllerIdentifier)"><xsl:value-of select="content/ControllerIdentifier"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>,
                                "<xsl:choose><xsl:when test="string-length(content/JoystickIdentifier)"><xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="content/JoystickIdentifier"/></xsl:call-template></xsl:when><xsl:otherwise>Primary</xsl:otherwise></xsl:choose>",
                                this.globals.<xsl:value-of select="name"/>GDGameLayerList);
                        </xsl:for-each>
                        <xsl:if test="objects/animations/directions/sprites/points or /game/objects/animations/directions/sprites/points">
                        if (this.globals.instructions.needsSpritePoints()) {
                            <xsl:for-each select="/game/objects/animations/directions[1]/sprites[1]/points[x and y] | objects/animations/directions[1]/sprites[1]/points[x and y]">
                            this.globals.instructions.registerPoint("<xsl:value-of select="ancestor::objects[1]/name"/>", <xsl:value-of select="count(ancestor::animations[1]/preceding-sibling::animations)"/>,
                                    "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="name"/></xsl:call-template>", (int)(<xsl:value-of select="x"/>), (int)(<xsl:value-of select="y"/>),
                                    (int)(<xsl:value-of select="sum(../originPoint/x)"/>), (int)(<xsl:value-of select="sum(../originPoint/y)"/>));
                            </xsl:for-each>
                        }
                        </xsl:if>
                        if(this.globals.processingMotionEventListIndex == 0) {
                            this.globals.processingMotionEventListIndex = 1;
                            this.globals.inUseMotionEventListIndex = 0;
                        } else {
                            this.globals.processingMotionEventListIndex = 0;
                            this.globals.inUseMotionEventListIndex = 1;
                        }

                        if(this.globals.processingScrollingMotionEventListIndex == 0) {
                            this.globals.processingScrollingMotionEventListIndex = 1;
                            this.globals.inUseScrollingMotionEventListIndex = 0;
                        } else {
                            this.globals.processingScrollingMotionEventListIndex = 0;
                            this.globals.inUseScrollingMotionEventListIndex = 1;
                        }

                    //PrimitiveDrawing::Drawer - clearBetweenFrames - START
                    <xsl:call-template name="resetRectForPrimitiveDrawingDrawer" >
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                    </xsl:call-template>
                    //PrimitiveDrawing::Drawer - clearBetweenFrames - END

                        this.globals.activate();
                        <xsl:for-each select="objects[type='TextEntryObject::TextEntry']">
                        this.globals.instructions.updateTextEntries(this.globals.<xsl:value-of select="name"/>GDGameLayerList);
                        </xsl:for-each>
                        <xsl:for-each select="objects/behaviors[type='LinkTools::LinkPathFinding']">
                        this.globals.instructions.stepLinkedPaths(this.globals.<xsl:value-of select="../name"/>GDGameLayerList,
                            "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="name"/></xsl:call-template>",
                            this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta,
                            <xsl:choose><xsl:when test="Acceleration"><xsl:value-of select="number(Acceleration)"/></xsl:when><xsl:otherwise>400</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="SpeedMax"><xsl:value-of select="number(SpeedMax)"/></xsl:when><xsl:otherwise>200</xsl:otherwise></xsl:choose>,
                            <xsl:value-of select="not(Rotate='false' or Rotate='0')"/>,
                            <xsl:choose><xsl:when test="RotationSpeed"><xsl:value-of select="number(RotationSpeed)"/></xsl:when><xsl:otherwise>180</xsl:otherwise></xsl:choose>,
                            <xsl:value-of select="sum(AngleOffset)"/>);
                        </xsl:for-each>
                        <xsl:for-each select="objects/behaviors[type='SineMovement::SineMovement' and CenterPointX and CenterPointY and HorizontalDistance and VerticalDistance and HorizontalSpeed and VerticalSpeed and SineProgressX and SineProgressY]">
                            this.globals.instructions.sineMotion(this.globals.<xsl:value-of select="../name"/>GDGameLayerList,"<xsl:value-of select="name"/>",
                                <xsl:value-of select="CenterPointX"/>, <xsl:value-of select="CenterPointY"/>, <xsl:value-of select="HorizontalDistance"/>, <xsl:value-of select="VerticalDistance"/>,
                                <xsl:value-of select="HorizontalSpeed"/>, <xsl:value-of select="VerticalSpeed"/>, <xsl:value-of select="SineProgressX"/>, <xsl:value-of select="SineProgressY"/>,
                                this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                        </xsl:for-each>
                        <xsl:if test="objects/behaviors[type='Sticker::Sticker'] or /game/objects/behaviors[type='Sticker::Sticker']">
                        // Apply attachments before Physics2 reads the kinematic transforms.
                        this.globals.instructions.updateAttachments();
                        </xsl:if>
                        <xsl:call-template name="physicsBindings"/>
                        this.globals.instructions.update(this.globals);
                        <xsl:for-each select="gdNavigation">
                        this.globals.instructions.navigation.setNavigation("<xsl:value-of select="cells"/>",
                            <xsl:value-of select="left"/>,<xsl:value-of select="top"/>,<xsl:value-of select="columns"/>,<xsl:value-of select="rows"/>,
                            <xsl:value-of select="width"/>,<xsl:value-of select="height"/>,
                            "|<xsl:for-each select="../objects[behaviors/type='NavMeshPathfinding::NavMeshObstacleBehavior']"><xsl:value-of select="name"/>|</xsl:for-each>");
                        </xsl:for-each>
                    <xsl:if test="objects/behaviors[type='FPS::FPSDisplayer'] or .//parameters[contains(.,'FPS::FPS(') or contains(.,'FPS::PreciseFPS(')]">
                        this.globals.instructions.recordFrame(System.currentTimeMillis());
                        <xsl:for-each select="objects[type='TextObject::Text']/behaviors[type='FPS::FPSDisplayer']">
                        this.globals.instructions.showFrameRate(this.globals.<xsl:value-of select="../name"/>GDGameLayerList,
                            "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="prefix"/></xsl:call-template>",<xsl:value-of select="sum(DecimalDigits)"/>);
                        </xsl:for-each>
                    </xsl:if>
                    // Publish motion to the event sheet before post-event cleanup.
                    <xsl:for-each select="objects[behaviors/type='AdvancedProjectile::AdvancedProjectile' or name=../events//actions[type/value='FireBullet::FireBullet::FireTowardPosition' or type/value='FireBullet::FireBullet::Fire']/parameters[5] or name=../events//actions[type/value='AddForceTowardObject' and parameters[4]='1']/parameters[1] or name=../events//actions[type/value='AddForceTowardPosition']/parameters[1] or name=../events//actions[type/value='AddForceAL' and parameters[4]='1' and (contains(parameters[3],'.Value(') or ../actions[type/value='PickAllInstances']/parameters[2]=parameters[1] or ancestor::events[conditions/type/value='RepeatEveryXSeconds::Repeat']/actions[type/value='Create']/parameters[2]=parameters[1])]/parameters[1] or name=../events//actions[type/value='AddForceXY' and parameters[4]='1']/parameters[1]]">
                        this.globals.instructions.eventForces.step(this.globals.<xsl:value-of select="name"/>GDGameLayerList, this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    </xsl:for-each>
                        <xsl:for-each select="objects/behaviors">
                            <xsl:variable name="behavior" select="."/>
                            <xsl:variable name="extensionName" select="substring-before(type, '::')"/>
                            <xsl:variable name="behaviorName" select="substring-after(type, '::')"/>
                            <xsl:variable name="definition" select="/game/eventsFunctionsExtensions[name=$extensionName]/eventsBasedBehaviors[name=$behaviorName]"/>
                            <xsl:if test="(type='FireBullet::FireBullet' or type='EllipseMovement::EllipseMovement' or type='ScreenWrap::ScreenWrap' or
                                    (type='Health::Health' and $definition/propertyDescriptors[name='CurrentHealth'])) and $definition/eventsFunctions/name='onCreated'">
                        ((GDExtensionExpression) GDExtensionGDNodes.getInstance().<xsl:value-of select="translate(type, ':', '_')"/>__onCreatedGDNode)
                                .initializeBehavior(this.globals.<xsl:value-of select="../name"/>GDGameLayerList, "<xsl:value-of select="name"/>", new String[][] {
                                <xsl:for-each select="$definition/propertyDescriptors">
                                    <xsl:variable name="property" select="name"/>
                                    <xsl:if test="$behavior/*[name()=$property]">
                                        {"<xsl:value-of select="name"/>", "<xsl:value-of select="type"/>", "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$behavior/*[name()=$property]"/></xsl:call-template>"},
                                    </xsl:if>
                                </xsl:for-each>
                                });
                            </xsl:if>
                            <xsl:if test="($definition/eventsFunctions/parameters/type = 'objectEffectName' or type='FireBullet::FireBullet' or type='EllipseMovement::EllipseMovement' or (type='Health::Health' and $definition/propertyDescriptors[name='CurrentHealth'])) and $definition/eventsFunctions/name='doStepPreEvents'">
                        ((GDExtensionExpression) GDExtensionGDNodes.getInstance().<xsl:value-of select="translate(type, ':', '_')"/>__doStepPreEventsGDNode)
                                .stepBehavior(this.globals.<xsl:value-of select="../name"/>GDGameLayerList, "<xsl:value-of select="name"/>", new String[][] {
                                <xsl:for-each select="$definition/propertyDescriptors">
                                    <xsl:variable name="property" select="name"/>
                                    <xsl:if test="$behavior/*[name()=$property]">
                                        {"<xsl:value-of select="name"/>", "<xsl:value-of select="type"/>", "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$behavior/*[name()=$property]"/></xsl:call-template>"},
                                    </xsl:if>
                                </xsl:for-each>
                                });
                            </xsl:if>
                        </xsl:for-each>
                        this.processMotionEvents();
                        <xsl:for-each select="objects[abilityAtlas]">
                        for (int slotBar=0;slotBar<xsl:text disable-output-escaping="yes">&lt;</xsl:text>this.globals.<xsl:value-of select="name"/>GDGameLayerList.size();slotBar++) {
                            this.globals.instructions.updateAbilities((GDGameLayer)this.globals.<xsl:value-of select="name"/>GDGameLayerList.get(slotBar));
                        }
                        </xsl:for-each>

                        <xsl:for-each select="objects[type='PanelSpriteSlider::PanelSpriteSlider']">
                        this.globals.instructions.panelControls.update(this.globals.instructions, this.globals.<xsl:value-of select="name"/>GDGameLayerList,
                            <xsl:choose><xsl:when test="content/MinValue"><xsl:value-of select="content/MinValue"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="content/MaxValue"><xsl:value-of select="content/MaxValue"/></xsl:when><xsl:otherwise>100</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="content/StepSize"><xsl:value-of select="content/StepSize"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="content/InitialValue"><xsl:value-of select="content/InitialValue"/></xsl:when><xsl:otherwise>50</xsl:otherwise></xsl:choose>);
                        </xsl:for-each>

                    <xsl:for-each select="objects[gdLevelSelector]">
                        for (int index=0; index &lt; this.globals.<xsl:value-of select="name"/>GDGameLayerList.size(); index++) {
                            final GDGameLayer grid = (GDGameLayer)this.globals.<xsl:value-of select="name"/>GDGameLayerList.get(index);
                            grid.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="animations[1]/directions[1]/sprites[1]/image"/>");
                            grid.initSelector("<xsl:value-of select="gdLevelSelector/atlas"/>",<xsl:value-of select="gdLevelSelector/LevelCount"/>,
                                <xsl:value-of select="gdLevelSelector/UnlockedLevelCount"/>, <xsl:value-of select="gdLevelSelector/ShowStars='true'"/>,
                                new int[]{<xsl:for-each select="gdLevelSelector/tiles"><xsl:value-of select="round(x)"/>,<xsl:value-of select="round(y)"/>,</xsl:for-each>
                                <xsl:value-of select="round(gdLevelSelector/PreviousPage/x)"/>,<xsl:value-of select="round(gdLevelSelector/PreviousPage/y)"/>,
                                <xsl:value-of select="round(gdLevelSelector/NextPage/x)"/>,<xsl:value-of select="round(gdLevelSelector/NextPage/y)"/>,
                                <xsl:value-of select="round(gdLevelSelector/PageText/x+(gdLevelSelector/PageText/width - 96) div 2)"/>,<xsl:value-of select="round(gdLevelSelector/PageText/y)"/>});
                            this.globals.instructions.updateSelector(grid);
                        }
                    </xsl:for-each>
                    <xsl:for-each select="objects/behaviors[type='PixelPerfectMovement::PixelPerfectTopDownMovement' and PixelSize &gt; 0]">
                        for (int cellIndex=0; cellIndex &lt; this.globals.<xsl:value-of select="../name"/>GDGameLayerList.size(); cellIndex++) {
                            this.globals.instructions.topDown.grid((GDGameLayer)this.globals.<xsl:value-of select="../name"/>GDGameLayerList.get(cellIndex),<xsl:value-of select="round(PixelSize)"/>,<xsl:value-of select="sum(OffsetX)"/>,<xsl:value-of select="sum(OffsetY)"/>);
                        }
                    </xsl:for-each>
                    <xsl:if test="objects/gdLight">
                        <xsl:variable name="lighting" select="layers[isLightingLayer='true'][1]"/>
                        if (!this.globals.instructions.lights.initialized()) {
                            this.globals.instructions.lights.begin(this.gdUtil.SceneWindowWidth(),this.gdUtil.SceneWindowHeight(),
                                <xsl:value-of select="sum($lighting/ambientLightColorR)"/>,<xsl:value-of select="sum($lighting/ambientLightColorG)"/>,<xsl:value-of select="sum($lighting/ambientLightColorB)"/>);
                            <xsl:for-each select="objects[gdLight]">
                            this.globals.instructions.lights.addLight(this.globals.<xsl:value-of select="name"/>GDGameLayerList,
                                <xsl:value-of select="round(gdLight/radius)"/>,<xsl:value-of select="translate(gdLight/color,';',',')"/>,"<xsl:value-of select="gdLight/texture"/>");
                            </xsl:for-each>
                            <xsl:for-each select="objects[behaviors/type='Lighting::LightObstacleBehavior']">
                                <xsl:variable name="obstacle" select="."/>
                                <xsl:choose>
                                    <xsl:when test="gdObstacleWidth and animations[1]/directions[1]/sprites[1]/customCollisionMask/array">
                                        <xsl:for-each select="animations[1]/directions[1]/sprites[1]/customCollisionMask[count(array)&gt;=3]">
                            this.globals.instructions.lights.addObstacle(this.globals.<xsl:value-of select="$obstacle/name"/>GDGameLayerList,
                                <xsl:value-of select="$obstacle/gdObstacleWidth"/>,<xsl:value-of select="$obstacle/gdObstacleHeight"/>,
                                new double[]{<xsl:for-each select="array"><xsl:value-of select="x"/>,<xsl:value-of select="y"/>,</xsl:for-each>});
                                        </xsl:for-each>
                                    </xsl:when>
                                    <xsl:otherwise>
                            this.globals.instructions.lights.addObstacle(this.globals.<xsl:value-of select="name"/>GDGameLayerList,
                                1,1,new double[]{0,0,1,0,1,1,0,1});
                                    </xsl:otherwise>
                                </xsl:choose>
                            </xsl:for-each>
                            this.globals.instructions.lights.finish();
                        }
                    </xsl:if>
                        this.gdNodes.process();

                        this.gdGlobalsSpecialAnimation.process(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta, this.globals.instructions);

                    //eventsProcess - START
                    <xsl:call-template name="eventsProcess" >
                        <xsl:with-param name="totalRecursions" >
                            <xsl:value-of select="0" />
                        </xsl:with-param>
                    </xsl:call-template>
                    //eventsProcess - END
                    <xsl:for-each select="objects[gdMinimap]">
                        for (int mapIndex=0; mapIndex &lt; this.globals.<xsl:value-of select="name"/>GDGameLayerList.size(); mapIndex++) {
                            final GDGameLayer map = (GDGameLayer)this.globals.<xsl:value-of select="name"/>GDGameLayerList.get(mapIndex);
                            // Baked panel textures use the actual UI rectangle, without sprite rotation padding.
                            map.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="animations[1]/directions[1]/sprites[1]/image"/>");
                            map.beginMap(<xsl:value-of select="gdMinimap/Mode='Follow'"/>,<xsl:value-of select="gdMinimap/Shape='Round'"/>,
                                <xsl:value-of select="gdMinimap/RotateWithCenter='true'"/>,<xsl:value-of select="sum(gdMinimap/Padding)"/>,
                                <xsl:value-of select="sum(gdMinimap/VisibleRange)"/>,<xsl:value-of select="sum(gdMinimap/SweepSpeed)"/>,
                                <xsl:value-of select="sum(gdMinimap/AreaX)"/>,<xsl:value-of select="sum(gdMinimap/AreaY)"/>,
                                <xsl:value-of select="sum(gdMinimap/AreaWidth)"/>,<xsl:value-of select="sum(gdMinimap/AreaHeight)"/>,
                                this.globals.instructions.cameraLeft(""),this.globals.instructions.cameraTop(""),
                                this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                            <xsl:for-each select="../objects[behaviors[type='Minimap::MinimapMarker' and IsCenter='true']]">
                            map.minimap.focus(this.globals.<xsl:value-of select="name"/>GDGameLayerList);
                            </xsl:for-each>
                            <xsl:variable name="categories" select="normalize-space(gdMinimap/Categories)"/>
                            <xsl:for-each select="../objects/behaviors[type='Minimap::MinimapMarker']">
                            <xsl:if test="$categories='' or contains(concat(',',$categories,','),concat(',',Category,','))">
                            map.minimap.mark(this.globals.<xsl:value-of select="../name"/>GDGameLayerList,"<xsl:value-of select="Color"/>","<xsl:value-of select="Shape"/>",
                                <xsl:value-of select="sum(Size)"/>,<xsl:value-of select="ShowOnEdge='true'"/>,<xsl:value-of select="RotateWithObject='true'"/>);
                            </xsl:if>
                            </xsl:for-each>
                            map.minimap.finish();
                        }
                    </xsl:for-each>
                    <xsl:if test="objects/behaviors[type='Physics2::Physics2Behavior'] or /game/objects/behaviors[type='Physics2::Physics2Behavior']">
                        this.globals.instructions.physics().step(this.globals.instructions, this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    </xsl:if>
                    <xsl:for-each select="objects/behaviors">
                        <xsl:variable name="behavior" select="."/>
                        <xsl:variable name="extensionName" select="substring-before(type, '::')"/>
                        <xsl:variable name="behaviorName" select="substring-after(type, '::')"/>
                        <xsl:variable name="definition" select="/game/eventsFunctionsExtensions[name=$extensionName]/eventsBasedBehaviors[name=$behaviorName]"/>
                        <xsl:if test="type='Turret::Turret'">
                        this.globals.instructions.stepTurrets(this.globals.<xsl:value-of select="../name"/>GDGameLayerList,
                            "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="name"/></xsl:call-template>",
                            this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                        </xsl:if>
                        <xsl:variable name="post" select="$definition/eventsFunctions[name='doStepPostEvents']"/>
                        <xsl:if test="$post//actions and (type='FaceForward::FaceForward' or type='AutoTyping::Text_AutoTyping' or type='AdvancedProjectile::AdvancedProjectile' or type='FireBullet::FireBullet' or type='EllipseMovement::EllipseMovement' or type='ScreenWrap::ScreenWrap' or type='StayOnScreen::StayOnScreen' or not($post//actions[type/value!='SetStringVariable'])) and not($post//events[type='BuiltinCommonInstructions::JsCode'])">
                        ((GDExtensionExpression) GDExtensionGDNodes.getInstance().<xsl:value-of select="translate(type, ':', '_')"/>__doStepPostEventsGDNode)
                            .stepBehavior(this.globals.<xsl:value-of select="../name"/>GDGameLayerList, "<xsl:value-of select="name"/>", new String[][] {
                            <xsl:for-each select="$definition/propertyDescriptors">
                                <xsl:variable name="property" select="name"/>
                                <xsl:if test="$behavior/*[name()=$property]">
                                    {"<xsl:value-of select="name"/>", "<xsl:value-of select="type"/>", "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$behavior/*[name()=$property]"/></xsl:call-template>"},
                                </xsl:if>
                            </xsl:for-each>
                            });
                        </xsl:if>
                    </xsl:for-each>
                        <xsl:if test="objects/behaviors/type='PathfindingBehavior::PathfindingBehavior' or /game/objects/behaviors/type='PathfindingBehavior::PathfindingBehavior'">
                        this.globals.instructions.paths.beginFrame();
                        <xsl:for-each select="objects/behaviors[type='PathfindingBehavior::PathfindingObstacleBehavior'] | /game/objects/behaviors[type='PathfindingBehavior::PathfindingObstacleBehavior']">
                        this.globals.instructions.paths.obstacles(this.<xsl:choose><xsl:when test="../../self::game">gameGlobals</xsl:when><xsl:otherwise>globals</xsl:otherwise></xsl:choose>.<xsl:value-of select="../name"/>GDGameLayerList,
                            <xsl:value-of select="not(impassable='false')"/>, <xsl:choose><xsl:when test="cost"><xsl:value-of select="cost"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>);
                        </xsl:for-each>
                        </xsl:if>
                    <xsl:if test="objects/behaviors[type = 'PlatformBehavior::PlatformerObjectBehavior']">
                        this.globals.instructions.platforms.beginFrame();
                        <xsl:for-each select="/game/objects[behaviors/type = 'PlatformBehavior::PlatformBehavior']">
                        this.globals.instructions.platforms.addSurfaces(this.gameGlobals.<xsl:value-of select="name"/>GDGameLayerList);
                        </xsl:for-each>
                        <xsl:for-each select="objects[behaviors/type = 'PlatformBehavior::PlatformBehavior']">
                        <xsl:choose>
                            <xsl:when test="behaviors[platformType='Ladder']">
                                this.globals.instructions.platforms.addLadders(this.globals.<xsl:value-of select="name"/>GDGameLayerList<xsl:if test="platformRectangles">, this.<xsl:value-of select="name"/>SurfaceBounds</xsl:if>);
                            </xsl:when>
                            <xsl:when test="platformRectangles and behaviors[platformType='Jumpthru' or platformType='JumpThru']">
                                this.globals.instructions.platforms.addJumpThroughTiles(this.globals.<xsl:value-of select="name"/>GDGameLayerList, this.<xsl:value-of select="name"/>SurfaceBounds);
                            </xsl:when>
                            <xsl:otherwise>
                        this.globals.instructions.platforms.addSurfaces(this.globals.<xsl:value-of select="name"/>GDGameLayerList<xsl:if test="platformRectangles">, this.<xsl:value-of select="name"/>SurfaceBounds</xsl:if>);
                            </xsl:otherwise>
                        </xsl:choose>
                        </xsl:for-each>
                    </xsl:if>
                    
                    int size;
                    <xsl:for-each select="objects" >
                        <xsl:variable name="typeValue" select="type" />
                        <xsl:variable name="objectName" select="name" />

                        if(<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY) {
                        <xsl:if test="behaviors" >
                        //Behavior - animation
                        //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="type" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each>
                        //if(<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList != null) {
                           final BasicArrayList removeList = new BasicArrayListD();
                           size = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.size();
                           for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                           <xsl:for-each select="behaviors" >
                               //Behavior name=<xsl:value-of select="name" /> as <xsl:value-of select="type" /> extraBorder=<xsl:value-of select="extraBorder" />
                               <xsl:if test="type = 'DestroyOutsideBehavior::DestroyOutside'" >
                               //this.logUtil.putF("Behavior objectName=<xsl:value-of select="$objectName" /> name=<xsl:value-of select="name" /> as <xsl:value-of select="type" /> extraBorder=<xsl:value-of select="extraBorder" />: check", this, this.commonStrings.PROCESS);
                               if(this.globals.destroyOutsideBehavior.process(this.globals.<xsl:value-of select="$objectName" />GDGameLayerList, index, this.globals.graphics,
                                       <xsl:choose><xsl:when test="extraBorder"><xsl:value-of select="extraBorder"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                                       GDGameGlobals.WINDOW_WIDTH, GDGameGlobals.WINDOW_HEIGHT)) {
                                   //this.logUtil.putF("Behavior objectName=<xsl:value-of select="$objectName" /> name=<xsl:value-of select="name" /> as <xsl:value-of select="type" /> extraBorder=<xsl:value-of select="extraBorder" />: remove", this, this.commonStrings.PROCESS);
                                   removeList.add(this.globals.<xsl:value-of select="$objectName" />GDGameLayerList.get(index));
                               }
                               </xsl:if>
                           </xsl:for-each>
                           }
                           
                           GDGameLayer gdGameLayer;
                           for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> removeList.size(); index++) {
                               gdGameLayer = (GDGameLayer) removeList.get(index);
                               //This removes itself from the list
                               gdGameLayer.setDestroyed(true);
                               //this.logUtil.putF("Behavior objectName=<xsl:value-of select="name" /> size=<xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList size: " + <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.size(), this, this.commonStrings.PROCESS);
                           }

                        </xsl:if>
                        <xsl:if test="not(behaviors)" >
                           //Behavior - animation without behaviors
                        </xsl:if>
                        
                           size = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.size();
                           GDGameLayer gameLayer;
                           for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                               // A scene change can clear the layer list during this frame.
                               final BasicArrayList activeLayers = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList;
                               if (index <xsl:text disable-output-escaping="yes">&gt;=</xsl:text> activeLayers.size()) { break; }
                               gameLayer = (GDGameLayer) activeLayers.get(index);
                               gameLayer.sceneLayerVisible = this.globals.instructions.layerVisible(gameLayer.gdObject.gdLayerName);
                               <!-- Prepare glyphs before button effects so a paused menu never paints its whole atlas. -->
                               <xsl:for-each select="gdBitmap">
                               gameLayer.initBitmapText("<xsl:value-of select="atlas"/>","<xsl:value-of select="metrics"/>",
                                       <xsl:value-of select="scale"/>,<xsl:value-of select="wrap"/>,<xsl:value-of select="tint"/>,"<xsl:value-of select="initial"/>");
                               </xsl:for-each>
                               <xsl:if test="type='Sprite' and behaviors[type='ButtonStates::ButtonFSM']">
                                   <xsl:for-each select="behaviors[type='RotationButtonEffect::ButtonAngleTween' or type='ButtonStates::ButtonScaleTween' or type='ButtonStates::ButtonColorTintTween' or type='ButtonStates::ButtonAnimationName' or (type='ButtonStates::ButtonObjectEffectTween' and EffectProperty='brightness') or type='ButtonStates::ButtonObjectEffects'][1]">
                                       <xsl:if test="type='ButtonStates::ButtonAnimationName' or count(../animations/directions/sprites)=1">
                                       this.globals.instructions.updateButton(gameLayer,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="(type)[1]"/></xsl:call-template>","<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="(../animations/directions/sprites/image)[1]"/></xsl:call-template>",
                                            <!-- Some buttons have no sprite for a state. Keep the current animation in that state. -->
                                            "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="(IdleAngle | IdleScale | IdleColorTint | IdleAnimationName[.=../../animations/name] | IdleValue | IdleEffect)[1]"/></xsl:call-template>","<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="(FocusedAngle | FocusedScale | FocusedColorTint | FocusedAnimationName[.=../../animations/name] | FocusedValue | FocusedEffect)[1]"/></xsl:call-template>","<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="(PressedAngle | PressedScale | PressedColorTint | PressedAnimationName[.=../../animations/name] | PressedValue | PressedEffect)[1]"/></xsl:call-template>",
                                            "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="(FadeInEasing | Easing)[1]"/></xsl:call-template>","<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="(FadeOutEasing | Easing)[1]"/></xsl:call-template>",
                                            <xsl:choose><xsl:when test="FadeInDuration or TweenDuration"><xsl:value-of select="round(1000*(FadeInDuration | TweenDuration))"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                                            <xsl:choose><xsl:when test="FadeOutDuration or TweenDuration"><xsl:value-of select="round(1000*(FadeOutDuration | TweenDuration))"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                                            <xsl:choose><xsl:when test="../effects[effectType='Outline']/doubleParameters/thickness"><xsl:value-of select="round(../effects[effectType='Outline']/doubleParameters/thickness)"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                                            "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="(../effects[effectType='Outline']/stringParameters/color)[1]"/></xsl:call-template>",this.gdUtil.MouseX(),this.gdUtil.MouseY());
                                       </xsl:if>
                                   </xsl:for-each>
                               </xsl:if>
                               <xsl:if test="scrollAtlas">
                               this.globals.instructions.updateScroll(gameLayer);
                               </xsl:if>
                               <xsl:for-each select="behaviors[type='ThreeDFlip::ThreeDFlip' and FlippingMethod='Animation']">
                               this.globals.instructions.configureFlip(gameLayer,
                                   "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="FrontAnimation"/></xsl:call-template>",
                                   "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="BackAnimation"/></xsl:call-template>");
                               </xsl:for-each>
                               <xsl:if test="type='TextInput::TextInputObject'">
                               this.globals.instructions.updateInputFocus(gameLayer);
                               </xsl:if>
                               final long layerDelta = this.globals.instructions.layerDelta(gameLayer.gdObject.gdLayerName,
                                       this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                               <xsl:if test="gdSkeleton">
                               GDSkeletalSprite.update(gameLayer,"<xsl:value-of select="gdSkeleton/key"/>",layerDelta);
                               </xsl:if>
                               <xsl:if test="type='ParticleSystem::ParticleEmitter'">
                               if (gameLayer.emitters.length == 0) {
                                   gameLayer.emitters = new GDParticleEmitter[]{new GDParticleEmitter(
                                       (int)(<xsl:choose><xsl:when test="string-length(maxParticleNb) &gt; 0"><xsl:value-of select="maxParticleNb"/></xsl:when><xsl:otherwise>100</xsl:otherwise></xsl:choose>), (int)(<xsl:choose><xsl:when test="string-length(tank) &gt; 0"><xsl:value-of select="tank"/></xsl:when><xsl:otherwise>-1</xsl:otherwise></xsl:choose>), <xsl:choose><xsl:when test="string-length(flow) &gt; 0"><xsl:value-of select="flow"/></xsl:when><xsl:otherwise>-1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="string-length(destroyWhenNoParticles) &gt; 0"><xsl:value-of select="destroyWhenNoParticles"/></xsl:when><xsl:otherwise>false</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="string-length(zoneRadius) &gt; 0"><xsl:value-of select="zoneRadius"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="string-length(emitterAngleA) &gt; 0"><xsl:value-of select="emitterAngleA"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="string-length(emitterAngleB) &gt; 0"><xsl:value-of select="emitterAngleB"/></xsl:when><xsl:otherwise>360</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="string-length(emitterForceMin) &gt; 0"><xsl:value-of select="emitterForceMin"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="string-length(emitterForceMax) &gt; 0"><xsl:value-of select="emitterForceMax"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="string-length(particleLifeTimeMin) &gt; 0"><xsl:value-of select="particleLifeTimeMin"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="string-length(particleLifeTimeMax) &gt; 0"><xsl:value-of select="particleLifeTimeMax"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="string-length(particleGravityX) &gt; 0"><xsl:value-of select="particleGravityX"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="string-length(particleGravityY) &gt; 0"><xsl:value-of select="particleGravityY"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                                       new int[]{(int)(<xsl:choose><xsl:when test="string-length(particleRed1) &gt; 0"><xsl:value-of select="particleRed1"/></xsl:when><xsl:otherwise>255</xsl:otherwise></xsl:choose>), (int)(<xsl:choose><xsl:when test="string-length(particleGreen1) &gt; 0"><xsl:value-of select="particleGreen1"/></xsl:when><xsl:otherwise>255</xsl:otherwise></xsl:choose>), (int)(<xsl:choose><xsl:when test="string-length(particleBlue1) &gt; 0"><xsl:value-of select="particleBlue1"/></xsl:when><xsl:otherwise>255</xsl:otherwise></xsl:choose>), (int)(<xsl:choose><xsl:when test="string-length(particleAlpha1) &gt; 0"><xsl:value-of select="particleAlpha1"/></xsl:when><xsl:otherwise>255</xsl:otherwise></xsl:choose>)},
                                       new int[]{(int)(<xsl:choose><xsl:when test="string-length(particleRed2) &gt; 0"><xsl:value-of select="particleRed2"/></xsl:when><xsl:otherwise>255</xsl:otherwise></xsl:choose>), (int)(<xsl:choose><xsl:when test="string-length(particleGreen2) &gt; 0"><xsl:value-of select="particleGreen2"/></xsl:when><xsl:otherwise>255</xsl:otherwise></xsl:choose>), (int)(<xsl:choose><xsl:when test="string-length(particleBlue2) &gt; 0"><xsl:value-of select="particleBlue2"/></xsl:when><xsl:otherwise>255</xsl:otherwise></xsl:choose>), (int)(<xsl:choose><xsl:when test="string-length(particleAlpha2) &gt; 0"><xsl:value-of select="particleAlpha2"/></xsl:when><xsl:otherwise>255</xsl:otherwise></xsl:choose>)},
                                       <xsl:choose><xsl:when test="string-length(additive) &gt; 0"><xsl:value-of select="additive"/></xsl:when><xsl:otherwise>false</xsl:otherwise></xsl:choose>, <xsl:value-of select="rendererType='Line'"/>,
                                       <xsl:choose><xsl:when test="string-length(rendererParam1) &gt; 0"><xsl:value-of select="rendererParam1"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="string-length(rendererParam2) &gt; 0"><xsl:value-of select="rendererParam2"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="string-length(particleSize1) &gt; 0"><xsl:value-of select="particleSize1"/></xsl:when><xsl:otherwise>100</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="string-length(particleSize2) &gt; 0"><xsl:value-of select="particleSize2"/></xsl:when><xsl:otherwise>100</xsl:otherwise></xsl:choose>,
                                       "<xsl:value-of select="textureParticleName"/>")};
                                   gameLayer.emitters[0].configureRendering(<xsl:value-of select="rendererType='Point'"/>,
                                       <xsl:choose><xsl:when test="particleAngle1"><xsl:value-of select="particleAngle1"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="particleAngle2"><xsl:value-of select="particleAngle2"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>);
                               }
                               if (gameLayer.emitters[0].step(layerDelta)) {
                                   gameLayer.setDestroyed(true);
                                   index--;
                                   size--;
                                   continue;
                               }
                               </xsl:if>
                               <xsl:for-each select="behaviors[starts-with(type,'Flash::')]">
                               this.globals.instructions.updateFlash(gameLayer, "<xsl:value-of select="name"/>", "<xsl:value-of select="substring-after(type,'Flash::')"/>", <xsl:choose><xsl:when test="HalfPeriodTime"><xsl:value-of select="HalfPeriodTime"/></xsl:when><xsl:otherwise>0.1</xsl:otherwise></xsl:choose>, layerDelta);
                               </xsl:for-each>
                               <xsl:if test="type='Sprite' and count(animations/directions/sprites)=1 and behaviors[type='Flash::FlashEffect'] and count(effects)=1">
                               <xsl:for-each select="effects[effectType='Outline' or effectType='Pixelate']">
                               this.globals.instructions.spriteEffect(gameLayer, "<xsl:value-of select="../animations/directions/sprites/image"/>", "<xsl:value-of select="name"/>", "<xsl:value-of select="effectType"/>",
                                   <xsl:choose><xsl:when test="doubleParameters/size"><xsl:value-of select="doubleParameters/size"/></xsl:when><xsl:when test="doubleParameters/thickness"><xsl:value-of select="doubleParameters/thickness"/></xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>,
                                   "<xsl:choose><xsl:when test="stringParameters/color"><xsl:value-of select="stringParameters/color"/></xsl:when><xsl:otherwise>255;255;255</xsl:otherwise></xsl:choose>");
                               </xsl:for-each>
                               </xsl:if>
                               <xsl:if test="behaviors[type='BoidsMovement::BoidsMovement'] and ../events//actions[starts-with(type/value,'BoidsMovement::BoidsMovement::')]">
                                   if (index==0) {
                                       for (int member=0;member&lt;this.globals.<xsl:value-of select="name"/>GDGameLayerList.size();member++) {
                                           final GDGameLayer bird=(GDGameLayer)this.globals.<xsl:value-of select="name"/>GDGameLayerList.get(member);
                                           if (this.globals.instructions.flock.needsConfiguration(bird)) {
                                               <xsl:for-each select="behaviors[type='BoidsMovement::BoidsMovement']/*[self::MaxSpeed or self::MaxAcceleration or self::SeparationRadius or self::AlignmentRadius or self::CohesionRadius or self::SeparationWeight or self::AlignmentWeight or self::CohesionWeight]">
                                               this.globals.instructions.flock.initial(bird,"<xsl:value-of select="name()"/>",<xsl:value-of select="number(.)"/>);
                                               </xsl:for-each>
                                           }
                                       }
                                       this.globals.instructions.flock.step(this.globals.<xsl:value-of select="name"/>GDGameLayerList,
                                           this.globals.instructions.frameIndex(),layerDelta,<xsl:value-of select="not(behaviors[type='BoidsMovement::BoidsMovement']/ShouldRotate='false')"/>);
                                   }
                                   <xsl:if test="count(animations/directions/sprites)=1">
                                       gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="animations/directions/sprites/image"/>");
                                   </xsl:if>
                               </xsl:if>
                               <xsl:variable name="curvePath" select="behaviors[type='CurvedMovement::SpeedPathMovement'] and ../events//actions[type/value='CurvedMovement::SpeedPathMovement::SetPath']"/>
                               <xsl:variable name="tilePush" select="../objects[bakedTileMap='true'] and ../events//whileConditions[type/value='CollisionNP' and parameters[2]=ancestor::layouts[1]/objectsGroups/name]"/>
                               <xsl:if test="$curvePath or $tilePush or ../events//actions[type/value='SnapToGrid::SnapObjectToVirtualGrid'] or
                                             (../events//conditions[type/value='RepeatEveryXSeconds::Repeat'] and animations/directions/sprites/originPoint[x!=0 or y!=0])">
                                   <xsl:if test="$curvePath">this.globals.instructions.curves.step(gameLayer,layerDelta);</xsl:if>
                                   <xsl:if test="type='Sprite' and (count(animations)&gt;1 or ($tilePush and animations)) and not(animations[count(directions/sprites)!=1])">
                                       switch (gameLayer.gdObject.animation) {
                                           <xsl:for-each select="animations">
                                           case <xsl:value-of select="position()-1"/>:
                                               gameLayer.pathFrame(this.globals.instructions.worldImage("<xsl:value-of select="directions/sprites/image"/>"),
                                                   <xsl:choose><xsl:when test="directions/sprites/originPoint/x"><xsl:value-of select="directions/sprites/originPoint/x"/>, <xsl:value-of select="directions/sprites/originPoint/y"/></xsl:when><xsl:otherwise>0,0</xsl:otherwise></xsl:choose>);
                                               break;
                                           </xsl:for-each>
                                       }
                                   </xsl:if>
                               </xsl:if>
                               <xsl:if test="type='Sprite' and count(animations/directions/sprites)=1 and (gdObstacleWidth or ../objects/behaviors[type='RectangleMovement::RectangleMovement'])">
                                   <xsl:variable name="sprite" select="animations/directions/sprites"/>
                                   <xsl:choose>
                                       <xsl:when test="$sprite/originPoint/x!=0 or $sprite/originPoint/y!=0">
                                           gameLayer.pathFrame(this.globals.instructions.worldImage("<xsl:value-of select="$sprite/image"/>"),<xsl:value-of select="$sprite/originPoint/x"/>,<xsl:value-of select="$sprite/originPoint/y"/>);
                                       </xsl:when>
                                       <xsl:otherwise>gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="$sprite/image"/>");</xsl:otherwise>
                                   </xsl:choose>
                               </xsl:if>
                               <xsl:if test="behaviors[type='RectangleMovement::RectangleMovement']">
                                   gameLayer.rectanglePath.step(gameLayer,layerDelta);
                               </xsl:if>
                               if (layerDelta != 0 || (this.globals.instructions.timeScale == 1 <xsl:text disable-output-escaping="yes">&amp;&amp;</xsl:text> this.globals.instructions.layerTimeScale.isEmpty())) {
                                   <xsl:if test="/game//actions/type/value='ZoomCamera' or /game//actions/type/value='FollowObjectsWithCamera::FollowMultipleObjectsWithCamera' or /game//actions/type/value='FollowObjectsWithCamera::FollowObjectsWithCamera' or /game//actions/type/value='RoomBasedCameraMovement::MoveCameraToActiveRoom'">
                                   gameLayer.viewZoom = this.globals.instructions.cameraZoom(gameLayer.gdObject.gdLayerName);
                                   </xsl:if>
                                   <xsl:variable name="tintTargets" select="../events//actions[type/value='ChangeColor']/parameters[1] | /game/externalEvents[associatedLayout=current()/../name]//actions[type/value='ChangeColor']/parameters[1]"/>
                                   <xsl:if test="type='Sprite' and (count(animations/directions/sprites)=1 and name=../events//actions[type/value='SetAngle' and parameters[contains(.,'DeviceSensors::')]]/parameters[1])">
                                       gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="animations/directions/sprites/image"/>");
                                   </xsl:if>
                                   <xsl:variable name="orbitSurfaces" select="../events//actions[type/value='PutAroundObject']/parameters[1]"/>
                                   <xsl:variable name="orbitBounces" select="../events//actions[type/value='Bounce::Bounce::BounceOff' and parameters[3]=$orbitSurfaces]"/>
                                   <xsl:if test="name=$orbitBounces/parameters[3] and name=../events//actions[type/value='SetAngle']/parameters[1]">
                                       gameLayer.gdObject.orbitSurface = true;
                                   </xsl:if>
                                   <xsl:if test="type='Sprite' and count(animations/directions/sprites)=1 and (name=$orbitBounces/parameters[1] or name=$orbitBounces/parameters[3])">
                                       gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="animations/directions/sprites/image"/>");
                                   </xsl:if>
                                   <xsl:variable name="tintGroups" select="(../objectsGroups | /game/objectsGroups)[name=$tintTargets]/objects/name"/>
                                   <xsl:if test="gdStaticSprite='true' and count(animations/directions/sprites)=1 and ../events//actions[type/value='ChangeScaleWidth']/parameters[1]=name">
                                       gameLayer.pathFrame(this.globals.instructions.worldImage("<xsl:value-of select="animations/directions/sprites/image"/>"),0,0);
                                   </xsl:if>
                                   <xsl:if test="type='Sprite' and count(animations/directions/sprites)=1 and (name=$tintTargets or name=$tintGroups or ../objects/behaviors[type='SmoothCamera::SmoothCamera' or type='MagneticEffect::MagneticEffect'] or behaviors[type='DraggablePhysics::DraggablePhysics'] or (../objects[bakedTileMap='true'] and not(fixedPanelSize)) or behaviors[type='FaceForward::FaceForward'] or (behaviors[type='PlatformBehavior::PlatformerObjectBehavior'] and ../events//actions[type/value='CenterCameraOnObject']) or name=../events//actions[type/value='TourneVersPos' or type/value='TourneVers']/parameters[1]) and not(gdBitmap)">
                                   gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="animations/directions/sprites/image"/>");
                                   <xsl:if test="name=../events//actions[type/value='TourneVers']/parameters[1] and animations/directions/sprites[centerPoint/automatic='false' and centerPoint/x=originPoint/x and centerPoint/y=originPoint/y]">
                                   gameLayer.gdObject.rotateAboutOrigin(<xsl:value-of select="animations/directions/sprites/originPoint/x"/>, <xsl:value-of select="animations/directions/sprites/originPoint/y"/>);
                                   gameLayer.pathFrame(gameLayer.worldImage, gameLayer.gdObject.boxOriginX, gameLayer.gdObject.boxOriginY);
                                   </xsl:if>
                                   </xsl:if>
                                   <!-- Keep a linked single-frame overlay aligned with its owner's origin. -->
                                   <xsl:variable name="overlayLink" select="../events//conditions[type/value='LinkedObjects::PickObjectsLinkedTo' and parameters[2]=current()/name and ../actions[type/value='SetXY' and parameters[1]=current()/name]][1]"/>
                                   <xsl:if test="$overlayLink and type='Sprite' and count(animations/directions/sprites)=1 and ../events//actions[type/value='Opacity' and parameters[1]=current()/name]">
                                       <xsl:variable name="ownerOrigin" select="../objects[name=$overlayLink/parameters[3]]/animations[1]/directions[1]/sprites[1]/originPoint"/>
                                       <xsl:variable name="origin" select="animations/directions/sprites/originPoint"/>
                                       <xsl:if test="$ownerOrigin/x and $ownerOrigin/y and $origin/x and $origin/y">
                                   gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="animations/directions/sprites/image"/>");
                                   gameLayer.tiledImage = true;
                                   gameLayer.viewOriginX = <xsl:value-of select="round($origin/x - $ownerOrigin/x)"/>;
                                   gameLayer.viewOriginY = <xsl:value-of select="round($origin/y - $ownerOrigin/y)"/>;
                                       </xsl:if>
                                   </xsl:if>
                                   <xsl:if test="type='Sprite' and animations and not(animations[count(directions/sprites)!=1]) and ((../gdNavigation and count(animations)>1) or ../events//actions[type/value='FollowObjectsWithCamera::FollowMultipleObjectsWithCamera'] or
                                           (behaviors[type='Physics2::Physics2Behavior'] and ../events//actions[type/value='FollowObjectsWithCamera::FollowObjectsWithCamera']) or
                                           name=../events//actions[type/value='RoomBasedCameraMovement::MoveCameraToActiveRoom']/parameters[3] or
                                           gdDialog or
                                           (barMaximum and name=../events//actions[type/value='PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue']/parameters[1]) or
                                           (../events//actions[type/value='Tween::TweenBehavior::AddObjectVariableTween3'] and
                                             (behaviors[type='DraggableBehavior::Draggable'] or name=../instances[numberProperties[name='animation']]/name or name=../events//actions[type/value='Tween::TweenBehavior::AddObjectVariableTween3']/parameters[1])) or
                                           (behaviors[type='DraggableBehavior::Draggable'] and name=../events//conditions[type/value='DraggableBehavior::Dropped']/parameters[1] and name=../events//actions[type/value='AnimatableCapability::AnimatableBehavior::SetName']/parameters[1]) or
                                           (variables[type='array'] and name=../events//actions[type/value='ArrayTools::ObjectShuffle']/parameters[2]) or
                                       (count(animations)>1 and not(behaviors) and name=../events//actions[type/value='Create']/parameters[2] and name=../events//actions[type/value='SetAnimationName']/parameters[1]) or
                                           (count(animations)>1 and not(gdBitmap) and name=../events//actions[type/value='Opacity']/parameters[1]))">
                                   switch (gameLayer.gdObject.animation) {
                                       <xsl:for-each select="animations">
                                       case <xsl:value-of select="position()-1"/>:
                                           gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="directions/sprites/image"/>");
                                           break;
                                       </xsl:for-each>
                                   }
                                   </xsl:if>
                                   <xsl:if test="type='PanelSpriteObject::PanelSprite' and string-length(texture)>0">
                                   gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="texture"/>");
                                   gameLayer.configurePanel(<xsl:choose><xsl:when test="leftMargin"><xsl:value-of select="leftMargin"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="topMargin"><xsl:value-of select="topMargin"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="rightMargin"><xsl:value-of select="rightMargin"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="bottomMargin"><xsl:value-of select="bottomMargin"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="tiled"><xsl:value-of select="tiled"/></xsl:when><xsl:otherwise>false</xsl:otherwise></xsl:choose>);
                                   </xsl:if>
                                   <xsl:if test="type='Sprite' and animations and not(animations[count(directions/sprites)!=1]) and
                                           (gdChoices or name=../objectsGroups[name=../events//actions[type/value='ScalableCapability::ScalableBehavior::SetValue']/parameters[1]]/objects/name
                                            or (../events//actions[type/value='RTSUnitSelection::RTSUnitSelection'] and not(name=../events//actions[type/value='RTSUnitSelection::RTSUnitSelection']/parameters[2])))">
                                   switch (gameLayer.gdObject.animation) {
                                       <xsl:for-each select="animations">
                                       case <xsl:value-of select="position()-1"/>:
                                           gameLayer.pathFrame(this.globals.instructions.worldImage("<xsl:value-of select="directions/sprites/image"/>"),
                                               <xsl:value-of select="sum(directions/sprites/originPoint/x)"/>,<xsl:value-of select="sum(directions/sprites/originPoint/y)"/>);
                                           <xsl:for-each select="directions/sprites[hasCustomCollisionMask='true' and count(customCollisionMask)=1]/customCollisionMask[count(array)=4]">
                                               <xsl:if test="(array[1]/x=array[2]/x and array[2]/y=array[3]/y and array[3]/x=array[4]/x and array[4]/y=array[1]/y) or
                                                       (array[1]/y=array[2]/y and array[2]/x=array[3]/x and array[3]/y=array[4]/y and array[4]/x=array[1]/x)">
                                           gameLayer.pathBox(<xsl:value-of select="round(array[1]/x)"/>,<xsl:value-of select="round(array[1]/y)"/>,<xsl:value-of select="round(array[3]/x)"/>,<xsl:value-of select="round(array[3]/y)"/>);
                                               </xsl:if>
                                           </xsl:for-each>
                                           break;
                                       </xsl:for-each>
                                   }
                                   </xsl:if>
                                   <!-- Rotate attached box sprites about the same center as their physics bodies.
                                        The normal frame-sized rotation buffer clips the ends of long walls. -->
                                   <xsl:if test="type='Sprite' and count(animations/directions/sprites)=1 and not(effects)
                                                 and animations/directions/sprites/centerPoint/automatic='true'
                                                 and behaviors[type='Physics2::Physics2Behavior' and bodyType='Kinematic' and shape='Box']
                                                 and behaviors[type='Sticker::Sticker' and not(OnlyFollowPosition='true')]">
                                   gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="animations/directions/sprites/image"/>");
                                   </xsl:if>
                                   <xsl:if test="type='Sprite' and count(animations/directions/sprites)=1 and name=../events//actions[type/value='RTSUnitSelection::RTSUnitSelection']/parameters[2]">
                                       <xsl:for-each select="effects[effectType='Outline'][1]">
                                   this.globals.instructions.spriteEffect(gameLayer,"<xsl:value-of select="../animations/directions/sprites/image"/>","<xsl:value-of select="name"/>","Outline",<xsl:value-of select="sum(doubleParameters/thickness)"/>,"<xsl:value-of select="stringParameters/color"/>");
                                       </xsl:for-each>
                                       <xsl:if test="not(effects[effectType='Outline'])">
                                   gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="animations/directions/sprites/image"/>");
                                       </xsl:if>
                                   gameLayer.pathFrame(gameLayer.worldImage,<xsl:value-of select="sum(animations/directions/sprites/originPoint/x)"/>,<xsl:value-of select="sum(animations/directions/sprites/originPoint/y)"/>);
                                   </xsl:if>
                                   <xsl:if test="gdWorldMap='true' or (type='Sprite' and count(animations/directions/sprites)=1 and ../events//actions[type/value='RenderToSprite::RenderScene'] and (behaviors[type='BehaviorRemapper::RemapForPlatformer'] or name=../events//actions[type/value='RenderToSprite::RenderScene']/parameters[2]))">
                                   gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="animations/directions/sprites/image"/>");
                                   gameLayer.viewOriginX = this.globals.instructions.cameraLeft(gameLayer.gdObject.gdLayerName);
                                   gameLayer.viewOriginY = this.globals.instructions.cameraTop(gameLayer.gdObject.gdLayerName);
                                   </xsl:if>
                                   <xsl:if test="../objects[gdGrid] and not(gdGrid) and type='Sprite' and count(animations/directions/sprites)=1">
                                   gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="animations/directions/sprites/image"/>");
                                   </xsl:if>
                                   <xsl:if test="gdTiled">
                                   gameLayer.tiledScene.update(gameLayer.worldImage[0],layerDelta);
                                   </xsl:if>
                                   <xsl:if test="type='TiledSpriteObject::TiledSprite' and string-length(texture)>0">
                                   gameLayer.tiledImage = true;
                                   <xsl:if test="width &gt; 0 and height &gt; 0">
                                   if (gameLayer.gdObject.width&lt;1 || gameLayer.gdObject.height&lt;1) {
                                       gameLayer.gdObject.width = <xsl:value-of select="round(width)"/>;
                                       gameLayer.gdObject.height = <xsl:value-of select="round(height)"/>;
                                   }
                                   </xsl:if>
                                   <xsl:if test="gdUnitWidth">
                                   gameLayer.configureUnits(<xsl:value-of select="gdUnitWidth"/>, <xsl:value-of select="width"/>, <xsl:value-of select="height"/>);
                                   </xsl:if>
                                   gameLayer.worldImage = this.globals.instructions.worldImage("<xsl:value-of select="texture"/>");
                                   </xsl:if>
                                   <xsl:if test="gdToggle">
                                   this.globals.instructions.updateSwitch(gameLayer,<xsl:value-of select="gdToggle='true'"/>);
                                   </xsl:if>
                                   <xsl:if test="type='PrimitiveDrawing::Drawer' and ../events//actions[type/value='PrimitiveDrawing::Rectangle' and parameters[1]=current()/name] and (../events//actions[type/value='FollowObjectsWithCamera::FollowMultipleObjectsWithCamera'] or ../objects/behaviors[type='RectangleMovement::RectangleMovement']) and outlineColor/r">
                                   gameLayer.control().outline = <xsl:value-of select="outlineColor/r*65536 + outlineColor/g*256 + outlineColor/b"/>;
                                   </xsl:if>
                                   gameLayer.process(layerDelta);
                                   <xsl:if test="animations and count(animations)=count(animations/directions/sprites) and ancestor::layouts[1]//conditions[type/value='AnimatableCapability::AnimatableBehavior::HasAnimationEnded']">
                                   switch (gameLayer.gdObject.animation) {
                                       <xsl:for-each select="animations">
                                       case <xsl:value-of select="position()-1"/>: gameLayer.advanceSingleFrame(layerDelta,<xsl:choose><xsl:when test="directions/looping='true'">-1</xsl:when><xsl:when test="number(directions/timeBetweenFrames) &gt; 0"><xsl:value-of select="round(number(directions/timeBetweenFrames)*1000)"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>); break;
                                       </xsl:for-each>
                                   }
                                   </xsl:if>
                                   <xsl:for-each select="behaviors[type='TopDownMovementBehavior::TopDownMovementBehavior' and (not(viewpoint) or viewpoint='TopDown' or viewpoint='PixelIsometry')]">
                                   <xsl:if test="viewpoint='PixelIsometry'">
                                   this.globals.instructions.topDown.usePixelIsometry(gameLayer);
                                   </xsl:if>
                                   if (this.globals.instructions.topDown.active(gameLayer,this.globals.instructions,"<xsl:value-of select="name"/>")) {
                                   <xsl:for-each select="../behaviors[type='BehaviorRemapper::RemapForTopdown' and Topdown=current()/name]">
                                   this.globals.instructions.topDown.remappedControls(gameLayer, this.globals.instructions,
                                           "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="name"/></xsl:call-template>",
                                           "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="Up"/></xsl:call-template>",
                                           "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="Left"/></xsl:call-template>",
                                           "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="Down"/></xsl:call-template>",
                                           "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="Right"/></xsl:call-template>");
                                   </xsl:for-each>
                                   this.globals.instructions.topDown.step(gameLayer,this.globals.instructions,layerDelta,
                                           <xsl:value-of select="not(ignoreDefaultControls='true')"/>,<xsl:value-of select="not(allowDiagonals='false')"/>,
                                           <xsl:choose><xsl:when test="maxSpeed"><xsl:value-of select="maxSpeed"/></xsl:when><xsl:otherwise>200</xsl:otherwise></xsl:choose>,
                                           <xsl:choose><xsl:when test="acceleration"><xsl:value-of select="acceleration"/></xsl:when><xsl:otherwise>400</xsl:otherwise></xsl:choose>,
                                           <xsl:choose><xsl:when test="deceleration"><xsl:value-of select="deceleration"/></xsl:when><xsl:otherwise>800</xsl:otherwise></xsl:choose>,
                                           <xsl:choose><xsl:when test="rotateObject"><xsl:value-of select="rotateObject"/></xsl:when><xsl:otherwise>true</xsl:otherwise></xsl:choose>,
                                           <xsl:choose><xsl:when test="angularMaxSpeed"><xsl:value-of select="angularMaxSpeed"/></xsl:when><xsl:otherwise>180</xsl:otherwise></xsl:choose>,
                                           <xsl:choose><xsl:when test="angleOffset"><xsl:value-of select="angleOffset"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                                           <xsl:choose><xsl:when test="movementAngleOffset"><xsl:value-of select="movementAngleOffset"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>);
                                   }
                                   </xsl:for-each>
                                   <xsl:for-each select="behaviors[type='TopDownMovementAnimator::TopDownMovementAnimator' and DirectionCount &gt; 0 and AnimationName]">
                                   this.globals.instructions.topDown.animateDirection(gameLayer,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="AnimationName"/></xsl:call-template>",<xsl:value-of select="DirectionCount"/>,<xsl:value-of select="sum(AngleOffset)"/>);
                                   </xsl:for-each>
                                   <xsl:if test="behaviors[type='YSort::YSort']">
                                   this.globals.instructions.sortByY(gameLayer);
                                   <xsl:if test="count(animations/directions/sprites)=1 and ../objects/behaviors[type='PixelPerfectMovement::PixelPerfectTopDownMovement']">
                                       <xsl:variable name="tile" select="animations/directions/sprites"/>
                                       gameLayer.pathFrame(this.globals.instructions.worldImage("<xsl:value-of select="$tile/image"/>"),<xsl:value-of select="sum($tile/originPoint/x)"/>,<xsl:value-of select="sum($tile/originPoint/y)"/>);
                                   </xsl:if>
                                   </xsl:if>
                                   <xsl:for-each select="behaviors[type='NavMeshPathfinding::NavMeshCharacterBehavior' and ../../gdNavigation]">
                                   <xsl:variable name="animator" select="../behaviors[type='NavMeshCharacterAnimator::NavMeshCharacterAnimator' and NavMeshCharacter=current()/name]"/>
                                   this.globals.instructions.navigation.stepNavigation(gameLayer,this.globals.instructions,
                                       "<xsl:value-of select="name"/>",layerDelta,<xsl:value-of select="sum(maxSpeed)"/>,<xsl:value-of select="sum(acceleration)"/>,
                                       <xsl:value-of select="rotateObject='true'"/>,<xsl:value-of select="sum(angularMaxSpeed)"/>,<xsl:value-of select="sum(angleOffset)"/>,
                                       "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$animator/AnimationName"/></xsl:call-template>",
                                       <xsl:value-of select="sum($animator/DirectionCount)"/>,<xsl:value-of select="sum($animator/AngleOffset)"/>);
                                   </xsl:for-each>
                                   <xsl:for-each select="behaviors[type='PathfindingBehavior::PathfindingBehavior']">
                                   this.globals.instructions.paths.step(gameLayer,layerDelta,
                                       <xsl:choose><xsl:when test="cellWidth"><xsl:value-of select="cellWidth"/></xsl:when><xsl:otherwise>20</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="cellHeight"><xsl:value-of select="cellHeight"/></xsl:when><xsl:otherwise>20</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="allowDiagonals"><xsl:value-of select="allowDiagonals"/></xsl:when><xsl:otherwise>true</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="maxSpeed"><xsl:value-of select="maxSpeed"/></xsl:when><xsl:otherwise>200</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="acceleration"><xsl:value-of select="acceleration"/></xsl:when><xsl:otherwise>400</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="rotateObject"><xsl:value-of select="rotateObject"/></xsl:when><xsl:otherwise>true</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="angularMaxSpeed"><xsl:value-of select="angularMaxSpeed"/></xsl:when><xsl:otherwise>180</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="angleOffset"><xsl:value-of select="angleOffset"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="extraBorder"><xsl:value-of select="extraBorder"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="gridOffsetX"><xsl:value-of select="gridOffsetX"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                                       <xsl:choose><xsl:when test="gridOffsetY"><xsl:value-of select="gridOffsetY"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>);
                                   </xsl:for-each>
                                   <xsl:for-each select="behaviors[type='HedgehogPlatformer::HedgehogCharacter' and CollisionLayer=../../objects[gdSlopeEdges]/gdSlopeLayer]">
                                   <xsl:variable name="ground" select="../../objects[gdSlopeLayer=current()/CollisionLayer][1]/name"/>
                                   this.globals.instructions.hedgehog.step(gameLayer,this.globals.instructions,this.<xsl:value-of select="$ground"/>Ground,
                                       layerDelta,"<xsl:value-of select="name"/>",<xsl:value-of select="IsDefaultControlsEnabled='true'"/>,
                                       <xsl:value-of select="sum(Gravity)"/>,<xsl:value-of select="sum(JumpSpeed)"/>,<xsl:value-of select="sum(MaxSpeed)"/>,
                                       <xsl:value-of select="sum(MaxFallingSpeed)"/>,<xsl:value-of select="sum(GroundAcceleration)"/>,<xsl:value-of select="sum(AirAcceleration)"/>,
                                       <xsl:value-of select="sum(Friction)"/>,<xsl:value-of select="sum(Deceleration)"/>,<xsl:value-of select="sum(JumpHeightReducer)"/>,
                                       gameLayer.gdObject.height - <xsl:value-of select="sum(../animations[1]/directions[1]/sprites[1]/originPoint/y)"/>,
                                       gameLayer.gdObject.width * 0.5);
                                   </xsl:for-each>
                                   <xsl:for-each select="behaviors[type = 'PlatformBehavior::PlatformerObjectBehavior']">
                                   <xsl:if test="../animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true' and originPoint/y &gt; 0 and customCollisionMask/array/y=originPoint/y and not(customCollisionMask/array/y &gt; originPoint/y)]">
                                   this.globals.instructions.platforms.markFootOrigin(gameLayer);
                                   </xsl:if>
                                   <xsl:choose>
                                       <xsl:when test="../behaviors[type='BehaviorRemapper::RemapForPlatformer']">
                                   this.globals.instructions.platforms.remappedControls(gameLayer, this.globals.instructions,<xsl:value-of select="not(ignoreDefaultControls='true')"/>);
                                       </xsl:when>
                                       <xsl:when test="not(ignoreDefaultControls='true')">
                                   this.globals.instructions.platforms.defaultControls(gameLayer, this.globals.instructions);
                                       </xsl:when>
                                   </xsl:choose>
                                   <xsl:for-each select="../behaviors[type='SpriteMultitouchJoystick::PlatformerMultitouchMapper' and Property=current()/name]">
                                       <xsl:variable name="controller" select="ControllerIdentifier"/>
                                       <xsl:variable name="stickId" select="JoystickIdentifier"/>
                                       <xsl:variable name="jumpId" select="JumpButton"/>
                                       <xsl:variable name="sticks" select="../../objects[type='SpriteMultitouchJoystick::SpriteMultitouchJoystick' and (content/ControllerIdentifier=$controller or (not(content/ControllerIdentifier) and $controller=1)) and (content/JoystickIdentifier=$stickId or (not(content/JoystickIdentifier) and $stickId='Primary'))]"/>
                                       <xsl:variable name="buttons" select="../../objects[behaviors[type='SpriteMultitouchJoystick::MultitouchButton' and ControllerIdentifier=$controller and ButtonIdentifier=$jumpId]]"/>
                                       <xsl:if test="count($sticks)=1 and count($buttons)=1">
                                   this.globals.instructions.platforms.touchControls(gameLayer, this.globals.instructions, "<xsl:value-of select="name"/>",
                                           this.globals.<xsl:value-of select="$sticks/name"/>GDGameLayerList, this.globals.<xsl:value-of select="$buttons/name"/>GDGameLayerList);
                                       </xsl:if>
                                   </xsl:for-each>
                                   <xsl:if test="number(jumpSustainTime) &gt; 0">
                                   this.globals.instructions.platforms.setJumpSustain(gameLayer,<xsl:value-of select="number(jumpSustainTime)"/>);
                                   </xsl:if>
                                   <xsl:for-each select="../behaviors[type = 'AdvancedJump::AdvancedJump' and PlatformerBehavior = current()/name]">
                                   this.globals.instructions.platforms.coyoteTime(gameLayer, <xsl:choose><xsl:when test="CoyoteTimeFrameDuration"><xsl:value-of select="CoyoteTimeFrameDuration"/></xsl:when><xsl:when test="CoyoteTime"><xsl:value-of select="CoyoteTime"/></xsl:when><xsl:otherwise>0.1</xsl:otherwise></xsl:choose>);
                                   </xsl:for-each>
                                   <xsl:for-each select="../behaviors[type='AdvancedJump::DiveDash' and PlatformerCharacter=current()/name and DiveInitialFallingSpeed and DiveGravity and DiveMaxFallingSpeed]">
                                   this.globals.instructions.platforms.configureDive(gameLayer,
                                           <xsl:value-of select="DiveInitialFallingSpeed"/> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                                           <xsl:value-of select="DiveGravity"/> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                                           <xsl:value-of select="DiveMaxFallingSpeed"/> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale);
                                   </xsl:for-each>
                                   <xsl:for-each select="../behaviors[type='AdvancedJump::HorizontalDash' and PlatformerCharacter=current()/name and DashInitialSpeed and DashSustainAcceleration and DashSustainSpeedMax and DashSustainGravity and DashSustainDurationMin and DashSustainDurationMax]">
                                   this.globals.instructions.platforms.configureDash(gameLayer,
                                           <xsl:value-of select="DashInitialSpeed"/> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                                           <xsl:value-of select="DashSustainAcceleration"/> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                                           <xsl:value-of select="DashSustainSpeedMax"/> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                                           <xsl:value-of select="DashSustainGravity"/> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                                           <xsl:value-of select="DashSustainDurationMin"/>,
                                           <xsl:value-of select="DashSustainDurationMax"/>);
                                   </xsl:for-each>
                                   this.globals.instructions.platforms.step(gameLayer, layerDelta,
                <xsl:choose><xsl:when test="gravity"><xsl:value-of select="gravity"/></xsl:when><xsl:otherwise>1000</xsl:otherwise></xsl:choose> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                <xsl:choose><xsl:when test="maxFallingSpeed"><xsl:value-of select="maxFallingSpeed"/></xsl:when><xsl:otherwise>700</xsl:otherwise></xsl:choose> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                <xsl:choose><xsl:when test="jumpSpeed"><xsl:value-of select="jumpSpeed"/></xsl:when><xsl:otherwise>600</xsl:otherwise></xsl:choose> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                <xsl:choose><xsl:when test="maxSpeed"><xsl:value-of select="maxSpeed"/></xsl:when><xsl:otherwise>250</xsl:otherwise></xsl:choose> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                <xsl:choose><xsl:when test="acceleration"><xsl:value-of select="acceleration"/></xsl:when><xsl:otherwise>1500</xsl:otherwise></xsl:choose> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale,
                <xsl:choose><xsl:when test="deceleration"><xsl:value-of select="deceleration"/></xsl:when><xsl:otherwise>1500</xsl:otherwise></xsl:choose> * GD<xsl:value-of select="$layoutIndex"/>LayoutUtil.getInstance().scale);
                                   </xsl:for-each>
                                   gameLayer.animate(layerDelta);
                               }
                           }
                           <xsl:if test="type='Sprite' and behaviors[type='ButtonStates::ButtonFSM'] and count(animations[string-length(name)&gt;0])&gt;1 and not(animations[count(directions/sprites)!=1]) and count(../instances[name=current()/name])&gt;1">
                           GDCameraProjection.getInstance().labelButtons(<xsl:call-template name="globals"><xsl:with-param name="name" select="name"/></xsl:call-template>.<xsl:value-of select="name"/>GDGameLayerList);
                           </xsl:if>

                        }
                    </xsl:for-each>
                    <xsl:for-each select="objects/behaviors[type='SmoothCamera::SmoothCamera' and not(IsCalledManually='true')]">
                        this.globals.instructions.follow(this.globals.<xsl:value-of select="../name"/>GDGameLayerList,
                            this.gdUtil.SceneWindowWidth()/2,this.gdUtil.SceneWindowHeight()/2,this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta,
                            <xsl:value-of select="not(FollowOnX='false')"/>,<xsl:value-of select="not(FollowOnY='false')"/>,
                            <xsl:choose><xsl:when test="CameraOffsetX"><xsl:value-of select="CameraOffsetX"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="CameraOffsetY"><xsl:value-of select="CameraOffsetY"/></xsl:when><xsl:otherwise>0</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="LeftwardSpeed"><xsl:value-of select="LeftwardSpeed"/></xsl:when><xsl:otherwise>0.99</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="RightwardSpeed"><xsl:value-of select="RightwardSpeed"/></xsl:when><xsl:otherwise>0.99</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="UpwardSpeed"><xsl:value-of select="UpwardSpeed"/></xsl:when><xsl:otherwise>0.99</xsl:otherwise></xsl:choose>,
                            <xsl:choose><xsl:when test="DownwardSpeed"><xsl:value-of select="DownwardSpeed"/></xsl:when><xsl:otherwise>0.99</xsl:otherwise></xsl:choose>);
                    </xsl:for-each>

                        } catch(Exception e) {
                            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
                        } finally {
                            this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime = this.gameTickTimeDelayHelper.startTime <xsl:text disable-output-escaping="yes">&gt;</xsl:text> 0L
                                    ? this.gameTickTimeDelayHelper.startTime : System.currentTimeMillis();
                            this.globals.instructions.finishFrame();
                        }
                        
                    }

                    public void paint(Graphics graphics, int x, int y)
                    {
                        //gdNodeStatsFactory.reset();

                    <xsl:call-template name="paintDebugButtons" >
                        <xsl:with-param name="caller" >paint</xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsAsString" >
                            <xsl:value-of select="$objectsAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" >
                            <xsl:value-of select="$createdObjectsAsString" />
                        </xsl:with-param>

                    </xsl:call-template>

                    //instances - START - layout
                    <xsl:for-each select="instances" >
                        <xsl:variable name="textObjectTextName" >TextObject::Text:<xsl:value-of select="name" /></xsl:variable>
                        <xsl:if test="name=../objects[type='TextObject::Text']/name or name=/game/objects[type='TextObject::Text']/name" >
                        //TextObject::Text instance - layout
                        this.textObjectText<xsl:value-of select="position()" />(x, y);
                        </xsl:if>
                    </xsl:for-each>
                    //instances - END - layout

                        //gdNodeStatsFactory.log(stringBuilder, this);
                    }

                    //instances - START - layout
                    <xsl:for-each select="instances" >
                        <xsl:variable name="textObjectTextName" >TextObject::Text:<xsl:value-of select="name" /></xsl:variable>
                        <xsl:if test="name=../objects[type='TextObject::Text']/name or name=/game/objects[type='TextObject::Text']/name" >
                        //TextObject::Text instance - layout
                        private void textObjectText<xsl:value-of select="position()" />(final int x, final int y) {
                            final int <xsl:value-of select="name" />Size = <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />RectangleList.size();
                            if(<xsl:value-of select="name" />Size != 0) {
 
                            <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="name" /></xsl:variable>
    
                                final GDGameLayer <xsl:value-of select="name" />GDGameLayer = (GDGameLayer) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />GDGameLayerList.get(0);
                                final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="name" />GDobject = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="name" />GDGameLayer.gdObject;
                                final int <xsl:value-of select="name" />X = x + <xsl:value-of select="name" />GDobject.xP;
                                final int <xsl:value-of select="name" />Y = y + <xsl:value-of select="name" />GDobject.yP;

                                //Rectangle 2
                                final Rectangle <xsl:value-of select="name" />Rectangle = new Rectangle(
                                    this.pointFactory.createXY(<xsl:value-of select="name" />X, <xsl:value-of select="name" />Y),
                                    <xsl:value-of select="name" />GDobject.Width(this.globals.graphics), <xsl:value-of select="name" />GDobject.Height(this.globals.graphics));
                                <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="name" />RectangleList.add(<xsl:value-of select="name" />Rectangle);
                            }
                        }
                        </xsl:if>
                    </xsl:for-each>
                    //instances - END - layout

                    @Override
                    public void open() {
                        this.globals.activate();
                        this.globals.instructions.open();
                        <xsl:for-each select="layers[visibility='false']">
                        this.globals.instructions.initiallyHidden("<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="name"/></xsl:call-template>");
                        </xsl:for-each>

                        //this.logUtil.putF("scene - open", this, this.commonStrings.PROCESS);

                    <xsl:variable name="foundMousePositionNeeded" >found</xsl:variable>
                    <xsl:if test="contains($foundMousePositionNeeded, 'found')" >
                        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
                        MovedMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
                        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
                    </xsl:if>

                        GDFormInputProcessor.getInstance().open();
                    
                    //eventsOpen - START
                    <xsl:call-template name="eventsOpen" >
                        <xsl:with-param name="totalRecursions" >
                            <xsl:value-of select="0" />
                        </xsl:with-param>
                    </xsl:call-template>
                    //eventsOpen - END
                    }

                    @Override
                    public void close() {

                        //this.logUtil.putF("scene - close", this, this.commonStrings.PROCESS);

                        GDFormInputProcessor.getInstance().close();

                    <xsl:if test="contains($foundMousePositionNeeded, 'found')" >
                        MovedMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
                        BasicMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
                        ScrolledMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
                    </xsl:if>
                    
                        final BasicArrayList[] motionEventListOfList = this.globals.motionEventListOfList;
                        final int size = motionEventListOfList.length;
                        for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                            final BasicArrayList motionEventList = motionEventListOfList[index];
                            motionEventList.clear();
                        }
                        
                        this.globals.lastMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
                        this.globals.deactivate();
                    
                    //eventsClose - START
                    <xsl:call-template name="eventsClose" >
                        <xsl:with-param name="totalRecursions" >
                            <xsl:value-of select="0" />
                        </xsl:with-param>
                    </xsl:call-template>
                    //eventsClose - END
                    }

                    public void reinitInstances() throws Exception {
                    
                        if(!this.clear) {
                            //this.logUtil.putF("scene - reinitInstances - duplicate", this, this.commonStrings.PROCESS);
                            //throw new RuntimeException();
                            return;
                        }
                    
                        //this.logUtil.putF("scene - reinitInstances", this, this.commonStrings.PROCESS);

                    this.globals.reset();

                    <xsl:call-template name="addFromInstancesCache" >
                        <xsl:with-param name="layoutName" >
                            <xsl:value-of select="$layoutName" />
                        </xsl:with-param>
                    </xsl:call-template>

                        this.builder.build();

                        <xsl:variable name="hasHighscoreSubmissionComplete" >
                            <xsl:for-each select="variables" >
                                <xsl:if test="name = 'highscoreSubmissionComplete'" >found</xsl:if>
                            </xsl:for-each>
                        </xsl:variable>
                        
                        <xsl:if test="not(contains($hasHighscoreSubmissionComplete, 'found'))" >
                        //This layout should not be the highscore layout
                        this.logUtil.putF("This layout should not be the highscore layout", this, this.commonStrings.PROCESS);
                        this.globals.highscoreSubmissionComplete = false;
                        </xsl:if>

                        this.clear = false;
                    }
                    
                    @Override
                    public void reset() {
                        this.globals.instructions.reset();

                        //this.logUtil.putF("scene - clear", this, this.commonStrings.PROCESS);

                        this.clear = true;

                        GDFormInputProcessor.getInstance().reset();

                        //objects - all - //layout - reset
            <xsl:for-each select="objects" >

                <xsl:variable name="initialVariablesValue" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="initialVariables/value" /></xsl:with-param><xsl:with-param name="find" >-</xsl:with-param><xsl:with-param name="replacementText" >Neg</xsl:with-param></xsl:call-template></xsl:variable>

                        //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="type" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each>
                        //<xsl:value-of select="name" />GDObjectList<xsl:value-of select="$initialVariablesValue" />.clear();
                        this.globals.<xsl:value-of select="name" />GDGameLayerList<xsl:value-of select="$initialVariablesValue" />.clear();
                        <xsl:if test="type = 'TextObject::Text'" >
                        this.globals.<xsl:value-of select="name" />RectangleList<xsl:value-of select="$initialVariablesValue" />.clear();
                        </xsl:if>
                
                        this.globals.<xsl:value-of select="name" />CacheGDGameLayerList.clear();

            </xsl:for-each>

                        this.gdNodes.clear();
                        
                    }

                    @Override
                    public GDSceneGlobals getGlobals() {
                        return this.globals;
                    }

                }
            </xsl:if>
        </xsl:for-each>
    </xsl:template>

    <xsl:key name="objectsByName" match="objects" use="name" />

    <xsl:key name="objectsGroupsByName" match="objectsGroups" use="name" />

</xsl:stylesheet>
