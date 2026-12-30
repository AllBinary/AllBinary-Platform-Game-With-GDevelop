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
// package org.allbinary.game.init

class J2MEGDGameStaticInitializer extends ::GDGameStaticInitializer {
    static jclassname = "J2MEGDGameStaticInitializer";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    platformGameInitialized = false;

    function initFields_J2MEGDGameStaticInitializer() {
        ;
    }
    

    function jinit_J2MEGDGameStaticInitializer_2(resourceInitializationArray, portion) {
        base.jinit_GDGameStaticInitializer_2(resourceInitializationArray, portion);
        this.initFields_J2MEGDGameStaticInitializer();
        return this;
    }
    

    function initKey_1(portion) {
        base.initKey_1(portion);
    }
    

    function init_3(abeClientInformation, commandListener, level) {
        base.init_3(abeClientInformation, commandListener, level);
        if (this.isPlatformGameInitialized_0()) {
            return;
        }
        this.setPlatformGameInitialized_1(true);
        ::ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Game Options");
        ::GDGameGameFeatures().jinit_GDGameGameFeatures_0().init_0();
    }
    

    function setPlatformGameInitialized_1(platformGameInitialized) {
        this.platformGameInitialized = platformGameInitialized;
    }
    

    function isPlatformGameInitialized_0() {
        return this.platformGameInitialized;
    }
}


