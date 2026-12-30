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
// package org.allbinary.game.layout

::GDNodes <- class(::JObject) {
    static jclassname = "GDNodes";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    runnableList = null;

    function initFields_GDNodes() {
        this.runnableList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_GDNodes_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDNodes();
        return this;
    }
    

    function process_0() {
        local gdNode = null;
        local size2 = this.runnableList.size_0();
        for (local index = 0; (index < size2); index++) {
            gdNode = this.runnableList.get_1(index);
            gdNode.currentRunnable.run_0();
        }
    }
    

    function clear_0() {
        local gdNode = null;
        local size2 = this.runnableList.size_0();
        for (local index = 0; (index < size2); index++) {
            gdNode = this.runnableList.get_1(index);
            gdNode.currentRunnable = ::NullRunnable.getInstance_0();
        }
    }
}


