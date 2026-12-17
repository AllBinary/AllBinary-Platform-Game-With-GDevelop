# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance
class_name JSONPersistance
extends BasicPersitance

const jinterfaces_JSONPersistance = " "
const jclassname_JSONPersistance = "org.allbinary.game.configuration.persistance.JSONPersistance"
var tsUtil_pJSONPersistance = null
static var JSON_ = "JSON "
static func jget_JSON_():
    return JSON_
static func jset_JSON_(value):
    JSON_ = value
    return value

func jfields_JSONPersistance():
    self.tsUtil_pJSONPersistance = TsUtil.getInstance_0()
    return self

func jinit_JSONPersistance_1(recordId):
    super.jinit_BasicPersitance_1(recordId)
    self.jfields_JSONPersistance()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func loadAll_1(abeClientInformation):
    loadAll_2(abeClientInformation, 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func loadAll_2(abeClientInformation, size):
    var recordStore = RecordStore.openRecordStore_2(getRecordId_1(abeClientInformation), true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var recordEnum = recordStore.enumerateRecords_3(NullRecordFilter.jget_NULL_RECORD_FILTER(), NullRecordComparator.jget_NULL_RECORD_COMPARATOR(), true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.persistanceStrings.NUMBER_OF_RECORDS).appendint_1(recordEnum.numRecords_0())), self, self.persistanceStrings.LOAD_ALL)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var byteArrayInputStream = null
    var inputStream = null
    var value = null
    var id = 0
    while recordEnum.hasNextElement_0():
        id = recordEnum.nextRecordId_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.delete_2(0, stringBuffer.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(J.d_toString_0(stringBuffer.append_1(JSONPersistance.JSON_).append_1(self.persistanceStrings.LOADING_ID).appendint_1(id)), self, self.persistanceStrings.LOAD_ALL)
        if JThrowable.any_pending and JThrowable.pending != null: return
        byteArrayInputStream = ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(self.tsUtil_pJSONPersistance.getRecord_2(recordStore, id))
        if JThrowable.any_pending and JThrowable.pending != null: return
        inputStream = DataInputStream.new().jinit_DataInputStream_1(byteArrayInputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if true:
            var index = 0
            while (index < size):
                value = inputStream.readUTF_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.logUtil.putF_3(value, self, self.persistanceStrings.LOAD_ALL)
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.valueList.add_1(value)
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.idList.add_1(smallIntegerSingletonFactory.getAt_1(id))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    recordStore.closeRecordStore_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func save_2(abeClientInformation, stringAsJSON):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(JSONPersistance.JSON_).append_1(self.persistanceStrings.SAVING).append_1(stringAsJSON)), self, self.commonStrings.SAVE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var recordStore = RecordStore.openRecordStore_2(getRecordId_1(abeClientInformation), true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var byteArrayOutputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var outputStream = DataOutputStream.new().jinit_DataOutputStream_1(byteArrayOutputStream)
    if JThrowable.any_pending and JThrowable.pending != null: return
    outputStream.writeUTF_1(stringAsJSON)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var savedGameBytes = byteArrayOutputStream.toByteArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    recordStore.addRecord_3(savedGameBytes, 0, J.jlen(savedGameBytes))
    if JThrowable.any_pending and JThrowable.pending != null: return
    recordStore.closeRecordStore_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getJSONAsString_0():
    if (self.valueList.size_0() > 0):
        return self.valueList.get_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return StringUtil.getInstance_0().EMPTY_STRING

