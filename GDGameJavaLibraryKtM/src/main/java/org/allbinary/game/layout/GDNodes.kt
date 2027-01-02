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
import org.allbinary.thread.NullRunnable

open class GDNodes : java.lang.Object {
    constructor() : super()

    @JvmField val runnableList: BasicArrayList = BasicArrayListD()

    open fun process() {
        var gdNode: GDNode? = null
        val size2: Int = this.runnableList.size()
        var index: Int = 0
        while (index < size2) {
            gdNode = this.runnableList.get(index) as GDNode
            gdNode!!.currentRunnable.run()
            index++
        }
    }

    open fun clear() {
        var gdNode: GDNode? = null
        val size2: Int = this.runnableList.size()
        var index: Int = 0
        while (index < size2) {
            gdNode = this.runnableList.get(index) as GDNode
            gdNode!!.currentRunnable = NullRunnable.getInstance()
            index++
        }
    }

}


