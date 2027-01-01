// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDPreview" for GDPreview

class GDNativePreview is GDPreview {
  javaClassName { "org.allbinary.game.canvas.GDNativePreview" }

    static LOAD { "load?project=" }
    static EDITED { "&game=" }
    static STOP { "stop" }
    static PROTOCOL { "\"protocol\":3" }
    static ENCODING { "UTF-8" }
    static STATUS { "status" }
    static SHOW { "show" }
    static OPEN { "open" }
    static HELD_MILLIS { 500 }
    static TRIES { 100 }
    static TRY_MILLIS { 200 }
    static CONNECT_MILLIS { 1000 }
    static READ_MILLIS { 5000 }
  static service { GDPreview.service }
  static service=(v) { GDPreview.service = v }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  lockObject { _lockObject }
  lockObject=(value) { _lockObject = value }
  home { _home }
  home=(value) { _home = value }
  address { _address }
  address=(value) { _address = value }
  project { _project }
  project=(value) { _project = value }
  edited { _edited }
  edited=(value) { _edited = value }
  shownEdited { _shownEdited }
  shownEdited=(value) { _shownEdited = value }
  isShown { _isShown }
  isShown=(value) { _isShown = value }
  lastShow { _lastShow }
  lastShow=(value) { _lastShow = value }
  isRunning { _isRunning }
  isRunning=(value) { _isRunning = value }
  process { _process }
  process=(value) { _process = value }
  lastProject { _lastProject }
  lastProject=(value) { _lastProject = value }

  initZeroes_GDNativePreview() {
    _logUtil = null
    _lockObject = null
    _home = null
    _address = null
    _project = null
    _edited = null
    _shownEdited = null
    _isShown = false
    _lastShow = 0
    _isRunning = false
    _process = null
    _lastProject = null
  }
  initFields_GDNativePreview() {
        _logUtil = LogUtil.getInstance()
        _lockObject = JObject.new()
        
        
        
        
        
        
        
        
        
        _lastProject = ""
  }
    

    static installConfigured() {
        var home = JSystem.getProperty("allbinary.gd.preview", "")
        if (((JR.length(home) == 0) || !GDNativePreview.library(File.new(home)).isFile())) {
            return
        }
        GDPreview.install(GDNativePreview.new(File.new(home), JR.intValue(Integer.getInteger("allbinary.gd.preview.port", 8097))))
        GDPreview.getInstance().load("")
    }
    
    construct new(home, port) {
    initZeroes_GDNativePreview()
        super()
        initFields_GDNativePreview()
        _home = home.getAbsoluteFile()
        _address = JR.str("http://127.0.0.1:" + JR.str(port)) + "/"
    }
    

    static library(home) {
        return File.new(File.new(home, "lib"), "preview.jar")
    }
    

    load(path) {
        if (true) {
            _project = path
            _edited = null
            _shownEdited = null
            this.start()
        }
    }
    

    show() {
        if (true) {
            if (this.isHeld()) {
                return
            }
            _isShown = true
            this.start()
        }
    }
    

    show(path, text) {
        if (true) {
            if (this.isHeld()) {
                return
            }
            var isSame = ((text == null) ? (_shownEdited == null) : JR.objectEquals(text, _shownEdited))
            if (!isSame) {
                _project = path
                _edited = text
                _shownEdited = text
            }
            _isShown = true
            this.start()
        }
    }
    

    isHeld() {
        var time = JR.currentTimeMillis()
        var isHeld = (JR.i64(time - _lastShow) < GDNativePreview.HELD_MILLIS)
        _lastShow = time
        return isHeld
    }
    

    start() {
        if (!_isRunning) {
            _isRunning = true
            var thread = Thread.new(this, "GDPreview")
            thread.setDaemon(true)
            thread.start()
        }
    }
    

    run() {
        while (true) {
            var nextProject = null
            var nextEdited = null
            var isNextShown = false
            if (true) {
                nextProject = _project
                nextEdited = _edited
                isNextShown = _isShown
                _project = null
                _edited = null
                _isShown = false
                if (((nextProject == null) && !isNextShown)) {
                    _isRunning = false
                    return
                }
            }
            var jerror0 = Fiber.new {
                var isNew = this.connect()
                var path = (((nextProject == null) && isNew) ? _lastProject : nextProject)
                if (((path != null) && (JR.length(path) > 0))) {
                    _lastProject = path
                    var file = File.new(path)
                    var command = JR.str(GDNativePreview.LOAD) + JR.str(URLEncoder.encode(file.getAbsoluteFile().getParent(), GDNativePreview.ENCODING))
                    if ((nextEdited != null)) {
                        command = JR.str(JR.str(command) + JR.str(GDNativePreview.EDITED)) + JR.str(URLEncoder.encode(this.write(nextEdited).getPath(), GDNativePreview.ENCODING))
                    }
                    this.request(command)
                }
                if ((isNextShown && !JR.objectEquals(this.request(GDNativePreview.SHOW), GDNativePreview.OPEN))) {
                    this.open()
                }
            }.try()
            if (jerror0 != null) {
                var jcaught0 = JR.caught(jerror0)
                if (JR.isA(jcaught0, "Exception")) {
                    var e = jcaught0
                _logUtil.put("The preview server did not answer", this, "run", e)
                } else {
                    Fiber.abort(jcaught0)
                }
            }
        }
    }
    

    write(text) {
        var folder = File.new(File.new(_home, "work"), "edited")
        folder.mkdirs()
        var file = File.new(folder, "game.json")
        var output = FileOutputStream.new(file)
        var jerror1 = Fiber.new {
            output.write(JR.getBytes(text, GDNativePreview.ENCODING))
        }.try()
        if (true) {
            output.close()
        }
        if (jerror1 != null) Fiber.abort(jerror1)
        return file
    }
    

