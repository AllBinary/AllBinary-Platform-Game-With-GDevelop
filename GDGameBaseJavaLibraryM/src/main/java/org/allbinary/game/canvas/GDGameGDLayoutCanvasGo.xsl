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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *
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
// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

type GDGamePhase1Canvas struct {
    CombatGameCanvas
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    ImageCache IImageCache
    GD_LAYOUT_COLOR string
    WAIT int
    Portion int
    GdResources *GDResources
    GdNodeStatsFactory IBaseGDNodeStats
    StringBuilder *StringMaker
    SpecialAnimation ISpecialAnimation
    TileLayerPaintable PaintableInterface
    GdGameInputProcessor *GDGameInputProcessor
    DownKeyEventHandler *DownKeyEventHandler
    UpKeyEventHandler *UpKeyEventHandler
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    MusicManager *MusicManager
    AbeClientInformation AbeClientInformationInterface
    InitGameProcessor *InitGameProcessor
    GamePerformanceInitUpdatePaintable IInitUpdatePaintable
    GyroOrientationSensor IAllBinaryOrientationSensor
    AccelerometerOrientationSensor IAllBinaryOrientationSensor
    PlayerTimeDelayHelper ITimeDelayHelper
    PrimaryPlayerQueue *PlayerQueue
    SecondaryPlayerQueue *PlayerQueue
    Features *Features
    SoundGameFeature IGameFeature
}


func (this *GDGamePhase1Canvas) initFields() {
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.ImageCache = ImageCacheFactory_GetInstance()
    this.GD_LAYOUT_COLOR = "GDLayout1Color"
    this.WAIT = GameSpeed_GetInstance().GetDelay()
    this.Portion = 4
    this.GdResources = GDResources_GetInstance()
    this.GdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.StringBuilder = NewStringMaker()
    this.SpecialAnimation = SpecialAnimation_GetInstance()
    this.TileLayerPaintable = NullPaintable_GetInstance()
    this.GdGameInputProcessor = NewGDGameInputProcessor()
    this.DownKeyEventHandler = DownKeyEventHandler_GetInstance()
    this.UpKeyEventHandler = UpKeyEventHandler_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    
    
    this.InitGameProcessor = NewInitGameProcessor(this)
    this.GamePerformanceInitUpdatePaintable = NewGamePerformanceInitUpdatePaintable()
    this.GyroOrientationSensor = GyroSensorFactory_GetInstance()
    this.AccelerometerOrientationSensor = AccelerometerSensorFactory_GetInstance()
    this.PlayerTimeDelayHelper = NewTimeDelayHelper(2000)
    this.PrimaryPlayerQueue = PrimaryPlayerQueueFactory_GetInstance()
    this.SecondaryPlayerQueue = SecondaryPlayerQueueFactory_GetInstance()
    this.Features = Features_GetInstance()
    this.SoundGameFeature = GameFeatureFactory_GetInstance().SOUND
}


func NewGDGamePhase1Canvas(abeClientInformation AbeClientInformationInterface, commandListener CommandListener, allBinaryGameLayerManager IAllBinaryGameLayerManager) *GDGamePhase1Canvas {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

commandListener = JavaDesktopDynamic(commandListener)

allBinaryGameLayerManager = JavaDesktopDynamic(allBinaryGameLayerManager)

javaObject := new(GDGamePhase1Canvas)
 return JavaInit_NewGDGamePhase1Canvas(javaObject, javaObject, abeClientInformation, commandListener, allBinaryGameLayerManager) }
func JavaInit_NewGDGamePhase1Canvas(this *GDGamePhase1Canvas, javaSelf any, abeClientInformation AbeClientInformationInterface, commandListener CommandListener, allBinaryGameLayerManager IAllBinaryGameLayerManager) *GDGamePhase1Canvas {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

commandListener = JavaDesktopDynamic(commandListener)

allBinaryGameLayerManager = JavaDesktopDynamic(allBinaryGameLayerManager)

    
        JavaInit_NewCombatGameCanvas(&amp;this.CombatGameCanvas, javaSelf, commandListener, allBinaryGameLayerManager, NoHighScoresFactory_GetInstance(), NewGDGameStaticInitializerFactory(), false)
        this.initFields()
        this.GdResources.CurrentLayoutRequiredTotal = 0
        this.AbeClientInformation = abeClientInformation
        this.MusicManager = MusicManagerFactory_CreateMusicManager(GD0GameMusicFactory_GetInstance().SoundList)
        this.CleanupGame()
        LayerManagerEventHandler_GetInstance().AddListener(GroupLayerManagerListener_GetInstance())
        var backgroundBasicColor *BasicColor = this.SmallBasicColorCacheFactory.GetAndOrCreate(this.BasicColorUtil.GetARGB(255, 99, 99, 99)); _ = backgroundBasicColor
        var foregroundBasicColor *BasicColor = this.SmallBasicColorCacheFactory.GetAndOrCreate(this.BasicColorUtil.GetARGB(255, 255 - int(backgroundBasicColor.Red), 255 - int(backgroundBasicColor.Green), 255 - int(backgroundBasicColor.Blue))); _ = foregroundBasicColor
        this.GameLayerManager.SetBackgroundBasicColor(backgroundBasicColor)
        this.GameLayerManager.SetForegroundBasicColor(foregroundBasicColor)
    return this
}


