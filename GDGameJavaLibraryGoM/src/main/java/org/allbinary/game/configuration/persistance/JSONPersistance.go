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

type JSONPersistance struct {
    BasicPersitance
    TsUtil *TsUtil
}

var JSONPersistance_JSON_ string = "JSON "

func (this *JSONPersistance) initFields() {
    this.TsUtil = TsUtil_GetInstance()
}


func NewJSONPersistance(recordId string) *JSONPersistance {
javaObject := new(JSONPersistance)
 return JavaInit_NewJSONPersistance(javaObject, javaObject, recordId) }
func JavaInit_NewJSONPersistance(this *JSONPersistance, javaSelf any, recordId string) *JSONPersistance {
    
        JavaInit_NewBasicPersitance(&this.BasicPersitance, javaSelf, recordId)
        this.initFields()
    return this
}


func (this *JSONPersistance) GetRecordId(client AbeClientInformationInterface) string {
client = JavaDesktopDynamic(client)

        return JSONPersistance_RecordName(this.BasicPersitance.GetRecordId(client))
}


func JSONPersistance_RecordName(fullName string) string {
        if len(fullName) <= 32 {
            return fullName
        }
        var suffix string = strconv.FormatInt(int64(Java_HashCode(fullName)), 16); _ = suffix
        return fullName[0:31 - len(suffix)] + "_" + suffix
}


// throws Exception
func (this *JSONPersistance) LoadAll_1(abeClientInformation AbeClientInformationInterface) {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

        this.LoadAll(abeClientInformation, 1)
}

// Java overloads of JSONPersistance.loadAll
func (this *JSONPersistance) LoadAll(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[AbeClientInformationInterface](args[0], pass) {
            this.LoadAll_1(Java_Arg[AbeClientInformationInterface](args[0]))
            return
        }
        if len(args) == 2 && Java_IsArg[AbeClientInformationInterface](args[0], pass) && Java_IsArg[int](args[1], pass) {
            this.LoadAll_2(Java_Arg[AbeClientInformationInterface](args[0]), Java_Arg[int](args[1]))
            return
        }
    }
    panic("No Java overload of JSONPersistance.loadAll for the arguments")
}


// throws Exception
func (this *JSONPersistance) LoadAll_2(abeClientInformation AbeClientInformationInterface, size int) {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

        var recordStore IRecordStore = RecordStore_OpenRecordStore(this.GetRecordId(abeClientInformation), true); _ = recordStore
        var recordEnum RecordEnumeration = recordStore.EnumerateRecords(NullRecordFilter_NULL_RECORD_FILTER, NullRecordComparator_NULL_RECORD_COMPARATOR, true); _ = recordEnum
        this.LogUtil.PutF(JavaDesktopString(NewStringMaker().Append(this.PersistanceStrings.NUMBER_OF_RECORDS).Appendint(recordEnum.NumRecords())), this, this.PersistanceStrings.LOAD_ALL)
        var smallIntegerSingletonFactory *SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance(); _ = smallIntegerSingletonFactory
        var stringBuffer *StringMaker = NewStringMaker(); _ = stringBuffer
        var byteArrayInputStream *ByteArrayInputStream; _ = byteArrayInputStream
        var inputStream IDataInputStream; _ = inputStream
        var value string; _ = value
        var id int; _ = id
        for recordEnum.HasNextElement() {
            id = recordEnum.NextRecordId()
            stringBuffer.Delete(0, stringBuffer.Length())
            this.LogUtil.PutF(JavaDesktopString(stringBuffer.Append(JSONPersistance_JSON_).Append(this.PersistanceStrings.LOADING_ID).Appendint(id)), this, this.PersistanceStrings.LOAD_ALL)
            byteArrayInputStream = NewByteArrayInputStream(this.TsUtil.GetRecord(recordStore, id))
            inputStream = NewDataInputStream(byteArrayInputStream)
            for index := int(0); index < size; index++ {
                value = inputStream.ReadUTF()
                this.LogUtil.PutF(value, this, this.PersistanceStrings.LOAD_ALL)
                this.ValueList.Add(value)
            }
            this.IdList.Add(smallIntegerSingletonFactory.GetAt(id))
        }
        recordStore.CloseRecordStore()
}


// throws Exception
func (this *JSONPersistance) Save(abeClientInformation AbeClientInformationInterface, stringAsJSON string) {
abeClientInformation = JavaDesktopDynamic(abeClientInformation)

        this.LogUtil.PutF(JavaDesktopString(NewStringMaker().Append(JSONPersistance_JSON_).Append(this.PersistanceStrings.SAVING).Append(stringAsJSON)), this, this.CommonStrings.SAVE)
        var recordStore IRecordStore = RecordStore_OpenRecordStore(this.GetRecordId(abeClientInformation), true); _ = recordStore
        var byteArrayOutputStream *ByteArrayOutputStream = NewByteArrayOutputStream(); _ = byteArrayOutputStream
        var outputStream IDataOutputStream = NewDataOutputStream(byteArrayOutputStream); _ = outputStream
        outputStream.WriteUTF(func() string { value := any(stringAsJSON); if value == nil { var zero string; return zero }; return value.(string) }())
        var savedGameBytes []int8 = byteArrayOutputStream.ToByteArray(); _ = savedGameBytes
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
            recordStore.CloseRecordStore()
            }()
            var records RecordEnumeration = recordStore.EnumerateRecords(NullRecordFilter_NULL_RECORD_FILTER, NullRecordComparator_NULL_RECORD_COMPARATOR, false); _ = records
            if tryControl2 := func() (tryControl2 int) {
                defer func() {
                records.Destroy()
                }()
                if records.HasNextElement() {
                    recordStore.SetRecord(records.NextRecordId(), savedGameBytes, 0, len(savedGameBytes))
                } else {
                    recordStore.AddRecord(savedGameBytes, 0, len(savedGameBytes))
                }
                return
            }(); tryControl2 == 1 {
                tryControl1 = 1; return
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *JSONPersistance) GetJSONAsString() string {
        if this.ValueList.Size() > 0 {
            return func() string { value := any(this.ValueList.Get(0)); if value == nil { var zero string; return zero }; return value.(string) }()
        }
        return StringUtil_GetInstance().EMPTY_STRING
}