    connect() {
        if (this.isAnswering()) {
            if ((JR.indexOf(this.request(GDNativePreview.STATUS), GDNativePreview.PROTOCOL) >= 0)) {
                return false
            }
            this.request(GDNativePreview.STOP)
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!(((index < GDNativePreview.TRIES) && this.isAnswering()))) break
                Thread.sleep(GDNativePreview.TRY_MILLIS)
                }
            }
        }
        var java = JSystem.getProperty("allbinary.gd.preview.java", File.new(File.new(JSystem.getProperty("java.home"), "bin"), "java").getPath())
        var builder = ProcessBuilder.new([java, "-Xmx2500m", "-Dallbinary.preview.parent=true", "-Djava.io.tmpdir=" + JR.str(File.new(_home, "work").getPath()), "-jar", GDNativePreview.library(_home).getPath(), JR.str(URL.new(_address).getPort()) + "", _home.getPath()])
        builder.directory(File.new(File.new(_home, "templates"), "GDToolJavaLibraryM"))
        builder.redirectErrorStream(true)
        _process = builder.start()
        var output = Thread.new(GDNativePreview_Output.new(_process.getInputStream()), "GDPreviewOutput")
        output.setDaemon(true)
        output.start()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < GDNativePreview.TRIES))) break
            Thread.sleep(GDNativePreview.TRY_MILLIS)
            if (this.isAnswering()) {
                return true
            }
            }
        }
        _process.destroy()
        Fiber.abort(JR.exception("IOException", _address))
    }
    

    isAnswering() {
        var jerror2 = Fiber.new {
            this.request(GDNativePreview.STATUS)
            return JR.methodReturn(true)
        }.try()
        if (jerror2 != null && !JR.isMethodReturn(jerror2)) {
            var jcaught2 = JR.caught(jerror2)
            if (JR.isA(jcaught2, "IOException")) {
                var notStarted = jcaught2
            return false
            } else {
                Fiber.abort(jcaught2)
            }
        }
        if (JR.isMethodReturn(jerror2)) return jerror2.value
    }
    

    request(command) {
        var connection = URL.new(JR.str(JR.str(_address) + "preview/") + JR.str(command)).openConnection()
        connection.setConnectTimeout(GDNativePreview.CONNECT_MILLIS)
        connection.setReadTimeout(GDNativePreview.READ_MILLIS)
        var jerror3 = Fiber.new {
            if ((connection.getResponseCode() != HttpURLConnection.HTTP_OK)) {
                Fiber.abort(JR.exception("IOException", JR.str(JR.str(command) + " ") + JR.str(connection.getResponseCode())))
            }
            var answer = StringBuilder.new()
            var input = connection.getInputStream()
            var jerror4 = Fiber.new {
                var next = input.read()
                while ((next != -1)) {
                    answer.append(JR.chr(JR.char(next)))
                    next = input.read()
                }
            }.try()
            if (true) {
                input.close()
            }
            if (jerror4 != null) Fiber.abort(jerror4)
            return JR.methodReturn(JR.objectString(answer))
        }.try()
        if (true) {
            connection.disconnect()
        }
        if (jerror3 != null && !JR.isMethodReturn(jerror3)) Fiber.abort(jerror3)
        if (JR.isMethodReturn(jerror3)) return jerror3.value
    }
    

    open() {
        if (JR.objectEquals("true", JSystem.getProperty("allbinary.test.blockExternalLaunch"))) {
            _logUtil.putF("Blocked " + JR.str(_address), this, "open")
            return
        }
        var system = JR.toLowerCase(JSystem.getProperty("os.name", ""))
        var command = null
        if (system.startsWith("windows")) {
            command = ["rundll32", "url.dll,FileProtocolHandler", _address]
        } else if (system.startsWith("mac")) {
            command = ["open", _address]
        } else {
            command = ["xdg-open", _address]
        }
        ProcessBuilder.new(command).start()
    }
}

import "../../../../java/io/File" for File
import "../../../../java/io/FileOutputStream" for FileOutputStream
import "../../../../java/io/IOException" for IOException
import "../../../../java/net/HttpURLConnection" for HttpURLConnection
import "../../../../java/net/URL" for URL
import "../../../../java/net/URLEncoder" for URLEncoder
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../java/lang/System" for JSystem
import "../../../../java/lang/Integer" for Integer
import "../../../../java/lang/Thread" for Thread
import "../../../../java/lang/StringBuilder" for StringBuilder
import "./ProcessBuilder" for ProcessBuilder

// A process waits when nobody reads what it prints. 
class GDNativePreview_Output is JObject {
  javaClassName { "org.allbinary.game.canvas.GDNativePreview_Output" }

  input { _input }
  input=(value) { _input = value }

  initZeroes_GDNativePreview_Output() {
    _input = null
  }
  initFields_GDNativePreview_Output() {
            
  }
        
        construct new(input) {
    initZeroes_GDNativePreview_Output()
        super()
        initFields_GDNativePreview_Output()
            _input = input
        }
        

        run() {
            var bytes = List.filled(4096, 0)
            var jerror5 = Fiber.new {
                while ((_input.read(bytes) >= 0)) {
                }
            }.try()
            if (jerror5 != null) {
                var jcaught5 = JR.caught(jerror5)
                if (JR.isA(jcaught5, "IOException")) {
                    var closed = jcaught5
                } else {
                    Fiber.abort(jcaught5)
                }
            }
        }
}

