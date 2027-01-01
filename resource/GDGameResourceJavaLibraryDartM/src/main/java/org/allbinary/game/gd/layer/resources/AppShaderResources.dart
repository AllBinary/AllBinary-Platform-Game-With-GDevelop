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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.gd.layer.resources

import 'package:allbinary/allbinary_java.dart';

class AppShaderResources {
    static final AppShaderResources instance = AppShaderResources();
    late String LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER;
    late String LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER;
    late List<String?> VERTEX_ARRAY;
    late List<String?> FRAGMENT_ARRAY;

    // Java field initializers run after the base constructor
    void initFieldsAppShaderResources() {
    this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl";
    this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl";
    this.VERTEX_ARRAY = <String?>[this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER];
    this.FRAGMENT_ARRAY = <String?>[this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER];
    }

    AppShaderResources() {
        this.initFieldsAppShaderResources();
    }
    

    static AppShaderResources getInstance() {
        return AppShaderResources.instance;
    }
    

    String getVertexShader(int shaderIndex) {
        return (this.VERTEX_ARRAY[shaderIndex] as dynamic);
    }
    

    String getFragmentShader(int shaderIndex) {
        return (this.FRAGMENT_ARRAY[shaderIndex] as dynamic);
    }
}

