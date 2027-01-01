// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

type GDNativePreview struct {
    GDPreview
    LogUtil *LogUtil
    LockObject any
    Home *File
    Address string
    Project string
    Edited string
    ShownEdited string
    IsShown bool
    LastShow int64
    IsRunning bool
    Process *Process
    LastProject string
}

// Implements Runnable

var GDNativePreview_LOAD string = "load?project="
var GDNativePreview_EDITED string = "&game="
var GDNativePreview_STOP string = "stop"
var GDNativePreview_PROTOCOL string = "\"protocol\":3"
var GDNativePreview_ENCODING string = "UTF-8"
var GDNativePreview_STATUS string = "status"
var GDNativePreview_SHOW string = "show"
var GDNativePreview_OPEN string = "open"
var GDNativePreview_HELD_MILLIS int = 500
var GDNativePreview_TRIES int = 100
var GDNativePreview_TRY_MILLIS int = 200
var GDNativePreview_CONNECT_MILLIS int = 1000
var GDNativePreview_READ_MILLIS int = 5000

func (this *GDNativePreview) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.LockObject = new(struct{})
    
    
    
    
    
    
    
    
    
    this.LastProject = ""
}


func GDNativePreview_InstallConfigured() {
        var home string = System_GetProperty("allbinary.gd.preview", ""); _ = home
        if len(home) == 0 || !GDNativePreview_Library(NewFile(home)).IsFile() {
            return
        }
        GDPreview_Install(NewGDNativePreview(NewFile(home), int(Integer_GetInteger("allbinary.gd.preview.port", 8097))))
        GDPreview_GetInstance().Load("")
}


func NewGDNativePreview(home *File, port int) *GDNativePreview {
javaObject := new(GDNativePreview)
 return JavaInit_NewGDNativePreview(javaObject, javaObject, home, port) }
func JavaInit_NewGDNativePreview(this *GDNativePreview, javaSelf any, home *File, port int) *GDNativePreview {
    
    JavaInit_NewGDPreview(&this.GDPreview, javaSelf)
    this.initFields()
        this.Home = home.GetAbsoluteFile()
        this.Address = "http://127.0.0.1:" + JavaDesktopString(port) + "/"
    return this
}


func GDNativePreview_Library(home *File) *File {
        return NewFile(NewFile(home, "lib"), "preview.jar")
}


func (this *GDNativePreview) Load(path string) {
        { // synchronized (this.LockObject)
            this.Project = path
            this.Edited = ""
            this.ShownEdited = ""
            this.Start()
        }
}


func (this *GDNativePreview) Show_1() {
        { // synchronized (this.LockObject)
            if this.IsHeld() {
                return
            }
            this.IsShown = true
            this.Start()
        }
}

// Java overloads of GDNativePreview.show
func (this *GDNativePreview) Show(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            this.Show_1()
            return
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[string](args[1], pass) {
            this.Show_2(Java_Arg[string](args[0]), Java_Arg[string](args[1]))
            return
        }
    }
    this.GDPreview.Show(args...)
}


func (this *GDNativePreview) Show_2(path string, text string) {
        { // synchronized (this.LockObject)
            if this.IsHeld() {
                return
            }
            var isSame bool = func() bool { if text == "" { return this.ShownEdited == "" }; return (text == this.ShownEdited) }(); _ = isSame
            if !isSame {
                this.Project = path
                this.Edited = text
                this.ShownEdited = text
            }
            this.IsShown = true
            this.Start()
        }
}


func (this *GDNativePreview) IsHeld() bool {
        var time int64 = time.Now().UnixMilli(); _ = time
        var isHeld bool = time - this.LastShow < int64(GDNativePreview_HELD_MILLIS); _ = isHeld
        this.LastShow = time
        return isHeld
}


func (this *GDNativePreview) Start() {
        if !this.IsRunning {
            this.IsRunning = true
            var thread IThread = NewThread(this, "GDPreview"); _ = thread
            thread.SetDaemon(true)
            thread.Start()
        }
}


func (this *GDNativePreview) Run() {
        for {
            var nextProject string; _ = nextProject
            var nextEdited string; _ = nextEdited
            var isNextShown bool; _ = isNextShown
            { // synchronized (this.LockObject)
                nextProject = this.Project
                nextEdited = this.Edited
                isNextShown = this.IsShown
                this.Project = ""
                this.Edited = ""
                this.IsShown = false
                if nextProject == "" && !isNextShown {
                    this.IsRunning = false
                    return
                }
            }
            if tryControl1 := func() (tryControl1 int) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put("The preview server did not answer", this, "run", e)
                    }
                }()
                var isNew bool = this.Connect(); _ = isNew
                var path string = func() string { if nextProject == "" && isNew { return this.LastProject }; return nextProject }(); _ = path
                if path != "" && len(path) > 0 {
                    this.LastProject = path
                    var file *File = NewFile(path); _ = file
                    var command string = GDNativePreview_LOAD + JavaDesktopString(URLEncoder_Encode(file.GetAbsoluteFile().GetParent(), GDNativePreview_ENCODING)); _ = command
                    if nextEdited != "" {
                        command = command + GDNativePreview_EDITED + JavaDesktopString(URLEncoder_Encode(this.Write(nextEdited).GetPath(), GDNativePreview_ENCODING))
                    }
                    this.Request(command)
                }
                if isNextShown && !(this.Request(GDNativePreview_SHOW) == GDNativePreview_OPEN) {
                    this.Open()
                }
                return
            }(); tryControl1 == 1 {
                return
            }
        }
}


