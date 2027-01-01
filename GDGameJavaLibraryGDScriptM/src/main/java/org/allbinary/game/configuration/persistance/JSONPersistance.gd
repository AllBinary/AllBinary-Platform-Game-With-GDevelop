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
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func getRecordId_1(client):
    var jcN74711 = super.getRecordId_1(client)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return JSONPersistance.recordName_1(jcN74711)
func getRecordId_1_AbeClientInformationInterface(client):
    return getRecordId_1(client)

static func recordName_1(fullName):
    if ((J.s_length_0(fullName) <= 32)) and not (jexc_pending[0] and JThrowable.pending != null):
        return fullName
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN74887 = J.d_hashCode_0(fullName)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var suffix = Integer.toHexString_1(jcN74887)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN74961 = J.s_length_0(suffix)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return (J.jstrs((J.jstrs(J.s_substring_2(fullName, 0, (((int(31 - jcN74961) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + J.jstrs("_"))) + J.jstrs(suffix))

func loadAll_1(abeClientInformation):
    loadAll_2(abeClientInformation, 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func loadAll_2(abeClientInformation, size):
    var jcN75184 = getRecordId_1(abeClientInformation)
    if jexc_pending[0] and JThrowable.pending != null: return
    var recordStore = RecordStore.openRecordStore_2(jcN75184, true)
    if jexc_pending[0] and JThrowable.pending != null: return
    var recordEnum = recordStore.enumerateRecords_3(NullRecordFilter.jget_NULL_RECORD_FILTER(), NullRecordComparator.jget_NULL_RECORD_COMPARATOR(), true)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN75361 = StringMaker.new().jinit_StringMaker_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN75398 = recordEnum.numRecords_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN75347 = jcN75361.append_1(self.persistanceStrings.NUMBER_OF_RECORDS).appendint_1(jcN75398)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN75340 = J.d_toString_0(jcN75347)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.logUtil.putF_3(jcN75340, self, self.persistanceStrings.LOAD_ALL)
    if jexc_pending[0] and JThrowable.pending != null: return
    var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var byteArrayInputStream = null
    var inputStream = null
    var value = null
    var id = 0
    while (recordEnum.hasNextElement_0()) and not (jexc_pending[0] and JThrowable.pending != null):
        id = recordEnum.nextRecordId_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN75707 = stringBuffer.length_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        stringBuffer.delete_2(0, jcN75707)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN75756 = stringBuffer.append_1(JSONPersistance.JSON_).append_1(self.persistanceStrings.LOADING_ID).appendint_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN75749 = J.d_toString_0(jcN75756)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.logUtil.putF_3(jcN75749, self, self.persistanceStrings.LOAD_ALL)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN75894 = self.tsUtil_pJSONPersistance.getRecord_2(recordStore, id)
        if jexc_pending[0] and JThrowable.pending != null: return
        byteArrayInputStream = ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(jcN75894)
        if jexc_pending[0] and JThrowable.pending != null: return
        inputStream = DataInputStream.new().jinit_DataInputStream_1(byteArrayInputStream)
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var index = 0
            while ((index < size)):
                value = inputStream.readUTF_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                self.logUtil.putF_3(value, self, self.persistanceStrings.LOAD_ALL)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.valueList.add_1(value)
                if jexc_pending[0] and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN76196 = smallIntegerSingletonFactory.getAt_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.idList.add_1(jcN76196)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    recordStore.closeRecordStore_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func save_2(abeClientInformation, stringAsJSON):
    var jcN76392 = StringMaker.new().jinit_StringMaker_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN76364 = J.d_toString_0(jcN76392.append_1(JSONPersistance.JSON_).append_1(self.persistanceStrings.SAVING).append_1(stringAsJSON))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.logUtil.putF_3(jcN76364, self, self.commonStrings.SAVE)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN76520 = getRecordId_1(abeClientInformation)
    if jexc_pending[0] and JThrowable.pending != null: return
    var recordStore = RecordStore.openRecordStore_2(jcN76520, true)
    if jexc_pending[0] and JThrowable.pending != null: return
    var byteArrayOutputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var outputStream = DataOutputStream.new().jinit_DataOutputStream_1(byteArrayOutputStream)
    if jexc_pending[0] and JThrowable.pending != null: return
    outputStream.writeUTF_1(stringAsJSON)
    if jexc_pending[0] and JThrowable.pending != null: return
    var savedGameBytes = byteArrayOutputStream.toByteArray_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    while true:
        var records = recordStore.enumerateRecords_3(NullRecordFilter.jget_NULL_RECORD_FILTER(), NullRecordComparator.jget_NULL_RECORD_COMPARATOR(), false)
        if jexc_pending[0] and JThrowable.pending != null: break
        while true:
            if records.hasNextElement_0():
                var jcN77026 = records.nextRecordId_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                recordStore.setRecord_4(jcN77026, savedGameBytes, 0, J.jlen(savedGameBytes))
                if jexc_pending[0] and JThrowable.pending != null: break
            else:
                recordStore.addRecord_3(savedGameBytes, 0, J.jlen(savedGameBytes))
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if true:
            var jfxN76892 = JThrowable.take() if jexc_pending[0] else null
            records.destroy_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            if jfxN76892 != null: JThrowable.jraise(jfxN76892)
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN76768 = JThrowable.take() if jexc_pending[0] else null
        recordStore.closeRecordStore_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN76768 != null: JThrowable.jraise(jfxN76768)
    if jexc_pending[0] and JThrowable.pending != null: return

func getJSONAsString_0():
    if ((self.valueList.size_0() > 0)) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.valueList.get_1(0)
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return StringUtil.getInstance_0().EMPTY_STRING

