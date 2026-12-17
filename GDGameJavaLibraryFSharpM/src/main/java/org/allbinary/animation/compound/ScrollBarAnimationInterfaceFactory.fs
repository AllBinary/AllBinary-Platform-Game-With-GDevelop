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
type ScrollBarAnimationInterfaceFactory =
    inherit CompoundAnimationInterfaceFactory
    [<DefaultValue(false)>] val mutable width : int
    [<DefaultValue(false)>] val mutable height : int
    [<DefaultValue(false)>] val mutable scaleProperties : ScaleProperties
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not ScrollBarAnimationInterfaceFactory.jclinitDone then
            ScrollBarAnimationInterfaceFactory.jclinitDone <- true
            ScrollBarAnimationInterfaceFactory.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_ScrollBarAnimationInterfaceFactory() : unit =
        this.scaleProperties <- ScaleProperties.instance
        ()
    
    new (basicAnimationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], width: int, height: int, animationBehaviorFactory: AnimationBehaviorFactory) as this =
        { inherit CompoundAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) }
        then
            this.jfields_ScrollBarAnimationInterfaceFactory()
            this.jctor1(basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory)
    member this.jctor1(basicAnimationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[], width: int, height: int, animationBehaviorFactory: AnimationBehaviorFactory) : unit =
        ()
        this.width <- width
        this.height <- height
        ()
    
    override this.createArray(size: int) : Animation[] =
        (box ((Array.zeroCreate<IndexedAnimation> (size))) :?> Animation[])
    
    override this.createAnimation(animationInterfaceArray: Animation[]) : Animation =
        (new ScrollBarAnimation((box (animationInterfaceArray) :?> IndexedAnimation[]), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance()))
    
    override this.setInitialScale(scaleProperties: ScaleProperties) : unit =
        this.scaleProperties <- scaleProperties


