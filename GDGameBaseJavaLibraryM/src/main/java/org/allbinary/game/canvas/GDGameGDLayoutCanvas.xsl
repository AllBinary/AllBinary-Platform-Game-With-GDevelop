<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />

    <xsl:output method="html" indent="yes" />
    
    <xsl:template match="/game">
        <xsl:variable name="captureFrame" select="boolean(layouts[position() - 1 = <GD_CURRENT_INDEX>]//actions[type/value='Screenshot::TakeScreenshot'] | externalEvents//actions[type/value='Screenshot::TakeScreenshot'])"/>

/*
* AllBinary Open License Version 1
* Copyright (c) 2011 AllBinary
*
* By agreeing to this license you and any business entity you represent are
* legally bound to the AllBinary Open License Version 1 legal agreement.
*
* You may obtain the AllBinary Open License Version 1 legal agreement from
* AllBinary or the root directory of AllBinary's AllBinary Platform repository.
*
* Created By: Travis Berthelot
*
*/

package org.allbinary.game.canvas;

import javax.microedition.lcdui.CommandListener;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;

import org.allbinary.J2MEUtil;
import org.allbinary.game.init.GDGameStaticInitializerFactory;
        <xsl:for-each select="layouts" >
            <xsl:variable name="layoutName" select="name" />
            <xsl:variable name="layoutWords">
                <xsl:call-template name="camelcase">
                    <xsl:with-param name="text" select="translate($layoutName, '_', ' ')"/>
                </xsl:call-template>
            </xsl:variable>
            <xsl:variable name="layoutClassName" select="translate($layoutWords, ' ', '')"/>
            <xsl:variable name="layoutIndex" select="position() - 1" />
            <xsl:if test="number($layoutIndex) = <GD_CURRENT_INDEX>" >
import org.allbinary.game.level.GDGame<xsl:value-of select="$layoutClassName" />LevelBuilder;
            </xsl:if>
        </xsl:for-each>
    
import org.allbinary.input.accelerometer.AccelerometerSensorFactory;
import org.allbinary.input.gyro.AllBinaryOrientationSensor;
import org.allbinary.input.gyro.GyroSensorFactory;
import org.allbinary.media.audio.GDGameSoundsFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringUtil;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.GameInfo;
import org.allbinary.game.GameTypeFactory;
import org.allbinary.game.IntermissionFactory;
import org.allbinary.canvas.FullScreenUtil;
import org.allbinary.debug.DebugFactory;
import org.allbinary.debug.NoDebug;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer;
import org.allbinary.game.configuration.GameSpeed;
import org.allbinary.game.configuration.event.ChangedGameFeatureListener;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeature;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.combat.canvas.CombatGameCanvas;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.displayable.canvas.BaseMenuBehavior;
import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable;
import org.allbinary.game.displayable.canvas.StartIntermissionPaintable;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.input.PlayerGameInput;
import org.allbinary.game.input.event.DownKeyEventHandler;
import org.allbinary.game.input.event.UpKeyEventHandler;
import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
<xsl:if test="/game/properties/gdGameLibraries='Recast4j' and /game/layouts/gdNavigation">
import org.allbinary.game.scene3d.GDRecast4jNavigation;
</xsl:if>
<xsl:if test="/game/layouts/objects/gdSkeleton">
import org.allbinary.game.layer.GDSkeletalSprite;
import org.allbinary.game.spine.GDSpineSprite;
</xsl:if>
import org.allbinary.game.layer.PaintableLayerComposite;
import org.allbinary.game.layer.PlayerGameInputGameLayer;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.map.GDGeographicMap;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.game.gd.resource.GDLazyResources;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.NoHighScoresFactory;
import org.allbinary.game.state.GameState;
import org.allbinary.game.tick.OptimizedTickableLayerProcessor;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.media.audio.music.MusicManagerFactory;
import org.allbinary.game.layer.hud.event.GameNotificationEventHandler;
import org.allbinary.graphics.opengles.CurrentDisplayableFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.graphics.paint.NullPaintable;
import org.allbinary.graphics.paint.InitUpdatePaintable;
import org.allbinary.graphics.paint.NullInitUpdatePaintable;
import org.allbinary.graphics.paint.Paintable;
import org.allbinary.graphics.paint.PaintableInterface;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;    
import org.allbinary.layer.event.LayerManagerEventHandler;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.media.AllBinaryVibration;
import org.allbinary.media.audio.AllBinaryMediaManager;
import org.allbinary.game.displayable.canvas.GameProcessor;
import org.allbinary.game.displayable.canvas.InitGameProcessor;

        <xsl:for-each select="layouts" >
            <xsl:variable name="layoutIndex" select="position() - 1" />
            <xsl:if test="number($layoutIndex) = <GD_CURRENT_INDEX>" >
