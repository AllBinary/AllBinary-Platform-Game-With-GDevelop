/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

class GDFlagResources extends ::FlagGameResources {
    static jclassname = "GDFlagResources";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDFlagResources"];

    function initFields_GDFlagResources() {
    }
    function staticGet_instance() {
        if (::GDFlagResources.jclinitstate[0] != 3) {
            jclinit(::GDFlagResources);
            if (!("GDFlagResources.instance" in ::jstatic)) {
                ::jstatic["GDFlagResources.instance"] <- null;
                ::jstatic["GDFlagResources.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GDFlagResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GDFlagResources.jclinitstate[0] != 3) jclinit(::GDFlagResources);
        ::jstatic["GDFlagResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        jstaticfields(::GDFlagResources, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GDFlagResources.jclinitstate[0] != 3) jclinit(::GDFlagResources);
        if ((::GDFlagResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GDFlagResources.staticSet_instance(::GDFlagResources().jinit_GDFlagResources_0());
        }
        return ::GDFlagResources.staticGet_instance();
    }
    

    function jinit_GDFlagResources_0() {
        if (::GDFlagResources.jclinitstate[0] != 3) jclinit(::GDFlagResources);
        base.jinit_FlagGameResources_0();
        this.initFields_GDFlagResources();
        local ROOT = "/gd_flag";
        local SMALL = "_64_by_64.png";
        local MEDIUM = SMALL;
        local SIZE_FOUR = SMALL;
        local SIZE_FIVE = SMALL;
        local SIZE_SIX = SMALL;
        local SIZE = [SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX];
        base.init_2(ROOT, SIZE);
        this.NAME = "Player Waypoint";
        return this;
    }
}


