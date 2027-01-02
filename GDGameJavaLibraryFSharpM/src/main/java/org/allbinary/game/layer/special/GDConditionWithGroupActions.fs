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
type GDConditionWithGroupActions =
    [<DefaultValue(false)>] val mutable groupWithActionsList : BasicArrayList
    [<DefaultValue(false)>] val mutable actionForGroupsList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS : GDConditionWithGroupActions
    static member NULL_GD_CONDITION_WITH_GROUP_ACTIONS with get() : GDConditionWithGroupActions = (GDConditionWithGroupActions.jclinit(); GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS) and set (jvalue: GDConditionWithGroupActions) = (GDConditionWithGroupActions.jclinit(); GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDConditionWithGroupActions.jclinitDone then GDConditionWithGroupActions.jclinitRun()
    static member private jclinitRun() : unit =
        GDConditionWithGroupActions.jclinitDone <- true
        try GDConditionWithGroupActions.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS <- (new GDConditionWithGroupActions())
        ()
    member this.jfields_GDConditionWithGroupActions() : unit =
        this.groupWithActionsList <- (new BasicArrayListD())
        this.actionForGroupsList <- (new BasicArrayListD())
        ()
    
    new () as this =
        GDConditionWithGroupActions.jclinit()
        {  }
        then
            this.jfields_GDConditionWithGroupActions()
    
    abstract append : stringBuilder: StringMaker -> unit
    default this.append(stringBuilder: StringMaker) : unit =
        ignore (stringBuilder.append("GDConditionWithGroupActions: "))
        let mutable size : int = this.groupWithActionsList.size()
        ignore (stringBuilder.appendint(size))
        ignore (stringBuilder.append(CommonSeps.getInstance().SPACE))
        let mutable index : int = 0
        while index < size do
            ignore (stringBuilder.append(this.groupWithActionsList.get(index).ToString()))
            index <- index + 1


