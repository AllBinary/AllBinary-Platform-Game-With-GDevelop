/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.init

import _root_.org.allbinary.game.resource.ResourceInitialization
import _root_.org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import _root_.javax.microedition.lcdui.CommandListener
import _root_.org.allbinary.game.configuration.GDGameGameFeatures
import _root_.org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

class J2MEGDGameStaticInitializer(param_resourceInitializationArray : Array[ResourceInitialization], param_portion : Int) extends GDGameStaticInitializer(param_resourceInitializationArray, param_portion) {

    private var platformGameInitialized : Boolean = scala.compiletime.uninitialized

    //Constructor
    {
        val resourceInitializationArray : Array[ResourceInitialization] = param_resourceInitializationArray
        val portion : Int = param_portion
    }

    override def initKey(portion : Int) : Unit = {
        super.initKey(portion)
    }

    override def init(abeClientInformation : AbeClientInformationInterface, commandListener : CommandListener, level : Int) : Unit = {
        super.init(abeClientInformation, commandListener, level)
        if (this.isPlatformGameInitialized()) {
            return
        }
        this.setPlatformGameInitialized(true)
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Game Options")
        new GDGameGameFeatures().init()
    }

    def setPlatformGameInitialized(platformGameInitialized : Boolean) : Unit = {
        this.platformGameInitialized = platformGameInitialized
    }

    def isPlatformGameInitialized() : Boolean = {
        return this.platformGameInitialized
    }

}

object J2MEGDGameStaticInitializer {
}


