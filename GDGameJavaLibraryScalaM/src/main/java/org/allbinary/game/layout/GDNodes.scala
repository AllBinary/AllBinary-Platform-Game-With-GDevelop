/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.thread.NullRunnable
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD

/**  *  * @author User  */
class GDNodes {

    val runnableList : BasicArrayList = new BasicArrayListD()

    def process() : Unit = {
        //        final CommonStrings commonStrings = CommonStrings.getInstance();
        var gdNode : GDNode = null
        val size2 : Int = this.runnableList.size()

        {
            var index : Int = 0
            while (index < size2) {
                gdNode = this.runnableList.get(index).asInstanceOf[GDNode]
                //            }
                gdNode.currentRunnable.run()
                index += 1
            }
        }
    }

    def clear() : Unit = {
        var gdNode : GDNode = null
        val size2 : Int = this.runnableList.size()

        {
            var index : Int = 0
            while (index < size2) {
                gdNode = this.runnableList.get(index).asInstanceOf[GDNode]
                gdNode.currentRunnable = NullRunnable.getInstance()
                index += 1
            }
        }
    }

}

object GDNodes {
}


