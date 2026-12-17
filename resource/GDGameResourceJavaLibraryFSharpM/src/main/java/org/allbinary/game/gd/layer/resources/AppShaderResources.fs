namespace rec AllBinary

// Generated Code Do Not Modify
(*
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
 *)

[<AllowNullLiteral>]
type AppShaderResources =
    [<DefaultValue(false)>] val mutable LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER : string
    [<DefaultValue(false)>] val mutable LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER : string
    [<DefaultValue(false)>] val mutable VERTEX_ARRAY : string[]
    [<DefaultValue(false)>] val mutable FRAGMENT_ARRAY : string[]
    [<DefaultValue(false)>] static val mutable private jcell_instance : AppShaderResources
    static member instance with get() : AppShaderResources = (AppShaderResources.jclinit(); AppShaderResources.jcell_instance) and set (jvalue: AppShaderResources) = (AppShaderResources.jclinit(); AppShaderResources.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not AppShaderResources.jclinitDone then
            AppShaderResources.jclinitDone <- true
            AppShaderResources.jclinitBody()
    static member private jclinitBody() : unit =
        AppShaderResources.jcell_instance <- (new AppShaderResources())
        ()
    new () as this =
        {  }
        then
            this.jfields_AppShaderResources()
    member this.jfields_AppShaderResources() : unit =
        this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER <- "like2_fixed_pipeline_lighting_vertex_shader_glsl"
        this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER <- "like2_fixed_pipeline_lighting_fragment_shader_glsl"
        this.VERTEX_ARRAY <- ([| this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER |] : string[])
        this.FRAGMENT_ARRAY <- ([| this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER |] : string[])
        ()
    
    static member getInstance() : AppShaderResources =
        AppShaderResources.instance
    
    abstract getVertexShader : shaderIndex: int -> string
    default this.getVertexShader(shaderIndex: int) : string =
        this.VERTEX_ARRAY.[shaderIndex]
    
    abstract getFragmentShader : shaderIndex: int -> string
    default this.getFragmentShader(shaderIndex: int) : string =
        this.FRAGMENT_ARRAY.[shaderIndex]


