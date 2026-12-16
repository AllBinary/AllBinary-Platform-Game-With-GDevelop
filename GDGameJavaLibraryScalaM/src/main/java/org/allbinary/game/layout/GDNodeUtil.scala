/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD

/**  *  * @author User  */
class GDNodeUtil {
    import _root_.org.allbinary.game.layout.GDNodeUtil.{*}

    val NULL_GDNODE : GDNode = new GDNode(Integer.MIN_VALUE)

    val gdNodesList : BasicArrayList = new BasicArrayListD()

    def getOrCreateInstance(index : Int) : GDNodes = {

        {
            while (index > (this.gdNodesList.size() - 1)) {
                this.gdNodesList.add(new GDNodes())
            }
        }
        return this.gdNodesList.get(index).asInstanceOf[GDNodes]
    }

}

object GDNodeUtil {
    private val instance : GDNodeUtil = new GDNodeUtil()

    /**      * @return the instance      */
    def getInstance() : GDNodeUtil = {
        return GDNodeUtil.instance
    }

}


