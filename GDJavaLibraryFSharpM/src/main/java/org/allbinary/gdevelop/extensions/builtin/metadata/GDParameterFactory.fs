namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDParameterFactory =
    [<DefaultValue(false)>] val mutable OBJECT : string
    [<DefaultValue(false)>] val mutable OBJECT_PTR : string
    [<DefaultValue(false)>] val mutable OBJECT_LIST : string
    [<DefaultValue(false)>] val mutable OBJECT_LIST_WITHOUT_PICKING : string
    [<DefaultValue(false)>] val mutable BEHAVIOR : string
    [<DefaultValue(false)>] val mutable NUMBER : string
    [<DefaultValue(false)>] val mutable EXPRESSION : string
    [<DefaultValue(false)>] val mutable CAMERA : string
    [<DefaultValue(false)>] val mutable FORCE_MULTIPLIER : string
    [<DefaultValue(false)>] val mutable STRING : string
    [<DefaultValue(false)>] val mutable LAYER : string
    [<DefaultValue(false)>] val mutable COLOR : string
    [<DefaultValue(false)>] val mutable FILE : string
    [<DefaultValue(false)>] val mutable JOY_AXIS : string
    [<DefaultValue(false)>] val mutable STRING_WITH_SELECTOR : string
    [<DefaultValue(false)>] val mutable SCENE_NAME : string
    [<DefaultValue(false)>] val mutable OBJECT_POINT_NAME : string
    [<DefaultValue(false)>] val mutable OBJECT_ANIMATION_NAME : string
    [<DefaultValue(false)>] val mutable VARIABLE : string
    [<DefaultValue(false)>] val mutable OBJECT_VAR : string
    [<DefaultValue(false)>] val mutable GLOBAL_VAR : string
    [<DefaultValue(false)>] val mutable SCENE_VAR : string
    [<DefaultValue(false)>] val mutable RELATIONAL_OPERATOR : string
    [<DefaultValue(false)>] val mutable OPERATOR : string
    [<DefaultValue(false)>] val mutable TRUE_OR_FALSE : string
    [<DefaultValue(false)>] val mutable YES_OR_NO : string
    [<DefaultValue(false)>] static val mutable private jcell_instance : GDParameterFactory
    static member instance with get() : GDParameterFactory = (GDParameterFactory.jclinit(); GDParameterFactory.jcell_instance) and set (jvalue: GDParameterFactory) = (GDParameterFactory.jclinit(); GDParameterFactory.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDParameterFactory.jclinitDone then
            GDParameterFactory.jclinitDone <- true
            GDParameterFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDParameterFactory.jcell_instance <- (new GDParameterFactory())
        ()
    new () as this =
        {  }
        then
            this.jfields_GDParameterFactory()
    member this.jfields_GDParameterFactory() : unit =
        this.OBJECT <- "anyType"
        this.OBJECT_PTR <- "objectPtr"
        this.OBJECT_LIST <- "objectList"
        this.OBJECT_LIST_WITHOUT_PICKING <- "objectListWithoutPicking"
        this.BEHAVIOR <- "behavior"
        this.NUMBER <- "number"
        this.EXPRESSION <- "expression"
        this.CAMERA <- "camera"
        this.FORCE_MULTIPLIER <- "forceMultiplier"
        this.STRING <- "string"
        this.LAYER <- "layer"
        this.COLOR <- "color"
        this.FILE <- "file"
        this.JOY_AXIS <- "joyaxis"
        this.STRING_WITH_SELECTOR <- "stringWithSelector"
        this.SCENE_NAME <- "sceneName"
        this.OBJECT_POINT_NAME <- "objectPointName"
        this.OBJECT_ANIMATION_NAME <- "objectAnimationName"
        this.VARIABLE <- "variable"
        this.OBJECT_VAR <- "objectvar"
        this.GLOBAL_VAR <- "globalvar"
        this.SCENE_VAR <- "scenevar"
        this.RELATIONAL_OPERATOR <- "relationalOperator"
        this.OPERATOR <- "operator"
        this.TRUE_OR_FALSE <- "trueorfale"
        this.YES_OR_NO <- "yesorno"
        ()
    
    static member getInstance() : GDParameterFactory =
        GDParameterFactory.instance
    
    member this.get(parameterType: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if JString.compareTo(parameterType, this.OBJECT) = 0 then
            jret <- this.OBJECT
            jflow <- 1
        elif JString.compareTo(parameterType, this.OBJECT_PTR) = 0 then
            jret <- this.OBJECT_PTR
            jflow <- 1
        elif JString.compareTo(parameterType, this.OBJECT_LIST) = 0 then
            jret <- this.OBJECT_LIST
            jflow <- 1
        elif JString.compareTo(parameterType, this.OBJECT_LIST_WITHOUT_PICKING) = 0 then
            jret <- this.OBJECT_LIST_WITHOUT_PICKING
            jflow <- 1
        elif JString.compareTo(parameterType, this.BEHAVIOR) = 0 then
            jret <- this.BEHAVIOR
            jflow <- 1
        elif JString.compareTo(parameterType, this.NUMBER) = 0 then
            jret <- this.NUMBER
            jflow <- 1
        elif JString.compareTo(parameterType, this.EXPRESSION) = 0 then
            jret <- this.EXPRESSION
            jflow <- 1
        elif JString.compareTo(parameterType, this.CAMERA) = 0 then
            jret <- this.CAMERA
            jflow <- 1
        elif JString.compareTo(parameterType, this.FORCE_MULTIPLIER) = 0 then
            jret <- this.FORCE_MULTIPLIER
            jflow <- 1
        elif JString.compareTo(parameterType, this.STRING) = 0 then
            jret <- this.STRING
            jflow <- 1
        elif JString.compareTo(parameterType, this.LAYER) = 0 then
            jret <- this.LAYER
            jflow <- 1
        elif JString.compareTo(parameterType, this.COLOR) = 0 then
            jret <- this.COLOR
            jflow <- 1
        elif JString.compareTo(parameterType, this.FILE) = 0 then
            jret <- this.FILE
            jflow <- 1
        elif JString.compareTo(parameterType, this.JOY_AXIS) = 0 then
            jret <- this.JOY_AXIS
            jflow <- 1
        elif JString.compareTo(parameterType, this.STRING_WITH_SELECTOR) = 0 then
            jret <- this.STRING_WITH_SELECTOR
            jflow <- 1
        elif JString.compareTo(parameterType, this.SCENE_NAME) = 0 then
            jret <- this.SCENE_NAME
            jflow <- 1
        elif JString.compareTo(parameterType, this.OBJECT_POINT_NAME) = 0 then
            jret <- this.OBJECT_POINT_NAME
            jflow <- 1
        elif JString.compareTo(parameterType, this.OBJECT_ANIMATION_NAME) = 0 then
            jret <- this.OBJECT_ANIMATION_NAME
            jflow <- 1
        elif JString.compareTo(parameterType, this.VARIABLE) = 0 then
            jret <- this.VARIABLE
            jflow <- 1
        elif JString.compareTo(parameterType, this.OBJECT_VAR) = 0 then
            jret <- this.OBJECT_VAR
            jflow <- 1
        elif JString.compareTo(parameterType, this.GLOBAL_VAR) = 0 then
            jret <- this.GLOBAL_VAR
            jflow <- 1
        elif JString.compareTo(parameterType, this.SCENE_VAR) = 0 then
            jret <- this.SCENE_VAR
            jflow <- 1
        elif JString.compareTo(parameterType, this.RELATIONAL_OPERATOR) = 0 then
            jret <- this.RELATIONAL_OPERATOR
            jflow <- 1
        else
            raise ((new JRuntimeException()))
        jret
    
    abstract isObject : parameterType: string -> bool
    default this.isObject(parameterType: string) : bool =
        ((((JR.sameString(parameterType, this.OBJECT))) || ((JR.sameString(parameterType, this.OBJECT_PTR)))) || ((JR.sameString(parameterType, this.OBJECT_LIST)))) || ((JR.sameString(parameterType, this.OBJECT_LIST_WITHOUT_PICKING)))
    
    abstract isBehavior : parameterType: string -> bool
    default this.isBehavior(parameterType: string) : bool =
        (JR.sameString(parameterType, this.BEHAVIOR))
    
    abstract isExpression : type_: string * parameterType: string -> bool
    default this.isExpression(type_: string, parameterType: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if (JR.sameString(type_, this.NUMBER)) then
            jret <- (((JR.sameString(parameterType, this.EXPRESSION))) || ((JR.sameString(parameterType, this.CAMERA)))) || ((JR.sameString(parameterType, this.FORCE_MULTIPLIER)))
            jflow <- 1
        elif (JR.sameString(type_, "string")) then
            jret <- (((((((((JR.sameString(parameterType, this.STRING))) || ((JR.sameString(parameterType, this.LAYER)))) || ((JR.sameString(parameterType, this.COLOR)))) || ((JR.sameString(parameterType, this.FILE)))) || ((JR.sameString(parameterType, this.JOY_AXIS)))) || ((JR.sameString(parameterType, this.STRING_WITH_SELECTOR)))) || ((JR.sameString(parameterType, this.SCENE_NAME)))) || ((JR.sameString(parameterType, this.OBJECT_POINT_NAME)))) || ((JR.sameString(parameterType, this.OBJECT_ANIMATION_NAME)))
            jflow <- 1
        elif (JR.sameString(type_, this.VARIABLE)) then
            jret <- (((JR.sameString(parameterType, this.OBJECT_VAR))) || ((JR.sameString(parameterType, this.GLOBAL_VAR)))) || ((JR.sameString(parameterType, this.SCENE_VAR)))
            jflow <- 1
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret


