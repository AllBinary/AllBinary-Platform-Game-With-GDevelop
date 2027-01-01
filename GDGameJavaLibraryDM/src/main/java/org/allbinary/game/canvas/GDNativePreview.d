// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDNativePreview;

import jall;
static import java_io_File;
static import java_io_FileOutputStream;
static import java_io_IOException;
static import java_io_InputStream;
static import java_net_HttpURLConnection;
static import java_net_URL;
static import java_net_URLEncoder;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_canvas_GDPreview;

final class GDNativePreview : org_allbinary_game_canvas_GDPreview.GDPreview, Runnable
{
    alias File = java_io_File.File;
    alias FileOutputStream = java_io_FileOutputStream.FileOutputStream;
    alias JIOException = java_io_IOException.JIOException;
    alias InputStream = java_io_InputStream.InputStream;
    alias HttpURLConnection = java_net_HttpURLConnection.HttpURLConnection;
    alias URL = java_net_URL.URL;
    alias URLEncoder = java_net_URLEncoder.URLEncoder;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias GDPreview = org_allbinary_game_canvas_GDPreview.GDPreview;
    private LogUtil logUtil; alias logUtil_jfield = logUtil;
    private JObject lockObject; alias lockObject_jfield = lockObject;
    private File home; alias home_jfield = home;
    private string address; alias address_jfield = address;
    private string project; alias project_jfield = project;
    private string edited; alias edited_jfield = edited;
    private string shownEdited; alias shownEdited_jfield = shownEdited;
    private bool isShown; alias isShown_jfield = isShown;
    private long lastShow; alias lastShow_jfield = lastShow;
    private bool isRunning; alias isRunning_jfield = isRunning;
    private Process process; alias process_jfield = process;
    private string lastProject = ""; alias lastProject_jfield = lastProject;
    enum string LOAD = "load?project=";
    enum string EDITED = "&game=";
    enum string STOP = "stop";
    enum string PROTOCOL = "\"protocol\":3";
    enum string ENCODING = "UTF-8";
    enum string STATUS = "status";
    enum string SHOW = "show";
    enum string OPEN = "open";
    enum int HELD_MILLIS = 500;
    enum int TRIES = 100;
    enum int TRY_MILLIS = 200;
    enum int CONNECT_MILLIS = 1000;
    enum int READ_MILLIS = 5000;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDNativePreview()
{
    this.logUtil = LogUtil.getInstance();
    this.lockObject = jboxAny(new JObjectBase());
}
    static if (__traits(hasMember, org_allbinary_game_canvas_GDPreview.GDPreview, "load") && __traits(getOverloads, org_allbinary_game_canvas_GDPreview.GDPreview, "load").length > 0) alias load = org_allbinary_game_canvas_GDPreview.GDPreview.load;
    static if (__traits(hasMember, org_allbinary_game_canvas_GDPreview.GDPreview, "show") && __traits(getOverloads, org_allbinary_game_canvas_GDPreview.GDPreview, "show").length > 0) alias show = org_allbinary_game_canvas_GDPreview.GDPreview.show;
    

    static void installConfigured()
    {
        string home = System.getProperty("allbinary.gd.preview", "");
        if (jlength(home) == 0 || !GDNativePreview.library(new File(home)).isFile()) {
            return;
        }
        GDPreview.install(new GDNativePreview(new File(home), Integer.getInteger("allbinary.gd.preview.port", 8097).intValue()));
        GDPreview.getInstance().load("");
    }
    

    this(File home, int port)
    {
        this.jfields_GDNativePreview();
        this.home = home.getAbsoluteFile();
        this.address = "http://127.0.0.1:" ~ jstr(port) ~ "/";
    }
    

    static File library(File home)
    {
        return new File(new File(home, "lib"), "preview.jar");
    }
    

    override void load(string path)
    {
        {
            auto jmonitor_N71777 = jlockFor(this.lockObject); jmonitor_N71777.enter(); scope(exit) jmonitor_N71777.leave();
            this.project = path;
            this.edited = null;
            this.shownEdited = null;
            this.start();
        }
    }
    

    override void show()
    {
        {
            auto jmonitor_N71955 = jlockFor(this.lockObject); jmonitor_N71955.enter(); scope(exit) jmonitor_N71955.leave();
            if (this.isHeld()) {
                return;
            }
            this.isShown = true;
            this.start();
        }
    }
    

    override void show(string path, string text)
    {
        {
            auto jmonitor_N72077 = jlockFor(this.lockObject); jmonitor_N72077.enter(); scope(exit) jmonitor_N72077.leave();
            if (this.isHeld()) {
                return;
            }
            bool isSame = (text is null ? this.shownEdited is null : jstring_equals(text, this.shownEdited));
            if (!isSame) {
                this.project = path;
                this.edited = text;
                this.shownEdited = text;
            }
            this.isShown = true;
            this.start();
        }
    }
    

    private bool isHeld()
    {
        long time = System.currentTimeMillis();
        bool isHeld = time - this.lastShow < cast(long) (GDNativePreview.HELD_MILLIS);
        this.lastShow = time;
        return isHeld;
    }
    

    private void start()
    {
        if (!this.isRunning) {
            this.isRunning = true;
            Thread thread = new Thread(this, "GDPreview");
            thread.setDaemon(true);
            thread.start();
        }
    }
    

