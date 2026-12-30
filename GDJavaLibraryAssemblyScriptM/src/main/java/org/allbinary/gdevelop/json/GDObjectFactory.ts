/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
// import org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject
// import org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject
// import org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject
// import org.json.JSONObject

@global export class GDObjectFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.json.GDObjectFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDObjectFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDObjectFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDObjectFactory.jclinitDone = true;
        GDObjectFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDObjectFactory | null = null;
    static get instance(): GDObjectFactory | null {
        GDObjectFactory.jclinit();
        return GDObjectFactory.jv_instance;
    }
    static set instance(value: GDObjectFactory | null) {
        GDObjectFactory.jclinit();
        GDObjectFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDObjectFactory.jv_instance = new GDObjectFactory().jinit_GDObjectFactory_0();
    }
    SPRITE: string | null = null;
    TILE_MAP: string | null = null;
    PARTICLE_SYSTEM_PARTICLE_EMITTER: string | null = null;

    jfields_GDObjectFactory(): void {
    this.SPRITE = "Sprite";
    this.TILE_MAP = "TileMap::TileMap";
    this.PARTICLE_SYSTEM_PARTICLE_EMITTER = "ParticleSystem::ParticleEmitter";
    }

    jinit_GDObjectFactory_0(): GDObjectFactory {
        super.jinit_JObject_0();
        this.jfields_GDObjectFactory();
        return this;
    }
    

    static getInstance(): GDObjectFactory | null {
        return GDObjectFactory.instance;
    }
    

    create(jsonObject: JSONObject | null): GDObject | null {
        if (JThrowable.pending !== null) return null;
        let gdProjectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return null;
        let type: string | null = jsonObject!.getString(gdProjectStrings!.TYPE); if (JThrowable.pending !== null) return null;
        if (JString.compareTo1(type, this.SPRITE) == 0) { if (JThrowable.pending !== null) return null;
            return new GDSpriteObject().jinit_GDSpriteObject_2(this.SPRITE, jsonObject);
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(type, this.PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0) { if (JThrowable.pending !== null) return null;
            return new GDParticleSystemParticleEmitterObject().jinit_GDParticleSystemParticleEmitterObject_2(this.PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject);
        } else { if (JThrowable.pending !== null) return null; if (JString.compareTo1(type, this.TILE_MAP) == 0) { if (JThrowable.pending !== null) return null;
            return new GDTileMapObject().jinit_GDTileMapObject_2(this.TILE_MAP, jsonObject);
        } else { if (JThrowable.pending !== null) return null;
            return new GDObject().jinit_GDObject_2(type, jsonObject);
        } } } if (JThrowable.pending !== null) return null;
        return null;
    }
}

