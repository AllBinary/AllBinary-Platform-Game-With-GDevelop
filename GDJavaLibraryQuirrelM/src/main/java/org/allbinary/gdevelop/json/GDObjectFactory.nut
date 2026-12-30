/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDObjectFactory <- class(::JObject) {
    static jclassname = "GDObjectFactory";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDObjectFactory"];
    SPRITE = null;
    TILE_MAP = null;
    PARTICLE_SYSTEM_PARTICLE_EMITTER = null;

    function initFields_GDObjectFactory() {
        this.SPRITE = "Sprite";
        this.TILE_MAP = "TileMap::TileMap";
        this.PARTICLE_SYSTEM_PARTICLE_EMITTER = "ParticleSystem::ParticleEmitter";
    }

    function jinit_GDObjectFactory_0() {
        if (::GDObjectFactory.jclinitstate[0] != 3) ::jclinit(::GDObjectFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDObjectFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDObjectFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDObjectFactory);
            if (!("GDObjectFactory.instance" in ::jstatic)) {
                ::jstatic["GDObjectFactory.instance"] <- null;
                ::jstatic["GDObjectFactory.instance"] <- ::GDObjectFactory().jinit_GDObjectFactory_0();
            }
        }
        return ::jstatic["GDObjectFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDObjectFactory.jclinitstate[0] != 3) ::jclinit(::GDObjectFactory);
        ::jstatic["GDObjectFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDObjectFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDObjectFactory.staticGet_instance();
    }
    

    function create_1(jsonObject) {
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        local type_ = jsonObject.getString_1(gdProjectStrings.TYPE);
        if ((::jcall(type_, "compareTo_1", this.SPRITE) == 0)) {
            return ::GDSpriteObject().jinit_GDSpriteObject_2(this.SPRITE, jsonObject);
        } else if ((::jcall(type_, "compareTo_1", this.PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0)) {
            return ::GDParticleSystemParticleEmitterObject().jinit_GDParticleSystemParticleEmitterObject_2(this.PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject);
        } else if ((::jcall(type_, "compareTo_1", this.TILE_MAP) == 0)) {
            return ::GDTileMapObject().jinit_GDTileMapObject_2(this.TILE_MAP, jsonObject);
        } else {
            return ::GDObject().jinit_GDObject_2(type_, jsonObject);
        }
    }
}


