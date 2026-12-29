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
    
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDActionCentreCameraGlobal.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDActionZoomCameraGlobal.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDCreateInstances.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeId.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDExternalEvents.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDExternalEventsGDNodes.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectClassProperty.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectClassPropertyGDObjects.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectAssign.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectAtIndex.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventClassPropertyActions.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventClassPropertyConditions.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventCreateAssignGDObject.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventWithOnceCondition.xsl" />

    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventLogicConstruction.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventProcess.xsl" />

    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDBuiltinCommonInstructionsExtensionGDNode.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDActionGDNodeAction.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/event/GDExtensionGDNode.xsl" />

    <xsl:output method="html" indent="yes" />

    <xsl:template match="/game">

                package org.allbinary.game.canvas;

                import javax.microedition.lcdui.Graphics;
                
                import org.json.me.JSONArray;
                import org.json.me.JSONObject;
        
                import org.allbinary.AndroidUtil;
                import org.allbinary.J2MEUtil;
                import org.allbinary.math.LayerDistanceUtil;
                import org.allbinary.math.RectangleCollisionUtil;
                import org.allbinary.game.layout.GDConfig;
                import org.allbinary.game.layout.GDUtil;
                import org.allbinary.animation.AnimationBehavior;
                import org.allbinary.animation.special.SpecialAnimation;
                import org.allbinary.game.configuration.persistance.JSONPersistance;
                import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
                import org.allbinary.game.layer.AllBinaryGameLayerManager;
                import org.allbinary.game.layer.GDGameLayer;
                import org.allbinary.TsUtil;
                import org.allbinary.canvas.GameGlobalsFactory;
                import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
                import org.allbinary.graphics.color.BasicColorUtil;
                import org.allbinary.input.event.VirtualKeyboardEventHandler;
                import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
                import org.allbinary.time.GameTickTimeDelayHelper;
                import org.allbinary.time.GameTickTimeDelayHelperFactory;
                import org.allbinary.game.layer.behavior.GDBehaviorUtil;
                import org.allbinary.game.layout.GDStrings;
                import org.allbinary.game.layout.GDNode;
                import org.allbinary.game.GDGameCommandFactory;
                import org.allbinary.graphics.displayable.MyCanvas;
                import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
                import org.allbinary.game.layout.GDObject;
                import org.allbinary.game.layout.BaseGDNodeStats;
                import org.allbinary.game.layout.GDNodeStatsFactory;
                import org.allbinary.game.layer.special.TempGameLayerUtil;
                import org.allbinary.game.rand.MyRandomFactory;
                import org.allbinary.input.motion.gesture.MotionGestureInput;
                import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
                import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
                import org.allbinary.string.CommonStrings;
                import org.allbinary.string.CommonSeps;
                import org.allbinary.logic.string.StringUtil;
                import org.allbinary.logic.communication.log.LogUtil;
                import org.allbinary.logic.NullUtil;
                import org.allbinary.util.ArrayUtil;

                <xsl:variable name="selectedNodeIds" ></xsl:variable>

                //Action - imports - START
                    <xsl:call-template name="actionGDNodesImports" >
                        <xsl:with-param name="caller" >actionLayout</xsl:with-param>
                        <xsl:with-param name="totalRecursions" >
                            <xsl:value-of select="0" />
                        </xsl:with-param>
                        <xsl:with-param name="forExtension" >found</xsl:with-param>
                        <xsl:with-param name="layoutIndex" >Extension</xsl:with-param>
                        <xsl:with-param name="selectedNodeIds" >
                            <xsl:value-of select="$selectedNodeIds" />
                        </xsl:with-param>
                        <xsl:with-param name="thisNodeIndex" >
                            <xsl:value-of select="-1" />
                        </xsl:with-param>

                    </xsl:call-template>
                //Action - imports - END
        
                //Search for "//extensionNames"
                //Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
                public class GDExtensionGDNodes extends SpecialAnimation
                {

                    private static final GDExtensionGDNodes instance = new GDExtensionGDNodes();

                    public static GDExtensionGDNodes getInstance()
                    {
                        return GDExtensionGDNodes.instance;
                    }

                    private final StringUtil stringUtil = StringUtil.getInstance();
                    private final NullUtil nullUtil = NullUtil.getInstance();
                    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();
   
                    private final GDUtil gdUtil = GDUtil.getInstance();
                    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
                    private final BaseGDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
                
        <xsl:for-each select="eventsFunctionsExtensions[not(name='AbilityBar' and nativeAbilityBar='true')]" >
            <xsl:variable name="extensionName" ><xsl:value-of select="name" /></xsl:variable>
            <xsl:for-each select="eventsFunctions" >
                <xsl:variable name="eventsFunctionsName" ><xsl:value-of select="name" /></xsl:variable>
                    <xsl:if test="$extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick'" >//</xsl:if>public final GDNode <xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode;
            </xsl:for-each>
            <xsl:for-each select="eventsBasedObjects | eventsBasedBehaviors[not(name = ../eventsBasedObjects/name)]" >
                <xsl:variable name="eventsBasedObjectsName" ><xsl:value-of select="name" /></xsl:variable>
                <xsl:for-each select="eventsFunctions" >
                    <xsl:variable name="eventsFunctionsName" ><xsl:value-of select="name" /></xsl:variable>
                    <xsl:if test="$extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick'" >//</xsl:if>public final GDNode <xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsBasedObjectsName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode;
                </xsl:for-each>
            </xsl:for-each>
            <xsl:for-each select="globalVariables" >
                    //<xsl:value-of select="name" /> - //version=<xsl:value-of select="version" /> - //globalVariables
            </xsl:for-each>
            <xsl:for-each select="sceneVariables" >
                    //<xsl:value-of select="name" /> - //version=<xsl:value-of select="version" /> - //sceneVariables
            </xsl:for-each>
        </xsl:for-each>

        <xsl:for-each select="eventsFunctionsExtensions[not(name='AbilityBar' and nativeAbilityBar='true')]" >
            <xsl:variable name="extensionName" ><xsl:value-of select="name" /></xsl:variable>
            //Map calls to extensions
            public class <xsl:value-of select="$extensionName" /> {
            <xsl:for-each select="eventsFunctions" >
                <xsl:variable name="eventsFunctionsName" ><xsl:value-of select="name" /></xsl:variable>
                <xsl:if test="not(functionType = 'Action' or functionType = 'Condition')" >
                //functionType=<xsl:value-of select="functionType" />
                <xsl:if test="functionType = 'StringExpression'" >
                //<xsl:for-each select="parameters" >type=<xsl:value-of select="type" /></xsl:for-each>
                public String <xsl:value-of select="$eventsFunctionsName" />(final Object... arguments) {
                    final Object[] slots = new Object[arguments.length + 1];
                    System.arraycopy(arguments, 0, slots, 1, arguments.length);
                    final GDNode node = GDExtensionGDNodes.this.<xsl:value-of select="$extensionName"/>__<xsl:value-of select="$eventsFunctionsName"/>GDNode;
                    node.processExtensionParams(slots, new int[slots.length], new long[slots.length], new float[slots.length]);
                    return String.valueOf(node.getReturnValue());
                }
                </xsl:if>
                </xsl:if>
            </xsl:for-each>
            <xsl:for-each select="eventsBasedObjects" >
                <xsl:variable name="eventsBasedObjectsName" ><xsl:value-of select="name" /></xsl:variable>
                <xsl:if test="$eventsBasedObjectsName=$extensionName and not($extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick')">
                <xsl:for-each select="eventsFunctions[functionType='ExpressionAndCondition' and expressionType/type='string']">
                    <xsl:if test="not(../../eventsFunctions/name = name)">
                    public String <xsl:value-of select="name"/>(final Object... arguments) {
                        return this.<xsl:value-of select="$eventsBasedObjectsName"/>EventBasedObject.<xsl:value-of select="name"/>(arguments);
                    }
                    </xsl:if>
                </xsl:for-each>
                </xsl:if>
                public class <xsl:value-of select="$eventsBasedObjectsName" />EventBasedObject {
                <xsl:for-each select="eventsFunctions" >
                    <xsl:variable name="eventsFunctionsName" ><xsl:value-of select="name" /></xsl:variable>
                    <xsl:if test="not(functionType = 'Action' or functionType = 'Condition')" >
                    //functionType=<xsl:value-of select="functionType" />
                    <xsl:if test="not($extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick')">
                    <xsl:if test="functionType = 'StringExpression' or (functionType = 'ExpressionAndCondition' and expressionType/type = 'string')">
                        public String <xsl:value-of select="$eventsFunctionsName" />(final Object... arguments) {
                            final Object[] slots = new Object[arguments.length + 1];
                            System.arraycopy(arguments, 0, slots, 1, arguments.length);
                            final GDNode node = GDExtensionGDNodes.this.<xsl:value-of select="$extensionName"/>__<xsl:value-of select="$eventsBasedObjectsName"/>__<xsl:value-of select="$eventsFunctionsName"/>GDNode;
                            node.processExtensionParams(slots, new int[slots.length], new long[slots.length], new float[slots.length]);
                            return String.valueOf(node.getReturnValue());
                        }
                    </xsl:if>
                    </xsl:if>
                    </xsl:if>
                </xsl:for-each>
                }
                
                public final <xsl:value-of select="$eventsBasedObjectsName" />EventBasedObject<xsl:text> </xsl:text><xsl:value-of select="$eventsBasedObjectsName" />EventBasedObject = new <xsl:value-of select="$eventsBasedObjectsName" />EventBasedObject();
            </xsl:for-each>

            };
            
            public final <xsl:value-of select="$extensionName" /><xsl:text> </xsl:text><xsl:value-of select="$extensionName" /> = new <xsl:value-of select="$extensionName" />();

        </xsl:for-each>
                                  
                    private GDExtensionGDNodes() {

                        super(AnimationBehavior.getInstance());

        <xsl:for-each select="eventsFunctionsExtensions[not(name='AbilityBar' and nativeAbilityBar='true')]" >
            <xsl:variable name="extensionName" ><xsl:value-of select="name" /></xsl:variable>
            <xsl:for-each select="eventsFunctions" >
                <xsl:variable name="eventsFunctionsName" ><xsl:value-of select="name" /></xsl:variable>
                        <xsl:if test="$extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick'" >//</xsl:if>GDNode <xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode = null;
            </xsl:for-each>
            <xsl:for-each select="eventsBasedObjects | eventsBasedBehaviors[not(name = ../eventsBasedObjects/name)]" >
                <xsl:variable name="eventsBasedObjectsName" ><xsl:value-of select="name" /></xsl:variable>
                <xsl:for-each select="eventsFunctions" >
                    <xsl:variable name="eventsFunctionsName" ><xsl:value-of select="name" /></xsl:variable>
                        <xsl:if test="$extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick'" >//</xsl:if>GDNode <xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsBasedObjectsName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode = null;
                </xsl:for-each>
            </xsl:for-each>
            
        </xsl:for-each>

                        try {
                        
                            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);

                            <xsl:for-each select="eventsFunctionsExtensions[not(name='AbilityBar' and nativeAbilityBar='true')]" >
                                <xsl:variable name="extensionName" ><xsl:value-of select="name" /></xsl:variable>
                            //eventsFunctionsExtensions - //extensionNames - <xsl:value-of select="$extensionName" /> <xsl:if test="$extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick'" >- excluded</xsl:if>
                                <xsl:if test="not($extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick')" >
                            <xsl:call-template name="extensionGDNode" />
                                </xsl:if>
                            </xsl:for-each>
                            
                            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);

                        } catch(Exception e) {
                            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
                        }

        <xsl:for-each select="eventsFunctionsExtensions[not(name='AbilityBar' and nativeAbilityBar='true')]" >
            <xsl:variable name="extensionName" ><xsl:value-of select="name" /></xsl:variable>
            <xsl:for-each select="eventsFunctions" >
                <xsl:variable name="eventsFunctionsName" ><xsl:value-of select="name" /></xsl:variable>
                        <xsl:if test="$extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick'" >//</xsl:if>this.<xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode = <xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode;
                        <xsl:if test="/game/properties/variablesByName = 'true' and not($extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick')">
                        this.gameGlobals.registerExtensionNode("<xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode", this.<xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode);
                        </xsl:if>
            </xsl:for-each>
            <xsl:for-each select="eventsBasedObjects | eventsBasedBehaviors[not(name = ../eventsBasedObjects/name)]" >
                <xsl:variable name="eventsBasedObjectsName" ><xsl:value-of select="name" /></xsl:variable>
                <xsl:for-each select="eventsFunctions" >
                    <xsl:variable name="eventsFunctionsName" ><xsl:value-of select="name" /></xsl:variable>
                        <xsl:if test="$extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick'" >//</xsl:if>this.<xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsBasedObjectsName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode = <xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsBasedObjectsName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode;
                        <xsl:if test="/game/properties/variablesByName = 'true' and not($extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick')">
                        this.gameGlobals.registerExtensionNode("<xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsBasedObjectsName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode", this.<xsl:value-of select="$extensionName" />__<xsl:value-of select="$eventsBasedObjectsName" />__<xsl:value-of select="$eventsFunctionsName" />GDNode);
                        </xsl:if>
                </xsl:for-each>
            </xsl:for-each>
            
        </xsl:for-each>

                    }

        <xsl:for-each select="eventsFunctionsExtensions[not(name='AbilityBar' and nativeAbilityBar='true')]" >
            <xsl:variable name="extensionName" ><xsl:value-of select="name" /></xsl:variable>
            <xsl:if test="not($extensionName = 'TextInputVirtualKeyboard' or $extensionName = 'TouchScreen' or $extensionName = 'PanelSpriteSlider' or $extensionName = 'MirrorFillBarExtension' or $extensionName = 'SpriteMultitouchJoystick')" >
            <xsl:for-each select="eventsFunctions" >
                <xsl:variable name="numeric"><xsl:call-template name="extensionUsesNumericBody"/></xsl:variable>
                    <xsl:if test="$numeric != 'yes'"><xsl:call-template name="eventsFunctions" /></xsl:if>
            </xsl:for-each>
            <xsl:for-each select="eventsBasedObjects | eventsBasedBehaviors[not(name = ../eventsBasedObjects/name)]" >
                <xsl:for-each select="eventsFunctions" >
                    <xsl:variable name="numeric"><xsl:call-template name="extensionUsesNumericBody"/></xsl:variable>
                    <xsl:if test="$numeric != 'yes'"><xsl:call-template name="eventsFunctions" /></xsl:if>
                </xsl:for-each>
            </xsl:for-each>
            </xsl:if>
        </xsl:for-each>

                    public int mod(final int value, final int mod) {
                        return value % mod;
                    }
                    
                    public int round(final int value) {
                        return value;
                    }

                    public long round(final long value) {
                        return value;
                    }
                    
                    public float round(final float value) {
                        return (float) Math.round(value);
                    }
                    
                    public int GetArgumentAsNumber(final int value) {
                        return value;
                    }

                }
    </xsl:template>

    <xsl:template name="eventsFunctions" >
                <xsl:variable name="objectsGroupsAsString" >,<xsl:for-each select="objectsGroups" ><xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="instancesAsString" >,<xsl:for-each select="instances" ><xsl:value-of select="layer" />:<xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="objectsAsString" >,<xsl:for-each select="/game/objects" ><xsl:value-of select="type" />:<xsl:value-of select="name" />,</xsl:for-each>,<xsl:for-each select="objects" ><xsl:value-of select="type" />:<xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="createdObjectsAsString" >,<xsl:call-template name="createActions" ><xsl:with-param name="totalRecursions" ><xsl:value-of select="0" /></xsl:with-param></xsl:call-template></xsl:variable>
                //objectsGroupsAsString=<xsl:value-of select="$objectsGroupsAsString" />
                //instancesAsString=<xsl:value-of select="$instancesAsString" />
                //createdObjectsAsString=<xsl:value-of select="$createdObjectsAsString" />
                //objectsAsString=<xsl:value-of select="$objectsAsString" />

                    <xsl:for-each select="events" >
