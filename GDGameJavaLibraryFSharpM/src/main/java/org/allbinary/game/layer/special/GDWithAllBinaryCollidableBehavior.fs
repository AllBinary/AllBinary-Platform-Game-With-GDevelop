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
type GDWithAllBinaryCollidableBehavior =
    inherit CollidableBaseBehavior
    [<DefaultValue(false)>] val mutable conditionWIthGroupActions : GDConditionWithGroupActions
    [<DefaultValue(false)>] val mutable IS_COLLISION : string
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDWithAllBinaryCollidableBehavior.jclinitDone then
            GDWithAllBinaryCollidableBehavior.jclinitDone <- true
            GDWithAllBinaryCollidableBehavior.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDWithAllBinaryCollidableBehavior() : unit =
        this.IS_COLLISION <- "isCollision"
        ()
    
    new (collidableBehavior: GDConditionWithGroupActions, collidable: bool) as this =
        { inherit CollidableBaseBehavior(collidable) }
        then
            this.jfields_GDWithAllBinaryCollidableBehavior()
            this.jctor1(collidableBehavior, collidable)
    member this.jctor1(collidableBehavior: GDConditionWithGroupActions, collidable: bool) : unit =
        ()
        this.conditionWIthGroupActions <- collidableBehavior
        ()
    
    override this.isCollision(ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable gdWithAllBinaryCollidableBehavior : GDWithAllBinaryCollidableBehavior = ((box (collisionLayer.getCollidableInferface()) :?> GDWithAllBinaryCollidableBehavior))
        if gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size() > 0 then
            if ownerLayer.getGroupInterface().[0] <> collisionLayer.getGroupInterface().[0] then
                if not (JR.same(ownerLayer, collisionLayer)) then
                    jret <- base.isCollision(ownerLayer, collisionLayer)
                    jflow <- 1
        else
            ()
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    override this.collide(ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) : unit =
        let mutable jflow = 0
        if ((box (collisionLayer) :?> CollidableDestroyableDamageableLayer)).isDestroyed() then
            jflow <- 1
        if jflow = 0 then
            if ((box (ownerLayer) :?> CollidableDestroyableDamageableLayer)).isDestroyed() then
                jflow <- 1
            if jflow = 0 then
                if this.conditionWIthGroupActions.groupWithActionsList.size() > 0 then
                    let mutable groupInterfaceArray : Group[] = collisionLayer.getGroupInterface()
                    let mutable size : int = groupInterfaceArray.Length
                    let mutable indexOfGroup : int = 0
                    let mutable node : GDNode = null
                    let mutable index : int = 0
                    while index < size do
                        indexOfGroup <- this.conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray.[index])
                        if indexOfGroup >= 0 then
                            node <- ((box (this.conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup)) :?> GDNode))
                            let mutable tempGameLayerUtil : TempGameLayerUtil = TempGameLayerUtil.getInstance()
                            tempGameLayerUtil.clear()
                            tempGameLayerUtil.gameLayerArray.[0] <- ownerLayer
                            tempGameLayerUtil.gameLayerArray.[1] <- collisionLayer
                            tempGameLayerUtil.clear2()
                        index <- index + 1
                else
                    ()
    
    override this.isCollisionInterface(ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface) : bool =
        ForcedLogUtil.log("No Longer Used", this)
        false
    
    override this.collideInterface(ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface) : unit =
        ForcedLogUtil.log("No Longer Used", this)
        ()
    
    abstract toString : ownerLayer: CollidableCompositeLayer * collisionLayer: CollidableCompositeLayer * stringBuilder: StringMaker -> string
    default this.toString(ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer, stringBuilder: StringMaker) : string =
        let mutable stringUtil : StringUtil = StringUtil.getInstance()
        let mutable size : int = ownerLayer.getGroupInterface().Length
        let mutable index : int = 0
        while index < size do
            ignore (stringBuilder.append(stringUtil.toString(ownerLayer.getGroupInterface().[index])))
            index <- index + 1
        ignore (stringBuilder.append(" != "))
        size <- collisionLayer.getGroupInterface().Length
        let mutable index : int = 0
        while index < size do
            ignore (stringBuilder.append(stringUtil.toString(collisionLayer.getGroupInterface().[index])))
            index <- index + 1
        stringBuilder.ToString()


