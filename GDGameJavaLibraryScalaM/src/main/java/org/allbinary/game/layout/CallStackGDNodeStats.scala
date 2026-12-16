/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.string.CommonSeps

/**  *  * @author User  */
class CallStackGDNodeStats {

    val logUtil : LogUtil = LogUtil.getInstance()

    private val SIZE : Int = 16

    private val callStack : Array[Array[Int]] = Array.ofDim[Int](this.SIZE, 6000)

    private var total : Int = 0

    def reset() : Unit = {

        {
            var index2 : Int = 0
            while (index2 < this.SIZE) {

                {
                    var index : Int = 0
                    while (index < this.total) {
                        this.callStack(index2)(index) = 0
                        index += 1
                    }
                }
                index2 += 1
            }
        }
        this.total = 0
    }

    def push(index : Int, name : Int) : Unit = {
        this.callStack(index)({ val value_N67811 = this.total; this.total += 1; value_N67811 }) = name
    }

    def log(stringBuilder : StringMaker, anyType : Object) : Unit = {
        val commonStrings : CommonStrings = CommonStrings.getInstance()
        val commonSeps : CommonSeps = CommonSeps.getInstance()
        stringBuilder.delete(0, stringBuilder.length())
        //stringBuilder.append(commonSeps.COLON);

        {
            var index2 : Int = 0
            while (index2 < this.total) {

                {
                    var index : Int = 0
                    while (index < this.SIZE) {
                        if (this.callStack(index)(index2) != 0) {
                            stringBuilder.appendint(index2)
                            stringBuilder.append(commonSeps.COLON)
                            stringBuilder.appendint(index)
                            stringBuilder.append(commonSeps.COLON)
                            stringBuilder.appendint(this.callStack(index)(index2))
                            stringBuilder.append(commonSeps.SEMICOLON)
                            if (stringBuilder.length() > 256) {
                                this.logUtil.putF(stringBuilder.toString(), anyType, commonStrings.PROCESS)
                                stringBuilder.delete(0, stringBuilder.length())
                            }
                        }
                        index += 1
                    }
                }
                index2 += 1
            }
        }
        if (stringBuilder.length() > 0) {
            this.logUtil.putF(stringBuilder.toString(), anyType, commonStrings.PROCESS)
        }
    }

}

object CallStackGDNodeStats {
}


