/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject;
import org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject;
import org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject;
import org.json.JSONObject;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDObjectFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDObjectFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDObjectFactory;
    private static function get_instance() : GDObjectFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDObjectFactory
    #else
    private static final instance : GDObjectFactory = new GDObjectFactory()
    #end
    ;
    public static function getInstance() : GDObjectFactory {
        return GDObjectFactory.instance;
    }

    private final SPRITE : String = "Sprite";
    private final TILE_MAP : String = "TileMap::TileMap";
    private final PARTICLE_SYSTEM_PARTICLE_EMITTER : String = "ParticleSystem::ParticleEmitter";
    public function create(jsonObject : JSONObject) : GDObject {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        final type : String = jsonObject.getString(gdProjectStrings.TYPE);
        if (Reflect.compare(type, this.SPRITE) == 0) {
            return new GDSpriteObject(this.SPRITE, jsonObject);
        } else if (Reflect.compare(type, this.PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0) {
            return new GDParticleSystemParticleEmitterObject(this.PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject);
        } else if (Reflect.compare(type, this.TILE_MAP) == 0) {
            return new GDTileMapObject(this.TILE_MAP, jsonObject);
        } else {
            return new GDObject(type, jsonObject);
        }
    }

    public function new() {
    }
}

