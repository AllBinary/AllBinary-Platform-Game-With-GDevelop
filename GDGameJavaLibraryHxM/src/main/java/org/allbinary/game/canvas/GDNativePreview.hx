// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.io.File;
import jre.io.FileOutputStream;
import jre.io.IOException;
import jre.io.InputStream;
import jre.net.HttpURLConnection;
import jre.net.URL;
import jre.net.URLEncoder;
import org.allbinary.logic.communication.log.LogUtil;

@:allow(org.allbinary.game.canvas) class GDNativePreview extends GDPreview implements Runnable {
    private static final LOAD : String = "load?project=";
    private static final EDITED : String = "&game=";
    private static final STOP : String = "stop";
    private static final PROTOCOL : String = "\"protocol\":3";
    private static final ENCODING : String = "UTF-8";
    private static final STATUS : String = "status";
    private static final SHOW : String = "show";
    private static final OPEN : String = "open";
    private static final HELD_MILLIS : Int = 500;
    private static final TRIES : Int = 100;
    private static final TRY_MILLIS : Int = 200;
    private static final CONNECT_MILLIS : Int = 1000;
    private static final READ_MILLIS : Int = 5000;
    private final logUtil : LogUtil;
    private final lockObject : Any;
    private final home : File;
    private final address : String;
    private var project : String = null;
    private var edited : String = null;
    private var shownEdited : String = null;
    private var isShown : Bool = false;
    private var lastShow : haxe.Int64 = haxe.Int64.ofInt(0);
    private var isRunning : Bool = false;
    private var process : Process = null;
    private var lastProject : String;
    public static function installConfigured() : Void {
        final home : String = System.getProperty("allbinary.gd.preview", "");
        if (home.length == 0 || !GDNativePreview.library(new File(home)).isFile()) {
            return;
        }
        GDPreview.install(new GDNativePreview(new File(home), jre.lang.JavaObject.intValue(Integer.getInteger("allbinary.gd.preview.port", 8097))));
        GDPreview.getInstance().load("");
    }

    public function new(home : File, port : Int) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.lockObject = {};
        this.lastProject = "";
        this.home = home.getAbsoluteFile();
        this.address = "http://127.0.0.1:" + port + "/";
    }

    private static function library(home : File) : File {
        return new File(new File(home, "lib"), "preview.jar");
    }

    public override function load(path : String) : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN67312 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN67312 { ::jre::lang::JavaMonitor lock; ~JScopeN67312() { lock->leave(); } } jscopeN67312{ {0} }', jmonitorN67312);
        #end
            this.project = path;
            this.edited = null;
            this.shownEdited = null;
            this.start();
        }
    }

    public override function show(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            this.show_();
            return null;
        }
        if (args.length == 2) {
            this.show_String_String(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: show");
    }

    public function show_() : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN67490 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN67490 { ::jre::lang::JavaMonitor lock; ~JScopeN67490() { lock->leave(); } } jscopeN67490{ {0} }', jmonitorN67490);
        #end
            if (this.isHeld()) {
                return;
            }
            this.isShown = true;
            this.start();
        }
    }

    public function show_String_String(path : String, text : String) : Void {
        {
        #if (cpp && allbinary_swt)
        var jmonitorN67612 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN67612 { ::jre::lang::JavaMonitor lock; ~JScopeN67612() { lock->leave(); } } jscopeN67612{ {0} }', jmonitorN67612);
        #end
            if (this.isHeld()) {
                return;
            }
            final isSame : Bool = (text == null ? jre.lang.JavaNumber.promoted(this.shownEdited == null) : (text == this.shownEdited));
            if (!isSame) {
                this.project = path;
                this.edited = text;
                this.shownEdited = text;
            }
            this.isShown = true;
            this.start();
        }
    }

    private function isHeld() : Bool {
        final time : haxe.Int64 = haxe.Int64.fromFloat(Date.now().getTime());
        final isHeld : Bool = time - this.lastShow < GDNativePreview.HELD_MILLIS;
        this.lastShow = time;
        return isHeld;
    }

    private function start() : Void {
        if (!this.isRunning) {
            this.isRunning = true;
            final thread : Thread = new Thread(this, "GDPreview");
            thread.setDaemon(true);
            thread.start();
        }
    }

    public function run() : Void {
        while (true) {
            var nextProject : String = null;
            var nextEdited : String = null;
            var isNextShown : Bool = false;
            {
        #if (cpp && allbinary_swt)
        var jmonitorN68464 = jre.lang.JavaMonitor.enter(this.lockObject);
        untyped __cpp__('struct JScopeN68464 { ::jre::lang::JavaMonitor lock; ~JScopeN68464() { lock->leave(); } } jscopeN68464{ {0} }', jmonitorN68464);
        #end
                nextProject = this.project;
                nextEdited = this.edited;
                isNextShown = this.isShown;
                this.project = null;
                this.edited = null;
                this.isShown = false;
                if (nextProject == null && !isNextShown) {
                    this.isRunning = false;
                    return;
                }
            }
            try {
                final isNew : Bool = this.connect();
                final path : String = (nextProject == null && isNew ? this.lastProject : nextProject);
                if (path != null && path.length > 0) {
                    this.lastProject = path;
                    final file : File = new File(path);
                    var command : String = GDNativePreview.LOAD + URLEncoder.encode(file.getAbsoluteFile().getParent(), GDNativePreview.ENCODING);
                    if (nextEdited != null) {
                        command = command + jre.lang.JavaField.text(GDNativePreview.EDITED) + URLEncoder.encode(this.write(nextEdited).getPath(), GDNativePreview.ENCODING);
                    }
                    this.request(command);
                }
                if (isNextShown && !jre.lang.JavaObject.equals(this.request(GDNativePreview.SHOW), GDNativePreview.OPEN)) {
                    this.open();
                }
            } catch (e : haxe.Exception) {
                this.logUtil.put("The preview server did not answer", this, "run", e);
            }
        }
    }

    // throws IOException
    private function write(text : String) : File {
        final folder : File = new File(new File(this.home, "work"), "edited");
        folder.mkdirs();
        final file : File = new File(folder, "game.json");
        final output : FileOutputStream = new FileOutputStream(file);
        var jfin_N69705 : Int = 0; var jfinExc_N69705 : Dynamic = null;
        do {
            try {
            {
            output.write(jre.lang.JavaString.getBytes(text, GDNativePreview.ENCODING));
        }
            } catch (jfinx_N69705 : Dynamic) { jfin_N69705 = 1; jfinExc_N69705 = jfinx_N69705; }
        } while (false);
        {
            output.close();
        }
        if (jfin_N69705 == 1) throw jfinExc_N69705;
        return file;
    }

    // throws Exception
    private function connect() : Bool {
        if (this.isAnswering()) {
            if (jre.lang.JavaNumber.promoted(this.request(GDNativePreview.STATUS).indexOf(GDNativePreview.PROTOCOL) >= 0)) {
                return false;
            }
            this.request(GDNativePreview.STOP);
            {
                var index : Int = 0;
                while (index < GDNativePreview.TRIES && this.isAnswering()) {
                Sys.sleep(haxe.Int64.toInt(GDNativePreview.TRY_MILLIS) / 1000);
                    index++;
                }
            }
        }
        final java : String = System.getProperty("allbinary.gd.preview.java", new File(new File(System.getProperty("java.home"), "bin"), "java").getPath());
        final builder : ProcessBuilder = new ProcessBuilder(haxe.ds.Vector.fromArrayCopy(([java, "-Xmx2500m", "-Dallbinary.preview.parent=true", "-Djava.io.tmpdir=" + new File(this.home, "work").getPath(), "-jar", GDNativePreview.library(this.home).getPath(), new URL(this.address).getPort() + "", this.home.getPath()] : Array<String>)));
        builder.directory(new File(new File(this.home, "templates"), "GDToolJavaLibraryM"));
        builder.redirectErrorStream(true);
        this.process = builder.start();
        final output : Thread = new Thread(new GDNativePreview_Output(this.process.getInputStream()), "GDPreviewOutput");
        output.setDaemon(true);
        output.start();
        for (index in 0...GDNativePreview.TRIES) {
            Sys.sleep(haxe.Int64.toInt(GDNativePreview.TRY_MILLIS) / 1000);
            if (this.isAnswering()) {
                return true;
            }
        }
        this.process.destroy();
        throw new IOException(this.address);
    }

    private function isAnswering() : Bool {
        try {
            this.request(GDNativePreview.STATUS);
            return true;
        } catch (notStarted : IOException) {
            return false;
        }
    }

    // throws IOException
    private function request(command : String) : String {
        final connection : HttpURLConnection = (cast new URL(this.address + "preview/" + command).openConnection() : HttpURLConnection);
        connection.setConnectTimeout(GDNativePreview.CONNECT_MILLIS);
        connection.setReadTimeout(GDNativePreview.READ_MILLIS);
        var jfin_N71353 : Int = 0; var jfinExc_N71353 : Dynamic = null; var jfinRet_N71353 : Null<String> = null;
        do {
            try {
            {
            if (connection.getResponseCode() != HttpURLConnection.HTTP_OK) {
                throw new IOException(command + " " + connection.getResponseCode());
            }
            final answer : jre.lang.StringBuilder = new jre.lang.StringBuilder();
            final input : InputStream = connection.getInputStream();
            var jfin_N71589 : Int = 0; var jfinExc_N71589 : Dynamic = null;
            do {
                try {
                {
                var next : Int = input.read();
                while (next != -1) {
                    answer.appendChar(((next) & 0xFFFF));
                    next = input.read();
                }
            }
                } catch (jfinx_N71589 : Dynamic) { jfin_N71589 = 1; jfinExc_N71589 = jfinx_N71589; }
            } while (false);
            {
                input.close();
            }
            if (jfin_N71589 == 1) throw jfinExc_N71589;
            { jfinRet_N71353 = Std.string(answer); jfin_N71353 = 2; break; }
        }
            } catch (jfinx_N71353 : Dynamic) { jfin_N71353 = 1; jfinExc_N71353 = jfinx_N71353; }
        } while (false);
        {
            connection.disconnect();
        }
        if (jfin_N71353 == 1) throw jfinExc_N71353;
        return jfinRet_N71353;
    }

    // throws IOException
    private function open() : Void {
        if (("true" == System.getProperty("allbinary.test.blockExternalLaunch"))) {
            this.logUtil.putF("Blocked " + this.address, this, "open");
            return;
        }
        final system : String = System.getProperty("os.name", "").toLowerCase();
        var command : haxe.ds.Vector<String> = null;
        if (StringTools.startsWith(system, "windows")) {
            command = haxe.ds.Vector.fromArrayCopy((["rundll32", "url.dll,FileProtocolHandler", this.address] : Array<String>));
        } else if (StringTools.startsWith(system, "mac")) {
            command = haxe.ds.Vector.fromArrayCopy((["open", this.address] : Array<String>));
        } else {
            command = haxe.ds.Vector.fromArrayCopy((["xdg-open", this.address] : Array<String>));
        }
        new ProcessBuilder(command).start();
    }

}