<!--                    //extension - childevents - START-->
                    <xsl:call-template name="builtinCommonInstructionsExtensionGDNode" >
                        <xsl:with-param name="caller" >eventLayout</xsl:with-param>
                        <xsl:with-param name="selectedNodeIds" >All</xsl:with-param>
                        <xsl:with-param name="totalRecursions" >
                            <xsl:value-of select="0" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >Extension</xsl:with-param>
                        <xsl:with-param name="layoutName" >Extension</xsl:with-param>
                        <xsl:with-param name="thisNodeIndex" >
                            <xsl:value-of select="-4" />
                        </xsl:with-param>
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsGroupsAsString" >
                            <xsl:value-of select="$objectsGroupsAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsAsString" >
                            <xsl:value-of select="$objectsAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" >
                            <xsl:value-of select="$createdObjectsAsString" />
                        </xsl:with-param>

                    </xsl:call-template>
<!--                    //extension - childevents - END-->
                    </xsl:for-each>

                    //extension - conditions - START
                    <xsl:call-template name="eventsCreateAssignGDObjectGDNodesCondition" >
                        <xsl:with-param name="caller" >conditionLayout</xsl:with-param>
                        <xsl:with-param name="totalRecursions" >
                            <xsl:value-of select="0" />
                        </xsl:with-param>
                        <xsl:with-param name="forExtension" >found</xsl:with-param>
                        <xsl:with-param name="layoutIndex" >Extension</xsl:with-param>
                        <xsl:with-param name="thisNodeIndex" >
                            <xsl:value-of select="-2" />
                        </xsl:with-param>
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsAsString" >
                            <xsl:value-of select="$objectsAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsGroupsAsString" >
                            <xsl:value-of select="$objectsGroupsAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" >
                            <xsl:value-of select="$createdObjectsAsString" />
                        </xsl:with-param>

                    </xsl:call-template>
                    //extension - conditions - END
    
                    <xsl:variable name="selectedNodeIds" ></xsl:variable>
    
                    //extension - actions - START
                    <xsl:call-template name="actionGDNodes" >
                        <xsl:with-param name="caller" >actionLayout</xsl:with-param>
                        <xsl:with-param name="totalRecursions" >
                            <xsl:value-of select="0" />
                        </xsl:with-param>
                        <xsl:with-param name="forExtension" >found</xsl:with-param>
                        <xsl:with-param name="layoutIndex" >Extension</xsl:with-param>
                        <xsl:with-param name="selectedNodeIds" >
                            <xsl:value-of select="$selectedNodeIds" />
                        </xsl:with-param>
                        <xsl:with-param name="thisNodeIndex" >
                            <xsl:value-of select="-1" />
                        </xsl:with-param>
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsAsString" >
                            <xsl:value-of select="$objectsAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="objectsGroupsAsString" >
                            <xsl:value-of select="$objectsGroupsAsString" />
                        </xsl:with-param>
                        <xsl:with-param name="createdObjectsAsString" >
                            <xsl:value-of select="$createdObjectsAsString" />
                        </xsl:with-param>

                    </xsl:call-template>
                    //extension - actions - END

    </xsl:template>
    
    <xsl:key name="objectsByName" match="objects" use="name" />

    <xsl:key name="objectsGroupsByName" match="objectsGroups" use="name" />

</xsl:stylesheet>
