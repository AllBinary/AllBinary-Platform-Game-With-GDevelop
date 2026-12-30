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

type MusicManagerFactory struct {
}


func NewMusicManagerFactory() *MusicManagerFactory {
javaObject := new(MusicManagerFactory)
 return JavaInit_NewMusicManagerFactory(javaObject, javaObject) }
func JavaInit_NewMusicManagerFactory(this *MusicManagerFactory, javaSelf any) *MusicManagerFactory {
    
    return this
}


func MusicManagerFactory_CreateMusicManager(list IBasicArrayList) *MusicManager {
list = JavaDesktopDynamic(list)

        return NewMusicManager(reflect.TypeOf((*MusicService)(nil)).Elem(), list)
}

