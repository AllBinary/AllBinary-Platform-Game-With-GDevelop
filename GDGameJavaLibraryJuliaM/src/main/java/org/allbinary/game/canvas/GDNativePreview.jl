# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.io.File
# java-import java.io.FileOutputStream
# java-import java.io.IOException
# java-import java.io.InputStream
# java-import java.net.HttpURLConnection
# java-import java.net.URL
# java-import java.net.URLEncoder
# java-import org.allbinary.logic.communication.log.LogUtil
# java-interfaces GDNativePreview Runnable
# java-interfaces Output Runnable

# extends GDPreview: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDNativePreview <: JObject
    logUtil_pGDNativePreview::Any
    lockObject_pGDNativePreview::Any
    home_pGDNativePreview::Any
    address_pGDNativePreview::Any
    project_pGDNativePreview::Any
    edited_pGDNativePreview::Any
    shownEdited_pGDNativePreview::Any
    isShown_pGDNativePreview::Bool
    lastShow_pGDNativePreview::Int64
    isRunning_pGDNativePreview::Bool
    process_pGDNativePreview::Any
    lastProject_pGDNativePreview::Any
    GDNativePreview() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, Int64(0), false, nothing, nothing)
end

const GDNativePreview_LOADValue = Ref{Any}(nothing)
const GDNativePreview_LOADSet = Ref(false)
function staticGet_LOAD(::Type{GDNativePreview})
    if !GDNativePreview_LOADSet[]
        GDNativePreview_LOADSet[] = true
        GDNativePreview_LOADValue[] = "load?project="
    end
    GDNativePreview_LOADValue[]
end
function staticSet_LOAD(::Type{GDNativePreview}, value)
    GDNativePreview_LOADSet[] = true
    GDNativePreview_LOADValue[] = value
end
const GDNativePreview_EDITEDValue = Ref{Any}(nothing)
const GDNativePreview_EDITEDSet = Ref(false)
function staticGet_EDITED(::Type{GDNativePreview})
    if !GDNativePreview_EDITEDSet[]
        GDNativePreview_EDITEDSet[] = true
        GDNativePreview_EDITEDValue[] = "&game="
    end
    GDNativePreview_EDITEDValue[]
end
function staticSet_EDITED(::Type{GDNativePreview}, value)
    GDNativePreview_EDITEDSet[] = true
    GDNativePreview_EDITEDValue[] = value
end
const GDNativePreview_STOPValue = Ref{Any}(nothing)
const GDNativePreview_STOPSet = Ref(false)
function staticGet_STOP(::Type{GDNativePreview})
    if !GDNativePreview_STOPSet[]
        GDNativePreview_STOPSet[] = true
        GDNativePreview_STOPValue[] = "stop"
    end
    GDNativePreview_STOPValue[]
end
function staticSet_STOP(::Type{GDNativePreview}, value)
    GDNativePreview_STOPSet[] = true
    GDNativePreview_STOPValue[] = value
end
const GDNativePreview_PROTOCOLValue = Ref{Any}(nothing)
const GDNativePreview_PROTOCOLSet = Ref(false)
function staticGet_PROTOCOL(::Type{GDNativePreview})
    if !GDNativePreview_PROTOCOLSet[]
        GDNativePreview_PROTOCOLSet[] = true
        GDNativePreview_PROTOCOLValue[] = "\"protocol\":3"
    end
    GDNativePreview_PROTOCOLValue[]
end
function staticSet_PROTOCOL(::Type{GDNativePreview}, value)
    GDNativePreview_PROTOCOLSet[] = true
    GDNativePreview_PROTOCOLValue[] = value
end
const GDNativePreview_ENCODINGValue = Ref{Any}(nothing)
const GDNativePreview_ENCODINGSet = Ref(false)
function staticGet_ENCODING(::Type{GDNativePreview})
    if !GDNativePreview_ENCODINGSet[]
        GDNativePreview_ENCODINGSet[] = true
        GDNativePreview_ENCODINGValue[] = "UTF-8"
    end
    GDNativePreview_ENCODINGValue[]
end
function staticSet_ENCODING(::Type{GDNativePreview}, value)
    GDNativePreview_ENCODINGSet[] = true
    GDNativePreview_ENCODINGValue[] = value
