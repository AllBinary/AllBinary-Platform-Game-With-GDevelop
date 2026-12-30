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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameMIDlet</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GDGameMIDlet struct {
javaDesktopSelf any

    SpecialDemoGameMidlet
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
}

// The Java class GDGameMIDlet has subclasses so its variables are this interface
type IGDGameMIDlet interface {
    ISpecialDemoGameMidlet
    GDGameMIDlet_() *GDGameMIDlet
    GetHelpPaintable() IHelpPaintable
    CreateDemoGameCanvasRunnableInterface() GameCanvasRunnableInterface
    CreateGDGamePhase1CanvasRunnableInterface(args ...any) GameCanvasRunnableInterface
    SetGDGamePhase1CanvasRunnableInterface()
    CreateGameCanvasRunnable(allBinaryGameLayerManager IAllBinaryGameLayerManager) GameCanvasRunnableInterface
    CreateGDGameTitleCanvasRunnableInterface(args ...any) GameCanvasRunnableInterface
    SetGDGameTitleCanvasRunnableInterface()
    CreateHighScoresCanvas() *HighScoresCanvas
    GetHighestLevel() int
    CreateGameLayerManager() IAllBinaryGameLayerManager
    MediaShutdown()
    SetDisplay(newDisplay IDisplayable)
    StartGameCanvasRunnableInterface()
    CommandAction(command ICommand, displayable2 IDisplayable)
}

func (this *GDGameMIDlet) GDGameMIDlet_() *GDGameMIDlet {
    return this
}


func (this *GDGameMIDlet) initFields() {
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
}


func NewGDGameMIDlet(clientInformationFactory IClientInformationFactory) *GDGameMIDlet {
clientInformationFactory = JavaDesktopDynamic(clientInformationFactory)

javaObject := new(GDGameMIDlet)
 return JavaInit_NewGDGameMIDlet(javaObject, javaObject, clientInformationFactory) }
func JavaInit_NewGDGameMIDlet(this *GDGameMIDlet, javaSelf any, clientInformationFactory IClientInformationFactory) *GDGameMIDlet {
clientInformationFactory = JavaDesktopDynamic(clientInformationFactory)

this.javaDesktopSelf = javaSelf

    
        JavaInit_NewSpecialDemoGameMidlet(&amp;this.SpecialDemoGameMidlet, javaSelf, clientInformationFactory, LicenseLoadingTypeFactory_GetIntance().OTHER, NewLicensedDemoSetupFactory(), NewLicenseCheckRunnableFactory())
        this.initFields()
        var SIZE int = 26; _ = SIZE
        var groupNames []string = make([]string, SIZE); _ = groupNames
        var GROUP_ string = "Group "; _ = GROUP_
        var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
        for index := int(0); index &lt; SIZE; index++ {
            stringBuilder.Delete(0, stringBuilder.Length())
            groupNames[index] = JavaDesktopString(stringBuilder.Append(GROUP_).Appendint(index))
        }
        GroupFactory_GetInstance().Init(int16(SIZE), groupNames)
        GroupLayerManagerListener_GetInstance().Init(SIZE)
        var openGLESImageExclusionUtil *OpenGLESImageExclusionUtil = OpenGLESImageExclusionUtil_GetInstance(); _ = openGLESImageExclusionUtil
    return this
}


// throws Exception
func (this *GDGameMIDlet) GetHelpPaintable() IHelpPaintable {
        return GDGameInputMappingHelpPaintable_GetInstance()
}


// throws Exception
func (this *GDGameMIDlet) CreateDemoGameCanvasRunnableInterface() GameCanvasRunnableInterface {
        return this.CreateGDGamePhase1CanvasRunnableInterface()
}


// throws Exception
func (this *GDGameMIDlet) CreateGDGamePhase1CanvasRunnableInterface_1() GameCanvasRunnableInterface {
        return NewGDGamePhase1Canvas(this.AbeClientInformation, this, this.CreateGameLayerManager())
}