func (this *GDGamePhase1Canvas) GetInGameMenuBehavior() IBaseMenuBehavior {
        return BaseMenuBehavior_GetInstance()
}


func (this *GDGamePhase1Canvas) SetProcessGameProcessorInit() {
        if ProgressCanvasFactory_GetInstance().IsInGame() {
            this.SetProcessGameProcessor(NewGameProcessor(this))
            if this.GetMainStateProcessor() == this.InitGameProcessor {
                if this.GetGameState() == this.GameStateFactory.PLAYING_GAME_STATE {
                    this.SetMainStateProcessor(this.GetProcessGameProcessor())
                }
            }
        } else {
            this.SetProcessGameProcessor(this.InitGameProcessor)
        }
}


func (this *GDGamePhase1Canvas) SetPlayingGameState() {
        this.SetWait(this.WAIT)
        this.SetGameSpecificPaintableP(NewGDGamePhase1Canvas_Anonymous1(this, NewPaintable()))
}


func (this *GDGamePhase1Canvas) Open() {
        this.CombatGameCanvas.Open()
        this.SpecialAnimation.Open()
}


func (this *GDGamePhase1Canvas) Close() {
        this.CombatGameCanvas.Close()
        this.SpecialAnimation.Close()
}


func (this *GDGamePhase1Canvas) InitSpecialPaint() {
        this.CombatGameCanvas.InitSpecialPaint()
        GameNotificationEventHandler_GetInstance().Enabled = false
        this.SetStartIntermissionPaintable(NullInitUpdatePaintable_GetInstance())
}


// throws Exception
func (this *GDGamePhase1Canvas) MediaInit() {
        this.LogUtil.PutF(this.CommonStrings.START, this, "mediaInit")
        AllBinaryMediaManager_Init(GDGameSoundsFactory_GetInstance())
}


// throws Exception
func (this *GDGamePhase1Canvas) UpdateTouch() {
        var gameInfo *GameInfo = this.GameLayerManager.GetGameInfo(); _ = gameInfo
}


// throws Exception
// synchronized
func (this *GDGamePhase1Canvas) InitConfigurable(abeClientInformation AbeClientInformationInterface) {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "initConfigurable", e)
                }
            }()
            var progressCanvas IProgressCanvas = ProgressCanvasFactory_GetInstance(); _ = progressCanvas
            if ChangedGameFeatureListener_GetInstance().IsChanged() {
                this.CombatGameCanvas.InitConfigurable(abeClientInformation)
                AllBinaryVibration_Init()
                this.CombatGameCanvas.InitConfigurablePortion(this.Portion)
                ChangedGameFeatureListener_GetInstance().SetChanged(false)
                if !JavaDesktopDynamic[IRunnableCanvas](this).IsRunning() {
                    tryControl1 = 1; return
                }
            } else {
                progressCanvas.AddNormalPortion(4, "Skipping Configurable")
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


// throws Exception
func (this *GDGamePhase1Canvas) ThreadInit() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "_init", e)
                }
            }()
            var portion int = 60; _ = portion
            this.CombatGameCanvas.InitApp(this.AbeClientInformation)
            if !JavaDesktopDynamic[IRunnableCanvas](this).IsRunning() {
                tryControl1 = 1; return
            }
            if !this.IsInitialized() {
                if !JavaDesktopDynamic[IRunnableCanvas](this).IsRunning() {
                    tryControl1 = 1; return
                }
                var progressCanvas IProgressCanvas = ProgressCanvasFactory_GetInstance(); _ = progressCanvas
                progressCanvas.AddNormalPortion(this.Portion, "Main Processors")
                this.SetWait(this.WAIT)
                this.LoadState()
                var list IBasicArrayList = NewBasicArrayListD(); _ = list
                var features *Features = Features_GetInstance(); _ = features
                var gameFeatureFactory *GameFeatureFactory = GameFeatureFactory_GetInstance(); _ = gameFeatureFactory
                if features.IsFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR) {
                    list.Add(NewOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer())
                }
                if features.IsFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR) {
                    list.Add(NewOptimizedGameInputLayerProcessorForCollidableLayer())
                }
                if features.IsFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR) {
                    list.Add(NewOptimizedTickableLayerProcessor())
                }
                this.GameLayerManager.SetLayerProcessorList(list)
                progressCanvas.AddNormalPortion(this.Portion, "Initializing Game")
            }
            this.AddPlayerGameInput(this.GdGameInputProcessor.GetPlayerGameInput())
            this.BuildGame_Java(false)
            FullScreenUtil_GetInstance().InitOnRun(this, this.GetCustomCommandListener())
            return
        }(); tryControl1 == 1 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            return
        }
}


