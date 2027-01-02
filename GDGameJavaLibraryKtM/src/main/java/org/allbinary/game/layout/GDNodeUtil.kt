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

import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD

open class GDNodeUtil : java.lang.Object {
    companion object {
        private val instance: GDNodeUtil = GDNodeUtil()

        fun getInstance(): GDNodeUtil {
            return GDNodeUtil.instance
        }

    }

    constructor() : super()

    @JvmField val NULL_GDNODE: GDNode = GDNode(java.lang.Integer.MIN_VALUE)

    @JvmField val gdNodesList: BasicArrayList = BasicArrayListD()

    open fun getOrCreateInstance(index: Int): GDNodes {
        while (index > this.gdNodesList.size() - 1) {
            this.gdNodesList.add(GDNodes())
        }
        return this.gdNodesList.get(index) as GDNodes
    }

}


