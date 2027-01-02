namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDNativePreview =
    inherit GDPreview
    [<DefaultValue(false)>] val mutable logUtil : LogUtil
    [<DefaultValue(false)>] val mutable lockObject : obj
    [<DefaultValue(false)>] val mutable home : File
    [<DefaultValue(false)>] val mutable address : string
    [<DefaultValue(false)>] val mutable project : string
    [<DefaultValue(false)>] val mutable edited : string
    [<DefaultValue(false)>] val mutable shownEdited : string
    [<DefaultValue(false)>] val mutable isShown : bool
    [<DefaultValue(false)>] val mutable lastShow : int64
    [<DefaultValue(false)>] val mutable isRunning : bool
    [<DefaultValue(false)>] val mutable process_ : Process
    [<DefaultValue(false)>] val mutable lastProject : string
    static member LOAD : string = "load?project="
    static member EDITED : string = "&game="
    static member STOP : string = "stop"
    static member PROTOCOL : string = "\"protocol\":3"
    static member ENCODING : string = "UTF-8"
    static member STATUS : string = "status"
    static member SHOW : string = "show"
    static member OPEN : string = "open"
    static member HELD_MILLIS : int = 500
    static member TRIES : int = 100
    static member TRY_MILLIS : int = 200
    static member CONNECT_MILLIS : int = 1000
    static member READ_MILLIS : int = 5000
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDNativePreview.jclinitDone then
            GDNativePreview.jclinitDone <- true
            GDNativePreview.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDNativePreview() : unit =
        this.logUtil <- LogUtil.getInstance()
        this.lockObject <- (new obj())
        this.lastProject <- ""
        ()
    
    static member installConfigured() : unit =
        let mutable jflow = 0
        let mutable home : string = JSystem.getProperty("allbinary.gd.preview", "")
        if (JString.length(home) = 0) || (not (GDNativePreview.library((new File(home))).isFile())) then
            jflow <- 1
        if jflow = 0 then
            GDPreview.install((new GDNativePreview((new File(home)), Integer.getInteger("allbinary.gd.preview.port", 8097).intValue())))
            GDPreview.getInstance().load("")
        ()
    
    new (home: File, port: int) as this =
        { inherit GDPreview() }
        then
            this.jfields_GDNativePreview()
            this.jctor1(home, port)
    member this.jctor1(home: File, port: int) : unit =
        this.home <- home.getAbsoluteFile()
        this.address <- JR.nn(JR.nn("http://127.0.0.1:") + JR.str(port)) + JR.nn("/")
        ()
    
    static member library(home: File) : File =
        (new File((new File(home, "lib")), "preview.jar"))
    
    override this.load(path: string) : unit =
        lock (this.lockObject) (fun () ->
            this.project <- path
            this.edited <- null
            this.shownEdited <- null
            this.start())
    
    override this.show() : unit =
        let mutable jflow = 0
        lock (this.lockObject) (fun () ->
            if this.isHeld() then
                jflow <- 1
            if jflow = 0 then
                this.isShown <- true
                this.start())
    
    override this.show(path: string, text: string) : unit =
        let mutable jflow = 0
        lock (this.lockObject) (fun () ->
            if this.isHeld() then
                jflow <- 1
            if jflow = 0 then
                let mutable isSame : bool = (if (JR.same(text, null)) then (JR.same(this.shownEdited, null)) else JString.equals(text, this.shownEdited))
                if not (isSame) then
                    this.project <- path
                    this.edited <- text
                    this.shownEdited <- text
                this.isShown <- true
                this.start())
    
    member this.isHeld() : bool =
        let mutable time : int64 = JSystem.currentTimeMillis()
        let mutable isHeld : bool = (time - this.lastShow) < (int64 (GDNativePreview.HELD_MILLIS))
        this.lastShow <- time
        isHeld
    
    member this.start() : unit =
        if not (this.isRunning) then
            this.isRunning <- true
            let mutable thread : Thread = (new Thread(this, "GDPreview"))
            ignore (thread.setDaemon(true))
            thread.start()
    
    member this.run() : unit =
        let mutable jflow = 0
        while jflow = 0 && (true) do
            let mutable nextProject : string = null
            let mutable nextEdited : string = null
            let mutable isNextShown : bool = false
            lock (this.lockObject) (fun () ->
                nextProject <- this.project
                nextEdited <- this.edited
                isNextShown <- this.isShown
                this.project <- null
                this.edited <- null
                this.isShown <- false
                if ((JR.same(nextProject, null))) && (not (isNextShown)) then
                    this.isRunning <- false
                    jflow <- 1)
            if jflow = 0 then
                try
                    let mutable isNew : bool = this.connect()
                    let mutable path : string = (if ((JR.same(nextProject, null))) && isNew then this.lastProject else nextProject)
                    if (not (JR.same(path, null))) && (JString.length(path) > 0) then
                        this.lastProject <- path
                        let mutable file : File = (new File(path))
                        let mutable command : string = JR.nn(GDNativePreview.LOAD) + JR.nn(URLEncoder.encode(file.getAbsoluteFile().getParent(), GDNativePreview.ENCODING))
                        if not (JR.same(nextEdited, null)) then
                            command <- JR.nn(JR.nn(command) + JR.nn(GDNativePreview.EDITED)) + JR.nn(URLEncoder.encode(this.write(nextEdited).getPath(), GDNativePreview.ENCODING))
                        ignore (this.request(command))
                    if isNextShown && (not (JString.equals(this.request(GDNativePreview.SHOW), GDNativePreview.OPEN))) then
                        this.open_()
                with jex ->
                    match JR.throwable(jex) with
                    | :? JException as e ->
                        this.logUtil.put("The preview server did not answer", this, "run", e)
                    | _ -> reraise ()
            if jflow = 200001 then jflow <- 0
        if jflow = 100001 then jflow <- 0
    
    member this.write(text: string) : File =
        let mutable folder : File = (new File((new File(this.home, "work")), "edited"))
        ignore (folder.mkdirs())
        let mutable file : File = (new File(folder, "game.json"))
        let mutable output : FileOutputStream = (new FileOutputStream(file))
        try
            ignore (output.write(JString.getBytes(text, GDNativePreview.ENCODING)))
        finally
            output.close()
        file
    
    member this.connect() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if this.isAnswering() then
            if JString.indexOf(this.request(GDNativePreview.STATUS), GDNativePreview.PROTOCOL) >= 0 then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                ignore (this.request(GDNativePreview.STOP))
                let mutable index : int = 0
                while (index < GDNativePreview.TRIES) && this.isAnswering() do
                    Thread.sleep(int64 (GDNativePreview.TRY_MILLIS))
                    index <- index + 1
        if jflow = 0 then
            let mutable java : string = JSystem.getProperty("allbinary.gd.preview.java", (new File((new File(JSystem.getProperty("java.home"), "bin")), "java")).getPath())
            let mutable builder : ProcessBuilder = (new ProcessBuilder(([| java; "-Xmx2500m"; "-Dallbinary.preview.parent=true"; JR.nn("-Djava.io.tmpdir=") + JR.nn((new File(this.home, "work")).getPath()); "-jar"; GDNativePreview.library(this.home).getPath(); JR.str((new URL(this.address)).getPort()) + JR.nn(""); this.home.getPath() |] : string[])))
            ignore (builder.directory((new File((new File(this.home, "templates")), "GDToolJavaLibraryM"))))
            ignore (builder.redirectErrorStream(true))
            this.process_ <- builder.start()
            let mutable output : Thread = (new Thread((new GDNativePreview_Output(this.process_.getInputStream())), "GDPreviewOutput"))
            ignore (output.setDaemon(true))
            output.start()
            let mutable index : int = 0
            while jflow = 0 && (index < GDNativePreview.TRIES) do
                Thread.sleep(int64 (GDNativePreview.TRY_MILLIS))
                if this.isAnswering() then
                    jret <- true
                    jflow <- 1
                if jflow = 200003 then jflow <- 0
                if jflow = 0 then index <- index + 1
            if jflow = 100003 then jflow <- 0
            if jflow = 0 then
                this.process_.destroy()
                raise ((new JIOException(this.address)))
        jret
    
    member this.isAnswering() : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        try
            ignore (this.request(GDNativePreview.STATUS))
            jret <- true
            jflow <- 1
        with jex ->
            match JR.throwable(jex) with
            | :? JIOException as notStarted ->
                jret <- false
                jflow <- 1
            | _ -> reraise ()
        jret
    
    member this.request(command: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let mutable connection : HttpURLConnection = (box ((new URL((JR.nn(JR.nn(this.address) + JR.nn("preview/")) + JR.nn(command)))).openConnection()) :?> HttpURLConnection)
        ignore (connection.setConnectTimeout(GDNativePreview.CONNECT_MILLIS))
        ignore (connection.setReadTimeout(GDNativePreview.READ_MILLIS))
        try
            if connection.getResponseCode() <> HttpURLConnection.HTTP_OK then
                raise ((new JIOException((JR.nn(JR.nn(command) + JR.nn(" ")) + JR.str(connection.getResponseCode())))))
            let mutable answer : StringBuilder = (new StringBuilder())
            let mutable input : InputStream = connection.getInputStream()
            try
                let mutable next : int = input.read()
                while next <> (-1) do
                    ignore (answer.append(char (next)))
                    next <- input.read()
            finally
                input.close()
            jret <- answer.ToString()
            jflow <- 1
        finally
            ignore (connection.disconnect())
        jret
    
    member this.open_() : unit =
        let mutable jflow = 0
        if JString.equals("true", JSystem.getProperty("allbinary.test.blockExternalLaunch")) then
            this.logUtil.putF((JR.nn("Blocked ") + JR.nn(this.address)), this, "open")
            jflow <- 1
        if jflow = 0 then
            let mutable system : string = JString.toLowerCase(JSystem.getProperty("os.name", ""))
            let mutable command : string[] = null
            if JString.startsWith(system, "windows") then
                command <- ([| "rundll32"; "url.dll,FileProtocolHandler"; this.address |] : string[])
            elif JString.startsWith(system, "mac") then
                command <- ([| "open"; this.address |] : string[])
            else
                command <- ([| "xdg-open"; this.address |] : string[])
            ignore ((new ProcessBuilder(command)).start())
        ()
    interface Runnable with
        member this.run() : unit = this.run()


[<AllowNullLiteral>]
type GDNativePreview_Output =
    [<DefaultValue(false)>] val mutable input : InputStream
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDNativePreview_Output.jclinitDone then
            GDNativePreview_Output.jclinitDone <- true
            GDNativePreview_Output.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (input: InputStream) as this =
        {  }
        then
            this.jctor1(input)
    member this.jctor1(input: InputStream) : unit =
        this.input <- input
        ()
    
    member this.run() : unit =
        let mutable bytes : sbyte[] = (Array.zeroCreate<sbyte> (4096))
        try
            while this.input.read(bytes) >= 0 do
                ()
        with jex ->
            match JR.throwable(jex) with
            | :? JIOException as closed ->
                ()
            | _ -> reraise ()
    interface Runnable with
        member this.run() : unit = this.run()


