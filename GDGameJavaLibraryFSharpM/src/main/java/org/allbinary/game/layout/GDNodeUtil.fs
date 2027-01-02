namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
type GDNodeUtil =
    [<DefaultValue(false)>] val mutable NULL_GDNODE : GDNode
    [<DefaultValue(false)>] val mutable gdNodesList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDNodeUtil
    static member instance with get() : GDNodeUtil = (GDNodeUtil.jclinit(); GDNodeUtil.jcell_instance) and set (jvalue: GDNodeUtil) = (GDNodeUtil.jclinit(); GDNodeUtil.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDNodeUtil.jclinitDone then GDNodeUtil.jclinitRun()
    static member private jclinitRun() : unit =
        GDNodeUtil.jclinitDone <- true
        try GDNodeUtil.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDNodeUtil.jcell_instance <- (new GDNodeUtil())
        ()
    new () as this =
        GDNodeUtil.jclinit()
        {  }
        then
            this.jfields_GDNodeUtil()
    member this.jfields_GDNodeUtil() : unit =
        this.NULL_GDNODE <- (new GDNode(Integer.MIN_VALUE))
        this.gdNodesList <- (new BasicArrayListD())
        ()
    
    static member getInstance() : GDNodeUtil =
        GDNodeUtil.jclinit()
        GDNodeUtil.instance
    
    abstract getOrCreateInstance : index: int -> GDNodes
    default this.getOrCreateInstance(index: int) : GDNodes =
        while index > (this.gdNodesList.size() - 1) do
            ignore (this.gdNodesList.add((new GDNodes())))
        (box (this.gdNodesList.get(index)) :?> GDNodes)


