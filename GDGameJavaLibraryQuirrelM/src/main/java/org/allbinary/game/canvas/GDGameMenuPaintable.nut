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
// package org.allbinary.game.canvas

::GDGameMenuPaintable <- class(::GameScrollMenuPaintable) {
    static jclassname = "GDGameMenuPaintable";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDGameMenuPaintable() {
    }
    

    function jinit_GDGameMenuPaintable_1(paintable) {
        ::GameScrollMenuPaintable.jinit_GameScrollMenuPaintable_4.call(this, ::MainGameDemoStatePaintable().jinit_MainGameDemoStatePaintable_2(::OwnershipPaintable.getInstance_0(), paintable), ::OwnershipPaintable.getInstance_0(), ::GDGameHelpPaintable.getInstance_0(), ::BasicColorFactory.getInstance_0().YELLOW);
        this.initFields_GDGameMenuPaintable();
        return this;
    }
}


