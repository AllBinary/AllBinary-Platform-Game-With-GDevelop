/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDObjectFactory;

import jall;
static import org_allbinary_gdevelop_extensions_builtin_sprite_GDParticleSystemParticleEmitterObject;
static import org_allbinary_gdevelop_extensions_builtin_sprite_GDSpriteObject;
static import org_allbinary_gdevelop_extensions_builtin_sprite_GDTileMapObject;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_gdevelop_json_GDObject;

class GDObjectFactory : JObjectBase
{
    alias GDParticleSystemParticleEmitterObject = org_allbinary_gdevelop_extensions_builtin_sprite_GDParticleSystemParticleEmitterObject.GDParticleSystemParticleEmitterObject;
    alias GDSpriteObject = org_allbinary_gdevelop_extensions_builtin_sprite_GDSpriteObject.GDSpriteObject;
    alias GDTileMapObject = org_allbinary_gdevelop_extensions_builtin_sprite_GDTileMapObject.GDTileMapObject;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias GDObject = org_allbinary_gdevelop_json_GDObject.GDObject;
    private string SPRITE = "Sprite";
    private string TILE_MAP = "TileMap::TileMap";
    private string PARTICLE_SYSTEM_PARTICLE_EMITTER = "ParticleSystem::ParticleEmitter";
    private static __gshared GDObjectFactory jcell_instance;
    private static ref GDObjectFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDObjectFactory();
}
    

    static GDObjectFactory getInstance()
    {
        return GDObjectFactory.instance;
    }
    

    GDObject create(JSONObject jsonObject)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        string type = jsonObject.getString(gdProjectStrings.TYPE);
        if (jstring_compareTo(type, this.SPRITE) == 0) {
            return new GDSpriteObject(this.SPRITE, jsonObject);
        } else if (jstring_compareTo(type, this.PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0) {
            return new GDParticleSystemParticleEmitterObject(this.PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject);
        } else if (jstring_compareTo(type, this.TILE_MAP) == 0) {
            return new GDTileMapObject(this.TILE_MAP, jsonObject);
        } else {
            return new GDObject(type, jsonObject);
        }
        return null;
    }
}

