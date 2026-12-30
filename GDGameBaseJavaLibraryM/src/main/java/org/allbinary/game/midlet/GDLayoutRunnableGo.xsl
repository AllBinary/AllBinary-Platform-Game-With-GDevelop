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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutRunnable</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

type GDGamePhase1CanvasRunnable struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    DemoGameMidlet IGDGameMIDlet
    Hashtable *ABHashtable[any, any]
    StartGameMidletEvent *DemoGameMidletEvent
}

// Implements Runnable


func (this *GDGamePhase1CanvasRunnable) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    
    
    
}


func NewGDGamePhase1CanvasRunnable(demoGameMidlet IDemoGameMidlet, hashtable *ABHashtable[any, any]) *GDGamePhase1CanvasRunnable {
demoGameMidlet = JavaDesktopDynamic(demoGameMidlet)

javaObject := new(GDGamePhase1CanvasRunnable)
 return JavaInit_NewGDGamePhase1CanvasRunnable(javaObject, javaObject, demoGameMidlet, hashtable) }
func JavaInit_NewGDGamePhase1CanvasRunnable(this *GDGamePhase1CanvasRunnable, javaSelf any, demoGameMidlet IDemoGameMidlet, hashtable *ABHashtable[any, any]) *GDGamePhase1CanvasRunnable {
demoGameMidlet = JavaDesktopDynamic(demoGameMidlet)

    
    this.initFields()
        this.DemoGameMidlet = func() IGDGameMIDlet { value := any(demoGameMidlet); if value == nil { var zero IGDGameMIDlet; return zero }; return value.(IGDGameMIDlet) }()
        this.Hashtable = hashtable
        this.StartGameMidletEvent = NewDemoGameMidletEvent(this, DemoGameMidletStateFactory_GetInstance().START_GAME)
    return this
}


func (this *GDGamePhase1CanvasRunnable) Run() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.RUN, e)
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.START_RUNNABLE, this, this.CommonStrings.RUN)
            this.DemoGameMidlet.CommandAction(MyCommandsFactory_GetInstance().SET_DISPLAYABLE, ProgressCanvasFactory_GetInstance())
            this.DemoGameMidlet.StopGameCanvasRunnableInterface()
            this.DemoGameMidlet.SetGameCanvasRunnableInterface(this.DemoGameMidlet.CreateGDGamePhase1CanvasRunnableInterface())
            this.DemoGameMidlet.GetGameCanvasRunnableInterface().SetLoadStateHashtable(this.Hashtable)
            this.DemoGameMidlet.StartGameCanvasRunnableInterface()
            DemoGameMidletEventHandler_GetInstance().FireEvent(this.StartGameMidletEvent)
            this.LogUtil.PutF(this.CommonStrings.END_RUNNABLE, this, this.CommonStrings.RUN)
            return
        }(); tryControl1 == 1 {
            return
        }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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

type GDGameTitleCanvasRunnable struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    DemoGameMidlet IGDGameMIDlet
    Hashtable *ABHashtable[any, any]
    StartGameMidletEvent *DemoGameMidletEvent
}

// Implements Runnable


func (this *GDGameTitleCanvasRunnable) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    
    
    
}


func NewGDGameTitleCanvasRunnable(demoGameMidlet IDemoGameMidlet, hashtable *ABHashtable[any, any]) *GDGameTitleCanvasRunnable {
demoGameMidlet = JavaDesktopDynamic(demoGameMidlet)

javaObject := new(GDGameTitleCanvasRunnable)
 return JavaInit_NewGDGameTitleCanvasRunnable(javaObject, javaObject, demoGameMidlet, hashtable) }
func JavaInit_NewGDGameTitleCanvasRunnable(this *GDGameTitleCanvasRunnable, javaSelf any, demoGameMidlet IDemoGameMidlet, hashtable *ABHashtable[any, any]) *GDGameTitleCanvasRunnable {
demoGameMidlet = JavaDesktopDynamic(demoGameMidlet)

    
    this.initFields()
        this.DemoGameMidlet = func() IGDGameMIDlet { value := any(demoGameMidlet); if value == nil { var zero IGDGameMIDlet; return zero }; return value.(IGDGameMIDlet) }()
        this.Hashtable = hashtable
        this.StartGameMidletEvent = NewDemoGameMidletEvent(this, DemoGameMidletStateFactory_GetInstance().START_GAME)
    return this
}


func (this *GDGameTitleCanvasRunnable) Run() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.RUN, e)
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.START_RUNNABLE, this, this.CommonStrings.RUN)
            this.DemoGameMidlet.CommandAction(MyCommandsFactory_GetInstance().SET_DISPLAYABLE, ProgressCanvasFactory_GetInstance())
            this.DemoGameMidlet.StopGameCanvasRunnableInterface()
            this.DemoGameMidlet.SetGameCanvasRunnableInterface(this.DemoGameMidlet.CreateGDGameTitleCanvasRunnableInterface())
            this.DemoGameMidlet.GetGameCanvasRunnableInterface().SetLoadStateHashtable(this.Hashtable)
            this.DemoGameMidlet.StartGameCanvasRunnableInterface()
            DemoGameMidletEventHandler_GetInstance().FireEvent(this.StartGameMidletEvent)
            this.LogUtil.PutF(this.CommonStrings.END_RUNNABLE, this, this.CommonStrings.RUN)
            return
        }(); tryControl1 == 1 {
            return
        }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
