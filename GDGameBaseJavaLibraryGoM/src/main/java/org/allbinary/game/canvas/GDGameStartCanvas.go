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

type GDGameStartCanvas struct {
    DemoCanvas
    WAIT int
}


func (this *GDGameStartCanvas) initFields() {
    this.WAIT = ((GameSpeed_GetInstance().GetDelay() * 3) >> 1)
}


func NewGDGameStartCanvas(abeClientInformation AbeClientInformationInterface, commandListener CommandListener) *GDGameStartCanvas {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

commandListener = JavaDesktopDynamic(commandListener)

javaObject := new(GDGameStartCanvas)
 return JavaInit_NewGDGameStartCanvas(javaObject, javaObject, abeClientInformation, commandListener) }
func JavaInit_NewGDGameStartCanvas(this *GDGameStartCanvas, javaSelf any, abeClientInformation AbeClientInformationInterface, commandListener CommandListener) *GDGameStartCanvas {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

commandListener = JavaDesktopDynamic(commandListener)

    
        JavaInit_NewDemoCanvas(&this.DemoCanvas, javaSelf, abeClientInformation, commandListener, NewBasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo_GetInstance()), NullPaintable_GetInstance(), NullInitUpdatePaintable_GetInstance(), NewGDGameStaticInitializerFactory(), false)
        this.initFields()
        this.SetWait(this.WAIT)
        GD0SpecialAnimation_GetInstance(this, AllBinaryGameLayerManager_GetNullInstance())
    return this
}


// throws Exception
func (this *GDGameStartCanvas) InitPostPaint() {
        this.SetBasicGameDemoPaintable(NewGDGameMenuPaintable(NewFormPaintable(this.GetMenuForm())))
        this.SetSpecialAnimationInterface(GD0SpecialAnimation_GetInstance())
        this.SetDefaultPaintableInterface(ColorFillPaintableFactory_GetInstance().GetInstance(BasicColorFactory_GetInstance().RED, false))
}


func (this *GDGameStartCanvas) GetNextRandom() int {
        PreLogUtil_Put("******************Demo Next Random Is Always 1", this, "getNextRandom")
        return 1
}


// throws Exception
func (this *GDGameStartCanvas) CreateGameLayerManager(randomValue int) IAllBinaryGameLayerManager {
        var gameInfo *GameInfo = NewGameInfo(GameTypeFactory_GetInstance().BOT, GameMode_SERVER, PlayerTypesFactory_GetInstance().PLAYER_TYPE_ONE, GDGameLayerManager_MAX_LEVEL, randomValue); _ = gameInfo
        var basicColorFactory *BasicColorFactory = BasicColorFactory_GetInstance(); _ = basicColorFactory
        return NewGDGameLayerManager(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo)
}


// throws Exception
func (this *GDGameStartCanvas) CreateRunnable(randomValue int) GameCanvasRunnableInterface {
        return NewGDGameGameCanvas(this.AbeClientInformation, NullCommandListener_NULL_COMMAND_LISTENER, this.CreateGameLayerManager(this.GetNextRandom()))
}

