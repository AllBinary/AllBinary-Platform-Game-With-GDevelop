// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/io/File.dart';
import 'package:allbinary/java/io/FileOutputStream.dart';
import 'package:allbinary/java/io/InputStream.dart';
import 'package:allbinary/java/net/HttpURLConnection.dart';
import 'package:allbinary/java/net/URL.dart';
import 'package:allbinary/java/net/URLEncoder.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPreview.dart';
import 'package:allbinary/org/allbinary/game/canvas/Process.dart';
import 'package:allbinary/org/allbinary/game/canvas/ProcessBuilder.dart';

class GDNativePreview extends GDPreview implements Runnable {
    static const String LOAD = "load?project=";
    static const String EDITED = "&game=";
    static const String STOP = "stop";
    static const String PROTOCOL = "\"protocol\":3";
    static const String ENCODING = "UTF-8";
    static const String STATUS = "status";
    static const String SHOW = "show";
    static const String OPEN = "open";
    static const int HELD_MILLIS = 500;
    static const int TRIES = 100;
    static const int TRY_MILLIS = 200;
    static const int CONNECT_MILLIS = 1000;
    static const int READ_MILLIS = 5000;
    late LogUtil logUtil;
    late Object lockObject;
    late File home;
    dynamic address;
    dynamic project;
    dynamic edited;
    dynamic shownEdited;
    bool isShown = false;
    int lastShow = 0;
    bool isRunning = false;
    late Process process;
    late String lastProject;

    // Java field initializers run after the base constructor
    void initFieldsGDNativePreview() {
    this.logUtil = LogUtil.getInstance();
    this.lockObject = Object();
    
    
    
    
    
    this.isShown = false;
    this.lastShow = 0;
    this.isRunning = false;
    
    this.lastProject = "";
    }
    

    static void installConfigured() {
        final String home = JSystem.getProperty("allbinary.gd.preview", "");
        if (home.length == 0 || !GDNativePreview.library(File(home)).isFile()) {
            return;
        }
        GDPreview.install(GDNativePreview(File(home), Integer.getInteger("allbinary.gd.preview.port", 8097)));
        GDPreview.getInstance().load("");
    }
    

    GDNativePreview(File home, int port) {
        this.initFieldsGDNativePreview();
        this.home = home.getAbsoluteFile();
        this.address = "http://127.0.0.1:" + jstr(port) + "/";
    }
    

    static File library(File home) {
        return File(File(home, "lib"), "preview.jar");
    }
    

    @override
    void load(dynamic path) {
        {
            this.project = path;
            this.edited = null;
            this.shownEdited = null;
            this.start();
        }
    }
    

    @override
    void show([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (identical(p0, jnone)) {
            this.show$0();
            return;
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<String>(p0) && jMatchesJavaReference<String>(p1)) {
            this.show$2(p0, p1);
            return;
        }
        throw JException('NoSuchMethodError', 'show');
    }

    @override
    void show$0() {
        {
            if (this.isHeld()) {
                return;
            }
            this.isShown = true;
            this.start();
        }
    }
    

    @override
    void show$2(covariant String path, dynamic text) {
        {
            if (this.isHeld()) {
                return;
            }
            final bool isSame = (text == null ? this.shownEdited == null : (text == this.shownEdited));
            if (!isSame) {
                this.project = path;
                this.edited = text;
                this.shownEdited = text;
            }
            this.isShown = true;
            this.start();
        }
    }
    

    bool isHeld() {
        final int time = JSystem.currentTimeMillis();
        final bool isHeld = time - this.lastShow < GDNativePreview.HELD_MILLIS;
        this.lastShow = time;
        return isHeld;
    }
    

    void start() {
        if (!this.isRunning) {
            this.isRunning = true;
            final Thread thread = Thread(this, "GDPreview");
            thread.setDaemon(true);
            thread.start();
        }
    }
    

    void run() async {
        while (true) {
            late String nextProject;
            late String nextEdited;
            bool isNextShown = false;
            {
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
                final bool isNew = this.connect();
                final dynamic path = (nextProject == null && isNew ? this.lastProject : nextProject);
                if (path != null && path.length > 0) {
                    this.lastProject = path;
                    final File file = File(path);
                    String command = jstr(GDNativePreview.LOAD) + jstr(URLEncoder.encode(file.getAbsoluteFile().getParent(), GDNativePreview.ENCODING));
                    if (nextEdited != null) {
                        command = jstr(command) + jstr(GDNativePreview.EDITED) + jstr(URLEncoder.encode(this.write(nextEdited).getPath(), GDNativePreview.ENCODING));
                    }
                    this.request(command);
                }
                if (isNextShown && !(this.request(GDNativePreview.SHOW) == GDNativePreview.OPEN)) {
                    this.open();
                }
            } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                {
                    final dynamic e = jcaught;
                this.logUtil.put("The preview server did not answer", this, "run", e);
                }
            }
        }
    }
    

