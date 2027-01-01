// Generated Code Do Not Modify

using System;
using System.Linq;
using File = java.io.File;
using FileOutputStream = java.io.FileOutputStream;
//using IOException = java.io.IOException;
using InputStream = java.io.InputStream;
using HttpURLConnection = java.net.HttpURLConnection;
using URL = java.net.URL;
using URLEncoder = java.net.URLEncoder;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;

namespace org.allbinary.game.canvas;

public class GDNativePreview : GDPreview, global::java.lang.Runnable
{
    private const string LOAD = "load?project=";
    private const string EDITED = "&game=";
    private const string STOP = "stop";
    private const string PROTOCOL = "\"protocol\":3";
    private const string ENCODING = "UTF-8";
    private const string STATUS = "status";
    private const string SHOW = "show";
    private const string OPEN = "open";
    private const int HELD_MILLIS = 500;
    private const int TRIES = 100;
    private const int TRY_MILLIS = 200;
    private const int CONNECT_MILLIS = 1000;
    private const int READ_MILLIS = 5000;
    private readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly object lockObject = new object();
    private readonly File home;
    private readonly string address;
    private string project = null;
    private string edited = null;
    private string shownEdited = null;
    private bool isShown = false;
    private long lastShow = 0L;
    private bool isRunning = false;
    private global::java.lang.Process process = null;
    private string lastProject = "";
    public static void installConfigured()
    {
        string home = global::java.lang.JavaSystem.getProperty("allbinary.gd.preview", "");
        if (home.Length == 0 || !GDNativePreview.library(new File(home)).isFile()) {
            return;
        }
        GDPreview.install(new GDNativePreview(new File(home), global::java.lang.JavaNumber.intValue(JavaOps.getInteger("allbinary.gd.preview.port", 8097))));
        GDPreview.getInstance().load("");
    }

    public GDNativePreview(File home, int port)
    {
        this.home = home.getAbsoluteFile();
        this.address = "http://127.0.0.1:" + port + "/";
    }

    private static File library(File home)
    {
        return new File(new File(home, "lib"), "preview.jar");
    }

    public override void load(string path)
    {
        lock (this.lockObject) {
            this.project = path;
            this.edited = null;
            this.shownEdited = null;
            this.start();
        }
    }

    public override void show()
    {
        lock (this.lockObject) {
            if (this.isHeld()) {
                return;
            }
            this.isShown = true;
            this.start();
        }
    }

