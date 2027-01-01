# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDNativePreview
extends GDPreview

const jinterfaces_GDNativePreview = " Runnable "
const jclassname_GDNativePreview = "org.allbinary.game.canvas.GDNativePreview"
var logUtil_pGDNativePreview = null
var lockObject_pGDNativePreview = null
var home_pGDNativePreview = null
var address_pGDNativePreview = null
var project_pGDNativePreview = null
var edited_pGDNativePreview = null
var shownEdited_pGDNativePreview = null
var isShown_pGDNativePreview = false
var lastShow_pGDNativePreview = 0
var isRunning_pGDNativePreview = false
var process_pGDNativePreview = null
var lastProject_pGDNativePreview = ""
static var LOAD = "load?project="
static func jget_LOAD():
    return LOAD
static func jset_LOAD(value):
    LOAD = value
    return value
static var EDITED = "&game="
static func jget_EDITED():
    return EDITED
static func jset_EDITED(value):
    EDITED = value
    return value
static var STOP = "stop"
static func jget_STOP():
    return STOP
static func jset_STOP(value):
    STOP = value
    return value
static var PROTOCOL = "\"protocol\":3"
static func jget_PROTOCOL():
    return PROTOCOL
static func jset_PROTOCOL(value):
    PROTOCOL = value
    return value
static var ENCODING = "UTF-8"
static func jget_ENCODING():
    return ENCODING
static func jset_ENCODING(value):
    ENCODING = value
    return value
static var STATUS = "status"
static func jget_STATUS():
    return STATUS
static func jset_STATUS(value):
    STATUS = value
    return value
static var SHOW = "show"
static func jget_SHOW():
    return SHOW
static func jset_SHOW(value):
    SHOW = value
    return value
static var OPEN = "open"
static func jget_OPEN():
    return OPEN
static func jset_OPEN(value):
    OPEN = value
    return value
static var HELD_MILLIS = 500
static func jget_HELD_MILLIS():
    return HELD_MILLIS
static func jset_HELD_MILLIS(value):
    HELD_MILLIS = value
    return value
static var TRIES = 100
static func jget_TRIES():
    return TRIES
static func jset_TRIES(value):
    TRIES = value
    return value
static var TRY_MILLIS = 200
static func jget_TRY_MILLIS():
    return TRY_MILLIS
static func jset_TRY_MILLIS(value):
    TRY_MILLIS = value
    return value
static var CONNECT_MILLIS = 1000
static func jget_CONNECT_MILLIS():
    return CONNECT_MILLIS
static func jset_CONNECT_MILLIS(value):
    CONNECT_MILLIS = value
    return value
static var READ_MILLIS = 5000
static func jget_READ_MILLIS():
    return READ_MILLIS
static func jset_READ_MILLIS(value):
    READ_MILLIS = value
    return value

func jfields_GDNativePreview():
    self.logUtil_pGDNativePreview = LogUtil.getInstance_0()
    self.lockObject_pGDNativePreview = JObject.new().jinit_JObject_0()
    return self

