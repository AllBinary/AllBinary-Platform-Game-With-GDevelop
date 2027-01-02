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
type NullGDGameLayerFactory =
    inherit GDGameLayerFactory
    [<DefaultValue(false)>] static val mutable private jcell_NULL_GD_GAME_LAYER_FACTORY : NullGDGameLayerFactory
    static member NULL_GD_GAME_LAYER_FACTORY with get() : NullGDGameLayerFactory = (NullGDGameLayerFactory.jclinit(); NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY) and set (jvalue: NullGDGameLayerFactory) = (NullGDGameLayerFactory.jclinit(); NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not NullGDGameLayerFactory.jclinitDone then NullGDGameLayerFactory.jclinitRun()
    static member private jclinitRun() : unit =
        NullGDGameLayerFactory.jclinitDone <- true
        try NullGDGameLayerFactory.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY <- (new NullGDGameLayerFactory())
        ()
    
    new () =
        NullGDGameLayerFactory.jclinit()
        { inherit GDGameLayerFactory(BasicArrayListUtil.getInstance().getImmutableInstance(), BasicArrayListUtil.getInstance().getImmutableInstance(), GroupFactory.getInstance().NULL_GROUP_ARRAY, BasicArrayListUtil.getInstance().getImmutableInstance(), ([| NullRotationAnimationFactory.getFactoryInstance() |] : AnimationInterfaceFactoryInterface[]), ([| NullRotationAnimationFactory.getFactoryInstance() |] : BasicAnimationInterfaceFactoryInterface[]), RectangleFactory.SINGLETON, RectangleFactory.ARRAY_OF_ARRAYS, GDRotationBehaviorFactory.getInstance(), false) }
    
    abstract create : gdObject: GDObject -> GDGameLayer
    default this.create(gdObject: GDObject) : GDGameLayer =
        raise ((new JRuntimeException()))


