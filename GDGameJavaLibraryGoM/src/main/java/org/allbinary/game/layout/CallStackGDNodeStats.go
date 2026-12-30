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

type CallStackGDNodeStats struct {
    LogUtil *LogUtil
    SIZE int
    CallStack [][]int
    Total int
}


func (this *CallStackGDNodeStats) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.SIZE = 16
    this.CallStack = func() [][]int { array := make([][]int, this.SIZE); for index := range array { array[index] = make([]int, 6000) }; return array }()
    this.Total = 0
}

func NewCallStackGDNodeStats() *CallStackGDNodeStats {
javaObject := new(CallStackGDNodeStats)
 return JavaInit_NewCallStackGDNodeStats(javaObject, javaObject) }
func JavaInit_NewCallStackGDNodeStats(this *CallStackGDNodeStats, javaSelf any) *CallStackGDNodeStats {
    
    this.initFields()
    return this
}


func (this *CallStackGDNodeStats) Reset() {
        for index2 := int(0); index2 < this.SIZE; index2++ {
            for index := int(0); index < this.Total; index++ {
                this.CallStack[index2][index] = 0
            }
        }
        this.Total = 0
}


func (this *CallStackGDNodeStats) Push(index int, name int) {
        this.CallStack[index][Java_PostIncrement(&this.Total)] = name
}


func (this *CallStackGDNodeStats) Log(stringBuilder *StringMaker, anyType any) {
        var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
        var commonSeps *CommonSeps = CommonSeps_GetInstance(); _ = commonSeps
        stringBuilder.Delete(0, stringBuilder.Length())
        for index2 := int(0); index2 < this.Total; index2++ {
            for index := int(0); index < this.SIZE; index++ {
                if int(this.CallStack[index][index2]) != 0 {
                    stringBuilder.Appendint(index2)
                    stringBuilder.Append(commonSeps.COLON)
                    stringBuilder.Appendint(index)
                    stringBuilder.Append(commonSeps.COLON)
                    stringBuilder.Appendint(int(this.CallStack[index][index2]))
                    stringBuilder.Append(commonSeps.SEMICOLON)
                    if stringBuilder.Length() > 256 {
                        this.LogUtil.PutF(JavaDesktopString(stringBuilder), anyType, commonStrings.PROCESS)
                        stringBuilder.Delete(0, stringBuilder.Length())
                    }
                }
            }
        }
        if stringBuilder.Length() > 0 {
            this.LogUtil.PutF(JavaDesktopString(stringBuilder), anyType, commonStrings.PROCESS)
        }
}

