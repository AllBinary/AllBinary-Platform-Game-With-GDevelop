
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.io.File
import java.io.FileOutputStream
import java.net.HttpURLConnection
import java.io.IOException
import java.io.InputStream
import org.allbinary.logic.communication.log.LogUtil
import java.net.URL
import java.net.URLEncoder

open class GDNativePreview : GDPreview, Runnable {
    companion object {
        private val LOAD: String = "load?project="

        private val EDITED: String = "&game="

        private val STOP: String = "stop"

        private val PROTOCOL: String = "\"protocol\":3"

        private val ENCODING: String = "UTF-8"

        private val STATUS: String = "status"

        private val SHOW: String = "show"

        private val OPEN: String = "open"

        private val HELD_MILLIS: Int = 500

        private val TRIES: Int = 100

        private val TRY_MILLIS: Int = 200

        private val CONNECT_MILLIS: Int = 1000

        private val READ_MILLIS: Int = 5000

        fun installConfigured() {
            val home: String? = System.getProperty("allbinary.gd.preview", "")
            if (home!!.length == 0 || !GDNativePreview.library(File(home))!!.isFile()) {
                return
            }
            GDPreview.install(GDNativePreview(File(home), java.lang.Integer.getInteger("allbinary.gd.preview.port", 8097)!!))
            GDPreview.getInstance()!!.load("")
        }

        private fun library(home: File?): File? {
            return File(File(home, "lib"), "preview.jar")
        }

    }

    private val logUtil: LogUtil? = LogUtil.getInstance()

    private val lockObject: Any = java.lang.Object()

    private var home: File? = null

    private var address: String? = null

    private var project: String? = null

    private var edited: String? = null

    private var shownEdited: String? = null

    private var isShown: Boolean = false

    private var lastShow: Long = 0L

    private var isRunning: Boolean = false

    private var process: Process? = null

    private var lastProject: String? = ""

    constructor(home: File?, port: Int) : super() {
        this.home = home!!.getAbsoluteFile()
        this.address = "http://127.0.0.1:" + port + "/"
    }

    public override fun load(path: String?) {
        kotlin.synchronized(this.lockObject) {
            this.project = path
            this.edited = null
            this.shownEdited = null
            this.start()
        }
    }

    public override fun show() {
        kotlin.synchronized(this.lockObject) {
            if (this.isHeld()) {
                return
            }
            this.isShown = true
            this.start()
        }
    }

    public override fun show(path: String?, text: String?) {
        kotlin.synchronized(this.lockObject) {
            if (this.isHeld()) {
                return
            }
            val isSame: Boolean = if (text == null) this.shownEdited == null else text!!.equals(this.shownEdited)
            if (!isSame) {
                this.project = path
                this.edited = text
                this.shownEdited = text
            }
            this.isShown = true
            this.start()
        }
    }

    private fun isHeld(): Boolean {
        val time: Long = System.currentTimeMillis()
        val isHeld: Boolean = time - this.lastShow < GDNativePreview.HELD_MILLIS.toLong()
        this.lastShow = time
        return isHeld
    }

    private fun start() {
        if (!this.isRunning) {
            this.isRunning = true
            val thread: Thread = Thread(this, "GDPreview")
            thread.setDaemon(true)
            thread.start()
        }
    }

    public override fun run() {
        while (true) {
            var nextProject: String? = null
            var nextEdited: String? = null
            var isNextShown: Boolean = false
            kotlin.synchronized(this.lockObject) {
                nextProject = this.project
                nextEdited = this.edited
                isNextShown = this.isShown
                this.project = null
                this.edited = null
                this.isShown = false
                if (nextProject == null && !isNextShown) {
                    this.isRunning = false
                    return
                }
            }
            try {
                val isNew: Boolean = this.connect()
                val path: String? = if (nextProject == null && isNew) this.lastProject else nextProject
                if (path != null && path!!.length > 0) {
                    this.lastProject = path
                    val file: File = File(path)
                    var command: String? = GDNativePreview.LOAD + URLEncoder.encode(file.getAbsoluteFile()!!.getParent(), GDNativePreview.ENCODING)
                    if (nextEdited != null) {
                        command = command + GDNativePreview.EDITED + URLEncoder.encode(this.write(nextEdited)!!.getPath(), GDNativePreview.ENCODING)
                    }
                    this.request(command)
                }
                if (isNextShown && !this.request(GDNativePreview.SHOW)!!.equals(GDNativePreview.OPEN)) {
                    this.open()
                }
            } catch (e: Exception) {
                this.logUtil!!.put("The preview server did not answer", this, "run", e)
            }
        }
    }

