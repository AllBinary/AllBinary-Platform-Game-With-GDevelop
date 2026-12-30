/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.gd.layer.resources

@global export class AppShaderResources extends JObject {

    jclassName(): string {
        return "org.allbinary.game.gd.layer.resources.AppShaderResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (AppShaderResources.jclinitDone) return;
        const jsaved = JThrowable.take(); AppShaderResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        AppShaderResources.jclinitDone = true;
        AppShaderResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: AppShaderResources | null = null;
    static get instance(): AppShaderResources | null {
        AppShaderResources.jclinit();
        return AppShaderResources.jv_instance;
    }
    static set instance(value: AppShaderResources | null) {
        AppShaderResources.jclinit();
        AppShaderResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        AppShaderResources.jv_instance = new AppShaderResources().jinit_AppShaderResources_0();
    }
    LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER: string | null = null;
    LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER: string | null = null;
    VERTEX_ARRAY: StaticArray<string | null> | null = null;
    FRAGMENT_ARRAY: StaticArray<string | null> | null = null;

    jfields_AppShaderResources(): void {
    this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl";
    this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl";
    this.VERTEX_ARRAY = StaticArray.fromArray<string | null>([this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER]);
    this.FRAGMENT_ARRAY = StaticArray.fromArray<string | null>([this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER]);
    }

    jinit_AppShaderResources_0(): AppShaderResources {
        super.jinit_JObject_0();
        this.jfields_AppShaderResources();
        return this;
    }
    

    static getInstance(): AppShaderResources | null {
        return AppShaderResources.instance;
    }
    

    getVertexShader(shaderIndex: i32): string | null {
        return JArrays.get(this.VERTEX_ARRAY, shaderIndex);
    }
    

    getFragmentShader(shaderIndex: i32): string | null {
        return JArrays.get(this.FRAGMENT_ARRAY, shaderIndex);
    }
}