    File write(dynamic text) {
        final File folder = File(File(this.home, "work"), "edited");
        folder.mkdirs();
        final File file = File(folder, "game.json");
        final FileOutputStream output = FileOutputStream(file);
        try {
            output.write(JString.getBytes(text, GDNativePreview.ENCODING));
        } finally {
            output.close();
        }
        return file;
    }
    

    bool connect() {
        if (this.isAnswering()) {
            if (JString.indexOf(this.request(GDNativePreview.STATUS), GDNativePreview.PROTOCOL) >= 0) {
                return false;
            }
            this.request(GDNativePreview.STOP);
            for (int index = 0; index < GDNativePreview.TRIES && this.isAnswering(); index = jint(index + 1)) {
                Thread.sleep(GDNativePreview.TRY_MILLIS);
            }
        }
        final String java = JSystem.getProperty("allbinary.gd.preview.java", File(File(JSystem.getProperty("java.home"), "bin"), "java").getPath());
        final ProcessBuilder builder = ProcessBuilder(<String?>[java, "-Xmx2500m", "-Dallbinary.preview.parent=true", "-Djava.io.tmpdir=" + jstr(File(this.home, "work").getPath()), "-jar", GDNativePreview.library(this.home).getPath(), jstr(URL(this.address).getPort()) + "", this.home.getPath()]);
        builder.directory(File(File(this.home, "templates"), "GDToolJavaLibraryM"));
        builder.redirectErrorStream(true);
        this.process = builder.start();
        final Thread output = Thread(Output(this.process.getInputStream()), "GDPreviewOutput");
        output.setDaemon(true);
        output.start();
        for (int index = 0; index < GDNativePreview.TRIES; index++) {
            Thread.sleep(GDNativePreview.TRY_MILLIS);
            if (this.isAnswering()) {
                return true;
            }
        }
        this.process.destroy();
        throw JException('IOException', this.address);
    }
    

    bool isAnswering() {
        try {
            this.request(GDNativePreview.STATUS);
            return true;
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            if (jIsException(jcaught, 'IOException')) {
                final dynamic notStarted = jcaught;
            return false;
            } else {
                rethrow;
            }
        }
    }
    

    String request(String command) {
        final HttpURLConnection connection = jJavaCast<HttpURLConnection>(URL(jstr(this.address) + "preview/" + jstr(command)).openConnection());
        connection.setConnectTimeout(GDNativePreview.CONNECT_MILLIS);
        connection.setReadTimeout(GDNativePreview.READ_MILLIS);
        try {
            if (connection.getResponseCode() != HttpURLConnection.HTTP_OK) {
                throw JException('IOException', jstr(command) + " " + jstr(connection.getResponseCode()));
            }
            final StringBuilder answer = StringBuilder();
            final InputStream input = connection.getInputStream();
            try {
                int next = input.read();
                while (next != -1) {
                    answer.appendChar(((next) & 0xFFFF));
                    next = input.read();
                }
            } finally {
                input.close();
            }
            return answer.toString();
        } finally {
            connection.disconnect();
        }
    }
    

    void open() {
        if (("true" == JSystem.getProperty("allbinary.test.blockExternalLaunch"))) {
            this.logUtil.putF("Blocked " + jstr(this.address), this, "open");
            return;
        }
        final String system = JSystem.getProperty("os.name", "").toLowerCase();
        late List<String?> command;
        if (system.startsWith("windows")) {
            command = <String?>["rundll32", "url.dll,FileProtocolHandler", this.address];
        } else if (system.startsWith("mac")) {
            command = <String?>["open", this.address];
        } else {
            command = <String?>["xdg-open", this.address];
        }
        ProcessBuilder(command).start();
    }
}

// A process waits when nobody reads what it prints. 
class Output implements Runnable {
    late InputStream input;

    // Java field initializers run after the base constructor
    void initFieldsOutput() {
        
    }
        

        Output(InputStream input) {
            this.initFieldsOutput();
            this.input = input;
        }
        

        void run() async {
            final List<int> bytes = jTagJavaArray('BYTE', List<int>.filled(4096, 0));
            try {
                while (this.input.read(bytes) >= 0) {
                }
            } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                if (jIsException(jcaught, 'IOException')) {
                    final dynamic closed = jcaught;
                } else {
                    rethrow;
                }
            }
        }
}

