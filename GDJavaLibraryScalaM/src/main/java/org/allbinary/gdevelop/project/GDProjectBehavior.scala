/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.project

import _root_.org.allbinary.logic.string.StringUtil

/**  *  * @author User  */
class GDProjectBehavior(param_type : String) {
    import _root_.org.allbinary.gdevelop.project.GDProjectBehavior.{NULL_GDBEHAVIOR as _, *}
    def NULL_GDBEHAVIOR : GDProjectBehavior = _root_.org.allbinary.gdevelop.project.GDProjectBehavior.NULL_GDBEHAVIOR

    var `type` : String = scala.compiletime.uninitialized

    //Constructor
    {
        val `type` : String = param_type
        this.`type` = `type`
    }

}

object GDProjectBehavior {
    val NULL_GDBEHAVIOR : GDProjectBehavior = new GDProjectBehavior(StringUtil.getInstance().NULL_STRING)

}


