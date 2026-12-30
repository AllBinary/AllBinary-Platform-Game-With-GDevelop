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
// package org.allbinary.game.combat.destroy

::GDDestroyableSimpleBehavior <- class(::DestroyableSimpleBehavior) {
    static jclassname = "GDDestroyableSimpleBehavior";
    static jpackage = "org.allbinary.game.combat.destroy";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_GDDestroyableSimpleBehavior() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_GDDestroyableSimpleBehavior_1(ownerLayer) {
        ::DestroyableSimpleBehavior.jinit_DestroyableSimpleBehavior_1.call(this, ownerLayer);
        this.initFields_GDDestroyableSimpleBehavior();
        return this;
    }
    

    function setDestroyed_1(destroyed) {
        ::DestroyableSimpleBehavior.setDestroyed_1.call(this, destroyed);
    }
}


