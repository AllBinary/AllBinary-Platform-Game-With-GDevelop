namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDPhysicsContacts =
    [<DefaultValue(false)>] val mutable previous : IdentityHashMap
    [<DefaultValue(false)>] val mutable current : IdentityHashMap
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPhysicsContacts.jclinitDone then
            GDPhysicsContacts.jclinitDone <- true
            GDPhysicsContacts.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDPhysicsContacts()
    member this.jfields_GDPhysicsContacts() : unit =
        this.previous <- (new IdentityHashMap())
        this.current <- (new IdentityHashMap())
        ()
    
    member this.begin_(body: Body) : unit =
        ignore (this.previous.clear())
        let mutable edge : ContactEdge = body.getContactList()
        while not (JR.same(edge, null)) do
            if edge.contact.isTouching() then
                ignore (this.previous.put(edge.other, true))
            edge <- edge.next
        ignore (this.current.clear())
        ()
    
    member this.sample(body: Body) : unit =
        let mutable edge : ContactEdge = body.getContactList()
        while not (JR.same(edge, null)) do
            if edge.contact.isTouching() then
                ignore (this.current.put(edge.other, true))
            edge <- edge.next
    
    member this.touching(other: Body, started: bool) : bool =
        this.current.containsKey(other) && ((not (started)) || (not (this.previous.containsKey(other))))


