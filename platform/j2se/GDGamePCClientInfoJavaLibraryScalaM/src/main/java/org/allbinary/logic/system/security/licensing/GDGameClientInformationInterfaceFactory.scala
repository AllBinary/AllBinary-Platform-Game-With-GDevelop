/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.logic.system.security.licensing


class GDGameClientInformationInterfaceFactory extends ClientInformationFactory {
    import _root_.org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory.{*}

    override def getInstance() : ClientInformation = {
        return GDGamePCClientInformation.instance
    }

}

object GDGameClientInformationInterfaceFactory {
    private val instance : ClientInformationFactory = new GDGameClientInformationInterfaceFactory()

    /**      * @return the instance      */
    def getFactoryInstance() : ClientInformationFactory = {
        return GDGameClientInformationInterfaceFactory.instance
    }

}


