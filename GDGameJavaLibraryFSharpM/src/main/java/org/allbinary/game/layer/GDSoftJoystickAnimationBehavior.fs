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
type GDSoftJoystickAnimationBehavior =
    inherit GDAnimationBehaviorBase
    [<DefaultValue(false)>] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [<DefaultValue(false)>] val mutable initialX : int
    [<DefaultValue(false)>] val mutable initialY : int
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDSoftJoystickAnimationBehavior.jclinitDone then
            GDSoftJoystickAnimationBehavior.jclinitDone <- true
            GDSoftJoystickAnimationBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        { inherit GDAnimationBehaviorBase() }
        then
            this.jfields_GDSoftJoystickAnimationBehavior()
    member this.jfields_GDSoftJoystickAnimationBehavior() : unit =
        this.touchMotionGestureFactory <- TouchMotionGestureFactory.getInstance()
        ()
    
    override this.init(gdObject: GDObject, animationInterfaceFactoryInterfaceArray: AnimationInterfaceFactoryInterface[]) : IndexedAnimation[] =
        let mutable indexedAnimationArray : IndexedAnimation[] = base.init(gdObject, animationInterfaceFactoryInterfaceArray)
        let mutable simultaneousCompoundIndexedAnimation : SimultaneousCompoundIndexedAnimation = (box (indexedAnimationArray.[0]) :?> SimultaneousCompoundIndexedAnimation)
        let mutable animation : Animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray().[1]
        if GDConfig.getInstance().isFingerControls() then
            animation.setDx((gdObject.width_jfield >>> 2))
            animation.setDy((gdObject.height_jfield >>> 2))
        this.initialX <- animation.getDx()
        this.initialY <- animation.getDy()
        indexedAnimationArray
    
    override this.set(gameLayer: GDGameLayer, gdObject: GDObject) : unit =
        let mutable simultaneousCompoundIndexedAnimation : SimultaneousCompoundIndexedAnimation = (box (gameLayer.getIndexedAnimationInterfaceArray().[0]) :?> SimultaneousCompoundIndexedAnimation)
        let mutable animation : Animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray().[1]
        let mutable softJoystickInterface : SoftJoystickInterface = (box (gdObject) :?> SoftJoystickInterface)
        let mutable point : GPoint = softJoystickInterface.getPoint()
        if (JR.same(point, PointFactory.getInstance().ZERO_ZERO)) then
            animation.setDx(this.initialX)
            animation.setDy(this.initialY)
        else
            animation.setDx(((point.getX() - gameLayer.getXP()) - (gameLayer.getWidth() >>> 2)))
            animation.setDy(((point.getY() - gameLayer.getYP()) - (gameLayer.getHeight() >>> 2)))


