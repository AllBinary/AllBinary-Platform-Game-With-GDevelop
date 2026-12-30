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
// package org.allbinary.game.layer.behavior

::PathFindingBehavior <- class(::GDBehavior) {
    static jclassname = "PathFindingBehavior";
    static jpackage = "org.allbinary.game.layer.behavior";
    static jinterfaces = " ";
    static jclinitstate = [0, "PathFindingBehavior"];

    function initFields_PathFindingBehavior() {
    }
    function staticGet_instance() {
        if (::PathFindingBehavior.jclinitstate[0] != 3) {
            ::jclinit(::PathFindingBehavior);
            if (!("PathFindingBehavior.instance" in ::jstatic)) {
                ::jstatic["PathFindingBehavior.instance"] <- null;
                ::jstatic["PathFindingBehavior.instance"] <- ::PathFindingBehavior().jinit_PathFindingBehavior_0();
            }
        }
        return ::jstatic["PathFindingBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::PathFindingBehavior.jclinitstate[0] != 3) ::jclinit(::PathFindingBehavior);
        ::jstatic["PathFindingBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PathFindingBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PathFindingBehavior.staticGet_instance();
    }
    

    function jinit_PathFindingBehavior_0() {
        if (::PathFindingBehavior.jclinitstate[0] != 3) ::jclinit(::PathFindingBehavior);
        ::GDBehavior.jinit_GDBehavior_0.call(this);
        this.initFields_PathFindingBehavior();
        return this;
    }
    

    function process_3(gameLayerList, index, graphics) {
        local gameLayer = gameLayerList.get_1(index);
        local gdObject = gameLayer.gdObject;
        if ((gdObject == null)) {
            return false;
        }
        return false;
    }
    

    function setTarget_4(sourceGameLayer, targetGameLayer, x, y) {
        targetGameLayer.setAllBinaryGameLayerManager_1(sourceGameLayer.allBinaryGameLayerManagerP);
        local pathFindingLayerInterface = (sourceGameLayer);
        pathFindingLayerInterface.setTarget_1(targetGameLayer);
    }
}


