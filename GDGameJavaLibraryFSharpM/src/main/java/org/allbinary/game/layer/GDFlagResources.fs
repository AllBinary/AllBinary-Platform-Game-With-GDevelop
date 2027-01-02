namespace rec AllBinary

// Generated Code Do Not Modify
(*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 *)

[<AllowNullLiteral>]
type GDFlagResources =
    inherit FlagGameResources
    [<DefaultValue(false)>] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GDFlagResources.jclinit(); GDFlagResources.jcell_instance) and set (jvalue: obj) = (GDFlagResources.jclinit(); GDFlagResources.jcell_instance <- jvalue)
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDFlagResources.jclinitDone then GDFlagResources.jclinitRun()
    static member private jclinitRun() : unit =
        GDFlagResources.jclinitDone <- true
        try GDFlagResources.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDFlagResources.jcell_instance <- NullUtil.getInstance().NULL_OBJECT
        ()
    
    static member getInstance() : FlagGameResources =
        GDFlagResources.jclinit()
        if (JR.same(GDFlagResources.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GDFlagResources.instance <- (new GDFlagResources())
        (box ((box (GDFlagResources.instance) :?> GDFlagResources)) :?> FlagGameResources)
    
    new () as this =
        GDFlagResources.jclinit()
        { inherit FlagGameResources() }
        then
            this.jctor1()
    member this.jctor1() : unit =
        let mutable ROOT : string = "/gd_flag"
        let mutable SMALL : string = "_64_by_64.png"
        let mutable MEDIUM : string = SMALL
        let mutable SIZE_FOUR : string = SMALL
        let mutable SIZE_FIVE : string = SMALL
        let mutable SIZE_SIX : string = SMALL
        let mutable SIZE : string[] = ([| SMALL; MEDIUM; SIZE_FOUR; SIZE_FIVE; SIZE_SIX |] : string[])
        base.init(ROOT, SIZE)
        this.NAME <- "Player Waypoint"
        ()


