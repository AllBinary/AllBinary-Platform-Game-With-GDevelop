/*
 * 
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
// Generated Code Do Not Modify
// package org.allbinary.game.input

::GDRGameInputProcessor <- class(::GameInputProcessor) {
    static jclassname = "GDRGameInputProcessor";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    releasedGameInputProcessor = null;

    function initFields_GDRGameInputProcessor() {
        this.releasedGameInputProcessor = ::GameInputProcessor.getInstance_0();
    }

    function jinit_GDRGameInputProcessor_0() {
        ::GameInputProcessor.jinit_GameInputProcessor_0.call(this);
        this.initFields_GDRGameInputProcessor();
        return this;
    }
    

    function processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent) {
    }
}


