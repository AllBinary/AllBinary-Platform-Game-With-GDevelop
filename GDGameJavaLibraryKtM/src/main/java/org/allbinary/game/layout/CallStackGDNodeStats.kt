/*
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

/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import org.allbinary.string.CommonSeps
import org.allbinary.string.CommonStrings
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.logic.string.StringMaker

open class CallStackGDNodeStats : java.lang.Object {
    constructor() : super()

    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    private val SIZE: Int = 16

    private val callStack: Array<IntArray?> = kotlin.run { val size_1 = this.SIZE; Array<IntArray?>(size_1) { IntArray(6000) } }

    private var total: Int = 0

    open fun reset() {
        var index2: Int = 0
        while (index2 < this.SIZE) {
            var index: Int = 0
            while (index < this.total) {
                this.callStack[index2]!![index] = 0
                index++
            }
            index2++
        }
        this.total = 0
    }

    open fun push(index: Int, name: Int) {
        this.callStack[index]!![this.total++] = name
    }

    open fun log(stringBuilder: StringMaker, anyType: Any) {
        val commonStrings: CommonStrings = CommonStrings.getInstance()
        val commonSeps: CommonSeps = CommonSeps.getInstance()
        stringBuilder.delete(0, stringBuilder.length())
        var index2: Int = 0
        while (index2 < this.total) {
            var index: Int = 0
            while (index < this.SIZE) {
                if (this.callStack[index]!![index2] != 0) {
                    stringBuilder.appendint(index2)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendint(index)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendint(this.callStack[index]!![index2])
                    stringBuilder.append(commonSeps.SEMICOLON)
                    if (stringBuilder.length() > 256) {
                        this.logUtil.putF(stringBuilder.toString(), anyType, commonStrings.PROCESS)
                        stringBuilder.delete(0, stringBuilder.length())
                    }
                }
                index++
            }
            index2++
        }
        if (stringBuilder.length() > 0) {
            this.logUtil.putF(stringBuilder.toString(), anyType, commonStrings.PROCESS)
        }
    }

}