// throws Exception
func (this *GDGamePhase1Canvas) BuildGame_Java(isProgress bool) {
        this.SpecialAnimation = GD0SpecialAnimation_GetInstance(this, this.GameLayerManager)
        this.SetPlayingGameState()
        this.LoadResources(this.GameLayerManager.GetGameInfo().GetCurrentLevel())
        var progressCanvas IProgressCanvas = ProgressCanvasFactory_GetInstance(); _ = progressCanvas
        var portion int = 30; _ = portion
        if isProgress &amp;&amp; this.IsMainCanvas() {
            progressCanvas.Start()
            this.GetCustomCommandListener().CommandAction(MyCommandsFactory_GetInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        }
        PrimaryPlayerQueueFactory_GetInstance().Clear()
        SecondaryPlayerQueueFactory_GetInstance().Clear()
        if !JavaDesktopDynamic[IRunnableCanvas](this).IsRunning() {
            return
        }
        progressCanvas.AddNormalPortion(this.Portion, "Building Game Level")
        var layerManager IAllBinaryGameLayerManager = this.GetLayerManager(); _ = layerManager
        NewGDGamePhase1LevelBuilder(layerManager).Build()
        progressCanvas.AddNormalPortion(this.Portion, "Set Background")
        if !JavaDesktopDynamic[IRunnableCanvas](this).IsRunning() {
            return
        }
        progressCanvas.AddNormalPortion(this.Portion, "Ending Custom Build")
        if this.GameLayerManager.GetGameInfo().GetGameType() != GameTypeFactory_GetInstance().BOT {
        }
        this.CombatGameCanvas.BuildGame(this.Portion)
        this.GetStartIntermissionInterface().SetEnabled(true)
        this.GetEndLevelIntermissionInterface().SetEnabled(false)
        this.SetGameState(this.GameStateFactory.PLAYING_GAME_STATE)
}


// throws Exception
func (this *GDGamePhase1Canvas) SetGameState(gameState *GameState) {
        this.CombatGameCanvas.SetGameState(gameState)
        var intermissionFactory *IntermissionFactory = IntermissionFactory_GetInstance(); _ = intermissionFactory
        if this.GetGameState() == this.GameStateFactory.PLAYING_GAME_STATE {
            this.SetMainStateProcessor(this.GetProcessGameProcessor())
        } else if this.GetGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.GetGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.GetGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE {
        } else {
            this.SetMainStateProcessor(this.GetProcessGameProcessor())
        }
}


func (this *GDGamePhase1Canvas) Draw_Java(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

        this.Clear(graphics)
        this.BasicSetColorUtil.SetBasicColorP(graphics, this.GameLayerManager.GetForegroundBasicColor())
        this.TileLayerPaintable.Paint(graphics)
        this.GameLayerManager.Paint(graphics, 0, 0)
        this.NonBotPaintable.Paint(graphics)
        this.GameSpecificPaintable.Paint(graphics)
        this.TouchPaintable.Paint(graphics)
        this.ScreenCapture.SaveFrame()
        this.GetTouchPaintableP().Paint(graphics)
}


// throws Exception
func (this *GDGamePhase1Canvas) ProcessGame() {
        if this.PlayerTimeDelayHelper.IsTimeTNT() {
            if this.Features.IsFeature(this.SoundGameFeature) {
            }
        }
        this.CombatGameCanvas.ProcessGame()
        this.GamePerformanceInitUpdatePaintable.Update()
}


// throws Exception
func (this *GDGamePhase1Canvas) ProcessPlayingGame() {
        this.GdNodeStatsFactory.Reset()
        this.MusicManager.Process()
        this.GdGameInputProcessor.Process(this.GameLayerManager, this.SpecialAnimation)
        this.CombatGameCanvas.ProcessPlayingGame()
        this.SpecialAnimation.Process()
        this.GdNodeStatsFactory.Log(this.StringBuilder, this)
}


func (this *GDGamePhase1Canvas) NextSong(nextSongSound ISound, leftVolume int, rightVolume int) {
nextSongSound = JavaDesktopDynamic(nextSongSound)

        this.MusicManager.NextSong(nextSongSound, leftVolume, rightVolume)
}


// throws Exception
func (this *GDGamePhase1Canvas) EndGameThread() {
        this.CombatGameCanvas.EndGameThread()
        this.MusicManager.Stop()
}


func (this *GDGamePhase1Canvas) AddCommands() {
        var gdGameCommandFactory *GDGameCommandFactory = GDGameCommandFactory_GetInstance(); _ = gdGameCommandFactory
        var gameCommandsFactory *GameCommandsFactory = GameCommandsFactory_GetInstance(); _ = gameCommandsFactory
        var myCommandsFactory *MyCommandsFactory = MyCommandsFactory_GetInstance(); _ = myCommandsFactory
        if DebugFactory_GetInstance() != NoDebug_GetInstance() {
            this.AddCommand(gameCommandsFactory.START_TRACE)
        }
        this.AddCommand(gameCommandsFactory.RESTART_COMMAND)
        this.AddCommand(myCommandsFactory.PAUSE_COMMAND)
        this.AddCommand(gameCommandsFactory.QUIT_COMMAND)
}


// throws Exception
func (this *GDGamePhase1Canvas) HandleRawKey(keyCode int, deviceId int, repeated bool) {
}


func (this *GDGamePhase1Canvas) AddKeyInputListener(playerGameInput IPlayerGameInput) {
playerGameInput = JavaDesktopDynamic(playerGameInput)

        this.CombatGameCanvas.AddKeyInputListener(playerGameInput)
        this.DownKeyEventHandler.GetInstanceForPlayer(playerGameInput.GetPlayerInputId()).AddListenerSingleThreaded(playerGameInput)
        this.UpKeyEventHandler.GetInstanceForPlayer(playerGameInput.GetPlayerInputId()).AddListenerSingleThreaded(playerGameInput)
}


func (this *GDGamePhase1Canvas) RemoveAllGameKeyInputListenersOnBuild() {
}


func (this *GDGamePhase1Canvas) RemoveKeyInputListener(playerGameInput IPlayerGameInput) {
playerGameInput = JavaDesktopDynamic(playerGameInput)

        this.CombatGameCanvas.RemoveKeyInputListener(playerGameInput)
        this.DownKeyEventHandler.RemoveListener(playerGameInput)
        this.UpKeyEventHandler.RemoveListener(playerGameInput)
}


func (this *GDGamePhase1Canvas) SetRunning(running bool) {
        this.CombatGameCanvas.SetRunning(running)
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.SET_RUNNING, e)
                }
            }()
            var features *Features = Features_GetInstance(); _ = features
            if (features.IsDefault(OpenGLFeatureFactory_GetInstance().OPENGL) || J2MEUtil_IsHTML()) &amp;&amp; !running {
                var currentDisplayableFactory *CurrentDisplayableFactory = CurrentDisplayableFactory_GetInstance(); _ = currentDisplayableFactory
                currentDisplayableFactory.ClearRunnable()
                this.End()
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGamePhase1Canvas) End2() {
}


