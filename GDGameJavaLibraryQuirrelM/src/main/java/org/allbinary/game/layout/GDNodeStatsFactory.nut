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

::GDNodeStatsFactory <- class(::BaseGDNodeStats) {
    static jclassname = "GDNodeStatsFactory";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDNodeStatsFactory"];
    callCountGDNodeStats = null;
    callStackGDNodeStats = null;

    function initFields_GDNodeStatsFactory() {
        this.callCountGDNodeStats = ::CallCountGDNodeStats().jinit_CallCountGDNodeStats_0();
        this.callStackGDNodeStats = ::CallStackGDNodeStats().jinit_CallStackGDNodeStats_0();
    }

    function jinit_GDNodeStatsFactory_0() {
        if (::GDNodeStatsFactory.jclinitstate[0] != 3) ::jclinit(::GDNodeStatsFactory);
        ::BaseGDNodeStats.jinit_BaseGDNodeStats_0.call(this);
        this.initFields_GDNodeStatsFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDNodeStatsFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDNodeStatsFactory);
            if (!("GDNodeStatsFactory.instance" in ::jstatic)) {
                ::jstatic["GDNodeStatsFactory.instance"] <- null;
                ::jstatic["GDNodeStatsFactory.instance"] <- ::BaseGDNodeStats().jinit_BaseGDNodeStats_0();
            }
        }
        return ::jstatic["GDNodeStatsFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDNodeStatsFactory.jclinitstate[0] != 3) ::jclinit(::GDNodeStatsFactory);
        ::jstatic["GDNodeStatsFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDNodeStatsFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDNodeStatsFactory.staticGet_instance();
    }
    

    function reset_0() {
        this.callCountGDNodeStats.reset_0();
        this.callStackGDNodeStats.reset_0();
    }
    

    function push_2(index, name) {
        this.callCountGDNodeStats.push_2(index, name);
        this.callStackGDNodeStats.push_2(index, name);
    }
    

    function log_2(stringBuilder, anyType) {
        this.callCountGDNodeStats.log_1(stringBuilder);
        this.callStackGDNodeStats.log_2(stringBuilder, anyType);
    }
}