end
const GDNativePreview_STATUSValue = Ref{Any}(nothing)
const GDNativePreview_STATUSSet = Ref(false)
function staticGet_STATUS(::Type{GDNativePreview})
    if !GDNativePreview_STATUSSet[]
        GDNativePreview_STATUSSet[] = true
        GDNativePreview_STATUSValue[] = "status"
    end
    GDNativePreview_STATUSValue[]
end
function staticSet_STATUS(::Type{GDNativePreview}, value)
    GDNativePreview_STATUSSet[] = true
    GDNativePreview_STATUSValue[] = value
end
const GDNativePreview_SHOWValue = Ref{Any}(nothing)
const GDNativePreview_SHOWSet = Ref(false)
function staticGet_SHOW(::Type{GDNativePreview})
    if !GDNativePreview_SHOWSet[]
        GDNativePreview_SHOWSet[] = true
        GDNativePreview_SHOWValue[] = "show"
    end
    GDNativePreview_SHOWValue[]
end
function staticSet_SHOW(::Type{GDNativePreview}, value)
    GDNativePreview_SHOWSet[] = true
    GDNativePreview_SHOWValue[] = value
end
const GDNativePreview_OPENValue = Ref{Any}(nothing)
const GDNativePreview_OPENSet = Ref(false)
function staticGet_OPEN(::Type{GDNativePreview})
    if !GDNativePreview_OPENSet[]
        GDNativePreview_OPENSet[] = true
        GDNativePreview_OPENValue[] = "open"
    end
    GDNativePreview_OPENValue[]
end
function staticSet_OPEN(::Type{GDNativePreview}, value)
    GDNativePreview_OPENSet[] = true
    GDNativePreview_OPENValue[] = value
end
const GDNativePreview_HELD_MILLISValue = Ref{Int32}(Int32(0))
const GDNativePreview_HELD_MILLISSet = Ref(false)
function staticGet_HELD_MILLIS(::Type{GDNativePreview})
    if !GDNativePreview_HELD_MILLISSet[]
        GDNativePreview_HELD_MILLISSet[] = true
        GDNativePreview_HELD_MILLISValue[] = (500 % Int32)
    end
    GDNativePreview_HELD_MILLISValue[]
end
function staticSet_HELD_MILLIS(::Type{GDNativePreview}, value)
    GDNativePreview_HELD_MILLISSet[] = true
    GDNativePreview_HELD_MILLISValue[] = value
end
const GDNativePreview_TRIESValue = Ref{Int32}(Int32(0))
const GDNativePreview_TRIESSet = Ref(false)
function staticGet_TRIES(::Type{GDNativePreview})
    if !GDNativePreview_TRIESSet[]
        GDNativePreview_TRIESSet[] = true
        GDNativePreview_TRIESValue[] = (100 % Int32)
    end
    GDNativePreview_TRIESValue[]
end
function staticSet_TRIES(::Type{GDNativePreview}, value)
    GDNativePreview_TRIESSet[] = true
    GDNativePreview_TRIESValue[] = value
end
const GDNativePreview_TRY_MILLISValue = Ref{Int32}(Int32(0))
const GDNativePreview_TRY_MILLISSet = Ref(false)
function staticGet_TRY_MILLIS(::Type{GDNativePreview})
    if !GDNativePreview_TRY_MILLISSet[]
        GDNativePreview_TRY_MILLISSet[] = true
        GDNativePreview_TRY_MILLISValue[] = (200 % Int32)
    end
    GDNativePreview_TRY_MILLISValue[]
end
function staticSet_TRY_MILLIS(::Type{GDNativePreview}, value)
    GDNativePreview_TRY_MILLISSet[] = true
    GDNativePreview_TRY_MILLISValue[] = value
end
const GDNativePreview_CONNECT_MILLISValue = Ref{Int32}(Int32(0))
const GDNativePreview_CONNECT_MILLISSet = Ref(false)
function staticGet_CONNECT_MILLIS(::Type{GDNativePreview})
    if !GDNativePreview_CONNECT_MILLISSet[]
        GDNativePreview_CONNECT_MILLISSet[] = true
        GDNativePreview_CONNECT_MILLISValue[] = (1000 % Int32)
    end
    GDNativePreview_CONNECT_MILLISValue[]