<xsl:if test="objects/gdLight or $captureFrame">import org.allbinary.game.layer.GDCameraProjection;
</xsl:if>import org.allbinary.game.canvas.GD<xsl:value-of select="$layoutIndex" />LayoutUtil;
import org.allbinary.media.audio.GD<xsl:value-of select="$layoutIndex" />GameMusicFactory;
            </xsl:if>
        </xsl:for-each>
import org.allbinary.media.audio.PlayerQueue;
import org.allbinary.media.audio.PrimaryPlayerQueueFactory;
import org.allbinary.media.audio.SecondaryPlayerQueueFactory;
import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.music.MusicManager;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil;    
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;

        <xsl:for-each select="layouts" >
            <xsl:variable name="layoutName" select="name" />
            <xsl:variable name="layoutWords">
                <xsl:call-template name="camelcase">
                    <xsl:with-param name="text" select="translate($layoutName, '_', ' ')"/>
                </xsl:call-template>
            </xsl:variable>
            <xsl:variable name="layoutClassName" select="translate($layoutWords, ' ', '')"/>
            <xsl:variable name="layoutIndex" select="position() - 1" />
            <xsl:if test="number($layoutIndex) = <GD_CURRENT_INDEX>" >
public class GDGame<xsl:value-of select="$layoutClassName" />Canvas extends CombatGameCanvas //MultiPlayerGameCanvas //AllBinaryGameCanvas
{

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();
    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    private final ImageCache imageCache = ImageCacheFactory.getInstance();
        
    private final String GD_LAYOUT_COLOR = "GDLayout<xsl:value-of select="position()" />Color";
    
    private final int WAIT = GameSpeed.getInstance().getDelay();

    private final int portion = 4;
    
    private final GDResources gdResources = GDResources.getInstance();
    private final BaseGDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    private final StringMaker stringBuilder = new StringMaker();

    private SpecialAnimation specialAnimation = SpecialAnimation.getInstance();
    private PaintableInterface tileLayerPaintable = NullPaintable.getInstance();
    
    private final GDGameInputProcessor gdGameInputProcessor = new GDGameInputProcessor();

    private final DownKeyEventHandler downKeyEventHandler = DownKeyEventHandler.getInstance();
    private final UpKeyEventHandler upKeyEventHandler = UpKeyEventHandler.getInstance();
    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
 
    private final MusicManager musicManager;
       
    private final AbeClientInformationInterface abeClientInformation;
    
