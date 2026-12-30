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
package org.allbinary.game.gd.layer.resources;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class AppShaderResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new AppShaderResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : AppShaderResources;
    private static function get_instance() : AppShaderResources { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : AppShaderResources
    #else
    private static final instance : AppShaderResources = new AppShaderResources()
    #end
    ;
    public static function getInstance() : AppShaderResources {
        return AppShaderResources.instance;
    }

    public final LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER : String = "like2_fixed_pipeline_lighting_vertex_shader_glsl";
    public final LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER : String = "like2_fixed_pipeline_lighting_fragment_shader_glsl";
    private final VERTEX_ARRAY : haxe.ds.Vector<String>;
    private final FRAGMENT_ARRAY : haxe.ds.Vector<String>;
    public function getVertexShader(shaderIndex : Int) : String {
        return this.VERTEX_ARRAY[shaderIndex];
    }

    public function getFragmentShader(shaderIndex : Int) : String {
        return this.FRAGMENT_ARRAY[shaderIndex];
    }

    public function new() {
        this.VERTEX_ARRAY = haxe.ds.Vector.fromArrayCopy(([this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER] : Array<String>));
        this.FRAGMENT_ARRAY = haxe.ds.Vector.fromArrayCopy(([this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER] : Array<String>));
    }
}

