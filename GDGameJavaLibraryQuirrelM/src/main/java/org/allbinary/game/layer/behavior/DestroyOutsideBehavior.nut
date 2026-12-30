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
// package org.allbinary.game.layer.behavior

::DestroyOutsideBehavior <- class(::GDBehavior) {
    static jclassname = "DestroyOutsideBehavior";
    static jpackage = "org.allbinary.game.layer.behavior";
    static jinterfaces = " ";
    gdUtil = null;

    function initFields_DestroyOutsideBehavior() {
        this.gdUtil = ::GDUtil.getInstance_0();
    }

    function jinit_DestroyOutsideBehavior_0() {
        ::GDBehavior.jinit_GDBehavior_0.call(this);
        this.initFields_DestroyOutsideBehavior();
        return this;
    }
    

    function process_3(gameLayerList, index, graphics) {
        return this.process_4(gameLayerList, index, graphics, 0);
    }
    

    function process_4(gameLayerList, index, graphics, border) {
        return this.process_6(gameLayerList, index, graphics, border, this.SceneWindowWidth_0(), this.SceneWindowHeight_0());
    }
    

    function process_6(gameLayerList, index, graphics, border, sceneWidth, sceneHeight) {
        local gameLayer = gameLayerList.get_1(index);
        local gdObject = gameLayer.gdObject;
        if ((gdObject == null)) {
            return false;
        }
        if (((gdObject.xP).tofloat() > ((::jint(sceneWidth + gdObject.Width_1(graphics))).tofloat() + border))) {
            return true;
        }
        if (((gdObject.yP).tofloat() > ((::jint(sceneHeight + gdObject.Height_1(graphics))).tofloat() + border))) {
            return true;
        }
        if (((::jint(gdObject.yP + gdObject.Height_1(graphics))).tofloat() < -border)) {
            return true;
        }
        if (((::jint(gdObject.xP + gdObject.Width_1(graphics))).tofloat() < -border)) {
            return true;
        }
        return false;
    }
    

    function SceneWindowWidth_0() {
        return this.gdUtil.SceneWindowWidth_0();
    }
    

    function SceneWindowHeight_0() {
        return this.gdUtil.SceneWindowHeight_0();
    }
}