// Java overloads of GDGameMIDlet.createGDGamePhase1CanvasRunnableInterface
func (this *GDGameMIDlet) CreateGDGamePhase1CanvasRunnableInterface(args ...any) GameCanvasRunnableInterface {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.CreateGDGamePhase1CanvasRunnableInterface_1()
        }
        if len(args) == 1 &amp;&amp; Java_IsArg[IAllBinaryGameLayerManager](args[0], pass) {
            return this.CreateGDGamePhase1CanvasRunnableInterface_2(Java_Arg[IAllBinaryGameLayerManager](args[0]))
        }
    }
    panic("No Java overload of GDGameMIDlet.createGDGamePhase1CanvasRunnableInterface for the arguments")
}


// throws Exception
func (this *GDGameMIDlet) CreateGDGamePhase1CanvasRunnableInterface_2(allBinaryGameLayerManager IAllBinaryGameLayerManager) GameCanvasRunnableInterface {
allBinaryGameLayerManager = JavaDesktopDynamic(allBinaryGameLayerManager)

        return NewGDGamePhase1Canvas(this.AbeClientInformation, this, allBinaryGameLayerManager)
}


// throws Exception
// synchronized
func (this *GDGameMIDlet) SetGDGamePhase1CanvasRunnableInterface() {
        this.LogUtil.PutF(this.CommonStrings.START, this, "setGDGamePhase1Canvas")
        ProgressCanvasFactory_GetInstance().Start()
        var hashtable *ABHashtable[any, any] = this.GetStartStateHashtable(); _ = hashtable
        this.SetStartStateHashtable(StdUtil_GetInstance().NULL_TABLE)
        PrimaryThreadPool_GetInstance().RunTask(NewGDGamePhase1CanvasRunnable(this, hashtable))
}


// throws Exception
func (this *GDGameMIDlet) CreateGameCanvasRunnable(allBinaryGameLayerManager IAllBinaryGameLayerManager) GameCanvasRunnableInterface {
allBinaryGameLayerManager = JavaDesktopDynamic(allBinaryGameLayerManager)

        return this.CreateGDGameTitleCanvasRunnableInterface(allBinaryGameLayerManager)
}


// throws Exception
func (this *GDGameMIDlet) CreateGDGameTitleCanvasRunnableInterface_1() GameCanvasRunnableInterface {
        return NewGDGameTitleCanvas(this.AbeClientInformation, this, this.CreateGameLayerManager())
}

// Java overloads of GDGameMIDlet.createGDGameTitleCanvasRunnableInterface
func (this *GDGameMIDlet) CreateGDGameTitleCanvasRunnableInterface(args ...any) GameCanvasRunnableInterface {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.CreateGDGameTitleCanvasRunnableInterface_1()
        }
        if len(args) == 1 &amp;&amp; Java_IsArg[IAllBinaryGameLayerManager](args[0], pass) {
            return this.CreateGDGameTitleCanvasRunnableInterface_2(Java_Arg[IAllBinaryGameLayerManager](args[0]))
        }
    }
    panic("No Java overload of GDGameMIDlet.createGDGameTitleCanvasRunnableInterface for the arguments")
}


// throws Exception
func (this *GDGameMIDlet) CreateGDGameTitleCanvasRunnableInterface_2(allBinaryGameLayerManager IAllBinaryGameLayerManager) GameCanvasRunnableInterface {
allBinaryGameLayerManager = JavaDesktopDynamic(allBinaryGameLayerManager)

        return NewGDGameTitleCanvas(this.AbeClientInformation, this, allBinaryGameLayerManager)
}


// throws Exception
// synchronized
func (this *GDGameMIDlet) SetGDGameTitleCanvasRunnableInterface() {
        this.LogUtil.PutF(this.CommonStrings.START, this, "setGDGameTitleCanvas")
        ProgressCanvasFactory_GetInstance().Start()
        var hashtable *ABHashtable[any, any] = this.GetStartStateHashtable(); _ = hashtable
        this.SetStartStateHashtable(StdUtil_GetInstance().NULL_TABLE)
        PrimaryThreadPool_GetInstance().RunTask(NewGDGameTitleCanvasRunnable(this, hashtable))
}


// throws Exception
func (this *GDGameMIDlet) CreateHighScoresCanvas() *HighScoresCanvas {
        var layerManager IAllBinaryGameLayerManager = this.CreateGameLayerManager(); _ = layerManager
        return NewHighScoresCanvas(this, layerManager, layerManager.GetGameInfo(), NewHighScoresPaintable(), NoHighScoresFactory_GetInstance(), NewHighScoresCanvasNoInputProcessorFactory())
}


