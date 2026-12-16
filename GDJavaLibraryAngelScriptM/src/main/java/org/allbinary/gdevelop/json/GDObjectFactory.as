/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDObjectFactory : JObjectBase
{
    string SPRITE_GDObjectFactory;
    string TILE_MAP_GDObjectFactory;
    string PARTICLE_SYSTEM_PARTICLE_EMITTER_GDObjectFactory;

    // Java field initializers run after the super constructor
    void jfields_GDObjectFactory()
    {
    this.SPRITE_GDObjectFactory = "Sprite";
    this.TILE_MAP_GDObjectFactory = "TileMap::TileMap";
    this.PARTICLE_SYSTEM_PARTICLE_EMITTER_GDObjectFactory = "ParticleSystem::ParticleEmitter";
    }

    GDObjectFactory@ jinit_GDObjectFactory()
    {
        this.jfields_GDObjectFactory();
        return this;
    }
    

    GDObject@ create(JSONObject@ jsonObject)
    {
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        string type = jsonObject.getString(gdProjectStrings.TYPE);
        if (String::compareTo(type, this.SPRITE_GDObjectFactory) == 0) {
            return GDSpriteObject().jinit_GDSpriteObject(this.SPRITE_GDObjectFactory, jsonObject);
        } else if (String::compareTo(type, this.PARTICLE_SYSTEM_PARTICLE_EMITTER_GDObjectFactory) == 0) {
            return GDParticleSystemParticleEmitterObject().jinit_GDParticleSystemParticleEmitterObject(this.PARTICLE_SYSTEM_PARTICLE_EMITTER_GDObjectFactory, jsonObject);
        } else if (String::compareTo(type, this.TILE_MAP_GDObjectFactory) == 0) {
            return GDTileMapObject().jinit_GDTileMapObject(this.TILE_MAP_GDObjectFactory, jsonObject);
        } else {
            return GDObject().jinit_GDObject(type, jsonObject);
        }
        return null;
    }
}

namespace GDObjectFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDObjectFactory().jinit_GDObjectFactory();
    }

    GDObjectFactory@ jcell_instance;
    GDObjectFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDObjectFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDObjectFactory@ getInstance()
    {
        return GDObjectFactory::instance;
    }
}

