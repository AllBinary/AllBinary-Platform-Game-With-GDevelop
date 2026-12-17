namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
type GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory =
    inherit GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitDone then
            GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitDone <- true
            GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new () =
        { inherit GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory("Early OpenGL Image Animations") }
    
    override this.init(level: int) : unit =
        base.initImageCache(OpenGLImageCacheFactory.getInstance(), level)
        ()
    
    override this.isFeature() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable features : Features = Features.getInstance()
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) && features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL) then
            jret <- true
            jflow <- 1
        else
            jret <- false
            jflow <- 1
        jret


