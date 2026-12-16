/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.extensions

import _root_.org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata
import _root_.org.allbinary.gdevelop.project.GDProjectBehavior
import _root_.org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData
import _root_.org.allbinary.logic.string.StringUtil

/**  *  * @author User  */
class GDPlatformExtension private() extends GDBehaviorMetadata(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, GDProjectBehavior.NULL_GDBEHAVIOR, GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA) {
    import _root_.org.allbinary.gdevelop.extensions.GDPlatformExtension.{*}

    val NAMESPACE_SEP : String = "::"

}

object GDPlatformExtension {
    export GDBehaviorMetadata.{*}
    private val instance : GDPlatformExtension = new GDPlatformExtension()

    /**      * @return the instance      */
    def getInstance() : GDPlatformExtension = {
        return GDPlatformExtension.instance
    }

}


