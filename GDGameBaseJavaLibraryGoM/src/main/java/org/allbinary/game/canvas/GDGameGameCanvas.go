/*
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

type GDGameGameCanvas struct {
    AllBinaryGameCanvas
    WAIT int
    Portion int
    AbeClientInformation AbeClientInformationInterface
    GamePerformanceInitUpdatePaintable *GamePerformanceInitUpdatePaintable
    GyroOrientationSensor IAllBinaryOrientationSensor
    AccelerometerOrientationSensor IAllBinaryOrientationSensor
    PlayerTimeDelayHelper ITimeDelayHelper
    PrimaryPlayerQueue *PlayerQueue
    SecondaryPlayerQueue *PlayerQueue
    Features *Features
    SoundGameFeature IGameFeature
}


func (this *GDGameGameCanvas) initFields() {
    this.WAIT = GameSpeed_GetInstance().GetDelay()
    this.Portion = 4
    
    this.GamePerformanceInitUpdatePaintable = NewGamePerformanceInitUpdatePaintable()
    this.GyroOrientationSensor = GyroSensorFactory_GetInstance()
    this.AccelerometerOrientationSensor = AccelerometerSensorFactory_GetInstance()
    this.PlayerTimeDelayHelper = NewTimeDelayHelper(2000)
    this.PrimaryPlayerQueue = PrimaryPlayerQueueFactory_GetInstance()
    this.SecondaryPlayerQueue = SecondaryPlayerQueueFactory_GetInstance()
    this.Features = Features_GetInstance()
    this.SoundGameFeature = GameFeatureFactory_GetInstance().SOUND
}


func NewGDGameGameCanvas(abeClientInformation AbeClientInformationInterface, commandListener CommandListener, allBinaryGameLayerManager IAllBinaryGameLayerManager) *GDGameGameCanvas {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

commandListener = JavaDesktopDynamic(commandListener)

allBinaryGameLayerManager = JavaDesktopDynamic(allBinaryGameLayerManager)

javaObject := new(GDGameGameCanvas)
 return JavaInit_NewGDGameGameCanvas(javaObject, javaObject, abeClientInformation, commandListener, allBinaryGameLayerManager) }
func JavaInit_NewGDGameGameCanvas(this *GDGameGameCanvas, javaSelf any, abeClientInformation AbeClientInformationInterface, commandListener CommandListener, allBinaryGameLayerManager IAllBinaryGameLayerManager) *GDGameGameCanvas {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

commandListener = JavaDesktopDynamic(commandListener)

allBinaryGameLayerManager = JavaDesktopDynamic(allBinaryGameLayerManager)

    
        JavaInit_NewAllBinaryGameCanvas(&this.AllBinaryGameCanvas, javaSelf, commandListener, allBinaryGameLayerManager, NewBasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo_GetInstance()), NewGDGameStaticInitializerFactory(), false)
        this.initFields()
        this.AbeClientInformation = abeClientInformation
    return this
}


func (this *GDGameGameCanvas) InitSpecialPaint() {
        this.AllBinaryGameCanvas.InitSpecialPaint()
        this.SetStartIntermissionPaintable(NewGDStartIntermissionPaintable(this, this))
}


// throws Exception
func (this *GDGameGameCanvas) MediaInit() {
        this.LogUtil.PutF(this.CommonStrings.START, this, "mediaInit")
        AllBinaryMediaManager_Init(GDGameSoundsFactory_GetInstance())
}


// throws Exception
func (this *GDGameGameCanvas) UpdateTouch() {
        var gameInfo *GameInfo = this.GameLayerManager.GetGameInfo(); _ = gameInfo
        if gameInfo.GetGameType() != GameTypeFactory_GetInstance().BOT {
            var nextTouchInputFactory IBaseTouchInput = GDGameTouchButtonsBuilder_GetInstance(this.GetSensorGameUpdateProcessor()); _ = nextTouchInputFactory
            if Features_GetInstance().IsFeature(TouchFeatureFactory_GetInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS) {
                if gameInfo.GetCurrentLevel() - this.GetStartLevel() >= 1 {
                    nextTouchInputFactory = GDGameNeededTouchButtonsBuilder_GetInstance(this.GetSensorGameUpdateProcessor())
                }
            }
            this.UpdateCurrentTouchInputFactory(nextTouchInputFactory)
        }
}


// throws Exception
// synchronized
func (this *GDGameGameCanvas) InitConfigurable(abeClientInformation AbeClientInformationInterface) {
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
                this.AllBinaryGameCanvas.InitConfigurable(abeClientInformation)
                progressCanvas.AddNormalPortion(this.Portion, "Group Manager")
                GroupLayerManagerListener_GetInstance().Init(3)
                AllBinaryVibration_Init()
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
func (this *GDGameGameCanvas) ThreadInit() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, "_init", e)
                }
            }()
            var portion int = 60; _ = portion
            this.AllBinaryGameCanvas.InitApp(this.AbeClientInformation)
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
                if features.IsFeature(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR) {
                    list.Add(NewOptimizedAllBinaryCollisionLayerProcessorForCollidableLayer())
                }
                if features.IsFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR) {
                    list.Add(NewOptimizedTickableLayerProcessor())
                }
                this.GameLayerManager.SetLayerProcessorList(list)
                progressCanvas.AddNormalPortion(this.Portion, "Initializing Game")
            }
            this.BuildGameInit(false)
            return
        }(); tryControl1 == 1 {
            return
        }
}


// throws Exception
func (this *GDGameGameCanvas) BuildGameInit(isProgress bool) {
        this.LoadResources(this.GameLayerManager.GetGameInfo().GetCurrentLevel())
        var progressCanvas IProgressCanvas = ProgressCanvasFactory_GetInstance(); _ = progressCanvas
        var portion int = 30; _ = portion
        if isProgress && this.IsMainCanvas() {
            progressCanvas.Start()
            this.GetCustomCommandListener().CommandAction(MyCommandsFactory_GetInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        }
        PrimaryPlayerQueueFactory_GetInstance().Clear()
        SecondaryPlayerQueueFactory_GetInstance().Clear()
        this.GameLayerManager.Cleanup()
        if !JavaDesktopDynamic[IRunnableCanvas](this).IsRunning() {
            return
        }
        progressCanvas.AddNormalPortion(this.Portion, "Building Game Level")
        progressCanvas.AddNormalPortion(this.Portion, "Set Background")
        if !JavaDesktopDynamic[IRunnableCanvas](this).IsRunning() {
            return
        }
        this.GameLayerManager.Append(NewPlayerGameInputGameLayer(0))
        progressCanvas.AddNormalPortion(this.Portion, "Ending Custom Build")
        if this.GameLayerManager.GetGameInfo().GetGameType() != GameTypeFactory_GetInstance().BOT {
        }
        this.AllBinaryGameCanvas.BuildGame(this.Portion)
        this.GetStartIntermissionInterface().SetEnabled(true)
        this.GetEndLevelIntermissionInterface().SetEnabled(false)
        this.SetGameState(this.GameStateFactory.PLAYING_GAME_STATE)
}


// throws Exception
func (this *GDGameGameCanvas) SetGameState(gameState *GameState) {
        this.AllBinaryGameCanvas.SetGameState(gameState)
        var intermissionFactory *IntermissionFactory = IntermissionFactory_GetInstance(); _ = intermissionFactory
        if this.GetGameState() == this.GameStateFactory.PLAYING_GAME_STATE {
            this.SetMainStateProcessor(this.GetProcessGameProcessor())
        } else if this.GetGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.GetGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.GetGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE {
        } else {
            this.SetMainStateProcessor(this.GetProcessGameProcessor())
        }
}


func (this *GDGameGameCanvas) Draw_Java(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

        this.Clear(graphics)
        this.BasicSetColorUtil.SetBasicColorP(graphics, this.GameLayerManager.GetForegroundBasicColor())
        this.GameLayerManager.Paint(graphics, 0, 0)
        this.NonBotPaintable.Paint(graphics)
        this.GameSpecificPaintable.Paint(graphics)
        this.GamePerformanceInitUpdatePaintable.Paint(graphics)
        this.TouchPaintable.Paint(graphics)
        this.ScreenCapture.SaveFrame()
        var halfHeight int = GameTickDisplayInfoSingleton_GetInstance().GetLastHalfHeight(); _ = halfHeight
        graphics.DrawString(JavaDesktopString(this.GyroOrientationSensor), 0, halfHeight + 30 + 60, 0)
        graphics.DrawString(JavaDesktopString(this.AccelerometerOrientationSensor), 0, halfHeight + 30 + 75, 0)
        this.GetTouchPaintableP().Paint(graphics)
}


// throws Exception
func (this *GDGameGameCanvas) ProcessGame() {
        if this.PlayerTimeDelayHelper.IsTimeTNT() {
            if this.Features.IsFeature(this.SoundGameFeature) {
            }
        }
        this.AllBinaryGameCanvas.ProcessGame()
        this.GamePerformanceInitUpdatePaintable.Update()
}

type GDStartIntermissionPaintable struct {
    Outer *GDGameGameCanvas
    StartIntermissionPaintable
}

    

    func NewGDStartIntermissionPaintable(outer *GDGameGameCanvas, combatGameCanvas IAllBinaryGameCanvas) *GDStartIntermissionPaintable {
combatGameCanvas = JavaDesktopDynamic(combatGameCanvas)

javaObject := new(GDStartIntermissionPaintable)
 return JavaInit_NewGDStartIntermissionPaintable(javaObject, javaObject, outer, combatGameCanvas) }
func JavaInit_NewGDStartIntermissionPaintable(this *GDStartIntermissionPaintable, javaSelf any, outer *GDGameGameCanvas, combatGameCanvas IAllBinaryGameCanvas) *GDStartIntermissionPaintable {
combatGameCanvas = JavaDesktopDynamic(combatGameCanvas)

        
        this.Outer = outer
            JavaInit_NewStartIntermissionPaintable(&this.StartIntermissionPaintable, javaSelf, combatGameCanvas, []string{StringUtil_GetInstance().EMPTY_STRING}, BasicColorFactory_GetInstance().RED, Font_GetDefaultFont())
            this.LineYOffsetArray = []int{0}
        return this
    }

