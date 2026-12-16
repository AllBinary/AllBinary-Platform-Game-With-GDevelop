/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.project

import _root_.org.allbinary.logic.string.StringUtil

/**  *  * @author User  */
class GDProjectBehaviorsSharedData(param_type : String) {
    import _root_.org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData.{NULL_GDBEHAVIORSHAREDDATA as _, *}
    def NULL_GDBEHAVIORSHAREDDATA : GDProjectBehaviorsSharedData = _root_.org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA

    var `type` : String = scala.compiletime.uninitialized

    //Constructor
    {
        val `type` : String = param_type
        this.`type` = `type`
    }

}

object GDProjectBehaviorsSharedData {
    val NULL_GDBEHAVIORSHAREDDATA : GDProjectBehaviorsSharedData = new GDProjectBehaviorsSharedData(StringUtil.getInstance().NULL_STRING)

}


