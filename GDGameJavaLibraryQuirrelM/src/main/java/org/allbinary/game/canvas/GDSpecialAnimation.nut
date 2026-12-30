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
// package org.allbinary.game.canvas

::GDSpecialAnimation <- class(::SpecialAnimation) {
    static jclassname = "GDSpecialAnimation";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDSpecialAnimation() {
    }
    

    function jinit_GDSpecialAnimation_0() {
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GDSpecialAnimation();
        return this;
    }
    

    function getGlobals_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


