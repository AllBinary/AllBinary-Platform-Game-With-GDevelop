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
    
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDScaling.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDGlobalCalls.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDAction.xsl" />
    
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeId.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDExternalEvents.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectClassProperty.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectAssignGroups.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectAtIndex.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventClassPropertyActions.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventClassPropertyConditions.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventCreateAssignGDObject.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventWithOnceCondition.xsl" />

    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventLogicConstruction.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventProcess.xsl" />

    <xsl:output method="html" indent="yes" />
    
    <xsl:template match="/game">
        //game

                <!-- Android images assets need to be enlarged if they are not setup to be inside the cirle area needed -->
                <xsl:variable name="enlargeTheImageBackgroundForRotation" >true</xsl:variable>
                <xsl:variable name="gameName" select="properties/name" />
                <xsl:variable name="objectsGroupsAsString" >,<xsl:for-each select="objectsGroups" ><xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="instancesAsString" >,<xsl:for-each select="instances" ><xsl:value-of select="layer" />:<xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="objectsAsString" >,<xsl:for-each select="/game/objects" ><xsl:value-of select="type" />:<xsl:value-of select="name" />,</xsl:for-each>,<xsl:for-each select="objects" ><xsl:value-of select="type" />:<xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="createdObjectsAsString" >,<xsl:call-template name="externalEventsCreateActions" ><xsl:with-param name="totalRecursions" ><xsl:value-of select="0" /></xsl:with-param><xsl:with-param name="gameName" ><xsl:value-of select="$gameName" /></xsl:with-param></xsl:call-template><xsl:call-template name="createActions" ><xsl:with-param name="totalRecursions" ><xsl:value-of select="0" /></xsl:with-param></xsl:call-template></xsl:variable>
                <xsl:variable name="variables" ><xsl:for-each select="variables" ><xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                //objectsGroupsAsString=<xsl:value-of select="$objectsGroupsAsString" />
                //instancesAsString=<xsl:value-of select="$instancesAsString" />
                //createdObjectsAsString=<xsl:value-of select="$createdObjectsAsString" />
                //objectsAsString=<xsl:value-of select="$objectsAsString" />
                //variables=<xsl:value-of select="$variables" />

                package org.allbinary.game.canvas;

                import javax.microedition.lcdui.Font;
                <xsl:if test="/game//actions[type/value='UnloadAllAudio']">
                    <xsl:for-each select="/game/layouts">
                import org.allbinary.media.audio.GD<xsl:value-of select="position()-1"/>GameMusicFactory;
                import org.allbinary.media.audio.GD<xsl:value-of select="position()-1"/>GameSoundsFactory;
                    </xsl:for-each>
                </xsl:if>
                import javax.microedition.lcdui.Graphics;

                import org.json.me.JSONArray;
                import org.json.me.JSONObject;
                import org.allbinary.game.configuration.persistance.GDStructure;
                import org.json.me.JSONTokener;

                import org.allbinary.AndroidUtil;
                import org.allbinary.game.layout.GDConfig;
                import org.allbinary.game.layout.GDUtil;
                import org.allbinary.game.layer.SWTUtil;
                import org.allbinary.animation.text.CustomTextAnimation;
                import org.allbinary.game.identification.Group;
                import org.allbinary.game.identification.GroupFactory;
                import org.allbinary.game.input.GameInputProcessor;
                import org.allbinary.game.input.InputFactory;
                import org.allbinary.game.layer.GDGameLayerStrings;
                import org.allbinary.game.layer.GDGameLayer;
                import org.allbinary.game.layer.special.GDConditionWithGroupActions;
                import org.allbinary.game.layout.GDNode;
                import org.allbinary.game.layer.special.TempGameLayerUtil;
                import org.allbinary.game.layout.GDObject;
                import org.allbinary.game.layer.behavior.DestroyOutsideBehavior;
                import org.allbinary.game.layer.behavior.GDBehavior;
                import org.allbinary.game.rand.MyRandomFactory;
                import org.allbinary.game.score.HighScoresHelper2;
                import org.allbinary.game.score.HighScoresHelperBase;
                import org.allbinary.graphics.color.BasicColor;
                import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
                import org.allbinary.graphics.color.BasicColorUtil;
                import org.allbinary.graphics.GPoint;
                import org.allbinary.graphics.PointFactory;
                import org.allbinary.graphics.Rectangle;
                import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
                import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener;
                import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
                import org.allbinary.layer.AllBinaryLayer;
                import org.allbinary.layer.event.LayerManagerEvent;
                import org.allbinary.layer.event.LayerManagerEventHandler;
                import org.allbinary.layer.event.LayerManagerEventListener;
                import org.allbinary.logic.string.StringUtil;
                import org.allbinary.string.CommonStrings;
                import org.allbinary.logic.string.StringMaker;
                import org.allbinary.logic.util.event.EventListenerInterface;
                import org.allbinary.logic.io.file.FileSystem;
                import org.allbinary.logic.communication.log.LogUtil;
                import org.allbinary.media.audio.Sound;
                import org.allbinary.time.TimeDelayHelper;
                import org.allbinary.util.ArrayUtil;
                import org.allbinary.util.BasicArrayList;
                import org.allbinary.util.BasicArrayListD;
                import org.allbinary.TsUtil;

                //GameGlobals name=<xsl:value-of select="properties/name" />
                <!-- Count the complete document in order, including slots occupied by extensions.
                     Keep large generated constructors below the JVM method size limit. -->
                <xsl:variable name="indexedNodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
                <xsl:variable name="total"><xsl:call-template name="generateGDNodeTotal"/></xsl:variable>
                <xsl:variable name="batch" select="4096"/>
                <xsl:text>&#10;</xsl:text>
                <xsl:for-each select="$indexedNodes">
                    <xsl:if test="(position() - 1) mod $batch = 0">
                        <xsl:variable name="part" select="floor((position() - 1) div $batch)"/>
                        class GDNodeSlots<xsl:value-of select="$part"/> extends <xsl:choose>
                            <xsl:when test="$part = 0">GDGlobals</xsl:when>
                            <xsl:otherwise>GDNodeSlots<xsl:value-of select="$part - 1"/></xsl:otherwise>
                        </xsl:choose> {
                    </xsl:if>
                    <xsl:if test="self::externalEvents or self::externalLayouts or ancestor::layouts or ancestor::externalEvents or ancestor::externalLayouts">
                                <xsl:choose>
                                    <xsl:when test="self::parameters">final int PARAM_NODE_</xsl:when>
                                    <xsl:otherwise>public final int NODE_</xsl:otherwise>
                                </xsl:choose>
                                <xsl:value-of select="number(substring(generate-id(), 2) - 65536)"/> = <xsl:value-of select="position() - 1"/>;<xsl:text>&#10;</xsl:text>
                            </xsl:if>
                    <xsl:if test="position() mod $batch = 0 or position() = number($total)">}<xsl:text>&#10;</xsl:text></xsl:if>
                </xsl:for-each>
                public class GDGameGlobals extends <xsl:choose>
                    <xsl:when test="$total = 0">GDGlobals</xsl:when>
                    <xsl:otherwise>GDNodeSlots<xsl:value-of select="floor(($total - 1) div $batch)"/></xsl:otherwise>
                </xsl:choose><xsl:if test="/game/properties/variablesByName = 'true'" > implements GDVariableNames</xsl:if>
                {

                    <!-- PlayN creates the canvas before the first scene's resolution event runs. -->
                    <xsl:variable name="startup" select="/game/layouts[name=/game/firstLayout or (position()=1 and not(/game/layouts/name=/game/firstLayout))][1]"/>
                    <xsl:variable name="resize" select="($startup/events[type='BuiltinCommonInstructions::Standard' and not(disabled='true') and count(conditions)=1 and conditions[type/value='SceneJustBegins' and not(type/inverted='true')] and actions[type/value='SetWindowSize' and not(disabled='true')]]/actions[type/value='SetGameResolutionSize' and not(disabled='true')])[last()]"/>
                    public static final int WINDOW_WIDTH = <xsl:call-template name="startupDimension"><xsl:with-param name="expression" select="$resize/parameters[2]"/><xsl:with-param name="original" select="/game/properties/windowWidth"/><xsl:with-param name="fallback" select="960"/></xsl:call-template>;
                    public static final int WINDOW_HEIGHT = <xsl:call-template name="startupDimension"><xsl:with-param name="expression" select="$resize/parameters[3]"/><xsl:with-param name="original" select="/game/properties/windowHeight"/><xsl:with-param name="fallback" select="550"/></xsl:call-template>;
                    private static final GDGameGlobals instance = new GDGameGlobals();
<!--                
                    private static GDGameGlobals instance;

                    public static GDGameGlobals create()
                    {
                        instance = new GDGameGlobals();
                        return GDGameGlobals.instance;
                    }
-->

                    public static GDGameGlobals getInstance()
                    {
                        return GDGameGlobals.instance;
                    }

                    protected final LogUtil logUtil = LogUtil.getInstance();
                    
                    private final StringUtil stringUtil = StringUtil.getInstance();
                    private final PointFactory pointFactory = PointFactory.getInstance();
                    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();
                    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
                                          
                    private final GDGameLayerStrings gameLayerStrings = GDGameLayerStrings.getInstance();
                           
                    public final HighScoresHelperBase highScoresHelper = new HighScoresHelper2();

                        <xsl:variable name="objectsWithOnceCondition" ><xsl:call-template name="gdNodeToOnceList" ><xsl:with-param name="iteration" >0</xsl:with-param></xsl:call-template></xsl:variable>
                        //objectsWithOnceCondition=<xsl:value-of select="$objectsWithOnceCondition" />
                        <xsl:for-each select="objects" >
                            <xsl:if test="contains($objectsWithOnceCondition, name/text())" >
                        public final BasicArrayList <xsl:value-of select="name/text()" />OnceGDNodeList = new BasicArrayListD();
                            </xsl:if>
                        </xsl:for-each>

                    private final int MAX_NODES = <xsl:value-of select="$total" />;
                        public final GDNode[] nodeArray = new GDNode[this.MAX_NODES];

                        public final BasicArrayList[] channelSoundArray = new BasicArrayList[16];
                        <xsl:if test="/game//actions[type/value='UnloadAllAudio']">
                        @Override
                        public void unloadAllAudio(final BasicArrayList[] channels) throws Exception {
                            // Include clips initialized by the media manager before their first event.
                            <xsl:for-each select="/game/layouts">
                            this.includeLoadedAudio(GD<xsl:value-of select="position()-1"/>GameSoundsFactory.getInstance().soundList);
                            this.includeLoadedAudio(GD<xsl:value-of select="position()-1"/>GameMusicFactory.getInstance().soundList);
                            </xsl:for-each>
                            super.unloadAllAudio(channels);
                        }
                        </xsl:if>

                    //objectsGroups - START
                    <xsl:for-each select="objectsGroups" >
                        public final String <xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_OBJECT_GROUPS_NAME = "<xsl:value-of select="name" />";
                        public final Group <xsl:value-of select="name" />GroupInterface = this.groupFactory.getNextGroupByName(this.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_OBJECT_GROUPS_NAME);
                        //public final BasicArrayList <xsl:value-of select="name" />GDObjectListOfList = new BasicArrayListD();
                        public final BasicArrayList <xsl:value-of select="name" />GDGameLayerListOfList = new BasicArrayListD();
                        public final BasicArrayList <xsl:value-of select="name" />GDGameLayerRemoveListOfList = new BasicArrayListD();
                        public final BasicArrayList <xsl:value-of select="name" />CacheGDGameLayerListOfList = new BasicArrayListD();
                        public final BasicArrayList <xsl:value-of select="name" />GDConditionWithGroupActionsList = new BasicArrayListD();
                        <xsl:for-each select="objects" >
                        //public final String <xsl:value-of select="name" /> = "<xsl:value-of select="name" />";
                        //public final Group <xsl:value-of select="name" />GroupInterface;
                        </xsl:for-each>
                    </xsl:for-each>
                    //objectsGroups - END

                    //objects class properties - START                    
                    <xsl:for-each select="objects" >
                        //name=<xsl:value-of select="name" /> type=<xsl:value-of select="type" /><xsl:text>&#10;</xsl:text>
                        <xsl:variable name="initialVariablesValue" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="initialVariables/value" /></xsl:with-param><xsl:with-param name="find" >-</xsl:with-param><xsl:with-param name="replacementText" >Neg</xsl:with-param></xsl:call-template></xsl:variable>

                        //public final BasicArrayList <xsl:value-of select="name" />GDObjectList<xsl:value-of select="$initialVariablesValue" /> = new BasicArrayListD();
                        public final BasicArrayList <xsl:value-of select="name" />GDGameLayerList<xsl:value-of select="$initialVariablesValue" /> = new BasicArrayListD();
                        public final BasicArrayList <xsl:value-of select="name" />RemoveList<xsl:value-of select="$initialVariablesValue" /> = new BasicArrayListD();
                        <xsl:if test="type = 'TextObject::Text'" >
                        public final BasicArrayList <xsl:value-of select="name" />RectangleList<xsl:value-of select="$initialVariablesValue" /> = new BasicArrayListD();
                        </xsl:if>
                        
                        <xsl:for-each select="animations" >
                            <xsl:variable name="animationName"><xsl:call-template name="javaAnimationConstant"/></xsl:variable>
                            <xsl:if test="string-length($animationName) and not(name = preceding-sibling::animations/name) and not(name = ../preceding-sibling::objects/animations/name)" >
                        public final String <xsl:value-of select="$animationName" /> = "<xsl:value-of select="name" />";
                            </xsl:if>
                        </xsl:for-each>

                    </xsl:for-each>
                    //objects class properties - END

                    <xsl:call-template name="externalEventsClassProperty" >
                        <xsl:with-param name="layoutName" >
                            <xsl:value-of select="$gameName" />
                        </xsl:with-param>
                    </xsl:call-template>

                    //more objects class properties - START
                    <xsl:call-template name="objectsClassProperty" >
                    </xsl:call-template>
                    <xsl:text>&#10;</xsl:text>
                    
                    //uniqueValues - Globals - START 
                    <xsl:key name="uniqueValues" match="type" use="." />
                    <xsl:for-each select="//objects/type[count(. | key('uniqueValues', .)[1]) = 1]" >
                        public final String <xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="translate(text(), ':', '_')" /></xsl:with-param></xsl:call-template> = "<xsl:value-of select="text()" />";
                    </xsl:for-each>
                    //uniqueValues - Globals - END
                    
                    <xsl:text>&#10;</xsl:text>
                    //more objects class properties - END
                    <xsl:text>&#10;</xsl:text>

                    <xsl:variable name="foundMousePositionNeeded" >found</xsl:variable>
                        <xsl:if test="contains($foundMousePositionNeeded, 'found')" >
                    public GDMotionGestureEventListener eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER;
                    </xsl:if>

                    //eventsClassPropertyActions - START
<!--
                    <xsl:call-template name="eventsClassPropertyActions" >
                        <xsl:with-param name="totalRecursions" >
                            <xsl:value-of select="0" />
                        </xsl:with-param>
                    </xsl:call-template>
-->
                    //eventsClassPropertyActions - END
                    
                    <xsl:call-template name="objectsGroup" >
                        <xsl:with-param name="enlargeTheImageBackgroundForRotation" >
                            <xsl:value-of select="$enlargeTheImageBackgroundForRotation" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            Global
                        </xsl:with-param>
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                    </xsl:call-template>
                    <xsl:text>&#10;</xsl:text>

                    <xsl:call-template name="layerManagerEventListenerList" >
                    </xsl:call-template>    
                    <xsl:text>&#10;</xsl:text>


                    //variables - SetNumberVariable - START
                    <xsl:call-template name="actionsWithUndefinedGlobalVariables" >
                        <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                        <xsl:with-param name="variables" >
                            <xsl:value-of select="$variables" />
                        </xsl:with-param>
                    </xsl:call-template>    
                    //variables - SetNumberVariable - END
                    <xsl:text>&#10;</xsl:text>

                    //variables - layouts - SetNumberVariable - START
                    <xsl:for-each select="layouts" >
                    <xsl:call-template name="actionsWithUndefinedGlobalVariables" >
                        <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                        <xsl:with-param name="variables" >
                            <xsl:value-of select="$variables" />
                        </xsl:with-param>
                    </xsl:call-template>
                    </xsl:for-each>
                    //variables - layouts - SetNumberVariable - END
                    <xsl:text>&#10;</xsl:text>

                    //variables - START
                    <xsl:call-template name="variablesStructures">
                        <xsl:with-param name="layoutName" select="''"/>
                    </xsl:call-template>
                    <xsl:call-template name="variables" />
                    <xsl:if test="/game/properties/variablesByName = 'true'">
                        <xsl:call-template name="variablesByName">
                            <!-- GDInstructionVariables.collect also looks up global layers when
                                 a scene has no local match. GWT cannot enumerate their fields. -->
                            <xsl:with-param name="implicitGet">
                                <xsl:for-each select="objects[string-length(initialVariables/value) = 0]">
                        if (name.equals("<xsl:value-of select="name"/>GDGameLayerList")) { return this.<xsl:value-of select="name"/>GDGameLayerList; }
                                </xsl:for-each>
                                <xsl:for-each select="objectsGroups">
                        if (name.equals("<xsl:value-of select="name"/>GDGameLayerListOfList")) { return this.<xsl:value-of select="name"/>GDGameLayerListOfList; }
                                </xsl:for-each>
                            </xsl:with-param>
                        </xsl:call-template>
                    </xsl:if>
                    //variables - END

                    <xsl:text>&#10;</xsl:text>
                    public final GDGameLayer[] tempGameLayerArray = new GDGameLayer[<xsl:value-of select="((count(//objectsGroups) + count(//objects)) * 2) + 1" />];
                    public final int[] creationIndex = new int[<xsl:value-of select="count(//objectsGroups) + count(//objects) + 1" />];

                    private final LayerManagerEventListener layerManagerEventListener;
                                     
                    private GDGameGlobals() {<xsl:if test="/game/properties/fingerControls = 'true' or
                        (not(/game/properties/fingerControls) and /game/layouts[.//conditions/type/value='SystemInfo::HasTouchScreen' and
                          .//conditions[type/value='MouseButtonFromTextReleased' and translate(parameters[2],'&quot;','')='Right']])" >
                        GDConfig.getInstance().setFingerControls(true);</xsl:if>
                        <xsl:if test="/game//actions/type/value='ZoomCamera' and not(string(/game/properties/sizeOnStartupMode)) and /game/properties/windowWidth &gt; 0 and /game/properties/windowHeight &gt; 0">
                        // Fixed-resolution zoom and pointer projection share the game's logical viewport.
                        GDUtil.getInstance().setResolution(GDGameGlobals.WINDOW_WIDTH,GDGameGlobals.WINDOW_HEIGHT);
                        </xsl:if>
                    
                        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);

                        final int size = this.channelSoundArray.length;
                        for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                            this.channelSoundArray[index] = new BasicArrayListD();
                        }

<!--
                            <xsl:call-template name="scale" >
                                <xsl:with-param name="layoutIndex" >Global</xsl:with-param>
                                <xsl:with-param name="layoutName" >Global</xsl:with-param>
                            </xsl:call-template>
-->
                                        
                        <xsl:for-each select="variables" >
                            <xsl:if test="type = 'boolean'" >
                                <xsl:if test="name = 'RandomDungeon'" >
        this.RandomDungeon = true;

        final CommonStrings commonStrings = CommonStrings.getInstance();
        final StringMaker stringMaker = new StringMaker();
        this.logUtil.putF(stringMaker.append("PlatformerMap: RandomDungeon: ").appendboolean(this.RandomDungeon).toString(), this, this.commonStrings.PROCESS);

                                </xsl:if>
                            </xsl:if>
                        </xsl:for-each>
                                        
                    //objectsGroups - START
                    <xsl:for-each select="objectsGroups" >
                        <xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable>
                        <xsl:for-each select="objects" >
                            //<xsl:value-of select="$name" />GDObjectListOfList.add(<xsl:value-of select="name" />GDObjectList);
                            this.<xsl:value-of select="$name" />GDGameLayerListOfList.add(this.<xsl:value-of select="name" />GDGameLayerList);
                            this.<xsl:value-of select="$name" />CacheGDGameLayerListOfList.add(this.<xsl:value-of select="name" />CacheGDGameLayerList);
                            //<xsl:value-of select="$name" />GDConditionWithGroupActionsList.add(<xsl:value-of select="name" />GDConditionWithGroupActions);
                        </xsl:for-each>
                    </xsl:for-each>
                    //objectsGroups - END

                    <xsl:call-template name="objectsAssignGroup" >
                        <xsl:with-param name="enlargeTheImageBackgroundForRotation" >
                            <xsl:value-of select="$enlargeTheImageBackgroundForRotation" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            Global
                        </xsl:with-param>
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                    </xsl:call-template>
                    <xsl:text>&#10;</xsl:text>

                    //eventsClassPropertyArrayActions - START
                    <xsl:call-template name="eventsClassPropertyArrayActions" >
                        <xsl:with-param name="totalRecursions" >
                            <xsl:value-of select="0" />
                        </xsl:with-param>
                    </xsl:call-template>
                    //eventsClassPropertyArrayActions - END

                        final LayerManagerEventHandler layerManagerEventHandler = LayerManagerEventHandler.getInstance();
                        
                        class GlobalsLayerManagerEventListener extends LayerManagerEventListener {

                            private final GDGameGlobals gdGameGlobals;
                            
                            public GlobalsLayerManagerEventListener(final GDGameGlobals gdGameGlobals) {
                                this.gdGameGlobals = gdGameGlobals;
                            }

                            @Override
                            public void onDeleteLayerManagerEvent(final LayerManagerEvent layerManagerEvent) throws Exception
                            {
                                final AllBinaryLayer layerInterface = layerManagerEvent.getLayerInterface();
                                this.gdGameGlobals.layerManagerEventListenerRemove(layerInterface);
                            }

                        };
                                        
                        this.layerManagerEventListener = new GlobalsLayerManagerEventListener(this);
                        layerManagerEventHandler.addListener(this.layerManagerEventListener);
                        
                        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
                    }
                    
                    public void layerManagerEventListenerRemove(final AllBinaryLayer layerInterface) {
                    <xsl:call-template name="layerManagerEventListenerRemove" >
                    </xsl:call-template>
                    <xsl:text>&#10;</xsl:text>
                    }

                    public void reset() {

                        //objects - all - Sprite, TileMap::CollisionMask, TileMap::TileMap, ParticleSystem::ParticleEmitter, PrimitiveDrawing::Drawer, TextObject::Text, TextInput::TextInputObject, TextEntryObject::TextEntry, PanelSpriteSlider::PanelSpriteSlider
            <xsl:for-each select="objects" >

                <xsl:variable name="initialVariablesValue" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="initialVariables/value" /></xsl:with-param><xsl:with-param name="find" >-</xsl:with-param><xsl:with-param name="replacementText" >Neg</xsl:with-param></xsl:call-template></xsl:variable>

                        //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="type" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each>
                        //<xsl:value-of select="name" />GDObjectList<xsl:value-of select="$initialVariablesValue" />.clear();
                        <xsl:value-of select="name" />GDGameLayerList<xsl:value-of select="$initialVariablesValue" />.clear();
                        <xsl:if test="type = 'TextObject::Text'" >
                        <xsl:value-of select="name" />RectangleList<xsl:value-of select="$initialVariablesValue" />.clear();
                        </xsl:if>

                        <xsl:value-of select="name" />CacheGDGameLayerList.clear();
                        <xsl:value-of select="name" />GDGameLayerDestroyedList.clear();

            </xsl:for-each>

                    }
                    
                    public String VariableString(final String string) {
                        return string;
                    }

                }
    </xsl:template>

    <xsl:template name="startupDimension">
        <xsl:param name="expression"/>
        <xsl:param name="original"/>
        <xsl:param name="fallback"/>
        <xsl:variable name="left" select="number(substring-before($expression,'*'))"/>
        <xsl:variable name="right" select="number(substring-after($expression,'*'))"/>
        <xsl:choose>
            <xsl:when test="number($expression) &gt;= 1"><xsl:value-of select="floor($expression)"/></xsl:when>
            <xsl:when test="$left &gt; 0 and $right &gt; 0 and $left * $right &gt;= 1"><xsl:value-of select="floor($left * $right)"/></xsl:when>
            <xsl:when test="number($original) &gt; 0"><xsl:value-of select="round($original)"/></xsl:when>
            <xsl:otherwise><xsl:value-of select="$fallback"/></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:key name="objectsByName" match="objects" use="name" />

    <xsl:key name="objectsGroupsByName" match="objectsGroups" use="name" />

</xsl:stylesheet>
