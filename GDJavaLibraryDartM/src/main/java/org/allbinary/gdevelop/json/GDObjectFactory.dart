/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.gdevelop.json

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/sprite/GDParticleSystemParticleEmitterObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/sprite/GDSpriteObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/extensions/builtin/sprite/GDTileMapObject.dart';
import 'package:allbinary/org/json/JSONObject.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDProjectStrings.dart';
import 'package:allbinary/org/allbinary/gdevelop/json/GDObject.dart';

class GDObjectFactory {
    static final GDObjectFactory instance = GDObjectFactory();
    late String SPRITE;
    late String TILE_MAP;
    late String PARTICLE_SYSTEM_PARTICLE_EMITTER;

    // Java field initializers run after the base constructor
    void initFieldsGDObjectFactory() {
    this.SPRITE = "Sprite";
    this.TILE_MAP = "TileMap::TileMap";
    this.PARTICLE_SYSTEM_PARTICLE_EMITTER = "ParticleSystem::ParticleEmitter";
    }

    GDObjectFactory() {
        this.initFieldsGDObjectFactory();
    }
    

    static GDObjectFactory getInstance() {
        return GDObjectFactory.instance;
    }
    

    GDObject create(dynamic jsonObject) {
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        final String type = jsonObject.getString(gdProjectStrings.TYPE);
        if (type.compareTo(this.SPRITE) == 0) {
            return GDSpriteObject(this.SPRITE, jsonObject);
        } else if (type.compareTo(this.PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0) {
            return GDParticleSystemParticleEmitterObject(this.PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject);
        } else if (type.compareTo(this.TILE_MAP) == 0) {
            return GDTileMapObject(this.TILE_MAP, jsonObject);
        } else {
            return GDObject(type, jsonObject);
        }
    }
}