    private fun write(text: String?): File? {
        val folder: File = File(File(this.home, "work"), "edited")
        folder.mkdirs()
        val file: File = File(folder, "game.json")
        val output: FileOutputStream = FileOutputStream(file)
        try {
            output.write((text!! as java.lang.String).getBytes(GDNativePreview.ENCODING))
        } finally {
            output.close()
        }
        return file
    }

    private fun connect(): Boolean {
        if (this.isAnswering()) {
            if (this.request(GDNativePreview.STATUS)!!.indexOf(GDNativePreview.PROTOCOL) >= 0) {
                return false
            }
            this.request(GDNativePreview.STOP)
            var index: Int = 0
            while (index < GDNativePreview.TRIES && this.isAnswering()) {
                Thread.sleep(GDNativePreview.TRY_MILLIS.toLong())
                index++
            }
        }
        val java: String? = System.getProperty("allbinary.gd.preview.java", File(File(System.getProperty("java.home"), "bin"), "java").getPath())
        val builder: ProcessBuilder = ProcessBuilder(*arrayOf<String?>(java, "-Xmx2500m", "-Dallbinary.preview.parent=true", "-Djava.io.tmpdir=" + File(this.home, "work").getPath(), "-jar", GDNativePreview.library(this.home)!!.getPath(), "" + URL(this.address).getPort() + "", this.home!!.getPath()))
        builder.directory(File(File(this.home, "templates"), "GDToolJavaLibraryM"))
        builder.redirectErrorStream(true)
        this.process = builder.start()
        val output: Thread = Thread(GDNativePreview.Output(this.process!!.getInputStream()), "GDPreviewOutput")
        output.setDaemon(true)
        output.start()
        var index_1: Int = 0
        while (index_1 < GDNativePreview.TRIES) {
            Thread.sleep(GDNativePreview.TRY_MILLIS.toLong())
            if (this.isAnswering()) {
                return true
            }
            index_1++
        }
        this.process!!.destroy()
        throw IOException(this.address)
    }

    private fun isAnswering(): Boolean {
        try {
            this.request(GDNativePreview.STATUS)
            return true
        } catch (notStarted: IOException) {
            return false
        }
        throw IllegalStateException()
    }

    private fun request(command: String?): String? {
        val connection: HttpURLConnection? = URL(this.address + "preview/" + command).openConnection() as HttpURLConnection?
        connection!!.setConnectTimeout(GDNativePreview.CONNECT_MILLIS)
        connection!!.setReadTimeout(GDNativePreview.READ_MILLIS)
        try {
            if (connection!!.getResponseCode() != HttpURLConnection.HTTP_OK) {
                throw IOException(command + " " + connection!!.getResponseCode())
            }
            val answer: StringBuilder = StringBuilder()
            val input: InputStream? = connection!!.getInputStream()
            try {
                var next: Int = input!!.read()
                while (next != -1) {
                    answer.append(next.toChar())
                    next = input!!.read()
                }
            } finally {
                input!!.close()
            }
            return answer.toString()
        } finally {
            connection!!.disconnect()
        }
        throw IllegalStateException()
    }

    private fun open() {
        if ("true".equals(System.getProperty("allbinary.test.blockExternalLaunch"))) {
            this.logUtil!!.putF("Blocked " + this.address, this, "open")
            return
        }
        val system: String = (System.getProperty("os.name", "")!! as java.lang.String).toLowerCase()
        var command: Array<String?>? = null
        if (system.startsWith("windows")) {
            command = arrayOf<String?>("rundll32", "url.dll,FileProtocolHandler", this.address)
        } else if (system.startsWith("mac")) {
            command = arrayOf<String?>("open", this.address)
        } else {
            command = arrayOf<String?>("xdg-open", this.address)
        }
        ProcessBuilder(*command!!).start()
    }

    open class Output : java.lang.Object, Runnable {
        private var input: InputStream? = null

        internal constructor(input: InputStream?) : super() {
            this.input = input
        }

        public override fun run() {
            val bytes: ByteArray = ByteArray(4096)
            try {
                while (this.input!!.read(bytes) >= 0) {
                }
            } catch (closed: IOException) {
            }
        }

    }

}


