/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json

import _root_.org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject
import _root_.org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject
import _root_.org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDObjectFactory {
    import _root_.org.allbinary.gdevelop.json.GDObjectFactory.{*}

    private val SPRITE : String = "Sprite"

    private val TILE_MAP : String = "TileMap::TileMap"

    private val PARTICLE_SYSTEM_PARTICLE_EMITTER : String = "ParticleSystem::ParticleEmitter"

    def create(jsonObject : JSONObject) : GDObject = {
        val gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance()
        val `type` : String = jsonObject.getString(gdProjectStrings.TYPE)
        if (`type`.compareTo(this.SPRITE) == 0) {
            return new GDSpriteObject(this.SPRITE, jsonObject)
        } else if (`type`.compareTo(this.PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0) {
            return new GDParticleSystemParticleEmitterObject(this.PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject)
        } else if (`type`.compareTo(this.TILE_MAP) == 0) {
            return new GDTileMapObject(this.TILE_MAP, jsonObject)
        } else {
            return new GDObject(`type`, jsonObject)
        }
        throw new IllegalStateException()
    }

}

object GDObjectFactory {
    private val instance : GDObjectFactory = new GDObjectFactory()

    /**      * @return the instance      */
    def getInstance() : GDObjectFactory = {
        return GDObjectFactory.instance
    }

}