// throws IOException
func (this *GDNativePreview) Write(text string) *File {
        var folder *File = NewFile(NewFile(this.Home, "work"), "edited"); _ = folder
        folder.Mkdirs()
        var file *File = NewFile(folder, "game.json"); _ = file
        var output *FileOutputStream = NewFileOutputStream(file); _ = output
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *File) {
            defer func() {
            output.Close()
            }()
            output.Write(Java_GetBytes(text))
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return file
}


// throws Exception
func (this *GDNativePreview) Connect() bool {
        if this.IsAnswering() {
            if strings.Index(this.Request(GDNativePreview_STATUS), string(GDNativePreview_PROTOCOL)) >= 0 {
                return false
            }
            this.Request(GDNativePreview_STOP)
            for index := int(0); index < GDNativePreview_TRIES && this.IsAnswering(); index++ {
                time.Sleep(time.Duration(GDNativePreview_TRY_MILLIS) * time.Millisecond)
            }
        }
        var java string = System_GetProperty("allbinary.gd.preview.java", NewFile(NewFile(System_GetProperty("java.home"), "bin"), "java").GetPath()); _ = java
        var builder *ProcessBuilder = NewProcessBuilder([]string{java, "-Xmx2500m", "-Dallbinary.preview.parent=true", "-Djava.io.tmpdir=" + JavaDesktopString(NewFile(this.Home, "work").GetPath()), "-jar", GDNativePreview_Library(this.Home).GetPath(), JavaDesktopString(NewURL(this.Address).GetPort()) + "", this.Home.GetPath()}); _ = builder
        builder.Directory(NewFile(NewFile(this.Home, "templates"), "GDToolJavaLibraryM"))
        builder.RedirectErrorStream(true)
        this.Process = builder.Start()
        var output IThread = NewThread(NewGDNativePreview_Output(this.Process.GetInputStream()), "GDPreviewOutput"); _ = output
        output.SetDaemon(true)
        output.Start()
        for index := int(0); index < GDNativePreview_TRIES; index++ {
            time.Sleep(time.Duration(GDNativePreview_TRY_MILLIS) * time.Millisecond)
            if this.IsAnswering() {
                return true
            }
        }
        this.Process.Destroy()
        panic(errors.New(JavaDesktopString(this.Address)))
}


func (this *GDNativePreview) IsAnswering() bool {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    notStarted := Java_ToError(recovered)
                    _ = notStarted
            tryControl1, tryResult1 = 1, false; return
                }
            }()
            this.Request(GDNativePreview_STATUS)
            tryControl1, tryResult1 = 1, true; return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        panic("unreachable")
    panic("unreachable")
}


// throws IOException
func (this *GDNativePreview) Request(command string) string {
        var connection *HttpURLConnection = func() *HttpURLConnection { value := any(NewURL(this.Address + "preview/" + command).OpenConnection()); if value == nil { var zero *HttpURLConnection; return zero }; return value.(*HttpURLConnection) }(); _ = connection
        connection.SetConnectTimeout(GDNativePreview_CONNECT_MILLIS)
        connection.SetReadTimeout(GDNativePreview_READ_MILLIS)
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 string) {
            defer func() {
            connection.Disconnect()
            }()
            if connection.GetResponseCode() != HttpURLConnection_HTTP_OK {
                panic(errors.New(JavaDesktopString(command + " " + JavaDesktopString(connection.GetResponseCode()))))
            }
            var answer *strings.Builder = &strings.Builder{}; _ = answer
            var input IInputStream = connection.GetInputStream(); _ = input
            if tryControl2, tryResult2 := func() (tryControl2 int, tryResult2 string) {
                defer func() {
                input.Close()
                }()
                var next int = input.Read(); _ = next
                for next != -1 {
                    Java_StringBuilderAppend(answer, rune(next))
                    next = input.Read()
                }
                return
            }(); tryControl2 == 1 {
                tryControl1, tryResult1 = 1, tryResult2; return
            }
            tryControl1, tryResult1 = 1, answer.String(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        panic("unreachable")
    panic("unreachable")
}


// throws IOException
func (this *GDNativePreview) Open() {
        if ("true" == System_GetProperty("allbinary.test.blockExternalLaunch")) {
            this.LogUtil.PutF("Blocked " + this.Address, this, "open")
            return
        }
        var system string = strings.ToLower(System_GetProperty("os.name", "")); _ = system
        var command []string; _ = command
        if strings.HasPrefix(system, "windows") {
            command = []string{"rundll32", "url.dll,FileProtocolHandler", this.Address}
        } else if strings.HasPrefix(system, "mac") {
            command = []string{"open", this.Address}
        } else {
            command = []string{"xdg-open", this.Address}
        }
        NewProcessBuilder(command).Start()
}

// A process waits when nobody reads what it prints. 
type GDNativePreview_Output struct {
    Input IInputStream
}

// Implements Runnable


func (this *GDNativePreview_Output) initFields() {
        
}
    

    func NewGDNativePreview_Output(input IInputStream) *GDNativePreview_Output {
javaObject := new(GDNativePreview_Output)
 return JavaInit_NewGDNativePreview_Output(javaObject, javaObject, input) }
func JavaInit_NewGDNativePreview_Output(this *GDNativePreview_Output, javaSelf any, input IInputStream) *GDNativePreview_Output {
        
        this.initFields()
            this.Input = input
        return this
    }
    

    func (this *GDNativePreview_Output) Run() {
            var bytes []int8 = make([]int8, 4096); _ = bytes
            if tryControl1 := func() (tryControl1 int) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        closed := Java_ToError(recovered)
                        _ = closed
                    }
                }()
                for this.Input.Read(bytes) >= 0 {
                }
                return
            }(); tryControl1 == 1 {
                return
            }
    }

