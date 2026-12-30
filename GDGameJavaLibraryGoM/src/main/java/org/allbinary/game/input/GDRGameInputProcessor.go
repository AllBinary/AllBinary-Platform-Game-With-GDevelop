/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

type GDRGameInputProcessor struct {
javaDesktopSelf any

    GameInputProcessor
    ReleasedGameInputProcessor IGameInputProcessor
}


func (this *GDRGameInputProcessor) initFields() {
    this.ReleasedGameInputProcessor = GameInputProcessor_GetInstance()
}

func NewGDRGameInputProcessor() *GDRGameInputProcessor {
javaObject := new(GDRGameInputProcessor)
 return JavaInit_NewGDRGameInputProcessor(javaObject, javaObject) }
func JavaInit_NewGDRGameInputProcessor(this *GDRGameInputProcessor, javaSelf any) *GDRGameInputProcessor {
this.javaDesktopSelf = javaSelf

    
    JavaInit_NewGameInputProcessor(&this.GameInputProcessor, javaSelf)
    this.initFields()
    return this
}


// throws Exception
func (this *GDRGameInputProcessor) ProcessReleasedEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

}


func (this *GDRGameInputProcessor) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDRGameInputProcessor) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
