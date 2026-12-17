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
type GDNodes =
    [<DefaultValue(false)>] val mutable runnableList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDNodes.jclinitDone then
            GDNodes.jclinitDone <- true
            GDNodes.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDNodes()
    member this.jfields_GDNodes() : unit =
        this.runnableList <- (new BasicArrayListD())
        ()
    
    abstract process_ : unit -> unit
    default this.process_() : unit =
        let mutable gdNode : GDNode = null
        let mutable size2 : int = this.runnableList.size()
        let mutable index : int = 0
        while index < size2 do
            gdNode <- (box (this.runnableList.get(index)) :?> GDNode)
            gdNode.currentRunnable.run()
            index <- index + 1
    
    abstract clear : unit -> unit
    default this.clear() : unit =
        let mutable gdNode : GDNode = null
        let mutable size2 : int = this.runnableList.size()
        let mutable index : int = 0
        while index < size2 do
            gdNode <- (box (this.runnableList.get(index)) :?> GDNode)
            gdNode.currentRunnable <- NullRunnable.getInstance()
            index <- index + 1