    public GDGame<xsl:value-of select="$layoutClassName" />Canvas(final AbeClientInformationInterface abeClientInformation,
        final CommandListener commandListener, final AllBinaryGameLayerManager allBinaryGameLayerManager) 
        throws Exception
    {
        super(commandListener, allBinaryGameLayerManager,
                //new BasicHighScoresFactory(abeClientInformation,, GDGameSoftwareInfo.getInstance()),
                NoHighScoresFactory.getInstance(),
                new GDGameStaticInitializerFactory(),
           //new BasicBuildGameInitializerFactory(),
           false);
        <xsl:for-each select="/game/gdLocalDialogue">
        GDDialogueTree.register("<xsl:value-of select="name"/>", new String[] {
            <xsl:for-each select="chunks">"<xsl:value-of select="."/>",</xsl:for-each>
        });
        </xsl:for-each>
        <xsl:if test="/game/properties/gdGameLibraries='Recast4j' and gdNavigation">
        GDPathMotion.registerNavigation((cells, columns, rows) -<xsl:text disable-output-escaping="yes">&gt;</xsl:text>
            GDRecast4jNavigation.fromGrid(cells, columns, rows, 1f)::findPath);
        </xsl:if>
        <xsl:for-each select="objects/gdSkeleton">
        GDSkeletalSprite.register("<xsl:value-of select="key"/>",new GDSpineSprite.Factory(
            new String[]{<xsl:for-each select="json">"<xsl:value-of select="."/>",</xsl:for-each>},
            new String[]{<xsl:for-each select="atlas">"<xsl:value-of select="."/>",</xsl:for-each>},
            new String[]{<xsl:for-each select="pages">"<xsl:value-of select="name"/>",</xsl:for-each>},
            new String[]{<xsl:for-each select="pages">"<xsl:value-of select="file"/>",</xsl:for-each>},
            new String[]{<xsl:for-each select="repeat">"<xsl:value-of select="."/>",</xsl:for-each>},
            <xsl:value-of select="skeletonOrigin='true'"/>,<xsl:value-of select="binary='true'"/>));
        </xsl:for-each>

        <xsl:if test="number($layoutIndex) = 1" >
        this.imageCache.initProgress();
        final String[] resourceStringArray = this.gdResources.resourceStringArray;
        this.gdResources.currentLayoutRequiredTotal = resourceStringArray.length;
        </xsl:if>
        <xsl:if test="number($layoutIndex) != 1" >
        this.gdResources.currentLayoutRequiredTotal = 0;
        </xsl:if>
        
        this.abeClientInformation = abeClientInformation;
        
        this.musicManager = MusicManagerFactory.createMusicManager(GD<xsl:value-of select="$layoutIndex" />GameMusicFactory.getInstance().soundList);

        this.cleanupGame();

        LayerManagerEventHandler.getInstance().addListener(GroupLayerManagerListener.getInstance());

        //this.specialAnimation = GD<xsl:value-of select="$layoutIndex" />SpecialAnimation.getInstance(this, allBinaryGameLayerManager);

        //this.setPlayingGameState();

        <xsl:variable name="foundSceneBackground" >
            <xsl:for-each select="events" >
                   <xsl:for-each select="events" >
                       <xsl:for-each select="events" >
                           <xsl:for-each select="actions" >
                               <xsl:variable name="typeValue" select="type/value" />
                               <xsl:if test="$typeValue = 'SceneBackground'" >found
                               </xsl:if>
                           </xsl:for-each>
                       </xsl:for-each>
                   </xsl:for-each>
               </xsl:for-each>
        </xsl:variable>
            
        <!-- Multiple choices are conditional. Their action nodes apply the selected color at run time. -->
        <xsl:if test="normalize-space($foundSceneBackground) = 'found'" >
               <xsl:for-each select="events" >
                   <xsl:for-each select="events" >
                       <xsl:for-each select="events" >
                           <xsl:for-each select="actions" >
                               <xsl:variable name="typeValue" select="type/value" />
                               <xsl:if test="$typeValue = 'SceneBackground'" >
        //SceneBackground - this is probably better handled as gdnode.
        final BasicColor backgroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(
                                basicColorUtil.getARGB(255,
                               <xsl:for-each select="parameters" ><xsl:value-of select="translate(translate(text(), '\&quot;', ''), ';', ',')" /></xsl:for-each>));
                               //GD_LAYOUT_COLOR
        final BasicColor foregroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(
                                basicColorUtil.getARGB(255,
                               255-backgroundBasicColor.red, 255-backgroundBasicColor.green, 255-backgroundBasicColor.blue));
                               //GD_LAYOUT_COLOR
                               </xsl:if>
                           </xsl:for-each>
                       </xsl:for-each>
                   </xsl:for-each>
               </xsl:for-each>
        </xsl:if>

        <xsl:if test="not(normalize-space($foundSceneBackground) = 'found')" >
        //Using Layout Color before any - //SceneBackground Action
        final BasicColor backgroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(
                                this.basicColorUtil.getARGB(255,
                               <xsl:value-of select="r" />, <xsl:value-of select="v" />, <xsl:value-of select="b" />));
                               //GD_LAYOUT_COLOR
        final BasicColor foregroundBasicColor = this.smallBasicColorCacheFactory.getAndOrCreate(
                                this.basicColorUtil.getARGB(255,
                               255-backgroundBasicColor.red, 255-backgroundBasicColor.green, 255-backgroundBasicColor.blue));
                               //GD_LAYOUT_COLOR
        </xsl:if>
        
        this.gameLayerManager.setBackgroundBasicColor(backgroundBasicColor);
        this.gameLayerManager.setForegroundBasicColor(foregroundBasicColor);
    }

    <!-- 
    public GDGame<xsl:value-of select="$layoutClassName" />Canvas(AllBinaryGameLayerManager allBinaryGameLayerManager)
    throws Exception
    {
        this(null, allBinaryGameLayerManager);
    }-->

