# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDObjectFactory
extends JObject

const jinterfaces_GDObjectFactory = " "
const jclassname_GDObjectFactory = "org.allbinary.gdevelop.json.GDObjectFactory"
var SPRITE_pGDObjectFactory = "Sprite"
var TILE_MAP_pGDObjectFactory = "TileMap::TileMap"
var PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory = "ParticleSystem::ParticleEmitter"
static var instance = null
static func jget_instance():
    jclinit_GDObjectFactory()
    return instance
static func jset_instance(value):
    jclinit_GDObjectFactory()
    instance = value
    return value

static var jclinitstate_GDObjectFactory = false
static func jclinit_GDObjectFactory():
    if jclinitstate_GDObjectFactory:
        return
    jclinitstate_GDObjectFactory = true
    instance = GDObjectFactory.new().jinit_GDObjectFactory_0()

func jfields_GDObjectFactory():
    return self

func jinit_GDObjectFactory_0():
    jclinit_GDObjectFactory()
    super.jinit_JObject_0()
    self.jfields_GDObjectFactory()
    return self

static func getInstance_0():
    jclinit_GDObjectFactory()
    return GDObjectFactory.instance

func create_1(jsonObject):
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var type = jsonObject.getString_1(gdProjectStrings.TYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (J.s_compareTo_1(type, self.SPRITE_pGDObjectFactory) == 0):
        return GDSpriteObject.new().jinit_GDSpriteObject_2(self.SPRITE_pGDObjectFactory, jsonObject)
    elif (J.s_compareTo_1(type, self.PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory) == 0):
        return GDParticleSystemParticleEmitterObject.new().jinit_GDParticleSystemParticleEmitterObject_2(self.PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory, jsonObject)
    elif (J.s_compareTo_1(type, self.TILE_MAP_pGDObjectFactory) == 0):
        return GDTileMapObject.new().jinit_GDTileMapObject_2(self.TILE_MAP_pGDObjectFactory, jsonObject)
    else:
        return GDObject.new().jinit_GDObject_2(type, jsonObject)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

