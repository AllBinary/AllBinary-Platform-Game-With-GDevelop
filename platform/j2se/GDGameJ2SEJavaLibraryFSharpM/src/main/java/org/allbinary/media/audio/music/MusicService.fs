namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type MusicService =
    inherit BaseMusicService
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not MusicService.jclinitDone then
            MusicService.jclinitDone <- true
            MusicService.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        { inherit BaseMusicService() }


