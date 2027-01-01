/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.io.File
import _root_.java.io.FileOutputStream
import _root_.java.io.IOException
import _root_.java.io.InputStream
import _root_.java.net.HttpURLConnection
import _root_.java.net.URL
import _root_.java.net.URLEncoder
import _root_.org.allbinary.logic.communication.log.LogUtil

/**  * Native host opt-in. The preview server is a process of its own that stays ready between two previews, so the editor  * does not wait for it. It is in the folder allbinary.gd.preview, that has lib, runtime, templates, types, tsc and work.  */
final class GDNativePreview(param_home : File, param_port : Int) extends GDPreview with Runnable {
    import _root_.org.allbinary.game.canvas.GDNativePreview.{*}

    private val logUtil : LogUtil = LogUtil.getInstance()

    private val lockObject : Object = new Object()

    private var home : File = scala.compiletime.uninitialized

    private var address : String = scala.compiletime.uninitialized

    private var project : String = scala.compiletime.uninitialized

    //What the server shows when it is not in the file of the project
    private var edited : String = scala.compiletime.uninitialized

    private var shownEdited : String = scala.compiletime.uninitialized

    private var isShown : Boolean = scala.compiletime.uninitialized

    private var lastShow : Long = scala.compiletime.uninitialized

    private var isRunning : Boolean = scala.compiletime.uninitialized

    //The server ends with the input it has from this process
    private var process : Process = scala.compiletime.uninitialized

    //A server that has to start again needs the project again
    private var lastProject : String = ""

    //Constructor
    {
        val home : File = param_home
        val port : Int = param_port
        this.home = home.getAbsoluteFile()
        this.address = ("http://127.0.0.1:" + port) + "/"
    }

    /** An empty path only starts the server. */
    override def load(path : String) : Unit = {
        this.lockObject.synchronized {
            this.project = path
            this.edited = null
            this.shownEdited = null
            this.start()
        }
    }

    override def show() : Unit = {
        this.lockObject.synchronized {
            if (this.isHeld()) {
                return
            }
            this.isShown = true
            this.start()
        }
    }

    override def show(path : String, text : String) : Unit = {
        this.lockObject.synchronized {
            if (this.isHeld()) {
                return
            }
            val isSame : Boolean = (if (text == null) this.shownEdited == null else text.equals(this.shownEdited))
            if (!isSame) {
                this.project = path
                this.edited = text
                this.shownEdited = text
            }
            this.isShown = true
            this.start()
        }
    }

    private def isHeld() : Boolean = {
        val time : Long = System.currentTimeMillis()
        val isHeld : Boolean = (time - this.lastShow) < GDNativePreview.HELD_MILLIS
        this.lastShow = time
        return isHeld
    }

    private def start() : Unit = {
        if (!this.isRunning) {
            this.isRunning = true
            val thread : Thread = new Thread(this, "GDPreview")
            thread.setDaemon(true)
            thread.start()
        }
    }

    def run() : Unit = {

        {
            while (true) {
                var nextProject : String = null
                var nextEdited : String = null
                var isNextShown : Boolean = false
                this.lockObject.synchronized {
                    nextProject = this.project
                    nextEdited = this.edited
                    isNextShown = this.isShown
                    this.project = null
                    this.edited = null
                    this.isShown = false
                    if ((nextProject == null) && !isNextShown) {
                        this.isRunning = false
                        return
                    }
                }
                try {
                    val isNew : Boolean = this.connect()
                    val path : String = (if ((nextProject == null) && isNew) this.lastProject else nextProject)
                    if ((path != null) && (path.length() > 0)) {
                        this.lastProject = path
                        val file : File = new File(path)
                        var command : String = GDNativePreview.LOAD + URLEncoder.encode(file.getAbsoluteFile().getParent(), GDNativePreview.ENCODING)
                        if (nextEdited != null) {
                            command = (command + GDNativePreview.EDITED) + URLEncoder.encode(this.write(nextEdited).getPath(), GDNativePreview.ENCODING)
                        }
                        this.request(command)
                    }
                    if (isNextShown && !this.request(GDNativePreview.SHOW).equals(GDNativePreview.OPEN)) {
                        this.open()
                    }
                } catch {
                    case e : Exception => {
                        this.logUtil.put("The preview server did not answer", this, "run", e)
                    }
                }
            }
        }
    }

    /** The file of the project stays as it is. */
    private def write(text : String) : File = {
        val folder : File = new File(new File(this.home, "work"), "edited")
        folder.mkdirs()
        val file : File = new File(folder, "game.json")
        val output : FileOutputStream = new FileOutputStream(file)
        try {
            output.write(text.getBytes(GDNativePreview.ENCODING))
        } finally {
            output.close()
        }
        return file
    }