func (this *GDGameMIDlet) GetHighestLevel() int {
        PreLogUtil_Put("******************Demo Level Limited To: 6", this, "getMaxLevel")
        return LicenseLevelUtil_GetInstance().GetMaxLevel(GDGameLayerManager_MAX_LEVEL, 6)
}


func (this *GDGameMIDlet) CreateGameLayerManager() IAllBinaryGameLayerManager {
        var gameInfo *GameInfo = NewGameInfo(GameTypeFactory_GetInstance().SINGLE_PLAYER, GameMode_SERVER, PlayerTypesFactory_GetInstance().PLAYER_TYPE_ONE, this.GetHighestLevel(), 1); _ = gameInfo
        var basicColorFactory *BasicColorFactory = BasicColorFactory_GetInstance(); _ = basicColorFactory
        var backgroundBasicColor *BasicColor = basicColorFactory.BLACK; _ = backgroundBasicColor
        var foregroundBasicColor *BasicColor = basicColorFactory.WHITE; _ = foregroundBasicColor
        return NewGDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo)
}


// throws Exception
func (this *GDGameMIDlet) MediaShutdown() {
        this.LogUtil.PutF(this.CommonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface")
        AllBinaryMediaManagerShutdown_Shutdown(EarlySoundsFactory_GetInstance())
        AllBinaryMediaManagerShutdown_Shutdown(GDGameSoundsFactory_GetInstance())
        this.LogUtil.PutF(this.CommonStrings.END, this, "mediaShutdown - postStopGameCanvasRunnableInterface")
}


func (this *GDGameMIDlet) SetDisplay(newDisplay IDisplayable) {
newDisplay = JavaDesktopDynamic(newDisplay)

        this.GameGlobalsFactory.NewDisplaybleTime = time.Now().UnixMilli()
        this.SpecialDemoGameMidlet.SetDisplay(newDisplay)
}


// throws Exception
func (this *GDGameMIDlet) StartGameCanvasRunnableInterface() {
        this.GameGlobalsFactory.NewCanvas = true
        this.SpecialDemoGameMidlet.StartGameCanvasRunnableInterface()
}


// synchronized
func (this *GDGameMIDlet) CommandAction(command ICommand, displayable2 IDisplayable) {
command = JavaDesktopDynamic(command)

displayable2 = JavaDesktopDynamic(displayable2)

        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, MidletStrings_GetInstance().COMMAND_ACTION, e)
            if command != GameCommandsFactory_GetInstance().EXIT_COMMAND {
                this.ExitProgress(false)
            }
                }
            }()
            var gdGameCommandFactory *GDGameCommandFactory = GDGameCommandFactory_GetInstance(); _ = gdGameCommandFactory
            var displayable IDisplayable = this.GetCurrentDisplayable(); _ = displayable
            if func() bool { _, ok := any(displayable).(IRunnableCanvas); return ok }() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                var runnableCanvas IRunnableCanvas = func() IRunnableCanvas { value := any(displayable); if value == nil { var zero IRunnableCanvas; return zero }; return value.(IRunnableCanvas) }(); _ = runnableCanvas
                runnableCanvas.End2()
            }
            if Java_Equals(command, gdGameCommandFactory.PHASE1_GD_LAYOUT) {
                if this.GameStartTimeHelper.IsTimeTNT() {
                    this.SetGDGamePhase1CanvasRunnableInterface()
                } else {
                    this.LogUtil.PutF("Starting Game Too Often", this, MidletStrings_GetInstance().COMMAND_ACTION)
                }
            } else if Java_Equals(command, gdGameCommandFactory.TITLE_GD_LAYOUT) {
                if this.GameStartTimeHelper.IsTimeTNT() {
                    this.SetGDGameTitleCanvasRunnableInterface()
                } else {
                    this.LogUtil.PutF("Starting Game Too Often", this, MidletStrings_GetInstance().COMMAND_ACTION)
                }
            } else {
                this.SpecialDemoGameMidlet.CommandAction(command, displayable2)
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GDGameMIDlet) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDGameMIDlet) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