    <xsl:variable name="name2" ><xsl:call-template name="lower-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template></xsl:variable>
    <xsl:if test="number($layoutIndex) = 0 or position() = last() or contains($name2, 'game_options') or contains($name2, 'score') or contains($name2, 'over')" >
    @Override
    public BaseMenuBehavior getInGameMenuBehavior() {
        return BaseMenuBehavior.getInstance();
    }
    </xsl:if>

    private final InitGameProcessor initGameProcessor = new InitGameProcessor(this);
    @Override
    protected void setProcessGameProcessorInit() {
        if(ProgressCanvasFactory.getInstance().isInGame()) {
            this.setProcessGameProcessor(new GameProcessor(this));
            if(this.getMainStateProcessor() == this.initGameProcessor) {
                if (this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE) {
                    this.setMainStateProcessor(this.getProcessGameProcessor());
                }
            }
        } else {
            this.setProcessGameProcessor(this.initGameProcessor);
        }
    }

    public void setPlayingGameState()
    {
        this.setWait(this.WAIT);

        //super.setPlayingGameState();

        this.setGameSpecificPaintableP(
                new Paintable()
        {
            final SpecialAnimation specialAnimation = GD<xsl:value-of select="$layoutIndex" />SpecialAnimation.getInstance();

            @Override
            public void paint(Graphics graphics)
            {
                this.specialAnimation.paintXY(graphics, 0, 0);
            }

            @Override
            public void paintThreed(Graphics graphics)
            {
                this.specialAnimation.paintThreedXYZ(graphics, 0, 0, 0);
            }

        }
        );

    }

    @Override
    public void open()
    {
        super.open();
        this.specialAnimation.open();
    }

    @Override
    public void close()
    {
        super.close();
        this.specialAnimation.close();
    }

    @Override
    protected void initSpecialPaint()
    {
        super.initSpecialPaint();

        <xsl:if test="number($layoutIndex) = 0 or position() = last() or contains($name2, 'game_options') or contains($name2, 'score') or contains($name2, 'over')" >
        GameNotificationEventHandler.getInstance().enabled = false;
        this.setStartIntermissionPaintable(NullInitUpdatePaintable.getInstance());
        </xsl:if>
            
        <xsl:if test="not(number($layoutIndex) = 0 or position() = last() or contains($name2, 'game_options') or contains($name2, 'score') or contains($name2, 'over'))" >
        GameNotificationEventHandler.getInstance().enabled = true;
        final StringUtil stringUtil = StringUtil.getInstance();
            

        class GDStartIntermissionPaintable extends StartIntermissionPaintable {

            //Font.getDefaultFont()
            GDStartIntermissionPaintable(final AllBinaryGameCanvas combatGameCanvas) {
                super(combatGameCanvas, new String[] {StringUtil.getInstance().EMPTY_STRING}, BasicColorFactory.getInstance().RED, Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 24));
                this.lineYOffsetArray = new int[]{0};
            }

//            @Override
//            public void updateMeasurement(final Graphics graphics) {
//                super.updateMeasurement(graphics);
//            }
        };
        
        this.setStartIntermissionPaintable(new GDStartIntermissionPaintable(this));