func (this *GDGamePhase1Canvas) End() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.END, e)
                }
            }()
            this.CombatGameCanvas.End()
            this.MusicManager.Stop()
            this.CleanupManager()
            this.SpecialAnimation.Reset()
            GDGameGlobals_GetInstance().Reset()
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.END)
            return
        }(); tryControl1 == 1 {
            return
        }
}

// Java anonymous class body: new Paintable() { ... }
type GDGamePhase1Canvas_Anonymous1 struct {
    Paintable
    Outer *GDGamePhase1Canvas
    jfield_specialAnimation ISpecialAnimation
}

func NewGDGamePhase1Canvas_Anonymous1(outer *GDGamePhase1Canvas, base *Paintable) *GDGamePhase1Canvas_Anonymous1 {
javaObject := new(GDGamePhase1Canvas_Anonymous1)
 return JavaInit_NewGDGamePhase1Canvas_Anonymous1(javaObject, javaObject, outer, base) }
func JavaInit_NewGDGamePhase1Canvas_Anonymous1(this *GDGamePhase1Canvas_Anonymous1, javaSelf any, outer *GDGamePhase1Canvas, base *Paintable) *GDGamePhase1Canvas_Anonymous1 {
    
    this.Paintable = *base
    this.Outer = outer
    this.jfield_specialAnimation = GD0SpecialAnimation_GetInstance()
    return this
}

        func (jself *GDGamePhase1Canvas_Anonymous1) Paint(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

            this := jself.Outer
            _ = this
            jfield_specialAnimation := jself.jfield_specialAnimation
            _ = jfield_specialAnimation
                jfield_specialAnimation.PaintXY(graphics, 0, 0)
        }

        func (jself *GDGamePhase1Canvas_Anonymous1) PaintThreed(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

            this := jself.Outer
            _ = this
            jfield_specialAnimation := jself.jfield_specialAnimation
            _ = jfield_specialAnimation
                jfield_specialAnimation.PaintThreedXYZ(graphics, 0, 0, 0)
        }

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>/*
 *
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
// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

type GDGameTitleCanvas struct {
    CombatGameCanvas
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    ImageCache IImageCache
    GD_LAYOUT_COLOR string
    WAIT int
    Portion int
    GdResources *GDResources
    GdNodeStatsFactory IBaseGDNodeStats
    StringBuilder *StringMaker
    SpecialAnimation ISpecialAnimation
    TileLayerPaintable PaintableInterface
    GdGameInputProcessor *GDGameInputProcessor
    DownKeyEventHandler *DownKeyEventHandler
    UpKeyEventHandler *UpKeyEventHandler
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    MusicManager *MusicManager
    AbeClientInformation AbeClientInformationInterface
    InitGameProcessor *InitGameProcessor
    GamePerformanceInitUpdatePaintable IInitUpdatePaintable
    GyroOrientationSensor IAllBinaryOrientationSensor
    AccelerometerOrientationSensor IAllBinaryOrientationSensor
    PlayerTimeDelayHelper ITimeDelayHelper
    PrimaryPlayerQueue *PlayerQueue
    SecondaryPlayerQueue *PlayerQueue
    Features *Features
    SoundGameFeature IGameFeature
}


func (this *GDGameTitleCanvas) initFields() {
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.ImageCache = ImageCacheFactory_GetInstance()
    this.GD_LAYOUT_COLOR = "GDLayout2Color"
    this.WAIT = GameSpeed_GetInstance().GetDelay()
    this.Portion = 4
    this.GdResources = GDResources_GetInstance()
    this.GdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.StringBuilder = NewStringMaker()
    this.SpecialAnimation = SpecialAnimation_GetInstance()
    this.TileLayerPaintable = NullPaintable_GetInstance()
    this.GdGameInputProcessor = NewGDGameInputProcessor()
    this.DownKeyEventHandler = DownKeyEventHandler_GetInstance()
    this.UpKeyEventHandler = UpKeyEventHandler_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    
    
    this.InitGameProcessor = NewInitGameProcessor(this)
    this.GamePerformanceInitUpdatePaintable = NewGamePerformanceInitUpdatePaintable()
    this.GyroOrientationSensor = GyroSensorFactory_GetInstance()
    this.AccelerometerOrientationSensor = AccelerometerSensorFactory_GetInstance()
    this.PlayerTimeDelayHelper = NewTimeDelayHelper(2000)
    this.PrimaryPlayerQueue = PrimaryPlayerQueueFactory_GetInstance()
    this.SecondaryPlayerQueue = SecondaryPlayerQueueFactory_GetInstance()
    this.Features = Features_GetInstance()
    this.SoundGameFeature = GameFeatureFactory_GetInstance().SOUND
}


func NewGDGameTitleCanvas(abeClientInformation AbeClientInformationInterface, commandListener CommandListener, allBinaryGameLayerManager IAllBinaryGameLayerManager) *GDGameTitleCanvas {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

commandListener = JavaDesktopDynamic(commandListener)

allBinaryGameLayerManager = JavaDesktopDynamic(allBinaryGameLayerManager)

javaObject := new(GDGameTitleCanvas)
 return JavaInit_NewGDGameTitleCanvas(javaObject, javaObject, abeClientInformation, commandListener, allBinaryGameLayerManager) }
func JavaInit_NewGDGameTitleCanvas(this *GDGameTitleCanvas, javaSelf any, abeClientInformation AbeClientInformationInterface, commandListener CommandListener, allBinaryGameLayerManager IAllBinaryGameLayerManager) *GDGameTitleCanvas {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

commandListener = JavaDesktopDynamic(commandListener)

allBinaryGameLayerManager = JavaDesktopDynamic(allBinaryGameLayerManager)

    
        JavaInit_NewCombatGameCanvas(&amp;this.CombatGameCanvas, javaSelf, commandListener, allBinaryGameLayerManager, NoHighScoresFactory_GetInstance(), NewGDGameStaticInitializerFactory(), false)
        this.initFields()
        this.ImageCache.InitProgress()
        var resourceStringArray []string = this.GdResources.ResourceStringArray; _ = resourceStringArray
        this.GdResources.CurrentLayoutRequiredTotal = len(resourceStringArray)
        this.AbeClientInformation = abeClientInformation
        this.MusicManager = MusicManagerFactory_CreateMusicManager(GD1GameMusicFactory_GetInstance().SoundList)
        this.CleanupGame()
        LayerManagerEventHandler_GetInstance().AddListener(GroupLayerManagerListener_GetInstance())
        var backgroundBasicColor *BasicColor = this.SmallBasicColorCacheFactory.GetAndOrCreate(this.BasicColorUtil.GetARGB(255, 209, 209, 209)); _ = backgroundBasicColor
        var foregroundBasicColor *BasicColor = this.SmallBasicColorCacheFactory.GetAndOrCreate(this.BasicColorUtil.GetARGB(255, 255 - int(backgroundBasicColor.Red), 255 - int(backgroundBasicColor.Green), 255 - int(backgroundBasicColor.Blue))); _ = foregroundBasicColor
        this.GameLayerManager.SetBackgroundBasicColor(backgroundBasicColor)
        this.GameLayerManager.SetForegroundBasicColor(foregroundBasicColor)
    return this
}


func (this *GDGameTitleCanvas) GetInGameMenuBehavior() IBaseMenuBehavior {
        return BaseMenuBehavior_GetInstance()
}


func (this *GDGameTitleCanvas) SetProcessGameProcessorInit() {
        if ProgressCanvasFactory_GetInstance().IsInGame() {
            this.SetProcessGameProcessor(NewGameProcessor(this))
            if this.GetMainStateProcessor() == this.InitGameProcessor {
                if this.GetGameState() == this.GameStateFactory.PLAYING_GAME_STATE {
                    this.SetMainStateProcessor(this.GetProcessGameProcessor())
                }
            }
        } else {
            this.SetProcessGameProcessor(this.InitGameProcessor)
        }
}


func (this *GDGameTitleCanvas) SetPlayingGameState() {
        this.SetWait(this.WAIT)
        this.SetGameSpecificPaintableP(NewGDGameTitleCanvas_Anonymous1(this, NewPaintable()))
}


func (this *GDGameTitleCanvas) Open() {
        this.CombatGameCanvas.Open()
        this.SpecialAnimation.Open()
}


func (this *GDGameTitleCanvas) Close() {
        this.CombatGameCanvas.Close()
        this.SpecialAnimation.Close()
}


func (this *GDGameTitleCanvas) InitSpecialPaint() {
        this.CombatGameCanvas.InitSpecialPaint()
        GameNotificationEventHandler_GetInstance().Enabled = false
        this.SetStartIntermissionPaintable(NullInitUpdatePaintable_GetInstance())
}


// throws Exception
func (this *GDGameTitleCanvas) MediaInit() {
        this.LogUtil.PutF(this.CommonStrings.START, this, "mediaInit")
        AllBinaryMediaManager_Init(GDGameSoundsFactory_GetInstance())
}


// throws Exception
func (this *GDGameTitleCanvas) UpdateTouch() {
        var gameInfo *GameInfo = this.GameLayerManager.GetGameInfo(); _ = gameInfo
}


// throws Exception
// synchronized
func (this *GDGameTitleCanvas) InitConfigurable(abeClientInformation AbeClientInformationInterface) {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "initConfigurable", e)
                }
            }()
            var progressCanvas IProgressCanvas = ProgressCanvasFactory_GetInstance(); _ = progressCanvas
            if ChangedGameFeatureListener_GetInstance().IsChanged() {
                this.CombatGameCanvas.InitConfigurable(abeClientInformation)
                AllBinaryVibration_Init()
                this.CombatGameCanvas.InitConfigurablePortion(this.Portion)
                ChangedGameFeatureListener_GetInstance().SetChanged(false)
                if !JavaDesktopDynamic[IRunnableCanvas](this).IsRunning() {
                    tryControl1 = 1; return
                }
            } else {
                progressCanvas.AddNormalPortion(4, "Skipping Configurable")
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


// throws Exception
func (this *GDGameTitleCanvas) ThreadInit() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "_init", e)
                }
            }()
            var portion int = 60; _ = portion
            this.CombatGameCanvas.InitApp(this.AbeClientInformation)
            if !JavaDesktopDynamic[IRunnableCanvas](this).IsRunning() {
                tryControl1 = 1; return
            }
            if !this.IsInitialized() {
                if !JavaDesktopDynamic[IRunnableCanvas](this).IsRunning() {
                    tryControl1 = 1; return
                }
                var progressCanvas IProgressCanvas = ProgressCanvasFactory_GetInstance(); _ = progressCanvas
                progressCanvas.AddNormalPortion(this.Portion, "Main Processors")
                this.SetWait(this.WAIT)
                this.LoadState()
                var list IBasicArrayList = NewBasicArrayListD(); _ = list
                var features *Features = Features_GetInstance(); _ = features
                var gameFeatureFactory *GameFeatureFactory = GameFeatureFactory_GetInstance(); _ = gameFeatureFactory
                if features.IsFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR) {
                    list.Add(NewOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer())
                }
                if features.IsFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR) {
                    list.Add(NewOptimizedGameInputLayerProcessorForCollidableLayer())
                }
                if features.IsFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR) {
                    list.Add(NewOptimizedTickableLayerProcessor())
                }
                this.GameLayerManager.SetLayerProcessorList(list)
                progressCanvas.AddNormalPortion(this.Portion, "Initializing Game")
            }
            this.AddPlayerGameInput(this.GdGameInputProcessor.GetPlayerGameInput())
            this.BuildGame_Java(false)
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            return
        }(); tryControl1 == 1 {
            return
        }
}


// throws Exception
func (this *GDGameTitleCanvas) BuildGame_Java(isProgress bool) {
        this.SpecialAnimation = GD1SpecialAnimation_GetInstance(this, this.GameLayerManager)
        this.SetPlayingGameState()
        this.LoadResources(this.GameLayerManager.GetGameInfo().GetCurrentLevel())
        var progressCanvas IProgressCanvas = ProgressCanvasFactory_GetInstance(); _ = progressCanvas
        var portion int = 30; _ = portion
        if isProgress &amp;&amp; this.IsMainCanvas() {
            progressCanvas.Start()
            this.GetCustomCommandListener().CommandAction(MyCommandsFactory_GetInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        }
        PrimaryPlayerQueueFactory_GetInstance().Clear()
        SecondaryPlayerQueueFactory_GetInstance().Clear()
        if !JavaDesktopDynamic[IRunnableCanvas](this).IsRunning() {
            return
        }
        progressCanvas.AddNormalPortion(this.Portion, "Building Game Level")
        var layerManager IAllBinaryGameLayerManager = this.GetLayerManager(); _ = layerManager
        NewGDGameTitleLevelBuilder(layerManager).Build()
        progressCanvas.AddNormalPortion(this.Portion, "Set Background")
        if !JavaDesktopDynamic[IRunnableCanvas](this).IsRunning() {
            return
        }
        progressCanvas.AddNormalPortion(this.Portion, "Ending Custom Build")
        if this.GameLayerManager.GetGameInfo().GetGameType() != GameTypeFactory_GetInstance().BOT {
        }
        this.CombatGameCanvas.BuildGame(this.Portion)
        this.GetStartIntermissionInterface().SetEnabled(true)
        this.GetEndLevelIntermissionInterface().SetEnabled(false)
        this.SetGameState(this.GameStateFactory.PLAYING_GAME_STATE)
}


// throws Exception
func (this *GDGameTitleCanvas) SetGameState(gameState *GameState) {
        this.CombatGameCanvas.SetGameState(gameState)
        var intermissionFactory *IntermissionFactory = IntermissionFactory_GetInstance(); _ = intermissionFactory
        if this.GetGameState() == this.GameStateFactory.PLAYING_GAME_STATE {
            this.SetMainStateProcessor(this.GetProcessGameProcessor())
        } else if this.GetGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.GetGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.GetGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE {
        } else {
            this.SetMainStateProcessor(this.GetProcessGameProcessor())
        }
}


func (this *GDGameTitleCanvas) Draw_Java(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

        this.Clear(graphics)
        this.BasicSetColorUtil.SetBasicColorP(graphics, this.GameLayerManager.GetForegroundBasicColor())
        this.TileLayerPaintable.Paint(graphics)
        this.GameLayerManager.Paint(graphics, 0, 0)
        this.NonBotPaintable.Paint(graphics)
        this.GameSpecificPaintable.Paint(graphics)
        this.TouchPaintable.Paint(graphics)
        this.ScreenCapture.SaveFrame()
        this.GetTouchPaintableP().Paint(graphics)
}


// throws Exception
func (this *GDGameTitleCanvas) ProcessGame() {
        if this.PlayerTimeDelayHelper.IsTimeTNT() {
            if this.Features.IsFeature(this.SoundGameFeature) {
            }
        }
        this.CombatGameCanvas.ProcessGame()
        this.GamePerformanceInitUpdatePaintable.Update()
}


// throws Exception
func (this *GDGameTitleCanvas) ProcessPlayingGame() {
        this.GdNodeStatsFactory.Reset()
        this.MusicManager.Process()
        this.GdGameInputProcessor.Process(this.GameLayerManager, this.SpecialAnimation)
        this.CombatGameCanvas.ProcessPlayingGame()
        this.SpecialAnimation.Process()
        this.GdNodeStatsFactory.Log(this.StringBuilder, this)
}


func (this *GDGameTitleCanvas) NextSong(nextSongSound ISound, leftVolume int, rightVolume int) {
nextSongSound = JavaDesktopDynamic(nextSongSound)

        this.MusicManager.NextSong(nextSongSound, leftVolume, rightVolume)
}


// throws Exception
func (this *GDGameTitleCanvas) EndGameThread() {
        this.CombatGameCanvas.EndGameThread()
        this.MusicManager.Stop()
}


func (this *GDGameTitleCanvas) AddCommands() {
        var gdGameCommandFactory *GDGameCommandFactory = GDGameCommandFactory_GetInstance(); _ = gdGameCommandFactory
        var gameCommandsFactory *GameCommandsFactory = GameCommandsFactory_GetInstance(); _ = gameCommandsFactory
        var myCommandsFactory *MyCommandsFactory = MyCommandsFactory_GetInstance(); _ = myCommandsFactory
        if DebugFactory_GetInstance() != NoDebug_GetInstance() {
            this.AddCommand(gameCommandsFactory.START_TRACE)
        }
        this.AddCommand(gameCommandsFactory.RESTART_COMMAND)
        this.AddCommand(myCommandsFactory.PAUSE_COMMAND)
        this.AddCommand(gameCommandsFactory.QUIT_COMMAND)
}


// throws Exception
func (this *GDGameTitleCanvas) HandleRawKey(keyCode int, deviceId int, repeated bool) {
}


func (this *GDGameTitleCanvas) AddKeyInputListener(playerGameInput IPlayerGameInput) {
playerGameInput = JavaDesktopDynamic(playerGameInput)

        this.CombatGameCanvas.AddKeyInputListener(playerGameInput)
        this.DownKeyEventHandler.GetInstanceForPlayer(playerGameInput.GetPlayerInputId()).AddListenerSingleThreaded(playerGameInput)
        this.UpKeyEventHandler.GetInstanceForPlayer(playerGameInput.GetPlayerInputId()).AddListenerSingleThreaded(playerGameInput)
}


func (this *GDGameTitleCanvas) RemoveKeyInputListener(playerGameInput IPlayerGameInput) {
playerGameInput = JavaDesktopDynamic(playerGameInput)

        this.CombatGameCanvas.RemoveKeyInputListener(playerGameInput)
        this.DownKeyEventHandler.RemoveListener(playerGameInput)
        this.UpKeyEventHandler.RemoveListener(playerGameInput)
}


func (this *GDGameTitleCanvas) SetRunning(running bool) {
        this.CombatGameCanvas.SetRunning(running)
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.SET_RUNNING, e)
                }
            }()
            var features *Features = Features_GetInstance(); _ = features
            if (features.IsDefault(OpenGLFeatureFactory_GetInstance().OPENGL) || J2MEUtil_IsHTML()) &amp;&amp; !running {
                var currentDisplayableFactory *CurrentDisplayableFactory = CurrentDisplayableFactory_GetInstance(); _ = currentDisplayableFactory
                currentDisplayableFactory.ClearRunnable()
                this.End()
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameTitleCanvas) End2() {
}


func (this *GDGameTitleCanvas) End() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.END, e)
                }
            }()
            this.CombatGameCanvas.End()
            this.MusicManager.Stop()
            this.CleanupManager()
            this.SpecialAnimation.Reset()
            GDGameGlobals_GetInstance().Reset()
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.END)
            return
        }(); tryControl1 == 1 {
            return
        }
}

// Java anonymous class body: new Paintable() { ... }
type GDGameTitleCanvas_Anonymous1 struct {
    Paintable
    Outer *GDGameTitleCanvas
    jfield_specialAnimation ISpecialAnimation
}

func NewGDGameTitleCanvas_Anonymous1(outer *GDGameTitleCanvas, base *Paintable) *GDGameTitleCanvas_Anonymous1 {
javaObject := new(GDGameTitleCanvas_Anonymous1)
 return JavaInit_NewGDGameTitleCanvas_Anonymous1(javaObject, javaObject, outer, base) }
func JavaInit_NewGDGameTitleCanvas_Anonymous1(this *GDGameTitleCanvas_Anonymous1, javaSelf any, outer *GDGameTitleCanvas, base *Paintable) *GDGameTitleCanvas_Anonymous1 {
    
    this.Paintable = *base
    this.Outer = outer
    this.jfield_specialAnimation = GD1SpecialAnimation_GetInstance()
    return this
}

        func (jself *GDGameTitleCanvas_Anonymous1) Paint(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

            this := jself.Outer
            _ = this
            jfield_specialAnimation := jself.jfield_specialAnimation
            _ = jfield_specialAnimation
                jfield_specialAnimation.PaintXY(graphics, 0, 0)
        }

        func (jself *GDGameTitleCanvas_Anonymous1) PaintThreed(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

            this := jself.Outer
            _ = this
            jfield_specialAnimation := jself.jfield_specialAnimation
            _ = jfield_specialAnimation
                jfield_specialAnimation.PaintThreedXYZ(graphics, 0, 0, 0)
        }

</xsl:text>
</xsl:template>
</xsl:stylesheet>
