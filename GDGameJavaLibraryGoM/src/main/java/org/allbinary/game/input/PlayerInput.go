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

type PlayerInput struct {
    PlayerGameInput
    KeyEventList IBasicArrayList
    RemovalKeyEventList IBasicArrayList
}

// Implements DownKeyEventListenerInterface, UpKeyEventListenerInterface


func (this *PlayerInput) initFields() {
    
    
}


func NewPlayerInput(keyEventList IBasicArrayList, removalKeyEventList IBasicArrayList, gameKeyEventList IBasicArrayList, removalGameKeyEventList IBasicArrayList, playerInputId int) *PlayerInput {
keyEventList = JavaDesktopDynamic(keyEventList)

removalKeyEventList = JavaDesktopDynamic(removalKeyEventList)

gameKeyEventList = JavaDesktopDynamic(gameKeyEventList)

removalGameKeyEventList = JavaDesktopDynamic(removalGameKeyEventList)

javaObject := new(PlayerInput)
 return JavaInit_NewPlayerInput(javaObject, javaObject, keyEventList, removalKeyEventList, gameKeyEventList, removalGameKeyEventList, playerInputId) }
func JavaInit_NewPlayerInput(this *PlayerInput, javaSelf any, keyEventList IBasicArrayList, removalKeyEventList IBasicArrayList, gameKeyEventList IBasicArrayList, removalGameKeyEventList IBasicArrayList, playerInputId int) *PlayerInput {
keyEventList = JavaDesktopDynamic(keyEventList)

removalKeyEventList = JavaDesktopDynamic(removalKeyEventList)

gameKeyEventList = JavaDesktopDynamic(gameKeyEventList)

removalGameKeyEventList = JavaDesktopDynamic(removalGameKeyEventList)

    
        JavaInit_NewPlayerGameInput(&this.PlayerGameInput, javaSelf, gameKeyEventList, removalGameKeyEventList, playerInputId)
        this.initFields()
        this.KeyEventList = keyEventList
        this.RemovalKeyEventList = removalKeyEventList
    return this
}


// synchronized
func (this *PlayerInput) OnDownKey(keyInteger int) {
        if int(keyInteger) > 0 {
            this.AddKey(keyInteger)
        } else {
        }
}


// synchronized
func (this *PlayerInput) OnUpKeyEvent(keyInteger int) {
        if int(keyInteger) > 0 {
            this.AddKeyForRemoval(keyInteger)
        } else {
        }
}


// synchronized
func (this *PlayerInput) AddKey(keyInteger int) {
        if this.IsRemoveDuplicateKeyPresses && this.KeyEventList.Contains(keyInteger) {
            return
        }
        if keyInteger != 0 {
            this.KeyEventList.Add(keyInteger)
        } else {
            this.LogUtil.PutF("Danger Passed Null KeyEvent", this, this.CommonStrings.ADD)
        }
}


// synchronized
func (this *PlayerInput) AddKeyForRemoval(keyInteger int) {
        this.RemovalKeyEventList.Add(keyInteger)
}


// synchronized
func (this *PlayerInput) IsKeyForRemoval(keyInteger int) bool {
        return this.RemovalKeyEventList.Contains(keyInteger)
}


// synchronized
func (this *PlayerInput) Clear() {
        this.PlayerGameInput.Clear()
        this.KeyEventList.Clear()
}


// synchronized
func (this *PlayerInput) RemoveNonAIInputGameKeyEvents() {
        this.PlayerGameInput.RemoveNonAIInputGameKeyEvents()
        var list IBasicArrayList = this.KeyEventList; _ = list
        for index := int(list.Size()); Java_PreDecrement(&index) >= 0;  {
            list.RemoveAt(index)
        }
}


// synchronized
func (this *PlayerInput) Update() {
        this.PlayerGameInput.Update()
        var removeList IBasicArrayList = this.RemovalKeyEventList; _ = removeList
        var list IBasicArrayList = this.KeyEventList; _ = list
        var size int = removeList.Size(); _ = size
        for index := int(0); index < size; index++ {
            var anyType any = removeList.BasicArrayList_().ObjectArray[index]; _ = anyType
            for index2 := int(list.Size()); Java_PreDecrement(&index2) >= 0;  {
                if list.BasicArrayList_().ObjectArray[index2] == anyType {
                    list.RemoveAt(index2)
                }
            }
        }
        removeList.Clear()
}

