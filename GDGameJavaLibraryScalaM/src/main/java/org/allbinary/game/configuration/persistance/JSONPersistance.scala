/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.configuration.persistance

import _root_.java.io.ByteArrayInputStream
import _root_.java.io.ByteArrayOutputStream
import _root_.java.io.DataInputStream
import _root_.java.io.DataOutputStream
import _root_.javax.microedition.rms.RecordEnumeration
import _root_.javax.microedition.rms.RecordStore
import _root_.org.allbinary.TsUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.math.SmallIntegerSingletonFactory
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

class JSONPersistance(param_recordId : String) extends BasicPersitance(param_recordId) {
    import _root_.org.allbinary.game.configuration.persistance.JSONPersistance.{*}

    private val tsUtil : TsUtil = TsUtil.getInstance()

    //Constructor
    {
        val recordId : String = param_recordId
    }

    override def getRecordId(client : AbeClientInformationInterface) : String = {
        return JSONPersistance.recordName(super.getRecordId(client))
    }

    def loadAll(abeClientInformation : AbeClientInformationInterface) : Unit = {
        this.loadAll(abeClientInformation, 1)
    }

    def loadAll(abeClientInformation : AbeClientInformationInterface, size : Int) : Unit = {
        val recordStore : RecordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true)
        val recordEnum : RecordEnumeration = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true)
        this.logUtil.putF(new StringMaker().append(this.persistanceStrings.NUMBER_OF_RECORDS).appendint(recordEnum.numRecords()).toString(), this, this.persistanceStrings.LOAD_ALL)
        val smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        val stringBuffer : StringMaker = new StringMaker()
        var byteArrayInputStream : ByteArrayInputStream = null
        var inputStream : DataInputStream = null
        var value : String = null
        var id : Int = 0

        {
            while (recordEnum.hasNextElement()) {
                id = recordEnum.nextRecordId()
                stringBuffer.delete(0, stringBuffer.length())
                this.logUtil.putF(stringBuffer.append(JSONPersistance.JSON_).append(this.persistanceStrings.LOADING_ID).appendint(id).toString(), this, this.persistanceStrings.LOAD_ALL)
                byteArrayInputStream = new ByteArrayInputStream(this.tsUtil.getRecord(recordStore, id))
                inputStream = new DataInputStream(byteArrayInputStream)

                {
                    var index : Int = 0
                    while (index < size) {
                        value = inputStream.readUTF()
                        this.logUtil.putF(value, this, this.persistanceStrings.LOAD_ALL)
                        this.valueList.add(value)
                        index += 1
                    }
                }
                this.idList.add(smallIntegerSingletonFactory.getAt(id))
            }
        }
        recordStore.closeRecordStore()
    }

    def save(abeClientInformation : AbeClientInformationInterface, stringAsJSON : String) : Unit = {
        this.logUtil.putF(new StringMaker().append(JSONPersistance.JSON_).append(this.persistanceStrings.SAVING).append(stringAsJSON).toString(), this, this.commonStrings.SAVE)
        val recordStore : RecordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true)
        val byteArrayOutputStream : ByteArrayOutputStream = new ByteArrayOutputStream()
        val outputStream : DataOutputStream = new DataOutputStream(byteArrayOutputStream)
        outputStream.writeUTF(stringAsJSON.asInstanceOf[String])
        //final byte[] savedGameBytes = byteArrayOutputStream.toString().getBytes();
        val savedGameBytes : Array[Byte] = byteArrayOutputStream.toByteArray()
        // Reads return the first record, so update it in place when the storage already exists.
        try {
            val records : RecordEnumeration = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, false)
            try {
                if (records.hasNextElement()) {
                    recordStore.setRecord(records.nextRecordId(), savedGameBytes, 0, savedGameBytes.length)
                } else {
                    recordStore.addRecord(savedGameBytes, 0, savedGameBytes.length)
                }
            } finally {
                records.destroy()
            }
        } finally {
            recordStore.closeRecordStore()
        }
    }

    def getJSONAsString() : String = {
        if (this.valueList.size() > 0) {
            return this.valueList.get(0).asInstanceOf[String]
        }
        return StringUtil.getInstance().EMPTY_STRING
    }

}

object JSONPersistance {
    private val JSON_ : String = "JSON "

    // name but writes by the shortened name inside its store. Bound both up front.
    def recordName(fullName : String) : String = {
        if (fullName.length() <= 32) {
            return fullName
        }
        val suffix : String = Integer.toHexString(fullName.hashCode())
        return (fullName.substring(0, 31 - suffix.length()) + "_") + suffix
    }

}