static func installConfigured_0():
    var home = System.getProperty_2("allbinary.gd.preview", "")
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91008 = J.s_length_0(home)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((jcN91008 == 0) or (not GDNativePreview.library_1(File.new().jinit_File_1(home)).isFile_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91129 = File.new().jinit_File_1(home)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91159 = Integer.getInteger_2("allbinary.gd.preview.port", 8097)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91152 = J.d_intValue_0(jcN91159)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91116 = GDNativePreview.new().jinit_GDNativePreview_2(jcN91129, jcN91152)
    if jexc_pending[0] and JThrowable.pending != null: return
    GDPreview.install_1(jcN91116)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN91202 = GDPreview.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN91202.load_1("")
    if jexc_pending[0] and JThrowable.pending != null: return

func jinit_GDNativePreview_2(home, port):
    super.jinit_GDPreview_0()
    self.jfields_GDNativePreview()
    var jcN91274 = home.getAbsoluteFile_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.home_pGDNativePreview = jcN91274
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.address_pGDNativePreview = (J.jstrs((J.jstrs("http://127.0.0.1:") + J.jstr(port))) + J.jstrs("/"))
    return self

static func library_1(home):
    var jcN91423 = File.new().jinit_File_2(home, "lib")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return File.new().jinit_File_2(jcN91423, "preview.jar")

func load_1(path):
    if true:
        var jguardN91518 = JMonitor.acquire(self.lockObject_pGDNativePreview)
        self.project_pGDNativePreview = path
        self.edited_pGDNativePreview = null
        self.shownEdited_pGDNativePreview = null
        start_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN91518.release()
    if jexc_pending[0] and JThrowable.pending != null: return
func load_1_String(path):
    return load_1(path)

func show_0():
    if true:
        var jguardN91696 = JMonitor.acquire(self.lockObject_pGDNativePreview)
        if isHeld_0():
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.isShown_pGDNativePreview = true
        start_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN91696.release()
    if jexc_pending[0] and JThrowable.pending != null: return

func show_2(path, text):
    if true:
        var jguardN91818 = JMonitor.acquire(self.lockObject_pGDNativePreview)
        if isHeld_0():
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        var isSame = ((self.shownEdited_pGDNativePreview == null) if (text == null) else J.s_equals_1(text, self.shownEdited_pGDNativePreview))
        if jexc_pending[0] and JThrowable.pending != null: return
        if (not isSame):
            self.project_pGDNativePreview = path
            self.edited_pGDNativePreview = text
            self.shownEdited_pGDNativePreview = text
        self.isShown_pGDNativePreview = true
        start_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jguardN91818.release()
    if jexc_pending[0] and JThrowable.pending != null: return
func show_2_String_String(path, text):
    return show_2(path, text)

func isHeld_0():
    var time = System.currentTimeMillis_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var isHeld = ((time - self.lastShow_pGDNativePreview) < GDNativePreview.HELD_MILLIS)
    self.lastShow_pGDNativePreview = time
    return isHeld

func start_0():
    if (not self.isRunning_pGDNativePreview):
        self.isRunning_pGDNativePreview = true
        var thread = JThread.new().jinit_JThread_2(self, "GDPreview")
        if jexc_pending[0] and JThrowable.pending != null: return
        thread.setDaemon_1(true)
        if jexc_pending[0] and JThrowable.pending != null: return
        thread.start_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func run_0():
    while (true):
        var nextProject = null
        var nextEdited = null
        var isNextShown = false
        if true:
            var jguardN92670 = JMonitor.acquire(self.lockObject_pGDNativePreview)
            nextProject = self.project_pGDNativePreview
            nextEdited = self.edited_pGDNativePreview
            isNextShown = self.isShown_pGDNativePreview
            self.project_pGDNativePreview = null
            self.edited_pGDNativePreview = null
            self.isShown_pGDNativePreview = false
            if ((nextProject == null) and (not isNextShown)):
                self.isRunning_pGDNativePreview = false
                return
            jguardN92670.release()
        while true:
            var isNew = connect_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            var path = (self.lastProject_pGDNativePreview if ((nextProject == null) and isNew) else nextProject)
            if (((path != null) and (J.s_length_0(path) > 0))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.lastProject_pGDNativePreview = path
                var file = File.new().jinit_File_1(path)
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN93247 = file.getAbsoluteFile_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN93240 = jcN93247.getParent_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                var command = (J.jstrs(GDNativePreview.LOAD) + J.jstr(URLEncoder.encode_2(jcN93240, GDNativePreview.ENCODING)))
                if jexc_pending[0] and JThrowable.pending != null: break
                if (nextEdited != null):
                    var jcN93395 = write_1(nextEdited)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jcN93388 = jcN93395.getPath_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jcN93371 = URLEncoder.encode_2(jcN93388, GDNativePreview.ENCODING)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    command = (J.jstrs((J.jstrs(command) + J.jstrs(GDNativePreview.EDITED))) + J.jstr(jcN93371))
                    if jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
                request_1(command)
                if jexc_pending[0] and JThrowable.pending != null: break
            elif jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            if ((isNextShown and (not J.s_equals_1(request_1(GDNativePreview.SHOW), GDNativePreview.OPEN)))) and not (jexc_pending[0] and JThrowable.pending != null):
                open_0()
                if jexc_pending[0] and JThrowable.pending != null: break
            elif jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            self.logUtil_pGDNativePreview.put_4("The preview server did not answer", self, "run", e)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func write_1(text):
    var jcN93721 = File.new().jinit_File_2(self.home_pGDNativePreview, "work")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var folder = File.new().jinit_File_2(jcN93721, "edited")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    folder.mkdirs_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var file = File.new().jinit_File_2(folder, "game.json")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var output = FileOutputStream.new().jinit_FileOutputStream_1(file)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    while true:
        var jcN93966 = J.s_getBytes_1(text, GDNativePreview.ENCODING)
        if jexc_pending[0] and JThrowable.pending != null: break
        output.write_1(jcN93966)
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN93914 = JThrowable.take() if jexc_pending[0] else null
        output.close_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jfxN93914 != null: JThrowable.jraise(jfxN93914)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return file

func connect_0():
    if isAnswering_0():
        var jcN94124 = request_1(GDNativePreview.STATUS)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((J.s_indexOf_1(jcN94124, GDNativePreview.PROTOCOL) >= 0)) and not (jexc_pending[0] and JThrowable.pending != null):
            return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        request_1(GDNativePreview.STOP)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if true:
            var index = 0
            while (((index < GDNativePreview.TRIES) and isAnswering_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                JThread.sleep_1(GDNativePreview.TRY_MILLIS)
                if jexc_pending[0] and JThrowable.pending != null: return false
                index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94441 = System.getProperty_1("java.home")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94428 = File.new().jinit_File_2(jcN94441, "bin")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94415 = File.new().jinit_File_2(jcN94428, "java")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94408 = jcN94415.getPath_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var java = System.getProperty_2("allbinary.gd.preview.java", jcN94408)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94573 = File.new().jinit_File_2(self.home_pGDNativePreview, "work")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94566 = jcN94573.getPath_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94616 = GDNativePreview.library_1(self.home_pGDNativePreview)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94609 = jcN94616.getPath_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94658 = URL.new().jinit_URL_1(self.address_pGDNativePreview)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94651 = jcN94658.getPort_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94690 = self.home_pGDNativePreview.getPath_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var builder = ProcessBuilder.new().jinit_ProcessBuilder_1([java, "-Xmx2500m", "-Dallbinary.preview.parent=true", (J.jstrs("-Djava.io.tmpdir=") + J.jstrs(jcN94566)), "-jar", jcN94609, (J.jstr(jcN94651) + J.jstrs("")), jcN94690])
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94769 = File.new().jinit_File_2(self.home_pGDNativePreview, "templates")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94756 = File.new().jinit_File_2(jcN94769, "GDToolJavaLibraryM")
    if jexc_pending[0] and JThrowable.pending != null: return false
    builder.directory_1(jcN94756)
    if jexc_pending[0] and JThrowable.pending != null: return false
    builder.redirectErrorStream_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94857 = builder.start_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.process_pGDNativePreview = jcN94857
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94919 = self.process_pGDNativePreview.getInputStream_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN94906 = Output.new().jinit_Output_1(jcN94919)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var output = JThread.new().jinit_JThread_2(jcN94906, "GDPreviewOutput")
    if jexc_pending[0] and JThrowable.pending != null: return false
    output.setDaemon_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return false
    output.start_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var index = 0
        while ((index < GDNativePreview.TRIES)):
            JThread.sleep_1(GDNativePreview.TRY_MILLIS)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if isAnswering_0():
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    self.process_pGDNativePreview.destroy_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    JThrowable.jraise(IOException.new().jinit_IOException_1(self.address_pGDNativePreview))
    return false

func isAnswering_0():
    while true:
        request_1(GDNativePreview.STATUS)
        if jexc_pending[0] and JThrowable.pending != null: break
        return true
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IOException")):
        var notStarted = JThrowable.take()
        return false
    if jexc_pending[0] and JThrowable.pending != null: return false

func request_1(command):
    var jcN95407 = URL.new().jinit_URL_1((J.jstrs((J.jstrs(self.address_pGDNativePreview) + J.jstrs("preview/"))) + J.jstrs(command)))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var connection = jcN95407.openConnection_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    connection.setConnectTimeout_1(GDNativePreview.CONNECT_MILLIS)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    connection.setReadTimeout_1(GDNativePreview.READ_MILLIS)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jjrN95559 = 0
    var jrvN95559 = null
    while true:
        if (not J.jsame(connection.getResponseCode_0(), HttpURLConnection.HTTP_OK)) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN95676 = connection.getResponseCode_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            JThrowable.jraise(IOException.new().jinit_IOException_1((J.jstrs((J.jstrs(command) + J.jstrs(" "))) + J.jstr(jcN95676))))
            break
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var answer = StringBuilder.new().jinit_StringBuilder_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var input = connection.getInputStream_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        while true:
            var next = input.read_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            while ((next != J.jint(-1))):
                answer.append_1(J.jcharstr(J.jchar(next)))
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN95931 = input.read_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                next = jcN95931
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if true:
            var jfxN95798 = JThrowable.take() if jexc_pending[0] else null
            input.close_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            if jfxN95798 != null: JThrowable.jraise(jfxN95798)
        if jexc_pending[0] and JThrowable.pending != null: break
        jrvN95559 = J.d_toString_0(answer)
        if jexc_pending[0] and JThrowable.pending != null: break
        jjrN95559 = 1
        break
        break
    if true:
        var jfxN95562 = JThrowable.take() if jexc_pending[0] else null
        connection.disconnect_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jfxN95562 != null: JThrowable.jraise(jfxN95562)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jjrN95559 != 0: return jrvN95559

func open_0():
    var jcN96084 = System.getProperty_1("allbinary.test.blockExternalLaunch")
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.s_equals_1("true", jcN96084)) and not (jexc_pending[0] and JThrowable.pending != null):
        self.logUtil_pGDNativePreview.putF_3((J.jstrs("Blocked ") + J.jstrs(self.address_pGDNativePreview)), self, "open")
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN96198 = System.getProperty_2("os.name", "")
    if jexc_pending[0] and JThrowable.pending != null: return
    var system = J.s_toLowerCase_0(jcN96198)
    if jexc_pending[0] and JThrowable.pending != null: return
    var command = null
    if J.s_startsWith_1(system, "windows"):
        command = ["rundll32", "url.dll,FileProtocolHandler", self.address_pGDNativePreview]
    elif J.s_startsWith_1(system, "mac"):
        command = ["open", self.address_pGDNativePreview]
    else:
        command = ["xdg-open", self.address_pGDNativePreview]
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN96541 = ProcessBuilder.new().jinit_ProcessBuilder_1(command)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN96541.start_0()
    if jexc_pending[0] and JThrowable.pending != null: return
class Output extends JObject:
    const jinterfaces_Output = " Runnable "
    const jclassname_Output = "org.allbinary.game.canvas.Output"
    var input_pOutput = null
    
    func jfields_Output():
        return self
    
    func jinit_Output_1(input):
        super.jinit_JObject_0()
        self.jfields_Output()
        self.input_pOutput = input
        return self
    
    func run_0():
        var bytes = J.jnewarray(4096, 0)
        while true:
            while ((self.input_pOutput.read_1(bytes) >= 0)) and not (jexc_pending[0] and JThrowable.pending != null):
                pass
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IOException")):
            var closed = JThrowable.take()
            pass
        if jexc_pending[0] and JThrowable.pending != null: return

