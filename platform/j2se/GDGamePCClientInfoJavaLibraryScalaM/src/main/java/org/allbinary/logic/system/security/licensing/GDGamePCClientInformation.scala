/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.logic.system.security.licensing

import _root_.org.allbinary.string.CommonSeps
import _root_.org.allbinary.game.canvas.GDGameSoftwareInfo

class GDGamePCClientInformation() extends AbeClientInformation(GDGameSoftwareInfo.getInstance().getName() + GDGamePCClientInformation.PC_DESC, GDGameSoftwareInfo.getInstance().getVersion(), ((GDGameSoftwareInfo.getInstance().getName() + GDGamePCClientInformation.PC_DESC) + CommonSeps.getInstance().SPACE) + GDGameSoftwareInfo.getInstance().getVersion(), GDGameSoftwareInfo.getInstance().toShortString()) {
    import _root_.org.allbinary.logic.system.security.licensing.GDGamePCClientInformation.{instance as _, *}
    def instance : GDGamePCClientInformation = _root_.org.allbinary.logic.system.security.licensing.GDGamePCClientInformation.instance

}

object GDGamePCClientInformation {
    val instance : GDGamePCClientInformation = new GDGamePCClientInformation()

    private val PC_DESC : String = "PC"

}


