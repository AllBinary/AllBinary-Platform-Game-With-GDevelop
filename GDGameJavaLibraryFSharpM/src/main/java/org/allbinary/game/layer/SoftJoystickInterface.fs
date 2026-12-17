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
type SoftJoystickInterface =
    abstract setId : id_: int -> unit
    abstract getId : unit -> int
    abstract setPoint : point: GPoint -> unit
    abstract getPoint : unit -> GPoint
    abstract setStickForceX : stickForceX: float32 -> unit
    abstract setStickForceY : stickForceY: float32 -> unit
    abstract StickForceX : unit -> float32
    abstract StickForceY : unit -> float32


