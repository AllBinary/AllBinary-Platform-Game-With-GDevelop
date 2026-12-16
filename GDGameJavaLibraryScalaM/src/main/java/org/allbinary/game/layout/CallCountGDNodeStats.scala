/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.string.CommonSeps

/**  *  * @author User  */
class CallCountGDNodeStats {

    val logUtil : LogUtil = LogUtil.getInstance()

    private val TOTAL_CALLS : String = "total calls: "

    private val SIZE : Int = 16

    private val totalCalls : Array[Array[Long]] = Array.ofDim[Long](this.SIZE, 15000)

    def reset() : Unit = {

        {
            var index2 : Int = 0
            while (index2 < this.SIZE) {

                {
                    var index : Int = 0
                    while (index < 15000) {
                        this.totalCalls(index2)(index) = 0
                        index += 1
                    }
                }
                index2 += 1
            }
        }
    }

    def push(index : Int, name : Int) : Unit = {
        this.totalCalls(index)(name) += 1
    }

    def log(stringBuilder : StringMaker) : Unit = {
        val commonStrings : CommonStrings = CommonStrings.getInstance()
        val commonSeps : CommonSeps = CommonSeps.getInstance()
        stringBuilder.delete(0, stringBuilder.length())
        stringBuilder.append(this.TOTAL_CALLS)

        {
            var index : Int = 0
            while (index < this.SIZE) {

                {
                    var index2 : Int = 0
                    while (index2 < 15000) {
                        if (this.totalCalls(index)(index2) > 20) {
                            stringBuilder.appendint(index)
                            stringBuilder.append(commonSeps.COLON)
                            stringBuilder.appendint(index2)
                            stringBuilder.append(commonSeps.COLON)
                            stringBuilder.appendlong(this.totalCalls(index)(index2))
                        }
                        index2 += 1
                    }
                }
                index += 1
            }
        }
        stringBuilder.append(commonSeps.NEW_LINE)
        if (stringBuilder.length() > (this.TOTAL_CALLS.length() + 1)) {
            this.logUtil.putF(stringBuilder.toString(), this, commonStrings.PROCESS)
        }
    }

}

object CallCountGDNodeStats {
}


