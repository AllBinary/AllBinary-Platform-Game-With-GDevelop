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
    [<DefaultValue(false)>] val mutable adaptResolution : bool
    [<DefaultValue(false)>] val mutable resizeMode : string
    [<DefaultValue(false)>] val mutable resolutionWidth : int
    [<DefaultValue(false)>] val mutable resolutionHeight : int
    [<DefaultValue(false)>] val mutable currentSceneName : string
    [<DefaultValue(false)>] val mutable fStringMaker : StringMaker
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDUtil
    static member instance with get() : GDUtil = (GDUtil.jclinit(); GDUtil.jcell_instance) and set (jvalue: GDUtil) = (GDUtil.jclinit(); GDUtil.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDUtil.jclinitDone then GDUtil.jclinitRun()
    static member private jclinitRun() : unit =
        GDUtil.jclinitDone <- true
        try GDUtil.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDUtil.jcell_instance <- (new GDUtil())
        ()
    new () as this =
        GDUtil.jclinit()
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
        this.resizeMode <- ""
        this.currentSceneName <- ""
        this.fStringMaker <- (new StringMaker())
        ()
    
    static member getInstance() : GDUtil =
        GDUtil.jclinit()
        GDUtil.instance
    
    abstract TimeDelta : unit -> float
    default this.TimeDelta() : float =
        float (float (this.globalsGameTickTimeDelayHelper.timeDelta)) * 0.001
    
    abstract setAdaptResolution : enabled: bool * projectWidth: int * projectHeight: int -> unit
    default this.setAdaptResolution(enabled: bool, projectWidth: int, projectHeight: int) : unit =
        if enabled && (this.resolutionWidth = 0) then
            this.setResolution(projectWidth, projectHeight)
        this.adaptResolution <- enabled
    
    abstract setResizeMode : mode: string -> unit
    default this.setResizeMode(mode: string) : unit =
        this.resizeMode <- mode
    
    abstract mouseInsideCanvas : unit -> bool
    default this.mouseInsideCanvas() : bool =
        let mutable x : int = this.MouseX()
        let mutable y : int = this.MouseY()
        (((x >= 0) && (y >= 0)) && (x < this.ScreenWidth())) && (y < this.gameTickDisplayInfoSingleton.getLastHeight())
    
    abstract setResolution : width: int * height: int -> unit
    default this.setResolution(width: int, height: int) : unit =
        if (width > 0) && (height > 0) then
            this.resolutionWidth <- width
            this.resolutionHeight <- height
    
    abstract resetResolution : unit -> unit
    default this.resetResolution() : unit =
        this.adaptResolution <- false
        this.resizeMode <- ""
        this.resolutionWidth <- 0
        this.resolutionHeight <- 0
    
    abstract ScreenWidth : unit -> int
    default this.ScreenWidth() : int =
        this.gameTickDisplayInfoSingleton.getLastWidth()
    
    abstract setCurrentSceneName : name: string -> unit
    default this.setCurrentSceneName(name: string) : unit =
        this.currentSceneName <- name
    
    abstract CurrentSceneName : unit -> string
    default this.CurrentSceneName() : string =
        this.currentSceneName
    
    abstract SceneWindowWidth : unit -> int
    default this.SceneWindowWidth() : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable physical : int = this.gameTickDisplayInfoSingleton.getLastWidth()
        let mutable other : int = this.gameTickDisplayInfoSingleton.getLastHeight()
        if (((this.adaptResolution && (this.resolutionHeight > 0)) && (physical > 0)) && (other > 0)) && (JString.equals("adaptWidth", this.resizeMode) || (JString.equals("scaleOuter", this.resizeMode) && ((int64 (physical) * int64 (int64 (this.resolutionHeight))) > (int64 (other) * int64 (int64 (this.resolutionWidth)))))) then
            jret <- int ((JR.idiv((int64 (this.resolutionHeight) * int64 (int64 (physical))), int64 (int64 (other)))))
            jflow <- 1
        if jflow = 0 then
            jret <- (if this.resolutionWidth > 0 then this.resolutionWidth else physical)
            jflow <- 1
        jret
    
    abstract getWindowHeightScale : designHeight: int -> float32
    default this.getWindowHeightScale(designHeight: int) : float32 =
        let mutable height : int = this.gameTickDisplayInfoSingleton.getLastHeight()
        (if height > 0 then (float32 (height)) / float32 (float32 (designHeight)) else 1.0f)
    
    abstract SceneWindowHeight : unit -> int
    default this.SceneWindowHeight() : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable physical : int = this.gameTickDisplayInfoSingleton.getLastHeight()
        let mutable other : int = this.gameTickDisplayInfoSingleton.getLastWidth()
        if (((this.adaptResolution && (this.resolutionWidth > 0)) && (physical > 0)) && (other > 0)) && (JString.equals("adaptHeight", this.resizeMode) || (JString.equals("scaleOuter", this.resizeMode) && ((int64 (physical) * int64 (int64 (this.resolutionWidth))) > (int64 (other) * int64 (int64 (this.resolutionHeight)))))) then
            jret <- int ((JR.idiv((int64 (this.resolutionWidth) * int64 (int64 (physical))), int64 (int64 (other)))))
            jflow <- 1
        if jflow = 0 then
            jret <- (if this.resolutionHeight > 0 then this.resolutionHeight else physical)
            jflow <- 1
        jret
    
    abstract createTint : argb: int -> BasicColor
    default this.createTint(argb: int) : BasicColor =
        BasicColorFactory.getInstance().createInstanceA((argb &&& 0xff000000), (argb &&& 0xffffff))
    
    abstract RandomInRange : a: int * b: int -> int
    default this.RandomInRange(a: int, b: int) : int =
        JMath.min(a, b) + this.Random(JMath.abs((b - a)))
    
    abstract CameraBorderLeft : unit -> int
    default this.CameraBorderLeft() : int =
        this.CameraX("", 0) - (this.SceneWindowWidth() / 2)
    
    abstract CameraBorderLeft : layer: string -> int
    default this.CameraBorderLeft(layer: string) : int =
        this.CameraBorderLeft(layer, 0)
    
    abstract CameraBorderTop : layer: string -> int
    default this.CameraBorderTop(layer: string) : int =
        this.CameraBorderTop(layer, 0)
    
    abstract CameraBorderBottom : layer: string -> int
    default this.CameraBorderBottom(layer: string) : int =
        this.CameraBorderBottom(layer, 0)
    
    abstract CameraZoom : layer: string * camera: int -> float
    default this.CameraZoom(layer: string, camera: int) : float =
        (if GDSceneGlobals.hasCurrent() then GDSceneGlobals.current().instructions.cameraZoom(layer) else 1.0)
    
    abstract CameraBorderLeft : layer: string * camera: int -> int
    default this.CameraBorderLeft(layer: string, camera: int) : int =
        this.CameraX(layer, camera) - (this.SceneWindowWidth() / 2)
    
    abstract CameraBorderTop : layer: string * camera: int -> int
    default this.CameraBorderTop(layer: string, camera: int) : int =
        this.CameraY(layer, camera) - (this.SceneWindowHeight() / 2)
    
    abstract CameraBorderRight : layer: string * camera: int -> int
    default this.CameraBorderRight(layer: string, camera: int) : int =
        this.CameraBorderLeft(layer, camera) + this.SceneWindowWidth()
    
    abstract CameraBorderBottom : layer: string * camera: int -> int
    default this.CameraBorderBottom(layer: string, camera: int) : int =
        this.CameraBorderTop(layer, camera) + this.SceneWindowHeight()
    
    abstract CameraBorderTop : unit -> int
    default this.CameraBorderTop() : int =
        this.CameraY("", 0) - (this.SceneWindowHeight() / 2)
    
    abstract CameraBorderRight : unit -> int
    default this.CameraBorderRight() : int =
        this.CameraBorderLeft() + this.SceneWindowWidth()
    
    abstract CameraBorderRight : layer: string -> int
    default this.CameraBorderRight(layer: string) : int =
        let mutable width : int = this.SceneWindowWidth()
        (this.CameraX(layer, 0) - (width / 2)) + width
    
    abstract CameraBorderBottom : unit -> int
    default this.CameraBorderBottom() : int =
        this.CameraBorderTop() + this.SceneWindowHeight()
    
    abstract CursorX : unit -> int
    default this.CursorX() : int =
        this.MouseX() + this.CameraBorderLeft()
    
    abstract CursorY : unit -> int
    default this.CursorY() : int =
        this.MouseY() + this.CameraBorderTop()
    
    abstract CursorX : layer: string * camera: int -> int
    default this.CursorX(layer: string, camera: int) : int =
        this.MouseX() + this.CameraBorderLeft(layer, camera)
    
    abstract CursorY : layer: string * camera: int -> int
    default this.CursorY(layer: string, camera: int) : int =
        this.MouseY() + this.CameraBorderTop(layer, camera)
    
    abstract Random : range: int -> int
    default this.Random(range: int) : int =
        this.randomFactory.getAbsoluteNextInt((range + 1))
    
    abstract DistanceBetweenPositions : x: float * y: float * otherX: float * otherY: float -> float
    default this.DistanceBetweenPositions(x: float, y: float, otherX: float, otherY: float) : float =
        let mutable dx : float = otherX - x
        let mutable dy : float = otherY - y
        JMath.sqrt(((dx * dx) + (dy * dy)))
    
    abstract lerp : start: int * end_: int * fraction: float -> int
    default this.lerp(start: int, end_: int, fraction: float) : int =
        int (JMath.round((float (float (start)) + ((float (end_) - float (float (start))) * fraction))))
    
    abstract RandomWithStep : min_: float * max_: float * step: float -> float
    default this.RandomWithStep(min_: float, max_: float, step: float) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if (max_ <= min_) || (step <= float (0.0)) then
            jret <- min_
            jflow <- 1
        if jflow = 0 then
            let mutable intervals : float = (max_ - min_) / step
            let mutable choices : float = JMath.floor(float (intervals + float (JMath.ulp(intervals)))) + float (1.0)
            jret <- JMath.min(max_, (min_ + (JMath.floor((JMath.random() * choices)) * step)))
            jflow <- 1
        jret
    
    abstract RandomWithStep : min_: int * max_: int * step: int -> int
    default this.RandomWithStep(min_: int, max_: int, step: int) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if max_ <= min_ then
            jret <- min_
            jflow <- 1
        if jflow = 0 then
            let mutable stride : int64 = JMath.max(1, step)
            let mutable choices : int64 = (JR.idiv((int64 (max_) - int64 (int64 (min_))), stride)) + int64 (1L)
            if choices <= int64 (int64 (Integer.MAX_VALUE)) then
                jret <- int ((min_ + (int64 (this.Random((int (choices) - 1))) * stride)))
                jflow <- 1
            if jflow = 0 then
                jret <- int ((int64 (int64 (min_)) + (JR.d2l(float ((JMath.random() * float (float (choices))))) * stride)))
                jflow <- 1
        jret
    
    abstract RandomFloat : range: float -> float32
    default this.RandomFloat(range: float) : float32 =
        let mutable jflow = 0
        let mutable jret : float32 = Unchecked.defaultof<float32>
        if range <= float (0.0) then
            jret <- 0.0f
            jflow <- 1
        if jflow = 0 then
            jret <- this.Random(range)
            jflow <- 1
        jret
    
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
    
    abstract GlobalVariableString : value: int -> string
    default this.GlobalVariableString(value: int) : string =
        Integer.toString_jstatic(value)
    
    abstract GlobalVariableString : value: int64 -> string
    default this.GlobalVariableString(value: int64) : string =
        Long.toString_jstatic(value)
    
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
        Integer.toString_jstatic(value)
    
    abstract GlobalVarToJSON : value: int64 -> string
    default this.GlobalVarToJSON(value: int64) : string =
        Long.toString_jstatic(value)
    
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
        Integer.toString_jstatic(value)
    
    abstract ToJSON : value: int64 -> string
    default this.ToJSON(value: int64) : string =
        Long.toString_jstatic(value)
    
    abstract SceneInstancesCount : size: int -> int
    default this.SceneInstancesCount(size: int) : int =
        size
    
    abstract MouseX : unit -> int
    default this.MouseX() : int =
        this.gameGlobalsFactory.point.getX()
    
    abstract MouseY : unit -> int
    default this.MouseY() : int =
        this.gameGlobalsFactory.point.getY()
    
    abstract MouseX : layer: string * camera: int -> int
    default this.MouseX(layer: string, camera: int) : int =
        let mutable zoom : float = (if GDSceneGlobals.hasCurrent() then GDSceneGlobals.current().instructions.cameraZoom(layer) else 1.0)
        let mutable offset : int = this.MouseX() - (this.SceneWindowWidth() / 2)
        this.CameraX(layer, camera) + int (JMath.round((float (float (offset)) / zoom)))
    
    abstract MouseY : layer: string * camera: int -> int
    default this.MouseY(layer: string, camera: int) : int =
        let mutable zoom : float = (if GDSceneGlobals.hasCurrent() then GDSceneGlobals.current().instructions.cameraZoom(layer) else 1.0)
        let mutable offset : int = this.MouseY() - (this.SceneWindowHeight() / 2)
        this.CameraY(layer, camera) + int (JMath.round((float (float (offset)) / zoom)))
    
    abstract CameraCenterX : unit -> int
    default this.CameraCenterX() : int =
        this.CameraX("", 0)
    
    abstract CameraCenterY : unit -> int
    default this.CameraCenterY() : int =
        this.CameraY("", 0)
    
    abstract CameraCenterX : layer: string -> int
    default this.CameraCenterX(layer: string) : int =
        this.CameraX(layer, 0)
    
    abstract CameraCenterY : layer: string -> int
    default this.CameraCenterY(layer: string) : int =
        this.CameraY(layer, 0)
    
    abstract CameraCenterX : layer: string * camera: int -> int
    default this.CameraCenterX(layer: string, camera: int) : int =
        this.CameraX(layer, camera)
    
    abstract CameraCenterY : layer: string * camera: int -> int
    default this.CameraCenterY(layer: string, camera: int) : int =
        this.CameraY(layer, camera)
    
    abstract CameraX : unit -> int
    default this.CameraX() : int =
        this.CameraX("", 0)
    
    abstract CameraX : layer: string * camera: int -> int
    default this.CameraX(layer: string, camera: int) : int =
        ((if GDSceneGlobals.hasCurrent() then GDSceneGlobals.current().instructions.cameraLeft(layer) else 0)) + (this.SceneWindowWidth() / 2)
    
    abstract CameraY : layer: string * camera: int -> int
    default this.CameraY(layer: string, camera: int) : int =
        ((if GDSceneGlobals.hasCurrent() then GDSceneGlobals.current().instructions.cameraTop(layer) else 0)) + (this.SceneWindowHeight() / 2)
    
    abstract CameraWidth : unit -> int
    default this.CameraWidth() : int =
        this.CameraWidth("", 0)
    
    abstract CameraHeight : unit -> int
    default this.CameraHeight() : int =
        this.CameraHeight("", 0)
    
    abstract CameraWidth : layer: string * camera: int -> int
    default this.CameraWidth(layer: string, camera: int) : int =
        this.SceneWindowWidth()
    
    abstract CameraHeight : layer: string * camera: int -> int
    default this.CameraHeight(layer: string, camera: int) : int =
        this.SceneWindowHeight()
    
    abstract TimerElapsedTime : timeDelayHelper: TimeDelayHelper -> int64
    default this.TimerElapsedTime(timeDelayHelper: TimeDelayHelper) : int64 =
        timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime) / int64 (1000L)
    
    abstract GetArgumentAsNumber : value: int -> int
    default this.GetArgumentAsNumber(value: int) : int =
        value
    
    abstract trunc : value: float -> int
    default this.trunc(value: float) : int =
        JR.d2i(float (value))
    
    abstract floor : value: int -> int
    default this.floor(value: int) : int =
        value
    
    abstract floor : value: int64 -> float32
    default this.floor(value: int64) : float32 =
        float32 (value)
    
    abstract floor : value: float32 -> float32
    default this.floor(value: float32) : float32 =
        float32 (JMath.floor(float (value)))
    
    abstract floor : value: float -> int
    default this.floor(value: float) : int =
        JR.d2i(float (JMath.floor(value)))
    
    abstract mod_ : value: float * mod_: float -> float32
    default this.mod_(value: float, mod_: float) : float32 =
        float32 ((value % mod_))
    
    abstract mod_ : value: int * mod_: int -> int
    default this.mod_(value: int, mod_: int) : int =
        JR.irem(value, mod_)
    
    abstract XFromAngleAndDistance : degrees: float * distance: float -> float
    default this.XFromAngleAndDistance(degrees: float, distance: float) : float =
        distance * JMath.cos(JMath.toRadians(degrees))
    
    abstract YFromAngleAndDistance : degrees: float * distance: float -> float
    default this.YFromAngleAndDistance(degrees: float, distance: float) : float =
        distance * JMath.sin(JMath.toRadians(degrees))
    
    abstract AngleDifference : first: float * second: float -> float
    default this.AngleDifference(first: float, second: float) : float =
        JMath.IEEEremainder((first - second), 360.0)
    
    abstract AngleBetweenPositions : x1: float * y1: float * x2: float * y2: float -> float
    default this.AngleBetweenPositions(x1: float, y1: float, x2: float, y2: float) : float =
        JMath.toDegrees(JMath.atan2((y2 - y1), (x2 - x1)))
    
    abstract clamp : value: int * minimum: int * maximum: int -> int
    default this.clamp(value: int, minimum: int, maximum: int) : int =
        JMath.min(maximum, JMath.max(minimum, value))
    
    abstract round : value: int -> int
    default this.round(value: int) : int =
        value
    
    abstract round : value: int64 -> int64
    default this.round(value: int64) : int64 =
        value
    
    abstract round : value: float -> int64
    default this.round(value: float) : int64 =
        JMath.round(value)
    
    abstract round : value: float32 -> float32
    default this.round(value: float32) : float32 =
        float32 (JMath.round(value))
    
    abstract abs : value: int -> int
    default this.abs(value: int) : int =
        JMath.abs(value)
    
    abstract abs : value: float -> float
    default this.abs(value: float) : float =
        JMath.abs(value)
    
    abstract abs : value: float32 -> float32
    default this.abs(value: float32) : float32 =
        JMath.abs(value)
    
    abstract log2 : value: int -> float
    default this.log2(value: int) : float =
        JMath.log(float (value))
    
    abstract sqrt : value: float -> float
    default this.sqrt(value: float) : float =
        JMath.sqrt(value)
    
    abstract sin : angle: float -> float
    default this.sin(angle: float) : float =
        JMath.sin(angle)
    
    abstract cos : angle: float -> float
    default this.cos(angle: float) : float =
        JMath.cos(angle)
    
    abstract min : first: float * second: float -> float
    default this.min(first: float, second: float) : float =
        JMath.min(first, second)
    
    abstract max : first: float * second: float -> float
    default this.max(first: float, second: float) : float =
        JMath.max(first, second)
    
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
    
    abstract Time : field: string -> int64
    default this.Time(field: string) : int64 =
        let mutable jflow = 0
        let mutable jret : int64 = Unchecked.defaultof<int64>
        let mutable now : Date = (new Date())
        let jsw1 = field
        let mutable jfall1 = false
        if jflow = 0 && (jfall1 || jsw1 = "timestamp") then
            jret <- now.getTime()
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "hour") then
            jret <- now.getHours()
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "min") then
            jret <- now.getMinutes()
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "sec") then
            jret <- now.getSeconds()
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "mday") then
            jret <- now.getDate()
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "mon") then
            jret <- now.getMonth()
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "year") then
            jret <- now.getYear()
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "wday") then
            jret <- now.getDay()
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || jsw1 = "yday") then
            jret <- (now.getTime() - (new Date(now.getYear(), 0, 0)).getTime()) / 86400000L
            jflow <- 1
            jfall1 <- true
        if jflow = 0 && (jfall1 || not (false || jsw1 = "timestamp" || jsw1 = "hour" || jsw1 = "min" || jsw1 = "sec" || jsw1 = "mday" || jsw1 = "mon" || jsw1 = "year" || jsw1 = "wday" || jsw1 = "yday")) then
            jret <- 0L
            jflow <- 1
            jfall1 <- true
        if jflow = 100001 then jflow <- 0
        jret
    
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
    
    abstract StartedTouchCount : unit -> int
    default this.StartedTouchCount() : int =
        GDSceneGlobals.current().instructions.startedTouches()
    
    abstract StartedTouchId : index: int -> int
    default this.StartedTouchId(index: int) : int =
        GDSceneGlobals.current().instructions.startedId(index)
    
    abstract TouchX : touchId: int -> int
    default this.TouchX(touchId: int) : int =
        GDSceneGlobals.current().instructions.touchCoordinate(touchId, true)
    
    abstract TouchY : touchId: int -> int
    default this.TouchY(touchId: int) : int =
        GDSceneGlobals.current().instructions.touchCoordinate(touchId, false)
    
    abstract TouchX : touchId: int * name: string * unknown: int -> int
    default this.TouchX(touchId: int, name: string, unknown: int) : int =
        this.TouchX(touchId) + GDSceneGlobals.current().instructions.cameraLeft(name)
    
    abstract TouchY : touchId: int * name: string * unknown: int -> int
    default this.TouchY(touchId: int, name: string, unknown: int) : int =
        this.TouchY(touchId) + GDSceneGlobals.current().instructions.cameraTop(name)
    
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
            jret <- Integer.toString_jstatic(value)
            jflow <- 1
        else
            jret <- this.smallIntegerSingletonFactory.getString(value)
            jflow <- 1
        jret
    
    abstract ToString : value: int64 -> string
    default this.ToString(value: int64) : string =
        Long.toString_jstatic(value)
    
    abstract LargeNumberToString : value: int64 -> string
    default this.LargeNumberToString(value: int64) : string =
        Long.toString_jstatic(value)
    
    abstract LargeNumberToString : value: float32 -> string
    default this.LargeNumberToString(value: float32) : string =
        Long.toString_jstatic(JR.d2l(float (value)))
    
    abstract ToString : value: float32 -> string
    default this.ToString(value: float32) : string =
        ignore (this.fStringMaker.delete(0, this.fStringMaker.length()))
        this.fStringMaker.appendfloat(value).ToString()
    
    abstract ToNotString : value: int -> int
    default this.ToNotString(value: int) : int =
        value


