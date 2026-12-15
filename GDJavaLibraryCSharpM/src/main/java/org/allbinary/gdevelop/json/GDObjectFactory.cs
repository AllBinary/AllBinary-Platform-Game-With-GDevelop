/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDParticleSystemParticleEmitterObject = org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject;
using GDSpriteObject = org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject;
using GDTileMapObject = org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json;

public class GDObjectFactory
{
    private static readonly GDObjectFactory instance = new GDObjectFactory();
    public static GDObjectFactory getInstance()
    {
        return GDObjectFactory.instance;
    }

    private readonly string SPRITE = "Sprite";
    private readonly string TILE_MAP = "TileMap::TileMap";
    private readonly string PARTICLE_SYSTEM_PARTICLE_EMITTER = "ParticleSystem::ParticleEmitter";
    public virtual GDObject create(JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        string type = jsonObject.getString(gdProjectStrings.TYPE);
        if (string.CompareOrdinal(type, this.SPRITE) == 0) {
            return new GDSpriteObject(this.SPRITE, jsonObject);
        } else if (string.CompareOrdinal(type, this.PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0) {
            return new GDParticleSystemParticleEmitterObject(this.PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject);
        } else if (string.CompareOrdinal(type, this.TILE_MAP) == 0) {
            return new GDTileMapObject(this.TILE_MAP, jsonObject);
        } else {
            return new GDObject(type, jsonObject);
        }
    }

}