    void run()
    {
        while (true) {
            string nextProject;
            string nextEdited;
            bool isNextShown;
            {
                auto jmonitor_N72929 = jlockFor(this.lockObject); jmonitor_N72929.enter(); scope(exit) jmonitor_N72929.leave();
                nextProject = this.project;
                nextEdited = this.edited;
                isNextShown = this.isShown;
                this.project = null;
                this.edited = null;
                this.isShown = false;
                if (nextProject is null && !isNextShown) {
                    this.isRunning = false;
                    return;
                }
            }
            try { try {
                bool isNew = this.connect();
                string path = (nextProject is null && isNew ? this.lastProject : nextProject);
                if (path !is null && jlength(path) > 0) {
                    this.lastProject = path;
                    File file = new File(path);
                    string command = jnonNull(jstr(GDNativePreview.LOAD) ~ jstr(URLEncoder.encode(file.getAbsoluteFile().getParent(), GDNativePreview.ENCODING)));
                    if (nextEdited !is null) {
                        command = jnonNull(jstr(command) ~ jstr(GDNativePreview.EDITED) ~ jstr(URLEncoder.encode(this.write(nextEdited).getPath(), GDNativePreview.ENCODING)));
                    }
                    this.request(command);
                }
                if (isNextShown && !jstring_equals(this.request(GDNativePreview.SHOW), GDNativePreview.OPEN)) {
                    this.open();
                }
            } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
                this.logUtil.put("The preview server did not answer", this, "run", e);
            }
        }
    }
    

    private File write(string text)
    {
        File folder = new File(new File(this.home, "work"), "edited");
        folder.mkdirs();
        File file = new File(folder, "game.json");
        FileOutputStream output = new FileOutputStream(file);
        { bool jthrown0; void jfinally0() {
            output.close();
        }
        try {
            output.write(jstring_getBytes(text, GDNativePreview.ENCODING));
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
        return file;
    }
    

    private bool connect()
    {
        if (this.isAnswering()) {
            if (jstring_indexOf(this.request(GDNativePreview.STATUS), GDNativePreview.PROTOCOL) >= 0) {
                return false;
            }
            this.request(GDNativePreview.STOP);
            for (int index = 0; index < GDNativePreview.TRIES && this.isAnswering(); index++) {
                Thread.sleep(GDNativePreview.TRY_MILLIS);
            }
        }
        string java = System.getProperty("allbinary.gd.preview.java", new File(new File(System.getProperty("java.home"), "bin"), "java").getPath());
        ProcessBuilder builder = new ProcessBuilder(jtyped(cast(string[])[java, "-Xmx2500m", "-Dallbinary.preview.parent=true", "-Djava.io.tmpdir=" ~ jstr(new File(this.home, "work").getPath()), "-jar", GDNativePreview.library(this.home).getPath(), jstr(new URL(this.address).getPort()) ~ "", this.home.getPath()]));
        builder.directory(new File(new File(this.home, "templates"), "GDToolJavaLibraryM"));
        builder.redirectErrorStream(true);
        this.process = builder.start();
        Thread output = new Thread(new GDNativePreview.Output(this.process.getInputStream()), "GDPreviewOutput");
        output.setDaemon(true);
        output.start();
        for (int index = 0; index < GDNativePreview.TRIES; index++) {
            Thread.sleep(GDNativePreview.TRY_MILLIS);
            if (this.isAnswering()) {
                return true;
            }
        }
        this.process.destroy();
        throw jthrowable(new JIOException(this.address));
    }
    

    private bool isAnswering()
    {
        try {
            this.request(GDNativePreview.STATUS);
            return true;
        } catch (JIOException notStarted) {
            return false;
        }
        return false;
    }
    

    private string request(string command)
    {
        HttpURLConnection connection = jcast!(HttpURLConnection)(new URL(jstr(this.address) ~ "preview/" ~ jstr(command)).openConnection());
        connection.setConnectTimeout(GDNativePreview.CONNECT_MILLIS);
        connection.setReadTimeout(GDNativePreview.READ_MILLIS);
        { bool jthrown0; void jfinally0() {
            connection.disconnect();
        }
        try {
            if (connection.getResponseCode() != HttpURLConnection.HTTP_OK) {
                throw jthrowable(new JIOException(jstr(command) ~ " " ~ jstr(connection.getResponseCode())));
            }
            StringBuilder answer = new StringBuilder();
            InputStream input = connection.getInputStream();
            { bool jthrown1; void jfinally1() {
                input.close();
            }
            try {
                int next = input.read();
                while (next != -1) {
                    answer.append(cast(wchar) (next));
                    next = input.read();
                }
            } catch (Throwable jthrowable1) { jthrown1 = true; jfinally1(); throw jthrowable1; } finally { if (!jthrown1) { jfinally1(); } } }
            return jstr(answer);
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
        return null;
    }
    

    private void open()
    {
        if (jstring_equals("true", System.getProperty("allbinary.test.blockExternalLaunch"))) {
            this.logUtil.putF("Blocked " ~ jstr(this.address), this, "open");
            return;
        }
        string system = jstring_toLowerCase(System.getProperty("os.name", ""));
        string[] command;
        if (jstring_startsWith(system, "windows")) {
            command = jtyped(cast(string[])["rundll32", "url.dll,FileProtocolHandler", this.address]);
        } else if (jstring_startsWith(system, "mac")) {
            command = jtyped(cast(string[])["open", this.address]);
        } else {
            command = jtyped(cast(string[])["xdg-open", this.address]);
        }
        new ProcessBuilder(command).start();
    }

    //A process waits when nobody reads what it prints.
    static final class Output : JObjectBase, Runnable
    {
        private InputStream input; alias input_jfield = input;
        

        this(InputStream input)
        {
            this.input = input;
        }
        

        void run()
        {
            byte[] bytes = new byte[](4096);
            try {
                while (this.input.read(bytes) >= 0) {
                }
            } catch (JIOException closed) {
            }
        }
    }
}

