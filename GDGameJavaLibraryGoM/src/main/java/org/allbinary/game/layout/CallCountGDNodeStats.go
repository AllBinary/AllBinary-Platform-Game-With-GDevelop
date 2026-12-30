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

type CallCountGDNodeStats struct {
    LogUtil *LogUtil
    TOTAL_CALLS string
    SIZE int
    TotalCalls [][]int64
}


func (this *CallCountGDNodeStats) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.TOTAL_CALLS = "total calls: "
    this.SIZE = 16
    this.TotalCalls = func() [][]int64 { array := make([][]int64, this.SIZE); for index := range array { array[index] = make([]int64, 15000) }; return array }()
}

func NewCallCountGDNodeStats() *CallCountGDNodeStats {
javaObject := new(CallCountGDNodeStats)
 return JavaInit_NewCallCountGDNodeStats(javaObject, javaObject) }
func JavaInit_NewCallCountGDNodeStats(this *CallCountGDNodeStats, javaSelf any) *CallCountGDNodeStats {
    
    this.initFields()
    return this
}


func (this *CallCountGDNodeStats) Reset() {
        for index2 := int(0); index2 < this.SIZE; index2++ {
            for index := int(0); index < 15000; index++ {
                this.TotalCalls[index2][index] = 0
            }
        }
}


func (this *CallCountGDNodeStats) Push(index int, name int) {
        this.TotalCalls[index][name]++
}


func (this *CallCountGDNodeStats) Log(stringBuilder *StringMaker) {
        var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
        var commonSeps *CommonSeps = CommonSeps_GetInstance(); _ = commonSeps
        stringBuilder.Delete(0, stringBuilder.Length())
        stringBuilder.Append(this.TOTAL_CALLS)
        for index := int(0); index < this.SIZE; index++ {
            for index2 := int(0); index2 < 15000; index2++ {
                if int(this.TotalCalls[index][index2]) > 20 {
                    stringBuilder.Appendint(index)
                    stringBuilder.Append(commonSeps.COLON)
                    stringBuilder.Appendint(index2)
                    stringBuilder.Append(commonSeps.COLON)
                    stringBuilder.Appendlong(int64(this.TotalCalls[index][index2]))
                }
            }
        }
        stringBuilder.Append(commonSeps.NEW_LINE)
        if stringBuilder.Length() > len(this.TOTAL_CALLS) + 1 {
            this.LogUtil.PutF(JavaDesktopString(stringBuilder), this, commonStrings.PROCESS)
        }
}