    public override void show(string path, string text)
    {
        lock (this.lockObject) {
            if (this.isHeld()) {
                return;
            }
            bool isSame = (text == null ? this.shownEdited == null : text.Equals(this.shownEdited));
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
        long time = DateTimeOffset.Now.ToUnixTimeMilliseconds();
        bool isHeld = time - this.lastShow < GDNativePreview.HELD_MILLIS;
        this.lastShow = time;
        return isHeld;
    }

    private void start()
    {
        if (!this.isRunning) {
            this.isRunning = true;
            global::org.allbinary.thread.NullThread thread = new global::org.allbinary.thread.NullThread(this, "GDPreview");
            thread.setDaemon(true);
            thread.start();
        }
    }

    public virtual void run()
    {
        while (true) {
            string nextProject = null;
            string nextEdited = null;
            bool isNextShown = false;
            lock (this.lockObject) {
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
                bool isNew = this.connect();
                string path = (nextProject == null && isNew ? this.lastProject : nextProject);
                if (path != null && path.Length > 0) {
                    this.lastProject = path;
                    File file = new File(path);
                    string command = JavaOps.plus(GDNativePreview.LOAD, URLEncoder.encode(file.getAbsoluteFile().getParent(), GDNativePreview.ENCODING));
                    if (nextEdited != null) {
                        command = JavaText.of(command) + JavaText.of(GDNativePreview.EDITED) + JavaText.of(URLEncoder.encode(this.write(nextEdited).getPath(), GDNativePreview.ENCODING));
                    }
                    this.request(command);
                }
                if (isNextShown && !this.request(GDNativePreview.SHOW).Equals(GDNativePreview.OPEN)) {
                    this.open();
                }
            } catch (Exception e) when (e.isException()) {
                this.logUtil.put("The preview server did not answer", this, "run", e);
            }
        }
    }

    // throws IOException
    private File write(string text)
    {
        File folder = new File(new File(this.home, "work"), "edited");
        folder.mkdirs();
        File file = new File(folder, "game.json");
        FileOutputStream output = new FileOutputStream(file);
        try {
            output.write(System.Array.ConvertAll(System.Text.Encoding.UTF8.GetBytes(text), value => unchecked((sbyte) value)));
        } finally {
            output.close();
        }
        return file;
    }

    // throws Exception
    private bool connect()
    {
        if (this.isAnswering()) {
            if (this.request(GDNativePreview.STATUS).indexOf(GDNativePreview.PROTOCOL) >= 0) {
                return false;
            }
            this.request(GDNativePreview.STOP);
            for (int index_swtLocal0 = 0; index_swtLocal0 < GDNativePreview.TRIES && this.isAnswering(); index_swtLocal0++) {
                System.Threading.Thread.Sleep((int) (GDNativePreview.TRY_MILLIS));
            }
        }
        string java = global::java.lang.JavaSystem.getProperty("allbinary.gd.preview.java", new File(new File(global::java.lang.JavaSystem.getProperty("java.home"), "bin"), "java").getPath());
        global::java.lang.ProcessBuilder builder = new global::java.lang.ProcessBuilder(new string[] { java, "-Xmx2500m", "-Dallbinary.preview.parent=true", "-Djava.io.tmpdir=" + JavaText.of(new File(this.home, "work").getPath()), "-jar", GDNativePreview.library(this.home).getPath(), JavaText.of(new URL(this.address).getPort()) + "", this.home.getPath() });
        builder.directory(new File(new File(this.home, "templates"), "GDToolJavaLibraryM"));
        builder.redirectErrorStream(true);
        this.process = builder.start();
        global::org.allbinary.thread.NullThread output = new global::org.allbinary.thread.NullThread(new Output(this.process.getInputStream()), "GDPreviewOutput");
        output.setDaemon(true);
        output.start();
        for (int index_swtLocal1 = 0; index_swtLocal1 < GDNativePreview.TRIES; index_swtLocal1++) {
            System.Threading.Thread.Sleep((int) (GDNativePreview.TRY_MILLIS));
            if (this.isAnswering()) {
                return true;
            }
        }
        this.process.destroy();
        throw new System.IO.IOException(this.address);
    }

    private bool isAnswering()
    {
        try {
            this.request(GDNativePreview.STATUS);
            return true;
        } catch (System.IO.IOException notStarted) {
            return false;
        }
    }

    // throws IOException
    private string request(string command)
    {
        HttpURLConnection connection = ((HttpURLConnection) new URL(JavaText.of(this.address) + "preview/" + JavaText.of(command)).openConnection());
        connection.setConnectTimeout(GDNativePreview.CONNECT_MILLIS);
        connection.setReadTimeout(GDNativePreview.READ_MILLIS);
        try {
            if (connection.getResponseCode() != HttpURLConnection.HTTP_OK) {
                throw new System.IO.IOException(JavaText.of(command) + " " + JavaText.of(connection.getResponseCode()));
            }
            System.Text.StringBuilder answer = new System.Text.StringBuilder();
            InputStream input = connection.getInputStream();
            try {
                int next = input.read();
                while (next != -1) {
                    answer.append(unchecked(((char) next)));
                    next = input.read();
                }
            } finally {
                input.close();
            }
            return answer.ToString();
        } finally {
            connection.disconnect();
        }
    }

    // throws IOException
    private void open()
    {
        if ("true".Equals(global::java.lang.JavaSystem.getProperty("allbinary.test.blockExternalLaunch"))) {
            this.logUtil.putF("Blocked " + JavaText.of(this.address), this, "open");
            return;
        }
        string system = global::java.lang.JavaSystem.getProperty("os.name", "").toLowerCase();
        string[] command = null;
        if (system.startsWith("windows")) {
            command = new string[] { "rundll32", "url.dll,FileProtocolHandler", this.address };
        } else if (system.startsWith("mac")) {
            command = new string[] { "open", this.address };
        } else {
            command = new string[] { "xdg-open", this.address };
        }
        new global::java.lang.ProcessBuilder(command).start();
    }

    // A process waits when nobody reads what it prints. 
    public class Output : global::java.lang.Runnable
    {
        internal readonly InputStream input;
        internal Output(InputStream input)
        {
            this.input = input;
        }

        public virtual void run()
        {
            sbyte[] bytes = new sbyte[4096];
            try {
                while (this.input.read(bytes) >= 0) {
                }
            } catch (System.IO.IOException closed) {
            }
        }

    }
}