end
function staticSet_CONNECT_MILLIS(::Type{GDNativePreview}, value)
    GDNativePreview_CONNECT_MILLISSet[] = true
    GDNativePreview_CONNECT_MILLISValue[] = value
end
const GDNativePreview_READ_MILLISValue = Ref{Int32}(Int32(0))
const GDNativePreview_READ_MILLISSet = Ref(false)
function staticGet_READ_MILLIS(::Type{GDNativePreview})
    if !GDNativePreview_READ_MILLISSet[]
        GDNativePreview_READ_MILLISSet[] = true
        GDNativePreview_READ_MILLISValue[] = (5000 % Int32)
    end
    GDNativePreview_READ_MILLISValue[]
end
function staticSet_READ_MILLIS(::Type{GDNativePreview}, value)
    GDNativePreview_READ_MILLISSet[] = true
    GDNativePreview_READ_MILLISValue[] = value
end

function initFieldsGDNativePreview(this::GDNativePreview)
    this.logUtil_pGDNativePreview = AllBinary.getInstance(LogUtil)
    this.lockObject_pGDNativePreview = JBaseObject()
    
    
    
    
    
    
    
    
    
    this.lastProject_pGDNativePreview = ""
    nothing
end


function installConfigured(::Type{GDNativePreview})
        local home = AllBinary.getProperty(System, "allbinary.gd.preview", "")
        if jLength(home) == (0 % Int32) || !AllBinary.isFile(AllBinary.library(GDNativePreview, AllBinary.newFile(home)))
            return
        end
        AllBinary.install(GDPreview, AllBinary.newGDNativePreview(AllBinary.newFile(home), AllBinary.intValue(AllBinary.getInteger(Integer, "allbinary.gd.preview.port", (8097 % Int32)))))
        AllBinary.load(AllBinary.getInstance(GDPreview), "")
        nothing
end


function initGDNativePreview(this::GDNativePreview, home::jOverloadType(:File), port)
        port = jAs(Int32, port)
        jInitBase(:GDPreview, this)
        initFieldsGDNativePreview(this)
        this.home_pGDNativePreview = AllBinary.getAbsoluteFile(home)
        this.address_pGDNativePreview = jstr(jstr("http://127.0.0.1:") * jstr(port)) * jstr("/")
        nothing
end

function newGDNativePreview(home::jOverloadType(:File), port)
    initializeJavaClass(GDNativePreview)
    this = GDNativePreview()
    initGDNativePreview(this, home, port)
    this
end


function library(::Type{GDNativePreview}, home::jOverloadType(:File))
        return AllBinary.newFile(AllBinary.newFile(home, "lib"), "preview.jar")
end


function load(this::GDNativePreview, path)
        let jMonitorLock = jMonitor(this.lockObject_pGDNativePreview).lock
        Base.lock(jMonitorLock)
        try
            this.project_pGDNativePreview = path
            this.edited_pGDNativePreview = nothing
            this.shownEdited_pGDNativePreview = nothing
            AllBinary.start(this)
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end


function show(this::GDNativePreview)
        let jMonitorLock = jMonitor(this.lockObject_pGDNativePreview).lock
        Base.lock(jMonitorLock)
        try
            if AllBinary.isHeld(this)
                return
            end
            this.isShown_pGDNativePreview = true
            AllBinary.start(this)
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end


function show(this::GDNativePreview, path, text)
        let jMonitorLock = jMonitor(this.lockObject_pGDNativePreview).lock
        Base.lock(jMonitorLock)
        try
            if AllBinary.isHeld(this)
                return
            end
            local isSame::Bool = (text == nothing ? this.shownEdited_pGDNativePreview == nothing : (text == this.shownEdited_pGDNativePreview))
            if !isSame
                this.project_pGDNativePreview = path
                this.edited_pGDNativePreview = text
                this.shownEdited_pGDNativePreview = text
            end
            this.isShown_pGDNativePreview = true
            AllBinary.start(this)
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end


function isHeld(this::GDNativePreview)
        local time::Int64 = jCurrentTimeMillis()
        local isHeld::Bool = time - this.lastShow_pGDNativePreview < jNarrow(Int64, staticGet_HELD_MILLIS(GDNativePreview))
        this.lastShow_pGDNativePreview = time
        return isHeld