    /** Returns whether the server is a new one. */
    private def connect() : Boolean = {
        if (this.isAnswering()) {
            if (this.request(GDNativePreview.STATUS).indexOf(GDNativePreview.PROTOCOL) >= 0) {
                return false
            }
            this.request(GDNativePreview.STOP)

            {
                var index : Int = 0
                while ((index < GDNativePreview.TRIES) && this.isAnswering()) {
                    Thread.sleep(GDNativePreview.TRY_MILLIS)
                    index += 1
                }
            }
        }
        val java : String = System.getProperty("allbinary.gd.preview.java", new File(new File(System.getProperty("java.home"), "bin"), "java").getPath())
        val builder : ProcessBuilder = new ProcessBuilder(Array[String](java, "-Xmx2500m", "-Dallbinary.preview.parent=true", "-Djava.io.tmpdir=" + new File(this.home, "work").getPath(), "-jar", GDNativePreview.library(this.home).getPath(), String.valueOf(new URL(this.address).getPort()) + "", this.home.getPath())*)
        //The templates have paths from here
        builder.directory(new File(new File(this.home, "templates"), "GDToolJavaLibraryM"))
        builder.redirectErrorStream(true)
        this.process = builder.start()
        val output : Thread = new Thread(new Output(this.process.getInputStream()), "GDPreviewOutput")
        output.setDaemon(true)
        output.start()

        {
            var index : Int = 0
            while (index < GDNativePreview.TRIES) {
                Thread.sleep(GDNativePreview.TRY_MILLIS)
                if (this.isAnswering()) {
                    return true
                }
                index += 1
            }
        }
        this.process.destroy()
        throw new IOException(this.address)
    }

    private def isAnswering() : Boolean = {
        try {
            this.request(GDNativePreview.STATUS)
            return true
        } catch {
            case notStarted : IOException => {
                return false
            }
        }
        throw new IllegalStateException()
    }

    private def request(command : String) : String = {
        val connection : HttpURLConnection = new URL((this.address + "preview/") + command).openConnection().asInstanceOf[HttpURLConnection]
        connection.setConnectTimeout(GDNativePreview.CONNECT_MILLIS)
        connection.setReadTimeout(GDNativePreview.READ_MILLIS)
        try {
            if (connection.getResponseCode() != HttpURLConnection.HTTP_OK) {
                throw new IOException((command + " ") + connection.getResponseCode())
            }
            val answer : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder()
            val input : InputStream = connection.getInputStream()
            try {
                var next : Int = input.read()

                {
                    while (next != -1) {
                        answer.append(next.toChar)
                        next = input.read()
                    }
                }
            } finally {
                input.close()
            }
            return answer.toString()
        } finally {
            connection.disconnect()
        }
        throw new IllegalStateException()
    }

    private def open() : Unit = {
        if ("true".equals(System.getProperty("allbinary.test.blockExternalLaunch"))) {
            this.logUtil.putF("Blocked " + this.address, this, "open")
            return
        }
        val system : String = System.getProperty("os.name", "").toLowerCase()
        var command : Array[String] = null
        if (system.startsWith("windows")) {
            command = Array[String]("rundll32", "url.dll,FileProtocolHandler", this.address)
        } else if (system.startsWith("mac")) {
            command = Array[String]("open", this.address)
        } else {
            command = Array[String]("xdg-open", this.address)
        }
        new ProcessBuilder(command*).start()
    }

}

object GDNativePreview {
    export GDPreview.{*}
    private val LOAD : String = "load?project="

    private val EDITED : String = "&game="

    private val STOP : String = "stop"

    //A server of an older editor that still runs cannot do what this one needs
    private val PROTOCOL : String = "\"protocol\":3"

    private val ENCODING : String = "UTF-8"

    private val STATUS : String = "status"

    private val SHOW : String = "show"

    private val OPEN : String = "open"

    //A held button asks again for each frame
    private val HELD_MILLIS : Int = 500

    private val TRIES : Int = 100

    private val TRY_MILLIS : Int = 200

    private val CONNECT_MILLIS : Int = 1000

    private val READ_MILLIS : Int = 5000

    def installConfigured() : Unit = {
        val home : String = System.getProperty("allbinary.gd.preview", "")
        if ((home.length() == 0) || !GDNativePreview.library(new File(home)).isFile()) {
            return
        }
        GDPreview.install(new GDNativePreview(new File(home), Integer.getInteger("allbinary.gd.preview.port", 8097).intValue()))
        GDPreview.getInstance().load("")
    }

    private def library(home : File) : File = {
        return new File(new File(home, "lib"), "preview.jar")
    }

    /** A process waits when nobody reads what it prints. */
    final class Output private[GDNativePreview](param_input : InputStream) extends Runnable {

        private[GDNativePreview] var input : InputStream = scala.compiletime.uninitialized

        //Constructor
        {
            val input : InputStream = param_input
            this.input = input
        }

        def run() : Unit = {
            val bytes : Array[Byte] = new Array[Byte](4096)
            try {

                {
                    while (this.input.read(bytes) >= 0) {
                    }
                }
            } catch {
                case closed : IOException => {
                }
            }
        }

    }

}


