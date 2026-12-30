/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// Generated Code Do Not Modify
package org.allbinary.game.init;

import org.allbinary.game.resource.ResourceInitialization;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import javax.microedition.lcdui.CommandListener;
import org.allbinary.game.configuration.GDGameGameFeatures;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;

class J2MEGDGameStaticInitializer extends GDGameStaticInitializer {
    private var platformGameInitialized : Bool = false;
    public function new(resourceInitializationArray : haxe.ds.Vector<ResourceInitialization>, portion : Int) {
        super(resourceInitializationArray, portion);
    }

    // throws Exception
    public override function initKey(portion : Int) : Void {
        super.initKey(portion);
    }

    // throws Exception
    public override function init(abeClientInformation : AbeClientInformationInterface, commandListener : CommandListener, level : Int) : Void {
        super.init(abeClientInformation, commandListener, level);
        if (this.isPlatformGameInitialized()) {
            return;
        }
        this.setPlatformGameInitialized(true);
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Game Options");
        new GDGameGameFeatures().init();
    }

    public function setPlatformGameInitialized(platformGameInitialized : Bool) : Void {
        this.platformGameInitialized = platformGameInitialized;
    }

    public function isPlatformGameInitialized() : Bool {
        return this.platformGameInitialized;
    }

}