end


function start(this::GDNativePreview)
        if !this.isRunning_pGDNativePreview
            this.isRunning_pGDNativePreview = true
            local thread = AllBinary.newThread(this, "GDPreview")
            AllBinary.setDaemon(thread, true)
            AllBinary.start(thread)
        end
        nothing
end


function run(this::GDNativePreview)
        while true
            local nextProject = nothing
            local nextEdited = nothing
            local isNextShown::Bool = false
            let jMonitorLock = jMonitor(this.lockObject_pGDNativePreview).lock
        Base.lock(jMonitorLock)
        try
                nextProject = this.project_pGDNativePreview
                nextEdited = this.edited_pGDNativePreview
                isNextShown = this.isShown_pGDNativePreview
                this.project_pGDNativePreview = nothing
                this.edited_pGDNativePreview = nothing
                this.isShown_pGDNativePreview = false
                if nextProject == nothing && !isNextShown
                    this.isRunning_pGDNativePreview = false
                    return
                end
            finally
            Base.unlock(jMonitorLock)
        end
    end
            try
                local isNew::Bool = AllBinary.connect(this)
                local path = (nextProject == nothing && isNew ? this.lastProject_pGDNativePreview : nextProject)
                if path != nothing && jLength(path) > (0 % Int32)
                    this.lastProject_pGDNativePreview = path
                    local file = AllBinary.newFile(path)
                    local command = jAdd(staticGet_LOAD(GDNativePreview), AllBinary.encode(URLEncoder, AllBinary.getParent(AllBinary.getAbsoluteFile(file)), staticGet_ENCODING(GDNativePreview)))
                    if nextEdited != nothing
                        command = jstr(jstr(command) * jstr(staticGet_EDITED(GDNativePreview))) * jstr(AllBinary.encode(URLEncoder, AllBinary.getPath(AllBinary.write(this, nextEdited)), staticGet_ENCODING(GDNativePreview)))
                    end
                    AllBinary.request(this, command)
                end
                if isNextShown && !(AllBinary.request(this, staticGet_SHOW(GDNativePreview)) == staticGet_OPEN(GDNativePreview))
                    AllBinary.open(this)
                end
            catch jError
                local e = jCaught(jError)
                AllBinary.put(this.logUtil_pGDNativePreview, "The preview server did not answer", this, "run", e)
            end
        end
        nothing
end


function write(this::GDNativePreview, text)
        local folder = AllBinary.newFile(AllBinary.newFile(this.home_pGDNativePreview, "work"), "edited")
        AllBinary.mkdirs(folder)
        local file = AllBinary.newFile(folder, "game.json")
        local output = AllBinary.newFileOutputStream(file)
        try
            AllBinary.write(output, jGetBytes(text, staticGet_ENCODING(GDNativePreview)))
        finally
            AllBinary.close(output)
        end
        return file
end


function connect(this::GDNativePreview)
        if AllBinary.isAnswering(this)
            if jIndexOf(AllBinary.request(this, staticGet_STATUS(GDNativePreview)), staticGet_PROTOCOL(GDNativePreview)) >= (0 % Int32)
                return false
            end
            AllBinary.request(this, staticGet_STOP(GDNativePreview))
            let
                local index::Int32 = (0 % Int32)
                while index < staticGet_TRIES(GDNativePreview) && AllBinary.isAnswering(this)
                AllBinary.sleep(Thread, staticGet_TRY_MILLIS(GDNativePreview))
                    index += Int32(1)
                end
            end
        end
        local java = AllBinary.getProperty(System, "allbinary.gd.preview.java", AllBinary.getPath(AllBinary.newFile(AllBinary.newFile(AllBinary.getProperty(System, "java.home"), "bin"), "java")))
        local builder = AllBinary.newProcessBuilder(Any[java, "-Xmx2500m", "-Dallbinary.preview.parent=true", jstr("-Djava.io.tmpdir=") * jstr(AllBinary.getPath(AllBinary.newFile(this.home_pGDNativePreview, "work"))), "-jar", AllBinary.getPath(AllBinary.library(GDNativePreview, this.home_pGDNativePreview)), jstr(AllBinary.getPort(AllBinary.newURL(this.address_pGDNativePreview))) * jstr(""), AllBinary.getPath(this.home_pGDNativePreview)])
        AllBinary.directory(builder, AllBinary.newFile(AllBinary.newFile(this.home_pGDNativePreview, "templates"), "GDToolJavaLibraryM"))
        AllBinary.redirectErrorStream(builder, true)
        this.process_pGDNativePreview = AllBinary.start(builder)
        local output = AllBinary.newThread(AllBinary.newOutput(AllBinary.getInputStream(this.process_pGDNativePreview)), "GDPreviewOutput")
        AllBinary.setDaemon(output, true)
        AllBinary.start(output)
        let
            index = (0 % Int32)
            while index < staticGet_TRIES(GDNativePreview)
            AllBinary.sleep(Thread, staticGet_TRY_MILLIS(GDNativePreview))
            if AllBinary.isAnswering(this)
                return true
            end
                index += Int32(1)
            end
        end
        AllBinary.destroy(this.process_pGDNativePreview)
        throw(jNewException("IOException", this.address_pGDNativePreview))
