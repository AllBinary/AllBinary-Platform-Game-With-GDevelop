/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
// import org.allbinary.gdevelop.json.GDObject
// import org.allbinary.gdevelop.json.GDProjectStrings
// import org.json.JSONObject

@global export class GDParticleSystemParticleEmitterObject extends GDObject {

    jclassName(): string {
        return "org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject";
    }
    

    jinit_GDParticleSystemParticleEmitterObject_2(type: string | null, jsonObject: JSONObject | null): GDParticleSystemParticleEmitterObject {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDObject_2(type, jsonObject);
        let projectStrings: GDProjectStrings | null = GDProjectStrings.getInstance(); if (JThrowable.pending !== null) return this;
        return this;
    }
}

