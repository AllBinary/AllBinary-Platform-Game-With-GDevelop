namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDNativeDirectories =
    inherit GDDirectories
    [<DefaultValue(false)>] val mutable desktop : File
    [<DefaultValue(false)>] val mutable documents : File
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDNativeDirectories.jclinitDone then
            GDNativeDirectories.jclinitDone <- true
            GDNativeDirectories.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    static member installConfigured() : unit =
        let mutable jflow = 0
        let mutable root : string = JSystem.getProperty("allbinary.gd.directoryRoot", "")
        if JString.isEmpty(root) then
            jflow <- 1
        if jflow = 0 then
            try
                GDDirectories.install((new GDNativeDirectories((new File(root)))))
            with jex ->
                match JR.throwable(jex) with
                | invalidRoot when false || (invalidRoot :? JIOException) || (invalidRoot :? JSecurityException) ->
                    GDDirectories.install((new GDDirectories()))
                | _ -> reraise ()
    
    new (root: File) as this =
        { inherit GDDirectories() }
        then
            this.jctor1(root)
    member this.jctor1(root: File) : unit =
        let mutable approved : File = GDNativeDirectories.existing(root)
        this.desktop <- GDNativeDirectories.existing((new File(approved, "Desktop")))
        this.documents <- GDNativeDirectories.existing((new File(approved, "Documents")))
        ()
    
    static member existing(directory: File) : File =
        if (((not (directory.isAbsolute())) || ((JR.same(directory.getParentFile(), null)))) || (not (AbFileSystem.getInstance().isDirectory(directory.getPath())))) || (not (JR.equals(directory, directory.getCanonicalFile()))) then
            raise ((new JIOException("Expected an existing, canonical directory")))
        directory
    
    override this.desktopPath() : string =
        this.desktop.getPath()
    
    override this.documentsPath() : string =
        this.documents.getPath()
    
    static member validLeaf(name: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if ((JString.isEmpty(name) || (JString.length(name) > 255)) || (not (JString.equals(name, JString.trim(name))))) || JString.endsWith(name, ".") then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable index : int = 0
            while jflow = 0 && (index < JString.length(name)) do
                let mutable c : char = JString.charAt(name, index)
                if ((((not (Character.isLetterOrDigit(c))) && ((int (c)) <> int (' '))) && ((int (c)) <> int ('_'))) && ((int (c)) <> int ('-'))) && ((int (c)) <> int ('.')) then
                    jret <- false
                    jflow <- 1
                if jflow = 200001 then jflow <- 0
                if jflow = 0 then index <- index + 1
            if jflow = 100001 then jflow <- 0
            if jflow = 0 then
                let mutable dot : int = JString.indexOf(name, int ('.'))
                let mutable base_ : string = JString.trim(((if dot < 0 then name else JString.substring(name, 0, dot))))
                if (((JString.isEmpty(base_) || JString.equalsIgnoreCase(base_, "con")) || JString.equalsIgnoreCase(base_, "prn")) || JString.equalsIgnoreCase(base_, "aux")) || JString.equalsIgnoreCase(base_, "nul") then
                    jret <- false
                    jflow <- 1
                if jflow = 0 then
                    jret <- ((JString.length(base_) <> 4) || (not (Character.isDigit(JString.charAt(base_, 3))))) || ((not (JString.regionMatches(base_, true, 0, "com", 0, 3))) && (not (JString.regionMatches(base_, true, 0, "lpt", 0, 3))))
                    jflow <- 1
        jret
    
    override this.makeDirectory(path: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        try
            let mutable parent : File = null
            if JString.startsWith(path, (JR.nn(this.desktopPath()) + JR.str(FileSystem.PathDelimiter()))) then
                parent <- this.desktop
            elif JString.startsWith(path, (JR.nn(this.documentsPath()) + JR.str(FileSystem.PathDelimiter()))) then
                parent <- this.documents
            else
                jret <- false
                jflow <- 1
            if jflow = 0 then
                let mutable leaf : string = JString.substring(path, (JString.length(parent.getPath()) + 1))
                if not (GDNativeDirectories.validLeaf(leaf)) then
                    jret <- false
                    jflow <- 1
                if jflow = 0 then
                    let mutable child : File = (new File(GDNativeDirectories.existing(parent), leaf))
                    if (not (JR.equals(child, child.getCanonicalFile()))) || AbFileSystem.getInstance().isDirectoryOrFile(child.getPath()) then
                        jret <- false
                        jflow <- 1
                    if jflow = 0 then
                        jret <- child.mkdir()
                        jflow <- 1
        with jex ->
            match JR.throwable(jex) with
            | invalidDirectory when false || (invalidDirectory :? JIOException) || (invalidDirectory :? JSecurityException) ->
                jret <- false
                jflow <- 1
            | _ -> reraise ()
        jret