end


function isAnswering(this::GDNativePreview)
        try
            AllBinary.request(this, staticGet_STATUS(GDNativePreview))
            return true
        catch jError
            local jE = jCaught(jError)
            if jCatches(jE, :IOException)
            return false
            else
                rethrow()
            end
        end
end


function request(this::GDNativePreview, command)
        local connection = (AllBinary.openConnection(AllBinary.newURL(jstr(jstr(this.address_pGDNativePreview) * jstr("preview/")) * jstr(command))))
        AllBinary.setConnectTimeout(connection, staticGet_CONNECT_MILLIS(GDNativePreview))
        AllBinary.setReadTimeout(connection, staticGet_READ_MILLIS(GDNativePreview))
        try
            if AllBinary.getResponseCode(connection) != staticGet_HTTP_OK(HttpURLConnection)
                throw(jNewException("IOException", jstr(jstr(command) * jstr(" ")) * jstr(AllBinary.getResponseCode(connection))))
            end
            local answer = AllBinary.newStringBuilder()
            local input = AllBinary.getInputStream(connection)
            try
                local next::Int32 = AllBinary.read(input)
                while next != -(1 % Int32)
                    AllBinary.append(answer, jNarrow(UInt16, next))
                    next = AllBinary.read(input)
                end
            finally
                AllBinary.close(input)
            end
            return AllBinary.toString(answer)
        finally
            AllBinary.disconnect(connection)
        end
end


function open(this::GDNativePreview)
        if ("true" == AllBinary.getProperty(System, "allbinary.test.blockExternalLaunch"))
            AllBinary.putF(this.logUtil_pGDNativePreview, jstr("Blocked ") * jstr(this.address_pGDNativePreview), this, "open")
            return
        end
        local system = AllBinary.toLowerCase(AllBinary.getProperty(System, "os.name", ""))
        local command = nothing
        if jStartsWith(system, "windows")
            command = Any["rundll32", "url.dll,FileProtocolHandler", this.address_pGDNativePreview]
        elseif jStartsWith(system, "mac")
            command = Any["open", this.address_pGDNativePreview]
        else
            command = Any["xdg-open", this.address_pGDNativePreview]
        end
        AllBinary.start(AllBinary.newProcessBuilder(command))
        nothing
end

# A process waits when nobody reads what it prints. 
mutable struct Output <: JObject
    input_pOutput::Any
    Output() = new(nothing)
end


function initFieldsOutput(this::Output)
        
    nothing
end
    

function initOutput(this::Output, input::jOverloadType(:InputStream))
        initFieldsOutput(this)
            this.input_pOutput = input
        nothing
end

function newOutput(input::jOverloadType(:InputStream))
    initializeJavaClass(Output)
    this = Output()
    initOutput(this, input)
    this
end
    

function run(this::Output)
            local bytes = jArrayLocal(Int8, jNewArray(Int8, (4096 % Int32), Int8(0)))
            try
                while AllBinary.read(this.input_pOutput, bytes) >= (0 % Int32)
                    nothing
                end
            catch jError
                local jE = jCaught(jError)
                if jCatches(jE, :IOException)
                nothing
                else
                    rethrow()
                end
            end
        nothing
end

