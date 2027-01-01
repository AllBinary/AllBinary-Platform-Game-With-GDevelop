// Generated Code Do Not Modify
// package org.allbinary.game.canvas

::GDNativePreview <- class(::GDPreview) {
    static jclassname = "GDNativePreview";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " Runnable ";
    logUtil = null;
    lockObject = null;
    home = null;
    address = null;
    project = null;
    edited = null;
    shownEdited = null;
    isShown = false;
    lastShow = 0;
    isRunning = false;
    process = null;
    lastProject = null;

    function initFields_GDNativePreview() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.lockObject = ::JObject().jinit_JObject_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.lastProject = "";
    }
    function staticGet_LOAD() {
        if (!("GDNativePreview.LOAD" in ::jstatic)) {
            ::jstatic["GDNativePreview.LOAD"] <- null;
            ::jstatic["GDNativePreview.LOAD"] <- "load?project=";
        }
        return ::jstatic["GDNativePreview.LOAD"];
    }
    function staticSet_LOAD(value) {
        ::jstatic["GDNativePreview.LOAD"] <- value;
        return value;
    };
    function staticGet_EDITED() {
        if (!("GDNativePreview.EDITED" in ::jstatic)) {
            ::jstatic["GDNativePreview.EDITED"] <- null;
            ::jstatic["GDNativePreview.EDITED"] <- "&game=";
        }
        return ::jstatic["GDNativePreview.EDITED"];
    }
    function staticSet_EDITED(value) {
        ::jstatic["GDNativePreview.EDITED"] <- value;
        return value;
    };
    function staticGet_STOP() {
        if (!("GDNativePreview.STOP" in ::jstatic)) {
            ::jstatic["GDNativePreview.STOP"] <- null;
            ::jstatic["GDNativePreview.STOP"] <- "stop";
        }
        return ::jstatic["GDNativePreview.STOP"];
    }
    function staticSet_STOP(value) {
        ::jstatic["GDNativePreview.STOP"] <- value;
        return value;
    };
    function staticGet_PROTOCOL() {
        if (!("GDNativePreview.PROTOCOL" in ::jstatic)) {
            ::jstatic["GDNativePreview.PROTOCOL"] <- null;
            ::jstatic["GDNativePreview.PROTOCOL"] <- "\"protocol\":3";
        }
        return ::jstatic["GDNativePreview.PROTOCOL"];
    }
    function staticSet_PROTOCOL(value) {
        ::jstatic["GDNativePreview.PROTOCOL"] <- value;
        return value;
    };
    function staticGet_ENCODING() {
        if (!("GDNativePreview.ENCODING" in ::jstatic)) {
            ::jstatic["GDNativePreview.ENCODING"] <- null;
            ::jstatic["GDNativePreview.ENCODING"] <- "UTF-8";
        }
        return ::jstatic["GDNativePreview.ENCODING"];
    }
    function staticSet_ENCODING(value) {
        ::jstatic["GDNativePreview.ENCODING"] <- value;
        return value;
    };
    function staticGet_STATUS() {
        if (!("GDNativePreview.STATUS" in ::jstatic)) {
            ::jstatic["GDNativePreview.STATUS"] <- null;
            ::jstatic["GDNativePreview.STATUS"] <- "status";
        }
        return ::jstatic["GDNativePreview.STATUS"];
    }
    function staticSet_STATUS(value) {
        ::jstatic["GDNativePreview.STATUS"] <- value;
        return value;
    };
    function staticGet_SHOW() {
        if (!("GDNativePreview.SHOW" in ::jstatic)) {
            ::jstatic["GDNativePreview.SHOW"] <- null;
            ::jstatic["GDNativePreview.SHOW"] <- "show";
        }
        return ::jstatic["GDNativePreview.SHOW"];
    }
    function staticSet_SHOW(value) {
        ::jstatic["GDNativePreview.SHOW"] <- value;
        return value;
    };
    function staticGet_OPEN() {
        if (!("GDNativePreview.OPEN" in ::jstatic)) {
            ::jstatic["GDNativePreview.OPEN"] <- null;
            ::jstatic["GDNativePreview.OPEN"] <- "open";
        }
        return ::jstatic["GDNativePreview.OPEN"];
    }
    function staticSet_OPEN(value) {
        ::jstatic["GDNativePreview.OPEN"] <- value;
        return value;
    };
    function staticGet_HELD_MILLIS() {
        if (!("GDNativePreview.HELD_MILLIS" in ::jstatic)) {
            ::jstatic["GDNativePreview.HELD_MILLIS"] <- 0;
            ::jstatic["GDNativePreview.HELD_MILLIS"] <- 500;
        }
        return ::jstatic["GDNativePreview.HELD_MILLIS"];
    }
    function staticSet_HELD_MILLIS(value) {
        ::jstatic["GDNativePreview.HELD_MILLIS"] <- value;
        return value;
    };
    function staticGet_TRIES() {
        if (!("GDNativePreview.TRIES" in ::jstatic)) {
            ::jstatic["GDNativePreview.TRIES"] <- 0;
            ::jstatic["GDNativePreview.TRIES"] <- 100;
        }
        return ::jstatic["GDNativePreview.TRIES"];
    }
    function staticSet_TRIES(value) {
        ::jstatic["GDNativePreview.TRIES"] <- value;
        return value;
    };
    function staticGet_TRY_MILLIS() {
        if (!("GDNativePreview.TRY_MILLIS" in ::jstatic)) {
            ::jstatic["GDNativePreview.TRY_MILLIS"] <- 0;
            ::jstatic["GDNativePreview.TRY_MILLIS"] <- 200;
        }
        return ::jstatic["GDNativePreview.TRY_MILLIS"];
    }
    function staticSet_TRY_MILLIS(value) {
        ::jstatic["GDNativePreview.TRY_MILLIS"] <- value;
        return value;
    };
    function staticGet_CONNECT_MILLIS() {
        if (!("GDNativePreview.CONNECT_MILLIS" in ::jstatic)) {
            ::jstatic["GDNativePreview.CONNECT_MILLIS"] <- 0;
            ::jstatic["GDNativePreview.CONNECT_MILLIS"] <- 1000;
        }
        return ::jstatic["GDNativePreview.CONNECT_MILLIS"];
    }
    function staticSet_CONNECT_MILLIS(value) {
        ::jstatic["GDNativePreview.CONNECT_MILLIS"] <- value;
        return value;
    };
    function staticGet_READ_MILLIS() {
        if (!("GDNativePreview.READ_MILLIS" in ::jstatic)) {
            ::jstatic["GDNativePreview.READ_MILLIS"] <- 0;
            ::jstatic["GDNativePreview.READ_MILLIS"] <- 5000;
        }
        return ::jstatic["GDNativePreview.READ_MILLIS"];
    }
    function staticSet_READ_MILLIS(value) {
        ::jstatic["GDNativePreview.READ_MILLIS"] <- value;
        return value;
    };
    

    function installConfigured_0() {
        local home = ::System.getProperty_2("allbinary.gd.preview", "");
        if (((::jcall(home, "length_0") == 0) || !::GDNativePreview.library_1(::File().jinit_File_1(home)).isFile_0())) {
            return;
        }
        ::GDPreview.install_1(::GDNativePreview().jinit_GDNativePreview_2(::File().jinit_File_1(home), ::jcall(::Integer.getInteger_2("allbinary.gd.preview.port", 8097), "intValue_0")));
        ::GDPreview.getInstance_0().load_1("");
    }
    

    function jinit_GDNativePreview_2(home, port) {
        ::GDPreview.jinit_GDPreview_0.call(this);
        this.initFields_GDNativePreview();
        this.home = home.getAbsoluteFile_0();
        this.address = (("http://127.0.0.1:" + ::jstr(port)) + "/");
        return this;
    }
    

    function library_1(home) {
        return ::File().jinit_File_2(::File().jinit_File_2(home, "lib"), "preview.jar");
    }
    

    function load_1(path) {
        {
            this.project = path;
            this.edited = null;
            this.shownEdited = null;
            this.start_0();
        }
    }
    

    function show_0() {
        {
            if (this.isHeld_0()) {
                return;
            }
            this.isShown = true;
            this.start_0();
        }
    }
    

    function show_2(path, text) {
        {
            if (this.isHeld_0()) {
                return;
            }
            local isSame = ((text == null) ? (this.shownEdited == null) : ::jcall(text, "equals_1", this.shownEdited));
            if (!isSame) {
                this.project = path;
                this.edited = text;
                this.shownEdited = text;
            }
            this.isShown = true;
            this.start_0();
        }
    }
    

    function isHeld_0() {
        local time = ::System.currentTimeMillis_0();
        local isHeld = ((time - this.lastShow) < ::GDNativePreview.staticGet_HELD_MILLIS());
        this.lastShow = time;
        return isHeld;
    }
    

    function start_0() {
        if (!this.isRunning) {
            this.isRunning = true;
            local thread = ::Thread().jinit_Thread_2(this, "GDPreview");
            thread.setDaemon_1(true);
            thread.start_0();
        }
    }
    

    function run_0() {
        while (true) {
            local nextProject = null;
            local nextEdited = null;
            local isNextShown = false;
            {
                nextProject = this.project;
                nextEdited = this.edited;
                isNextShown = this.isShown;
                this.project = null;
                this.edited = null;
                this.isShown = false;
                if (((nextProject == null) && !isNextShown)) {
                    this.isRunning = false;
                    return;
                }
            }
            try {
                local isNew = this.connect_0();
                local path = (((nextProject == null) && isNew) ? this.lastProject : nextProject);
                if (((path != null) && (::jcall(path, "length_0") > 0))) {
                    this.lastProject = path;
                    local file = ::File().jinit_File_1(path);
                    local command = (::GDNativePreview.staticGet_LOAD() + ::jstr(::URLEncoder.encode_2(file.getAbsoluteFile_0().getParent_0(), ::GDNativePreview.staticGet_ENCODING())));
                    if ((nextEdited != null)) {
                        command = ((command + ::GDNativePreview.staticGet_EDITED()) + ::jstr(::URLEncoder.encode_2(this.write_1(nextEdited).getPath_0(), ::GDNativePreview.staticGet_ENCODING())));
                    }
                    this.request_1(command);
                }
                if ((isNextShown && !::jcall(this.request_1(::GDNativePreview.staticGet_SHOW()), "equals_1", ::GDNativePreview.staticGet_OPEN()))) {
                    this.open_0();
                }
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                this.logUtil.put_4("The preview server did not answer", this, "run", e);
                } else {
                    throw jcaught0;
                }
            }
        }
    }
    

    function write_1(text) {
        local folder = ::File().jinit_File_2(::File().jinit_File_2(this.home, "work"), "edited");
        folder.mkdirs_0();
        local file = ::File().jinit_File_2(folder, "game.json");
        local output = ::FileOutputStream().jinit_FileOutputStream_1(file);
        local jthrown1 = null;
        try {
            try {
            output.write_1(::jcall(text, "getBytes_1", ::GDNativePreview.staticGet_ENCODING()));
        } catch (jcaught1) {
            throw jcaught1;
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            output.close_0();
        if (jthrown1 != null) throw jthrown1;
        return file;
    }
    

    function connect_0() {
        if (this.isAnswering_0()) {
            if ((::jcall(this.request_1(::GDNativePreview.staticGet_STATUS()), "indexOf_1", ::GDNativePreview.staticGet_PROTOCOL()) >= 0)) {
                return false;
            }
            this.request_1(::GDNativePreview.staticGet_STOP());
            for (local index = 0; ((index < ::GDNativePreview.staticGet_TRIES()) && this.isAnswering_0()); index++) {
                ::Thread.sleep_1(::GDNativePreview.staticGet_TRY_MILLIS());
            }
        }
        local java = ::System.getProperty_2("allbinary.gd.preview.java", ::File().jinit_File_2(::File().jinit_File_2(::System.getProperty_1("java.home"), "bin"), "java").getPath_0());
        local builder = ::ProcessBuilder().jinit_ProcessBuilder_1([java, "-Xmx2500m", "-Dallbinary.preview.parent=true", ("-Djava.io.tmpdir=" + ::File().jinit_File_2(this.home, "work").getPath_0()), "-jar", ::GDNativePreview.library_1(this.home).getPath_0(), (::jstr(::URL().jinit_URL_1(this.address).getPort_0()) + ""), this.home.getPath_0()]);
        builder.directory_1(::File().jinit_File_2(::File().jinit_File_2(this.home, "templates"), "GDToolJavaLibraryM"));
        builder.redirectErrorStream_1(true);
        this.process = builder.start_0();
        local output = ::Thread().jinit_Thread_2(::GDNativePreview_Output().jinit_GDNativePreview_Output_1(this.process.getInputStream_0()), "GDPreviewOutput");
        output.setDaemon_1(true);
        output.start_0();
        for (local index = 0; (index < ::GDNativePreview.staticGet_TRIES()); index++) {
            ::Thread.sleep_1(::GDNativePreview.staticGet_TRY_MILLIS());
            if (this.isAnswering_0()) {
                return true;
            }
        }
        this.process.destroy_0();
        throw ::IOException().jinit_IOException_1(this.address);
    }
    

    function isAnswering_0() {
        try {
            this.request_1(::GDNativePreview.staticGet_STATUS());
            return true;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "IOException")) {
                local notStarted = jcaught2;
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function request_1(command) {
        local connection = ::URL().jinit_URL_1(((this.address + "preview/") + command)).openConnection_0();
        connection.setConnectTimeout_1(::GDNativePreview.staticGet_CONNECT_MILLIS());
        connection.setReadTimeout_1(::GDNativePreview.staticGet_READ_MILLIS());
        local jthrown3 = null; local jfin3 = null; local jret3 = null;
        try {
            try {
            if ((connection.getResponseCode_0() != ::HttpURLConnection.staticGet_HTTP_OK())) {
                throw ::IOException().jinit_IOException_1(((command + " ") + ::jstr(connection.getResponseCode_0())));
            }
            local answer = ::StringBuilder().jinit_StringBuilder_0();
            local input = connection.getInputStream_0();
            local jthrown4 = null;
            try {
                try {
                local next = input.read_0();
                while ((next != ::jint(-1))) {
                    answer.append_1(::jcharstr((::jchar(next)).tochar()));
                    next = input.read_0();
                }
            } catch (jcaught4) {
                throw jcaught4;
            }
            } catch (jfinally4) {
                jthrown4 = jfinally4;
            }
                input.close_0();
            if (jthrown4 != null) throw jthrown4;
            { jret3 = ::jcall(answer, "toString_0"); jfin3 = "r:"; throw ::jfinallyjump; }
        } catch (jcaught3) {
            throw jcaught3;
        }
        } catch (jfinally3) {
            if (jfinally3 != ::jfinallyjump) jthrown3 = jfinally3;
        }
            connection.disconnect_0();
        if (jthrown3 != null) throw jthrown3;
        if (jfin3 != null) {
            if (jfin3 == "r:") return jret3;
        }
    }
    

    function open_0() {
        if (::jcall("true", "equals_1", ::System.getProperty_1("allbinary.test.blockExternalLaunch"))) {
            this.logUtil.putF_3(("Blocked " + this.address), this, "open");
            return;
        }
        local system = ::jcall(::System.getProperty_2("os.name", ""), "toLowerCase_0");
        local command = null;
        if (::jcall(system, "startsWith_1", "windows")) {
            command = ["rundll32", "url.dll,FileProtocolHandler", this.address];
        } else if (::jcall(system, "startsWith_1", "mac")) {
            command = ["open", this.address];
        } else {
            command = ["xdg-open", this.address];
        }
        ::ProcessBuilder().jinit_ProcessBuilder_1(command).start_0();
    }
}

// A process waits when nobody reads what it prints. 
::GDNativePreview_Output <- class(::JObject) {
    static jclassname = "GDNativePreview_Output";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " Runnable ";
    input = null;

    function initFields_GDNativePreview_Output() {
            ;
    }
        

        function jinit_GDNativePreview_Output_1(input) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDNativePreview_Output();
            this.input = input;
            return this;
        }
        

        function run_0() {
            local bytes = ::jnewarray(4096, 0);
            try {
                while ((this.input.read_1(bytes) >= 0)) {
                }
            } catch (jcaught5v) {
                local jcaught5 = ::jcatch(jcaught5v);
                if (::jinstanceof(jcaught5, "IOException")) {
                    local closed = jcaught5;
                } else {
                    throw jcaught5;
                }
            }
        }
}


