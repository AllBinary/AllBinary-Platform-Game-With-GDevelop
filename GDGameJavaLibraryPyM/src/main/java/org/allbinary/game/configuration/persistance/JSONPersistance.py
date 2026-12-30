#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from org.allbinary.game.configuration.persistance.BasicPersitance import BasicPersitance


@java_inherited_overloads
class JSONPersistance(BasicPersitance):
    JSON_: str = "JSON "
    def _java_defaults(self):
        vars(self).setdefault("tsUtil", None)

    def _init_fields(self) -> None:
        from org.allbinary.TsUtil import TsUtil
        self.tsUtil: TsUtil = TsUtil.getInstance()
    

    def __init__(self, recordId: str) -> None:
        __class__._java_defaults(self)
        super().__init__(recordId)
        __class__._init_fields(self)
    

    def getRecordId(self, client: AbeClientInformationInterface) -> str:
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        return JSONPersistance.recordName(java_super_call(super(), "getRecordId", client))
    

    @staticmethod
    def recordName(fullName: str) -> str:
        if len(fullName) <= 32:
            return fullName
        suffix: str = format((java_string_hash(fullName)) & 0xFFFFFFFF, "x")
        return (_js if (_js := java_substring(fullName, 0, (_jw if (_jw := 31 - len(suffix)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) is not None else "null") + "_" + (suffix if suffix is not None else "null")
    

    # throws Exception
    def loadAll_j1(self, abeClientInformation: AbeClientInformationInterface) -> None:
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        self.loadAll(abeClientInformation, 1)
    

    # throws Exception
    def loadAll_j2(self, abeClientInformation: AbeClientInformationInterface, size: int) -> None:
        from org.allbinary.game.configuration.persistance.NullRecordFilter import NullRecordFilter
        from org.allbinary.game.configuration.persistance.NullRecordComparator import NullRecordComparator
        from java.io.ByteArrayInputStream import ByteArrayInputStream
        from java.io.DataInputStream import DataInputStream
        from javax.microedition.rms.RecordEnumeration import RecordEnumeration
        from javax.microedition.rms.RecordStore import RecordStore
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        recordStore: RecordStore = RecordStore.openRecordStore(self.getRecordId(abeClientInformation), True)
        recordEnum: RecordEnumeration = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, True)
        self.logUtil.putF(str(StringMaker().append(self.persistanceStrings.NUMBER_OF_RECORDS).appendint(int(recordEnum.numRecords()))), self, self.persistanceStrings.LOAD_ALL)
        smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        stringBuffer: StringMaker = StringMaker()
        byteArrayInputStream: ByteArrayInputStream = None
        inputStream: DataInputStream = None
        value: str = None
        id: int = 0
        while java_predicate(recordEnum, "hasNextElement"):
            id = recordEnum.nextRecordId()
            stringBuffer.delete(0, stringBuffer.length())
            self.logUtil.putF(str(stringBuffer.append(JSONPersistance.JSON_).append(self.persistanceStrings.LOADING_ID).appendint(id)), self, self.persistanceStrings.LOAD_ALL)
            byteArrayInputStream = ByteArrayInputStream(self.tsUtil.getRecord(recordStore, id))
            inputStream = DataInputStream(byteArrayInputStream)
            for index in range(0, size):
                value = inputStream.readUTF()
                self.logUtil.putF(value, self, self.persistanceStrings.LOAD_ALL)
                self.valueList.add(value)
            self.idList.add(smallIntegerSingletonFactory.getAt(id))
        recordStore.closeRecordStore()

    def loadAll(self, *args):
        implementation = __class__.__dict__.get("loadAll_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().loadAll(*args)
    

    # throws Exception
    def save(self, abeClientInformation: AbeClientInformationInterface, stringAsJSON: str) -> None:
        from org.allbinary.game.configuration.persistance.NullRecordFilter import NullRecordFilter
        from org.allbinary.game.configuration.persistance.NullRecordComparator import NullRecordComparator
        from java.io.ByteArrayOutputStream import ByteArrayOutputStream
        from java.io.DataOutputStream import DataOutputStream
        from javax.microedition.rms.RecordEnumeration import RecordEnumeration
        from javax.microedition.rms.RecordStore import RecordStore
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        self.logUtil.putF(str(StringMaker().append(JSONPersistance.JSON_).append(self.persistanceStrings.SAVING).append(stringAsJSON)), self, self.commonStrings.SAVE)
        recordStore: RecordStore = RecordStore.openRecordStore(self.getRecordId(abeClientInformation), True)
        byteArrayOutputStream: ByteArrayOutputStream = ByteArrayOutputStream()
        outputStream: DataOutputStream = DataOutputStream(byteArrayOutputStream)
        outputStream.writeUTF(stringAsJSON)
        savedGameBytes: list[int] = byteArrayOutputStream.toByteArray()
        try:
            records: RecordEnumeration = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, False)
            try:
                if java_predicate(records, "hasNextElement"):
                    recordStore.setRecord(records.nextRecordId(), savedGameBytes, 0, len(savedGameBytes))
                else:
                    recordStore.addRecord(savedGameBytes, 0, len(savedGameBytes))
            finally:
                records.destroy()
        finally:
            recordStore.closeRecordStore()
    

    def getJSONAsString(self) -> str:
        from org.allbinary.logic.string.StringUtil import StringUtil
        if self.valueList.size() > 0:
            return self.valueList.get(0)
        return StringUtil.getInstance().EMPTY_STRING
# from java.io.ByteArrayInputStream import ByteArrayInputStream
# from java.io.ByteArrayOutputStream import ByteArrayOutputStream
# from java.io.DataInputStream import DataInputStream
# from java.io.DataOutputStream import DataOutputStream
# from javax.microedition.rms.RecordEnumeration import RecordEnumeration
# from javax.microedition.rms.RecordStore import RecordStore
# from org.allbinary.TsUtil import TsUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface


