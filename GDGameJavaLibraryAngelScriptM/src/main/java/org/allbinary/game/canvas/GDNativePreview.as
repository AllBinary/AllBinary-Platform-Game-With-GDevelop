// Generated Code Do Not Modify
// package org.allbinary.game.canvas

class GDNativePreview : GDPreview, Runnable
{
    LogUtil@ logUtil_GDNativePreview;
    JObject@ lockObject_GDNativePreview;
    File@ home_GDNativePreview;
    string address_GDNativePreview;
    string project_GDNativePreview;
    string edited_GDNativePreview;
    string shownEdited_GDNativePreview;
    bool isShown_GDNativePreview;
    int64 lastShow_GDNativePreview;
    bool isRunning_GDNativePreview;
    Process@ process_GDNativePreview;
    string lastProject_GDNativePreview;

    // Java field initializers run after the super constructor
    void jfields_GDNativePreview()
    {
    @this.logUtil_GDNativePreview = LogUtil::getInstance();
    @this.lockObject_GDNativePreview = JObjectBase();
    
    
    
    
    
    
    
    
    
    this.lastProject_GDNativePreview = "";
    }
    

    GDNativePreview@ jinit_GDNativePreview(File@ home, int port)
    {
        this.jinit_GDPreview();
        this.jfields_GDNativePreview();
        @this.home_GDNativePreview = home.getAbsoluteFile();
        this.address_GDNativePreview = "http://127.0.0.1:" + jstr(port) + "/";
        return this;
    }
    

    void load(string path)
    {
        {
            this.project_GDNativePreview = path;
            this.edited_GDNativePreview = "";
            this.shownEdited_GDNativePreview = "";
            this.start();
        }
    }
    

    void show()
    {
        {
            if (this.isHeld()) {
                return;
            }
            this.isShown_GDNativePreview = true;
            this.start();
        }
    }
    

    void show(string path, string text)
    {
        {
            if (this.isHeld()) {
                return;
            }
            bool isSame = (text.isEmpty() ? this.shownEdited_GDNativePreview.isEmpty() : (text == this.shownEdited_GDNativePreview));
            if (!isSame) {
                this.project_GDNativePreview = path;
                this.edited_GDNativePreview = text;
                this.shownEdited_GDNativePreview = text;
            }
            this.isShown_GDNativePreview = true;
            this.start();
        }
    }
    

    bool isHeld()
    {
        int64 time = System::currentTimeMillis();
        bool isHeld = time - this.lastShow_GDNativePreview < int64(GDNativePreview::HELD_MILLIS);
        this.lastShow_GDNativePreview = time;
        return isHeld;
    }
    

    void start()
    {
        if (!this.isRunning_GDNativePreview) {
            this.isRunning_GDNativePreview = true;
            Thread@ thread = Thread().jinit_Thread(this, "GDPreview");
            thread.setDaemon(true);
            thread.start();
        }
    }
    

    void run()
    {
        while (true) {
            string nextProject = "";
            string nextEdited = "";
            bool isNextShown = false;
            {
                nextProject = this.project_GDNativePreview;
                nextEdited = this.edited_GDNativePreview;
                isNextShown = this.isShown_GDNativePreview;
                this.project_GDNativePreview = "";
                this.edited_GDNativePreview = "";
                this.isShown_GDNativePreview = false;
                if (nextProject.isEmpty() && !isNextShown) {
                    this.isRunning_GDNativePreview = false;
                    return;
                }
            }
            try {
                bool isNew = this.connect();
                string path = (nextProject.isEmpty() && isNew ? this.lastProject_GDNativePreview : nextProject);
                if (!path.isEmpty() && int(path.length()) > 0) {
                    this.lastProject_GDNativePreview = path;
                    File@ file = File().jinit_File(path);
                    string command = GDNativePreview::LOAD + URLEncoder::encode(file.getAbsoluteFile().getParent(), GDNativePreview::ENCODING);
                    if (!nextEdited.isEmpty()) {
                        command = command + GDNativePreview::EDITED + URLEncoder::encode(this.write(nextEdited).getPath(), GDNativePreview::ENCODING);
                    }
                    this.request(command);
                }
                if (isNextShown && !(this.request(GDNativePreview::SHOW) == GDNativePreview::OPEN)) {
                    this.open();
                }
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<Exception>(jex0) !is null) {
                    Exception@ e = cast<Exception>(jex0);
                this.logUtil_GDNativePreview.put("The preview server did not answer", this, "run", e);
                }
                else { jthrow(jex0); }
            }
        }
    }
    

    File@ write(string text)
    {
        File@ folder = File().jinit_File(File().jinit_File(this.home_GDNativePreview, "work"), "edited");
        folder.mkdirs();
        File@ file = File().jinit_File(folder, "game.json");
        FileOutputStream@ output = FileOutputStream().jinit_FileOutputStream(file);
        {
            Throwable@ jfinally1;
            try {
            output.write(String::getBytes(text, GDNativePreview::ENCODING));
            } catch {
                @jfinally1 = jcatch();
            }
            output.close();
            if (jfinally1 !is null) { jthrow(jfinally1); }
        }
        return file;
    }
    

    bool connect()
    {
        if (this.isAnswering()) {
            if (String::indexOf(this.request(GDNativePreview::STATUS), GDNativePreview::PROTOCOL) >= 0) {
                return false;
            }
            this.request(GDNativePreview::STOP);
            for (int index = 0; index < GDNativePreview::TRIES && this.isAnswering(); index++) {
                Thread::sleep(GDNativePreview::TRY_MILLIS);
            }
        }
        string java = System::getProperty("allbinary.gd.preview.java", File().jinit_File(File().jinit_File(System::getProperty("java.home"), "bin"), "java").getPath());
        ProcessBuilder@ builder = ProcessBuilder().jinit_ProcessBuilder(array<string> = {java, "-Xmx2500m", "-Dallbinary.preview.parent=true", "-Djava.io.tmpdir=" + File().jinit_File(this.home_GDNativePreview, "work").getPath(), "-jar", GDNativePreview::library(this.home_GDNativePreview).getPath(), jstr(URL().jinit_URL(this.address_GDNativePreview).getPort()) + "", this.home_GDNativePreview.getPath()});
        builder.directory(File().jinit_File(File().jinit_File(this.home_GDNativePreview, "templates"), "GDToolJavaLibraryM"));
        builder.redirectErrorStream(true);
        @this.process_GDNativePreview = builder.start();
        Thread@ output = Thread().jinit_Thread(GDNativePreview_Output().jinit_GDNativePreview_Output(this.process_GDNativePreview.getInputStream()), "GDPreviewOutput");
        output.setDaemon(true);
        output.start();
        for (int index = 0; index < GDNativePreview::TRIES; index++) {
            Thread::sleep(GDNativePreview::TRY_MILLIS);
            if (this.isAnswering()) {
                return true;
            }
        }
        this.process_GDNativePreview.destroy();
        jthrow(IOException().jinit_IOException(this.address_GDNativePreview));
        return false;
    }
    

    bool isAnswering()
    {
        try {
            this.request(GDNativePreview::STATUS);
            return true;
        } catch {
            Throwable@ jex2 = jcatch();
            if (cast<IOException>(jex2) !is null) {
                IOException@ notStarted = cast<IOException>(jex2);
            return false;
            }
            else { jthrow(jex2); }
        }
        return false;
    }
    

    string request(string command)
    {
        HttpURLConnection@ connection = cast<HttpURLConnection>(URL().jinit_URL(this.address_GDNativePreview + "preview/" + command).openConnection());
        connection.setConnectTimeout(GDNativePreview::CONNECT_MILLIS);
        connection.setReadTimeout(GDNativePreview::READ_MILLIS);
        {
            Throwable@ jfinally3; bool jfdone3 = false;
            try {
            if (connection.getResponseCode() != HttpURLConnection::HTTP_OK) {
                jthrow(IOException().jinit_IOException(command + " " + jstr(connection.getResponseCode())));
            }
            StringBuilder@ answer = StringBuilder().jinit_StringBuilder();
            InputStream@ input = connection.getInputStream();
            {
                Throwable@ jfinally4;
                try {
                int next = input.read();
                while (next != -1) {
                    answer.append(uint16(next));
                    next = input.read();
                }
                } catch {
                    @jfinally4 = jcatch();
                }
                input.close();
                if (jfinally4 !is null) { jthrow(jfinally4); }
            }
            { auto jreturn = answer.toString(); jfdone3 = true; {
            connection.disconnect();
        } return jreturn; }
            } catch {
                @jfinally3 = jcatch();
            } if (!jfdone3) {
            connection.disconnect(); }
            if (jfinally3 !is null) { jthrow(jfinally3); }
        }
        return "";
    }
    

    void open()
    {
        if (("true" == System::getProperty("allbinary.test.blockExternalLaunch"))) {
            this.logUtil_GDNativePreview.putF("Blocked " + this.address_GDNativePreview, this, "open");
            return;
        }
        string system = String::toLowerCase(System::getProperty("os.name", ""));
        string[]@ command;
        if (String::startsWith(system, "windows")) {
            @command = array<string> = {"rundll32", "url.dll,FileProtocolHandler", this.address_GDNativePreview};
        } else if (String::startsWith(system, "mac")) {
            @command = array<string> = {"open", this.address_GDNativePreview};
        } else {
            @command = array<string> = {"xdg-open", this.address_GDNativePreview};
        }
        ProcessBuilder().jinit_ProcessBuilder(command).start();
    }
}

namespace GDNativePreview
{
    const string LOAD = "load?project=";
    const string EDITED = "&game=";
    const string STOP = "stop";
    const string PROTOCOL = "\"protocol\":3";
    const string ENCODING = "UTF-8";
    const string STATUS = "status";
    const string SHOW = "show";
    const string OPEN = "open";
    const int HELD_MILLIS = 500;
    const int TRIES = 100;
    const int TRY_MILLIS = 200;
    const int CONNECT_MILLIS = 1000;
    const int READ_MILLIS = 5000;
    

    void installConfigured()
    {
        string home = System::getProperty("allbinary.gd.preview", "");
        if (int(home.length()) == 0 || !GDNativePreview::library(File().jinit_File(home)).isFile()) {
            return;
        }
        auto jo1 = File().jinit_File(home); GDPreview::install(GDNativePreview().jinit_GDNativePreview(jo1, Integer::getInteger("allbinary.gd.preview.port", 8097).intValue()));
        GDPreview::getInstance().load("");
    }
    

    File@ library(File@ home)
    {
        return File().jinit_File(File().jinit_File(home, "lib"), "preview.jar");
    }
}

// A process waits when nobody reads what it prints. 
class GDNativePreview_Output : JObjectBase, Runnable
{
    InputStream@ input_Output;
        

        GDNativePreview_Output@ jinit_GDNativePreview_Output(InputStream@ input)
        {
            @this.input_Output = input;
            return this;
        }
        

        void run()
        {
            int8[]@ bytes = array<int8>(4096);
            try {
                while (this.input_Output.read(bytes) >= 0) {
                }
            } catch {
                Throwable@ jex5 = jcatch();
                if (cast<IOException>(jex5) !is null) {
                    IOException@ closed = cast<IOException>(jex5);
                }
                else { jthrow(jex5); }
            }
        }
}

