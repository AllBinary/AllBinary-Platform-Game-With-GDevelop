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

::GDBehaviorUtil <- class(::JObject) {
    static jclassname = "GDBehaviorUtil";
    static jpackage = "org.allbinary.game.layer.behavior";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDBehaviorUtil"];
    PATHFINDING_BEHAVIOR_INDEX = 0;
    DRAGGABLE_BEHAVIOR_INDEX = 0;
    PHYSICS2_BEHAVIOR_INDEX = 0;
    TOPDOWNMOVEMENT_BEHAVIOR_INDEX = 0;
    SPRITEPROJECTION_BEHAVIOR_INDEX = 0;
    MAX = 0;

    function initFields_GDBehaviorUtil() {
        this.PATHFINDING_BEHAVIOR_INDEX = 0;
        this.DRAGGABLE_BEHAVIOR_INDEX = 1;
        this.PHYSICS2_BEHAVIOR_INDEX = 2;
        this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = ::jint(this.PHYSICS2_BEHAVIOR_INDEX + 1);
        this.SPRITEPROJECTION_BEHAVIOR_INDEX = ::jint(this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1);
        this.MAX = ::jint(this.SPRITEPROJECTION_BEHAVIOR_INDEX + 1);
    }

    function jinit_GDBehaviorUtil_0() {
        if (::GDBehaviorUtil.jclinitstate[0] != 3) ::jclinit(::GDBehaviorUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDBehaviorUtil();
        return this;
    }
    function staticGet_instance() {
        if (::GDBehaviorUtil.jclinitstate[0] != 3) {
            ::jclinit(::GDBehaviorUtil);
            if (!("GDBehaviorUtil.instance" in ::jstatic)) {
                ::jstatic["GDBehaviorUtil.instance"] <- null;
                ::jstatic["GDBehaviorUtil.instance"] <- ::GDBehaviorUtil().jinit_GDBehaviorUtil_0();
            }
        }
        return ::jstatic["GDBehaviorUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GDBehaviorUtil.jclinitstate[0] != 3) ::jclinit(::GDBehaviorUtil);
        ::jstatic["GDBehaviorUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDBehaviorUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDBehaviorUtil.staticGet_instance();
    }
    

    function getInstance_1(index) {
        if ((index == this.PATHFINDING_BEHAVIOR_INDEX)) {
            return ::PathFindingBehavior.getInstance_0();
        } else if ((index == this.DRAGGABLE_BEHAVIOR_INDEX)) {
            return ::DraggableBehavior.getInstance_0();
        } else {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
    }
}


