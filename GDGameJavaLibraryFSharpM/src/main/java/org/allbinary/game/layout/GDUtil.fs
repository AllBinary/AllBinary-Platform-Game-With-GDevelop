namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
type GDUtil =
    [<DefaultValue(false)>] val mutable commonSeps : CommonSeps
    [<DefaultValue(false)>] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [<DefaultValue(false)>] val mutable randomFactory : MyRandomFactory
    [<DefaultValue(false)>] val mutable gameGlobalsFactory : GameGlobalsFactory
    [<DefaultValue(false)>] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [<DefaultValue(false)>] val mutable globalsGameTickTimeDelayHelper : GameTickTimeDelayHelper
    [<DefaultValue(false)>] val mutable fStringMaker : StringMaker
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDUtil
    static member instance with get() : GDUtil = (GDUtil.jclinit(); GDUtil.jcell_instance) and set (jvalue: GDUtil) = (GDUtil.jclinit(); GDUtil.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDUtil.jclinitDone then
            GDUtil.jclinitDone <- true
            GDUtil.jclinitBody()
    static member private jclinitBody() : unit =
        GDUtil.jcell_instance <- (new GDUtil())
        ()
    new () as this =
        {  }
        then
            this.jfields_GDUtil()
    member this.jfields_GDUtil() : unit =
        this.commonSeps <- CommonSeps.getInstance()
        this.smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.getInstance()
        this.randomFactory <- MyRandomFactory.getInstance()
        this.gameGlobalsFactory <- GameGlobalsFactory.getInstance()
        this.gameTickDisplayInfoSingleton <- GameTickDisplayInfoSingleton.getInstance()
        this.globalsGameTickTimeDelayHelper <- (new GameTickTimeDelayHelper(JSystem.currentTimeMillis()))
        this.fStringMaker <- (new StringMaker())
        ()
    
    static member getInstance() : GDUtil =
        GDUtil.instance
    
    abstract TimeDelta : unit -> float
    default this.TimeDelta() : float =
        float (float (this.globalsGameTickTimeDelayHelper.timeDelta)) * 0.001
    
    abstract SceneWindowWidth : unit -> int
    default this.SceneWindowWidth() : int =
        this.gameTickDisplayInfoSingleton.getLastWidth()
    
    abstract SceneWindowHeight : unit -> int
    default this.SceneWindowHeight() : int =
        this.gameTickDisplayInfoSingleton.getLastHeight()
    
    abstract Random : range: int -> int
    default this.Random(range: int) : int =
        this.randomFactory.getAbsoluteNextInt((range + 1))
    
    abstract Random : range: float -> float32
    default this.Random(range: float) : float32 =
        (float32 (this.randomFactory.getAbsoluteNextInt(JR.d2i(float ((range * float (1000.0))))))) / float32 (1000.0f)
    
    abstract RandomFloatInRange : min_: float * max_: float -> float32
    default this.RandomFloatInRange(min_: float, max_: float) : float32 =
        let mutable next : float = (max_ - min_)
        let mutable nextF : float32 = float32 (next) * float32 (1000.0f)
        let mutable nextI : int = JMath.round(nextF)
        let mutable random : int = this.randomFactory.getAbsoluteNextInt(nextI)
        let mutable randomF : float32 = float32 (random)
        let mutable result : float32 = float32 (min_) + (randomF / float32 (1000.0f))
        result
    
    abstract RandomFloatInRange : min_: float32 * max_: float32 -> float32
    default this.RandomFloatInRange(min_: float32, max_: float32) : float32 =
        let mutable nextF : float32 = (max_ - min_) * float32 (1000.0f)
        let mutable nextI : int = JMath.round(nextF)
        let mutable random : int = this.randomFactory.getAbsoluteNextInt(nextI)
        let mutable randomF : float32 = float32 (random)
        let mutable result : float32 = min_ + (randomF / float32 (1000.0f))
        result
    
    abstract Variable : value: int -> int
    default this.Variable(value: int) : int =
        value
    
    abstract Variable : value: float32 -> float32
    default this.Variable(value: float32) : float32 =
        value
    
    abstract Variable : value: float -> float
    default this.Variable(value: float) : float =
        value
    
    abstract Variable : value: string -> string
    default this.Variable(value: string) : string =
        value
    
    abstract VariableString : string_: string -> string
    default this.VariableString(string_: string) : string =
        string_
    
    abstract VariableString : anyType: obj -> string
    default this.VariableString(anyType: obj) : string =
        anyType.ToString()
    
    abstract VariableString : value: int -> int
    default this.VariableString(value: int) : int =
        value
    
    abstract VariableChildCount : array_: string[] -> int
    default this.VariableChildCount(array_: string[]) : int =
        array_.Length
    
    abstract VariableChildCount : array_: int[] -> int
    default this.VariableChildCount(array_: int[]) : int =
        array_.Length
    
    abstract GlobalVariable : value: string -> string
    default this.GlobalVariable(value: string) : string =
        value
    
    abstract GlobalVariable : value: float32 -> float32
    default this.GlobalVariable(value: float32) : float32 =
        value
    
    abstract GlobalVariable : value: int64 -> int64
    default this.GlobalVariable(value: int64) : int64 =
        value
    
    abstract GlobalVariable : value: int -> int
    default this.GlobalVariable(value: int) : int =
        value
    
    abstract GlobalVariableString : value: string -> string
    default this.GlobalVariableString(value: string) : string =
        value
    
    abstract GlobalVariableChildCount : array_: string[] -> int
    default this.GlobalVariableChildCount(array_: string[]) : int =
        array_.Length
    
    abstract GlobalVariableChildCount : array_: int[] -> int
    default this.GlobalVariableChildCount(array_: int[]) : int =
        array_.Length
    
    abstract GlobalVariableChildCount : array_: int64[] -> int
    default this.GlobalVariableChildCount(array_: int64[]) : int =
        array_.Length
    
    abstract GlobalVarToJSON : value: string -> string
    default this.GlobalVarToJSON(value: string) : string =
        value
    
    abstract GlobalVarToJSON : value: int -> string
    default this.GlobalVarToJSON(value: int) : string =
        Integer.toString(value)
    
    abstract GlobalVarToJSON : value: int64 -> string
    default this.GlobalVarToJSON(value: int64) : string =
        Long.toString(value)
    
    abstract ToJSONType : value: GDStructure -> int
    default this.ToJSONType(value: GDStructure) : int =
        value.getJSONType()
    
    abstract ToJSON : value: GDStructure -> string
    default this.ToJSON(value: GDStructure) : string =
        value.toJSONAsString()
    
    abstract ToJSON : value: string -> string
    default this.ToJSON(value: string) : string =
        value
    
    abstract ToJSON : value: int -> string
    default this.ToJSON(value: int) : string =
        Integer.toString(value)
    
    abstract ToJSON : value: int64 -> string
    default this.ToJSON(value: int64) : string =
        Long.toString(value)
    
    abstract SceneInstancesCount : size: int -> int
    default this.SceneInstancesCount(size: int) : int =
        size
    
    abstract MouseX : unit -> int
    default this.MouseX() : int =
        this.gameGlobalsFactory.point.getX()
    
    abstract MouseY : unit -> int
    default this.MouseY() : int =
        this.gameGlobalsFactory.point.getY()
    
    abstract MouseX : string_: string * value: int -> int
    default this.MouseX(string_: string, value: int) : int =
        this.gameGlobalsFactory.point.getX()
    
    abstract MouseY : string_: string * value: int -> int
    default this.MouseY(string_: string, value: int) : int =
        this.gameGlobalsFactory.point.getY()
    
    abstract CameraX : string_: string * value: int -> int
    default this.CameraX(string_: string, value: int) : int =
        0
    
    abstract CameraY : string_: string * value: int -> int
    default this.CameraY(string_: string, value: int) : int =
        0
    
    abstract CameraWidth : string_: string * value: int -> int
    default this.CameraWidth(string_: string, value: int) : int =
        this.gameTickDisplayInfoSingleton.getLastWidth()
    
    abstract TimerElapsedTime : timeDelayHelper: TimeDelayHelper -> int64
    default this.TimerElapsedTime(timeDelayHelper: TimeDelayHelper) : int64 =
        timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) / int64 (1000L)
    
    abstract floor : value: int -> int
    default this.floor(value: int) : int =
        value
    
    abstract floor : value: int64 -> float32
    default this.floor(value: int64) : float32 =
        float32 (value)
    
    abstract floor : value: float32 -> float32
    default this.floor(value: float32) : float32 =
        float32 (JMath.floor(float (value)))
    
    abstract mod_ : value: int * mod_: int -> int
    default this.mod_(value: int, mod_: int) : int =
        value % mod_
    
    abstract round : value: int -> int
    default this.round(value: int) : int =
        value
    
    abstract round : value: int64 -> int64
    default this.round(value: int64) : int64 =
        value
    
    abstract round : value: float32 -> float32
    default this.round(value: float32) : float32 =
        float32 (JMath.round(value))
    
    abstract abs : value: int -> int
    default this.abs(value: int) : int =
        JMath.abs(value)
    
    abstract abs : value: float32 -> float32
    default this.abs(value: float32) : float32 =
        JMath.abs(value)
    
    abstract log2 : value: int -> float
    default this.log2(value: int) : float =
        JMath.log(float (value))
    
    abstract sin : angle: float -> float
    default this.sin(angle: float) : float =
        JMath.sin(angle)
    
    abstract cos : angle: float -> float
    default this.cos(angle: float) : float =
        JMath.cos(angle)
    
    abstract min : min_: int * max_: int -> int
    default this.min(min_: int, max_: int) : int =
        JMath.min(min_, max_)
    
    abstract max : min_: int * max_: int -> int
    default this.max(min_: int, max_: int) : int =
        JMath.max(min_, max_)
    
    abstract ceil : value: float -> int
    default this.ceil(value: float) : int =
        JR.d2i(float (JMath.ceil(value)))
    
    abstract ToRad : angdeg: float -> float
    default this.ToRad(angdeg: float) : float =
        angdeg
    
    abstract TimeFromStart : unit -> int64
    default this.TimeFromStart() : int64 =
        this.globalsGameTickTimeDelayHelper.getTimeFromStart() / int64 (100L)
    
    abstract NewLine : unit -> string
    default this.NewLine() : string =
        this.commonSeps.NEW_LINE
    
    abstract LastTouchId : unit -> int
    default this.LastTouchId() : int =
        0
    
    abstract LastEndedTouchId : unit -> int
    default this.LastEndedTouchId() : int =
        0
    
    abstract TouchX : touchId: int * name: string * unknown: int -> int
    default this.TouchX(touchId: int, name: string, unknown: int) : int =
        0
    
    abstract TouchY : touchId: int * name: string * unknown: int -> int
    default this.TouchY(touchId: int, name: string, unknown: int) : int =
        0
    
    abstract ToNumber : string_: string -> float32
    default this.ToNumber(string_: string) : float32 =
        Float.parseFloat(string_)
    
    abstract StrLength : string_: string -> int
    default this.StrLength(string_: string) : int =
        JString.length(string_)
    
    abstract StrFind : string_: string * key: string -> int
    default this.StrFind(string_: string, key: string) : int =
        JString.indexOf(string_, key)
    
    abstract StrReplaceAll : string_: string * find: string * replace: string -> string
    default this.StrReplaceAll(string_: string, find: string, replace: string) : string =
        JString.replace(string_, find, replace)
    
    abstract SubStr : string_: string * startIndex: int * endIndex: int -> string
    default this.SubStr(string_: string, startIndex: int, endIndex: int) : string =
        JString.substring(string_, startIndex, endIndex)
    
    abstract ToString : value: string -> string
    default this.ToString(value: string) : string =
        value
    
    abstract ToString : value: int -> string
    default this.ToString(value: int) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if this.abs(value) > 499 then
            jret <- Integer.toString(value)
            jflow <- 1
        else
            jret <- this.smallIntegerSingletonFactory.getString(value)
            jflow <- 1
        jret
    
    abstract ToString : value: int64 -> string
    default this.ToString(value: int64) : string =
        Long.toString(value)
    
    abstract LargeNumberToString : value: int64 -> string
    default this.LargeNumberToString(value: int64) : string =
        Long.toString(value)
    
    abstract LargeNumberToString : value: float32 -> string
    default this.LargeNumberToString(value: float32) : string =
        Long.toString(JR.d2l(float (value)))
    
    abstract ToString : value: float32 -> string
    default this.ToString(value: float32) : string =
        ignore (this.fStringMaker.delete(0, this.fStringMaker.length()))
        this.fStringMaker.appendfloat(value).ToString()
    
    abstract ToNotString : value: int -> int
    default this.ToNotString(value: int) : int =
        value


