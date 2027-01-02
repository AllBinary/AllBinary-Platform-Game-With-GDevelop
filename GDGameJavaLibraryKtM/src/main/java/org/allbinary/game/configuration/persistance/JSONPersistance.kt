/*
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

/* Generated Code Do Not Modify */
package org.allbinary.game.configuration.persistance

import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import org.allbinary.util.BasicArrayList
import java.io.ByteArrayInputStream
import java.io.ByteArrayOutputStream
import org.allbinary.string.CommonStrings
import java.io.DataInputStream
import java.io.DataOutputStream
import org.allbinary.logic.communication.log.LogUtil
import javax.microedition.rms.RecordComparator
import javax.microedition.rms.RecordEnumeration
import javax.microedition.rms.RecordFilter
import javax.microedition.rms.RecordStore
import org.allbinary.logic.math.SmallIntegerSingletonFactory
import org.allbinary.logic.string.StringMaker
import org.allbinary.logic.string.StringUtil
import org.allbinary.TsUtil

open class JSONPersistance : BasicPersitance {
    companion object {
        private val JSON_: String = "JSON "

        fun recordName(fullName: String): String {
            if (fullName.length <= 32) {
                return fullName
            }
            val suffix: String? = java.lang.Integer.toHexString(fullName.hashCode())
            return fullName.substring(0, 31 - suffix!!.length) + "_" + suffix
        }

    }

    private val tsUtil: TsUtil? = TsUtil.getInstance()

    constructor(recordId: String?) : super(recordId!!) {
    }

    public override fun getRecordId(client: AbeClientInformationInterface): String {
        return JSONPersistance.recordName(super.getRecordId(client))
    }

    open fun loadAll(abeClientInformation: AbeClientInformationInterface) {
        this.loadAll(abeClientInformation, 1)
    }

    open fun loadAll(abeClientInformation: AbeClientInformationInterface, size: Int) {
        val recordStore: RecordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true)
        val recordEnum: RecordEnumeration? = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true)
        this.logUtil.putF(StringMaker().append(this.persistanceStrings.NUMBER_OF_RECORDS).appendint(recordEnum!!.numRecords()).toString(), this, this.persistanceStrings.LOAD_ALL)
        val smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        val stringBuffer: StringMaker = StringMaker()
        var byteArrayInputStream: ByteArrayInputStream? = null
        var inputStream: DataInputStream? = null
        var value: String? = null
        var id: Int = 0
        while (recordEnum!!.hasNextElement()) {
            id = recordEnum!!.nextRecordId()
            stringBuffer.delete(0, stringBuffer.length())
            this.logUtil.putF(stringBuffer.append(JSONPersistance.JSON_).append(this.persistanceStrings.LOADING_ID).appendint(id).toString(), this, this.persistanceStrings.LOAD_ALL)
            byteArrayInputStream = ByteArrayInputStream(this.tsUtil!!.getRecord(recordStore, id))
            inputStream = DataInputStream(byteArrayInputStream)
            var index: Int = 0
            while (index < size) {
                value = inputStream!!.readUTF()
                this.logUtil.putF(value!!, this, this.persistanceStrings.LOAD_ALL)
                this.valueList.add(value!!)
                index++
            }
            this.idList.add(smallIntegerSingletonFactory.getAt(id) as Int)
        }
        recordStore.closeRecordStore()
    }

    open fun save(abeClientInformation: AbeClientInformationInterface, stringAsJSON: String) {
        this.logUtil.putF(StringMaker().append(JSONPersistance.JSON_).append(this.persistanceStrings.SAVING).append(stringAsJSON).toString(), this, this.commonStrings.SAVE)
        val recordStore: RecordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true)
        val byteArrayOutputStream: ByteArrayOutputStream = ByteArrayOutputStream()
        val outputStream: DataOutputStream = DataOutputStream(byteArrayOutputStream)
        outputStream.writeUTF(stringAsJSON as String)
        val savedGameBytes: ByteArray? = byteArrayOutputStream.toByteArray()
        try {
            val records: RecordEnumeration? = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, false)
            try {
                if (records!!.hasNextElement()) {
                    recordStore.setRecord(records!!.nextRecordId(), savedGameBytes!!, 0, savedGameBytes!!.size)
                } else {
                    recordStore.addRecord(savedGameBytes!!, 0, savedGameBytes!!.size)
                }
            } finally {
                records!!.destroy()
            }
        } finally {
            recordStore.closeRecordStore()
        }
    }

    open fun getJSONAsString(): String {
        if (this.valueList.size() > 0) {
            return this.valueList.get(0) as String
        }
        return StringUtil.getInstance().EMPTY_STRING
    }

}


