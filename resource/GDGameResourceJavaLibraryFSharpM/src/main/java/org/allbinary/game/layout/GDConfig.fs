namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
type GDConfig =
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDConfig
    static member instance with get() : GDConfig = (GDConfig.jclinit(); GDConfig.jcell_instance) and set (jvalue: GDConfig) = (GDConfig.jclinit(); GDConfig.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDConfig.jclinitDone then
            GDConfig.jclinitDone <- true
            GDConfig.jclinitBody()
    static member private jclinitBody() : unit =
        GDConfig.jcell_instance <- (new GDConfig())
        ()
    new () =
        {  }
    
    static member getInstance() : GDConfig =
        GDConfig.instance
    
    abstract getScale : unit -> float32
    default this.getScale() : float32 =
        let mutable jflow = 0
        let mutable jret : float32 = Unchecked.defaultof<float32>
        if AndroidUtil.isAndroid() then
            jret <- 0.75f
            jflow <- 1
        else
            jret <- 1.0f
            jflow <- 1
        jret
    
    abstract getScale2 : unit -> float32
    default this.getScale2() : float32 =
        let mutable jflow = 0
        let mutable jret : float32 = Unchecked.defaultof<float32>
        if AndroidUtil.isAndroid() then
            jret <- 0.75f
            jflow <- 1
        else
            jret <- 2.0f
            jflow <- 1
        jret
    
    abstract getInverseScale : unit -> float32
    default this.getInverseScale() : float32 =
        let mutable jflow = 0
        let mutable jret : float32 = Unchecked.defaultof<float32>
        if AndroidUtil.isAndroid() then
            jret <- 1.0f
            jflow <- 1
        else
            jret <- 0.75f
            jflow <- 1
        jret
    
    abstract getScaleHack : unit -> int
    default this.getScaleHack() : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if SWTUtil.isSWT || AndroidUtil.isAndroid() then
            jret <- 2
            jflow <- 1
        else
            jret <- 3
            jflow <- 1
        jret
    
    abstract getFontScale : fontSize: float32 -> float32
    default this.getFontScale(fontSize: float32) : float32 =
        let mutable jflow = 0
        let mutable jret : float32 = Unchecked.defaultof<float32>
        if AndroidUtil.isAndroid() then
            jret <- fontSize
            jflow <- 1
        else
            jret <- fontSize / float32 (2.0f)
            jflow <- 1
        jret
    
    abstract getGameScale : androidScale: float32 * htmlScale: float32 * j2seScale: float32 -> float32
    default this.getGameScale(androidScale: float32, htmlScale: float32, j2seScale: float32) : float32 =
        let mutable jflow = 0
        let mutable jret : float32 = Unchecked.defaultof<float32>
        if AndroidUtil.isAndroid() then
            jret <- androidScale
            jflow <- 1
        else
            if J2MEUtil.isHTML() then
                jret <- htmlScale
                jflow <- 1
            else
                jret <- j2seScale
                jflow <- 1
        jret
    
    abstract getScaleThreed : layoutScale: float32 -> float32
    default this.getScaleThreed(layoutScale: float32) : float32 =
        let mutable jflow = 0
        let mutable jret : float32 = Unchecked.defaultof<float32>
        let mutable features : Features = Features.getInstance()
        let mutable openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        let mutable isThreed : bool = false
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D) then
            isThreed <- true
        if AndroidUtil.isAndroid() && isThreed then
            jret <- layoutScale
            jflow <- 1
        else
            jret <- 1.0f
            jflow <- 1
        jret