        </xsl:if>
    }

    @Override
    public void mediaInit() throws Exception
    {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit");
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance());
    }

    //Don't Auto Hide instead update the list
    @Override
    protected  void updateTouch()
    throws Exception
    {
        GameInfo gameInfo = this.gameLayerManager.getGameInfo();

//        if(gameInfo.getGameType() != GameTypeFactory.getInstance().BOT)
//        {
//            BaseTouchInput nextTouchInputFactory =
//                GDGameTouchButtonsBuilder.getInstance(
//                        this.getSensorGameUpdateProcessor());
//
//            if(Features.getInstance().isFeature(
//                    TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS))
//            {
//                if(gameInfo.getCurrentLevel() - getStartLevel() >= 1)
//                {
//                    nextTouchInputFactory =
//                        GDGameNeededTouchButtonsBuilder.getInstance(
//                                this.getSensorGameUpdateProcessor());
//                }
//            }
//            this.updateCurrentTouchInputFactory(nextTouchInputFactory);
//        }
    }

    @Override
    protected synchronized void initConfigurable(final AbeClientInformationInterface abeClientInformation) throws Exception
    {
        try
        {

            final ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();

            if (ChangedGameFeatureListener.getInstance().isChanged())
            {
                super.initConfigurable(abeClientInformation);

                //progressCanvas.addNormalPortion(this.portion, "Group Manager");
                //GroupLayerManagerListener.getInstance().init(SIZE);

                AllBinaryVibration.init();

                super.initConfigurablePortion(this.portion);

                ChangedGameFeatureListener.getInstance().setChanged(false);

                if (!this.isRunning())
                {
                    return;
                }
            } else
            {
            	progressCanvas.addNormalPortion(4, "Skipping Configurable");
            }

        } catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
        }
    }

    @Override
    protected void threadInit() throws Exception
    {
        try
        {
            //this.logUtil.putF(this.commonStrings.START, this, "threadInit");

            final int portion = 60;
            super.initApp(this.abeClientInformation);

            if (!this.isRunning())
            {
                return;
            }

            if (!this.isInitialized())
            {
                if (!this.isRunning())
                {
                    return;
                }

                ProgressCanvas progressCanvas =
                    ProgressCanvasFactory.getInstance();

                progressCanvas.addNormalPortion(this.portion, "Main Processors");

                this.setWait(this.WAIT);
                this.loadState();

                BasicArrayList list = new BasicArrayListD();

                Features features = Features.getInstance();

                GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();

                if (features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR))
                {
                    list.add(new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer());
                }

                if (features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR))
                {
                    //GD key input is processed via the GDGlobals input processor array.
                    //list.add(new GDGameInputProcessor());
                    list.add(new OptimizedGameInputLayerProcessorForCollidableLayer());
                }

                //if (features.isFeature(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR))
                //{
                //    list.add(new OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer());
                //}

                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR))
                {
                    list.add(new OptimizedTickableLayerProcessor());
                }

                this.gameLayerManager.setLayerProcessorList(list);

                progressCanvas.addNormalPortion(this.portion, "Initializing Game");
            }

            this.addPlayerGameInput(this.gdGameInputProcessor.getPlayerGameInput());

            this.buildGame(false);

            <xsl:if test="number($layoutIndex) = 0" >
            FullScreenUtil.getInstance().initOnRun(this, this.getCustomCommandListener());
            //this.close();
            </xsl:if>
        
        } catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e);
        }
    }

    public void buildGame(boolean isProgress) throws Exception
    {
        //this.logUtil.putF(this.commonStrings.START, this, "buildGame");
    
        this.specialAnimation = GD<xsl:value-of select="$layoutIndex" />SpecialAnimation.getInstance(this, this.gameLayerManager);
        this.setPlayingGameState();
        
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel());

        final ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();

        int portion = 30;
        if (isProgress <xsl:text disable-output-escaping="yes" >&amp;&amp;</xsl:text> this.isMainCanvas())
        {
            progressCanvas.start();

            this.getCustomCommandListener().commandAction(
                    MyCommandsFactory.getInstance().SET_DISPLAYABLE,
                    progressCanvas);
            //progressCanvas.waitUntilDisplayed();
            portion = 4;
        }

        //Combat games
        //this.cleanupGame();
        PrimaryPlayerQueueFactory.getInstance().clear();
        SecondaryPlayerQueueFactory.getInstance().clear();

        if (!this.isRunning())
        {
            return;
        }

        //this.getLayerManager().append(new PlayerGameInputGameLayer());

        //DestroyedEventHandler.getInstance().removeAllListeners();

        //Some games update intermission here

        progressCanvas.addNormalPortion(this.portion, "Building Game Level");

        final AllBinaryGameLayerManager layerManager = this.getLayerManager();

        new GDGame<xsl:value-of select="$layoutClassName" />LevelBuilder(layerManager).build();

        progressCanvas.addNormalPortion(this.portion, "Set Background");

        <xsl:variable name="hasOneOrMoreTileMaps" ><xsl:for-each select="objects" ><xsl:if test="type = 'TileMap::TileMap'" >found</xsl:if></xsl:for-each></xsl:variable>
        <xsl:variable name="hasOneOrMoreTiledSprites" ><xsl:for-each select="objects" ><xsl:if test="type = 'TiledSpriteObject::TiledSprite'" >found</xsl:if></xsl:for-each></xsl:variable>
        
        <xsl:if test="contains($hasOneOrMoreTileMaps, 'found')" >
        //Some games update backgrounds here
        final GeographicMapCompositeInterface geographicMapCompositeInterface = 
            (GeographicMapCompositeInterface) layerManager;
        
        final BasicGeographicMap[] geographicMapInterfaceArray = 
            geographicMapCompositeInterface.getGeographicMapInterface();

        //layerManager.setBackgroundBasicColor(
                //geographicMapInterface.getBackgroundBasicColor());

        //layerManager.setForegroundBasicColor(
                //geographicMapInterface.getForegroundBasicColor());
        
            /*
            final Layer[] layerArray = new Layer[geographicMapInterfaceArray.length + 1];
            
            if (features.isFeature(RaceTrackGameFeature.MINI_MAP))
            {
                //if (openGLFeatureUtil.isAnyThreed())
                //{
                    //this.layerArray[0] = new ImageMiniMapLayer(miniMap, new StaticViewPosition(0, 20, 0));
                //}
                //else
                //{
                layerArray[0] = new MiniMapLayer(miniMap, new StaticViewPosition(0, 20, 0));
                //}
            }
            else
            {
                layerArray[0] = NullLayer.getInstance();
            }
            */

        //this.tileLayerPaintable = new PaintableLayerComposite(BasicGeographicMapUtil.getInstance().createAllBinaryTiledLayerArray(geographicMapInterfaceArray, layerArray, 1));
            
        this.tileLayerPaintable = new PaintableLayerComposite(BasicGeographicMapUtil.getInstance().createAllBinaryTiledLayerArray(geographicMapInterfaceArray));
        </xsl:if>

        <xsl:if test="contains($hasOneOrMoreTiledSprites, 'found')" >
        //this.tileLayerPaintable = new PaintableLayerComposite(BasicGeographicMapUtil.getInstance().createAllBinaryTiledLayerArray(geographicMapInterfaceArray));
        </xsl:if>

        //this.playerLayer = ((GDGameLayerManager) this.getLayerManager()).getPlayerLayer();

        //DestroyedEventHandler.getInstance().addListener((EventListenerInterface) playerLayer);

        if (!this.isRunning())
        {
            return;
        }

        //this.gameLayerManager.append(new PlayerGameInputGameLayer(0));

        progressCanvas.addNormalPortion(this.portion, "Ending Custom Build");

        if (this.gameLayerManager.getGameInfo().getGameType() != GameTypeFactory.getInstance().BOT)
        {
            //PrimaryPlayerQueueFactory.getInstance().add(
                    //GameSounds.getBegin());
        }

        super.buildGame(this.portion);

        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);

        // A canvas not in this.gameStateFactory.PLAYING_GAME_STATE will not appear in
        // democanvas
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE);
    }

    @Override
    public void setGameState(GameState gameState) throws Exception
    {
        super.setGameState(gameState);

        IntermissionFactory intermissionFactory = IntermissionFactory.getInstance();

        if (this.getGameState() == this.gameStateFactory.PLAYING_GAME_STATE)
        {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
        else if (this.getGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE
                || this.getGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE
                || this.getGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)
        {
            //GameKeyEventHandler.getInstance().addListener(this.getIntermissionPlayerGameInput());

            //this.setMainStateProcessor(this.processEndIntermissionProcessor);
        }
        else
        {
            // Game plays in non intermission and after death
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
    }

//    private final Paintable paintable = 
//            new Paintable() {
//        public void paint(Graphics graphics) {
//            final int halfHeight = GameTickDisplayInfoSingleton.getInstance().getLastHalfHeight();
//            graphics.drawString(gyroOrientationSensor.toString(), 0, halfHeight + 30 + 60, 0);
//            graphics.drawString(accelerometerOrientationSensor.toString(), 0, halfHeight + 30 + 75, 0);
//        }
//    };
    
    private final InitUpdatePaintable gamePerformanceInitUpdatePaintable =
        //new InitUpdatePaintable();
        new GamePerformanceInitUpdatePaintable();

    private final AllBinaryOrientationSensor gyroOrientationSensor = GyroSensorFactory.getInstance();
    private final AllBinaryOrientationSensor accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();

    //private String soundQueue = PrimaryPlayerQueueFactory.getInstance().toString();

    //private boolean isFirst = true;
    //private final String DRAW = "draw";

    @Override
    public void draw(Graphics graphics)
    {

        //if (this.isFirst)
        //{
            //this.isFirst = false;
            //this.logUtil.put(this.commonStrings.START, this, DRAW);
        //}

<xsl:if test="objects/gdLight or $captureFrame">        final Graphics screenGraphics = graphics;
        final GDCameraProjection projection = GDCameraProjection.getInstance();
        graphics = projection.beginLighting(screenGraphics);
</xsl:if>        this.clear(graphics);

        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor());

        //graphics.drawString(TEXT, 0, halfHeight, 0);

        //graphics.drawString(soundQueue, 0, halfHeight + 15, 0);

        this.tileLayerPaintable.paint(graphics);

    	this.gameLayerManager.paint(graphics, 0, 0);
<xsl:if test="objects/gdLight or $captureFrame">        projection.finishLighting(screenGraphics, graphics);
<xsl:if test="$captureFrame">        projection.publishFrame(graphics);
</xsl:if>        graphics = screenGraphics;
</xsl:if>

    	this.nonBotPaintable.paint(graphics);

        this.gameSpecificPaintable.paint(graphics);

    	////this.gamePerformanceInitUpdatePaintable.paint(graphics);
        //this.paintable.paint(graphics);

        this.touchPaintable.paint(graphics);

        this.screenCapture.saveFrame();

        this.getTouchPaintableP().paint(graphics);
        
        //final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();
        //graphics.drawString(new StringMaker().append(gameGlobalsFactory.point.getX()).append(CommonSeps.getInstance().COMMA).append(gameGlobalsFactory.point.getY()).toString(), gameGlobalsFactory.point.getX(), gameGlobalsFactory.point.getY(), 0);        
    }

    private TimeDelayHelper playerTimeDelayHelper = new TimeDelayHelper(2000);
            //890);

    private final PlayerQueue primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance();
    private final PlayerQueue secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();

    private final Features features = Features.getInstance();

    private final GameFeature soundGameFeature = GameFeatureFactory.getInstance().SOUND;

    @Override
    protected void processGame() throws Exception
    {
        if (this.playerTimeDelayHelper.isTimeTNT())
        {
            if(this.features.isFeature(this.soundGameFeature))
            {
                //this.primaryPlayerQueue.add(TestSound.getInstance());
            }
        }

        super.processGame();

        /*
        if (playerTimeDelayHelper.isTimeTNT())
        {
            if (!this.primaryPlayerQueue.process())
            {
                if (this.secondaryPlayerQueue.process())
                {
                    playerTimeDelayHelper.setStartTime();
                }
            } else
            {
                playerTimeDelayHelper.setStartTime();
            }
        }


        if (!this.primaryPlayerQueue.process())
        {
            this.secondaryPlayerQueue.process();
        }

        */

        //soundQueue = this.primaryPlayerQueue.toString();

        this.gamePerformanceInitUpdatePaintable.update();
    }

    @Override
    protected void processPlayingGame() throws Exception {

        this.gdNodeStatsFactory.reset();
    
        this.musicManager.process();

        this.gdGameInputProcessor.process(this.gameLayerManager, this.specialAnimation);

        super.processPlayingGame();

        <xsl:if test="contains($hasOneOrMoreTileMaps, 'found')" >

        //Some games update backgrounds here
        final GeographicMapCompositeInterface geographicMapCompositeInterface = 
            (GeographicMapCompositeInterface) this.getLayerManager();
        
        final BasicGeographicMap[] geographicMapInterfaceArray = 
            geographicMapCompositeInterface.getGeographicMapInterface();
            
        GDGeographicMap geographicMapInterface;
        final int size = geographicMapInterfaceArray.length;
        for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
            geographicMapInterface = (GDGeographicMap) geographicMapInterfaceArray[index];
            geographicMapInterface.update();
        }
        
        </xsl:if>

        this.specialAnimation.process();
        
        this.gdNodeStatsFactory.log(this.stringBuilder, this);
        
    }

    @Override
    public void nextSong(final Sound nextSongSound, final int leftVolume, final int rightVolume) {
        this.musicManager.nextSong(nextSongSound, leftVolume, rightVolume);
    }

    @Override
    public void endGameThread() throws Exception
    {
    	super.endGameThread();
    	
    	this.musicManager.stop();
    }

    @Override
    public void addCommands()
    {
        final GDGameCommandFactory gdGameCommandFactory = GDGameCommandFactory.getInstance();
        final GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        final MyCommandsFactory myCommandsFactory = MyCommandsFactory.getInstance();

        if (DebugFactory.getInstance() != NoDebug.getInstance())
        {
            this.addCommand(gameCommandsFactory.START_TRACE);
        }

        this.addCommand(gameCommandsFactory.RESTART_COMMAND);

        this.addCommand(myCommandsFactory.PAUSE_COMMAND);

        this.addCommand(gameCommandsFactory.QUIT_COMMAND);

        <xsl:for-each select="../layouts" >
            <xsl:variable name="name2" ><xsl:value-of select="translate(name, '_', ' ')" /></xsl:variable>
            <xsl:variable name="name3" >GDGame<xsl:call-template name="camelcase" ><xsl:with-param name="text" ><xsl:value-of select="$name2" /></xsl:with-param></xsl:call-template>Canvas</xsl:variable>
            <xsl:variable name="name" ><xsl:value-of select="translate($name3, ' ', '')" /></xsl:variable>
            <xsl:if test="contains(name, 'in_game_options')" >
        this.addCommand(gdGameCommandFactory.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>_GD_LAYOUT);
            </xsl:if>
        </xsl:for-each>

        //boolean isOverScan = OperatingSystemFactory.getInstance().getOperatingSystemInstance().isOverScan();
        
        //final Features features = Features.getInstance();

        //if(!J2MEUtil.isHTML() and !isOverScan)
        //{
            //if (TouchScreenFactory.getInstance().isTouch() and new InGameFeatures().isAny())
            //{
            //    // System.out.println("InGameOptions");
            //    this.addCommand(InGameOptionsForm.DISPLAY);
            //}

            //// this.addCommand(GameCommands.DISPLAY_SAVE_FORM);
            //this.addCommand(gameCommandsFactory.SAVE);
            //this.addCommand(gameCommandsFactory.DISPLAY_LOAD_FORM);
        //}
    }

    @Override
    public void handleRawKey(final int keyCode, final int deviceId, final boolean repeated) throws Exception {
        //final Integer keyCodeAsInteger = smallIntegerSingletonFactory.getInstance(keyCode);
        //this.upKeyEventHandler.fireEvent(keyCodeAsInteger);
        //this.upKeyEventHandler.getInstance(deviceId).fireEvent(keyCodeAsInteger);
    }

    @Override
    public void addKeyInputListener(final PlayerGameInput playerGameInput) {
        super.addKeyInputListener(playerGameInput);

        this.downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
        this.upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput);
    }

    <xsl:if test="number($layoutIndex) != 1" >
    //Do not remove on build for this layout
    @Override
    protected void removeAllGameKeyInputListenersOnBuild() {
    }
    </xsl:if>

    @Override
    public void removeKeyInputListener(final PlayerGameInput playerGameInput) {
        super.removeKeyInputListener(playerGameInput);

        this.downKeyEventHandler.removeListener(playerGameInput);
        this.upKeyEventHandler.removeListener(playerGameInput);
    }

    @Override
    public void setRunning(final boolean running)
    {
        super.setRunning(running);

        try
        {
            final Features features = Features.getInstance();
            
            //If game thread is not actually running
            if ((features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) || J2MEUtil.isHTML())
                    <xsl:text disable-output-escaping="yes" >&amp;&amp;</xsl:text> !running)
            {
                final CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.clearRunnable();
                this.end();
            }
        } catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, SET_RUNNING, e);
        }        
    }

    //Special end2 case for GDevelop
    @Override
    public void end2() {
//        try {
//            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.END);
//            this.cleanupGame();
//            this.specialAnimation = SpecialAnimation.getInstance();
//            this.setGameSpecificPaintableP(NullPaintable.getInstance());
//        } catch (Exception e)
//        {
//            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e);
//        }
    }

    //Special end case for GDevelop
    @Override
    public void end() {
        try {
            super.end();
            this.musicManager.stop();
            this.cleanupManager();
            this.specialAnimation.reset();
            //GD<xsl:value-of select="$layoutIndex" />SpecialAnimation.getInstance().clear();
            GDGameGlobals.getInstance().reset();
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.END);
        } catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END, e);
        }
    }

}
            </xsl:if>
        </xsl:for-each>
    </xsl:template>

</xsl:stylesheet>
