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
type PlayerInput =
    inherit PlayerGameInput
    [<DefaultValue(false)>] val mutable keyEventList : BasicArrayList
    [<DefaultValue(false)>] val mutable removalKeyEventList : BasicArrayList
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not PlayerInput.jclinitDone then
            PlayerInput.jclinitDone <- true
            PlayerInput.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (keyEventList: BasicArrayList, removalKeyEventList: BasicArrayList, gameKeyEventList: BasicArrayList, removalGameKeyEventList: BasicArrayList, playerInputId: int) as this =
        { inherit PlayerGameInput(gameKeyEventList, removalGameKeyEventList, playerInputId) }
        then
            this.jctor1(keyEventList, removalKeyEventList, gameKeyEventList, removalGameKeyEventList, playerInputId)
    member this.jctor1(keyEventList: BasicArrayList, removalKeyEventList: BasicArrayList, gameKeyEventList: BasicArrayList, removalGameKeyEventList: BasicArrayList, playerInputId: int) : unit =
        ()
        this.keyEventList <- keyEventList
        this.removalKeyEventList <- removalKeyEventList
        ()
    
    override this.onDownKey(keyInteger: Integer) : unit =
        if keyInteger.intValue() > 0 then
            this.addKey(keyInteger)
        else
            ()
    
    override this.onUpKeyEvent(keyInteger: Integer) : unit =
        if keyInteger.intValue() > 0 then
            this.addKeyForRemoval(keyInteger)
        else
            ()
    
    abstract addKey : keyInteger: Integer -> unit
    default this.addKey(keyInteger: Integer) : unit =
        let mutable jflow = 0
        if this.isRemoveDuplicateKeyPresses && this.keyEventList.contains(keyInteger) then
            jflow <- 1
        if jflow = 0 then
            if not (JR.same(keyInteger, null)) then
                ignore (this.keyEventList.add(keyInteger))
            else
                this.logUtil.putF("Danger Passed Null KeyEvent", this, this.commonStrings.ADD)
    
    abstract addKeyForRemoval : keyInteger: Integer -> unit
    default this.addKeyForRemoval(keyInteger: Integer) : unit =
        ignore (this.removalKeyEventList.add(keyInteger))
        ()
    
    abstract isKeyForRemoval : keyInteger: Integer -> bool
    default this.isKeyForRemoval(keyInteger: Integer) : bool =
        this.removalKeyEventList.contains(keyInteger)
    
    override this.clear() : unit =
        base.clear()
        this.keyEventList.clear()
        ()
    
    override this.removeNonAIInputGameKeyEvents() : unit =
        base.removeNonAIInputGameKeyEvents()
        let mutable list_ : BasicArrayList = this.keyEventList
        let mutable index : int = list_.size()
        while ((index <- index - 1; index)) >= 0 do
            ignore (list_.removeAt(index))
    
    override this.update() : unit =
        base.update()
        let mutable removeList : BasicArrayList = this.removalKeyEventList
        let mutable list_ : BasicArrayList = this.keyEventList
        let mutable size : int = removeList.size()
        let mutable index : int = 0
        while index < size do
            let mutable anyType : obj = removeList.objectArray.[index]
            let mutable index2 : int = list_.size()
            while ((index2 <- index2 - 1; index2)) >= 0 do
                if (JR.same(list_.objectArray.[index2], anyType)) then
                    ignore (list_.removeAt(index2))
            index <- index + 1
        removeList.clear()
        ()
    interface DownKeyEventListenerInterface with
        member this.onDownKeyEvent(jp0: GameKeyEvent) : unit = this.onDownKeyEvent(jp0)
        member this.onDownKey(jp0: Integer) : unit = this.onDownKey(jp0)
    interface UpKeyEventListenerInterface with
        member this.onUpKeyEvent(jp0: Integer) : unit = this.onUpKeyEvent(jp0)
    interface EventListenerInterface with
        member this.onEvent(jp0: AllBinaryEventObject) : unit = this.onEvent(jp0)


