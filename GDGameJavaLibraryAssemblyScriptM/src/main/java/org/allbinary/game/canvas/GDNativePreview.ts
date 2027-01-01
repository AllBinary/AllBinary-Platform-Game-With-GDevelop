// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.io.File
// import java.io.FileOutputStream
// import java.io.IOException
// import java.io.InputStream
// import java.net.HttpURLConnection
// import java.net.URL
// import java.net.URLEncoder
// import org.allbinary.logic.communication.log.LogUtil

@global export class GDNativePreview extends GDPreview implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDNativePreview";
    }
    @lazy static readonly LOAD: string | null = "load?project=";
    @lazy static readonly EDITED: string | null = "&game=";
    @lazy static readonly STOP: string | null = "stop";
    @lazy static readonly PROTOCOL: string | null = "\"protocol\":3";
    @lazy static readonly ENCODING: string | null = "UTF-8";
    @lazy static readonly STATUS: string | null = "status";
    @lazy static readonly SHOW: string | null = "show";
    @lazy static readonly OPEN: string | null = "open";
    static readonly HELD_MILLIS: i32 = 500;
    static readonly TRIES: i32 = 100;
    static readonly TRY_MILLIS: i32 = 200;
    static readonly CONNECT_MILLIS: i32 = 1000;
    static readonly READ_MILLIS: i32 = 5000;
    logUtil: LogUtil | null = null;
    lockObject: Object | null = null;
    home: JFile | null = null;
    address: string | null = null;
    project: string | null = null;
    edited: string | null = null;
    shownEdited: string | null = null;
    isShown: bool = false;
    lastShow: i64 = 0;
    isRunning: bool = false;
    process: Process | null = null;
    lastProject: string | null = null;

    jfields_GDNativePreview(): void {
    this.logUtil = LogUtil.getInstance();
    this.lockObject = new JObject();
    
    
    this.project = null;
    this.edited = null;
    this.shownEdited = null;
    this.isShown = false;
    this.lastShow = 0;
    this.isRunning = false;
    this.process = null;
    this.lastProject = "";
    }
    

    static installConfigured(): void {
        if (JThrowable.pending !== null) return;
        let home: string | null = JSystem.getProperty("allbinary.gd.preview", ""); if (JThrowable.pending !== null) return;
        if (JString.length0(home) == 0 || !jnp(GDNativePreview.library(new JFile().jinit_JFile_1(home))).isFile()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        GDPreview.install(new GDNativePreview().jinit_GDNativePreview_2(new JFile().jinit_JFile_1(home), jnp(JInteger.getInteger("allbinary.gd.preview.port", 8097)).intValue())); if (JThrowable.pending !== null) return;
        jnp<GDPreview | null>(GDPreview.getInstance()).load(""); if (JThrowable.pending !== null) return;
    }
    

    jinit_GDNativePreview_2(home: JFile | null, port: i32): GDNativePreview {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDPreview_0();
        this.jfields_GDNativePreview();
        { const jt = home!.getAbsoluteFile(); if (JThrowable.pending !== null) return this; this.home = jt; }; if (JThrowable.pending !== null) return this;
        this.address = jstr(jstr("http://127.0.0.1:") + jstr(port)) + jstr("/");
        return this;
    }
    

    static library(home: JFile | null): JFile | null {
        if (JThrowable.pending !== null) return null;
        return new JFile().jinit_JFile_2(new JFile().jinit_JFile_2(home, "lib"), "preview.jar");
    }
    

    load(path: string | null): void {
        if (JThrowable.pending !== null) return;
        {
            this.project = path;
            this.edited = null;
            this.shownEdited = null;
            this.start(); if (JThrowable.pending !== null) return;
        }
    }
    

    show_0(): void {
        if (JThrowable.pending !== null) return;
        {
            if (this.isHeld()) { if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            this.isShown = true;
            this.start(); if (JThrowable.pending !== null) return;
        }
    }
    

    show_2(path: string | null, text: string | null): void {
        if (JThrowable.pending !== null) return;
        {
            if (this.isHeld()) { if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            let isSame: bool = (text == null ? this.shownEdited == null : JString.equals1(text, this.shownEdited)); if (JThrowable.pending !== null) return;
            if (!isSame) {
                this.project = path;
                this.edited = text;
                this.shownEdited = text;
            }
            this.isShown = true;
            this.start(); if (JThrowable.pending !== null) return;
        }
    }
    

    isHeld(): bool {
        if (JThrowable.pending !== null) return false;
        let time: i64 = JSystem.currentTimeMillis(); if (JThrowable.pending !== null) return false;
        let isHeld: bool = time - this.lastShow < (<i64>(GDNativePreview.HELD_MILLIS));
        this.lastShow = time;
        return isHeld;
    }
    

    start(): void {
        if (JThrowable.pending !== null) return;
        if (!this.isRunning) {
            this.isRunning = true;
            let thread: JThread | null = new JThread().jinit_JThread_2(this, "GDPreview"); if (JThrowable.pending !== null) return;
            thread!.setDaemon(true); if (JThrowable.pending !== null) return;
            thread!.start(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    run(): void {
        if (JThrowable.pending !== null) return;
        while (true) {
            let nextProject: string | null = null;
            let nextEdited: string | null = null;
            let isNextShown: bool = false;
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
            do {
                let isNew: bool = this.connect(); if (JThrowable.pending !== null) break;
                let path: string | null = (nextProject == null && isNew ? this.lastProject : nextProject);
                if (path != null && JString.length0(jsnn(path)) > 0) { if (JThrowable.pending !== null) break;
                    this.lastProject = path;
                    let file: JFile | null = new JFile().jinit_JFile_1(path); if (JThrowable.pending !== null) break;
                    let command: string | null = jstr(GDNativePreview.LOAD) + jstr(JURLEncoder.encode(jnn(jnn(file).getAbsoluteFile()).getParent(), GDNativePreview.ENCODING)); if (JThrowable.pending !== null) break;
                    if (nextEdited != null) {
                        { const jt = jstr(jstr(command) + jstr(GDNativePreview.EDITED)) + jstr(JURLEncoder.encode(jnn(this.write(nextEdited)).getPath(), GDNativePreview.ENCODING)); if (JThrowable.pending !== null) break; command = jt; }; if (JThrowable.pending !== null) break;
                    } if (JThrowable.pending !== null) break;
                    this.request(command); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                if (isNextShown && !JString.equals1(jsnn(this.request(GDNativePreview.SHOW)), GDNativePreview.OPEN)) { if (JThrowable.pending !== null) break;
                    this.open(); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
                let e: JException | null = changetype<JException | null>(JThrowable.take());
                this.logUtil!.put("The preview server did not answer", this, "run", e); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    write(text: string | null): JFile | null {
        if (JThrowable.pending !== null) return null;
        let folder: JFile | null = new JFile().jinit_JFile_2(new JFile().jinit_JFile_2(this.home, "work"), "edited"); if (JThrowable.pending !== null) return null;
        folder!.mkdirs(); if (JThrowable.pending !== null) return null;
        let file: JFile | null = new JFile().jinit_JFile_2(folder, "game.json"); if (JThrowable.pending !== null) return null;
        let output: JFileOutputStream | null = new JFileOutputStream().jinit_JFileOutputStream_1(file); if (JThrowable.pending !== null) return null;
        { let jrv_N77660: JFile | null = null;do {
            output!.write1(JString.getBytes1(text, GDNativePreview.ENCODING)); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N77663 = JThrowable.take();
            output!.close(); if (JThrowable.pending !== null) return null; if (JThrowable.pending === null) JThrowable.pending = jfin_N77663;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return jrv_N77660; } if (JThrowable.pending !== null) return null; }
        return file;
    }
    

    connect(): bool {
        if (JThrowable.pending !== null) return false;
        if (this.isAnswering()) { if (JThrowable.pending !== null) return false;
            if (JString.indexOf1(jsnp(this.request(GDNativePreview.STATUS)), GDNativePreview.PROTOCOL) >= 0) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
            this.request(GDNativePreview.STOP); if (JThrowable.pending !== null) return false;
            for (let index: i32 = 0; (index < GDNativePreview.TRIES && this.isAnswering()) && JThrowable.pending === null; index++) {
                JThread.sleep(GDNativePreview.TRY_MILLIS); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let java: string | null = JSystem.getProperty("allbinary.gd.preview.java", new JFile().jinit_JFile_2(new JFile().jinit_JFile_2(JSystem.getProperty("java.home"), "bin"), "java")!.getPath()); if (JThrowable.pending !== null) return false;
        let builder: ProcessBuilder | null = new ProcessBuilder().jinit_ProcessBuilder_1(StaticArray.fromArray<string | null>([java, "-Xmx2500m", "-Dallbinary.preview.parent=true", jstr("-Djava.io.tmpdir=") + jstr(new JFile().jinit_JFile_2(this.home, "work")!.getPath()), "-jar", jnp(GDNativePreview.library(this.home)).getPath(), jstr(new JURL().jinit_JURL_1(this.address)!.getPort()) + jstr(""), this.home!.getPath()])); if (JThrowable.pending !== null) return false;
        builder!.directory(new JFile().jinit_JFile_2(new JFile().jinit_JFile_2(this.home, "templates"), "GDToolJavaLibraryM")); if (JThrowable.pending !== null) return false;
        builder!.redirectErrorStream(true); if (JThrowable.pending !== null) return false;
        { const jt = builder!.start(); if (JThrowable.pending !== null) return false; this.process = jt; }; if (JThrowable.pending !== null) return false;
        let output: JThread | null = new JThread().jinit_JThread_2(new Output().jinit_Output_1(this.process!.getInputStream()), "GDPreviewOutput"); if (JThrowable.pending !== null) return false;
        output!.setDaemon(true); if (JThrowable.pending !== null) return false;
        output!.start(); if (JThrowable.pending !== null) return false;
        for (let index: i32 = 0; index < GDNativePreview.TRIES; index++) {
            JThread.sleep(GDNativePreview.TRY_MILLIS); if (JThrowable.pending !== null) return false;
            if (this.isAnswering()) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        this.process!.destroy(); if (JThrowable.pending !== null) return false;
        { JThrowable.raise(new JIOException().jinit_JIOException_1(this.address)); return false; }
        return false;
    }
    

    isAnswering(): bool {
        if (JThrowable.pending !== null) return false;
        do {
            this.request(GDNativePreview.STATUS); if (JThrowable.pending !== null) break;
            return true;
        } while (false); if (JThrowable.pending != null && JThrowable.pending instanceof JIOException) {
            let notStarted: JIOException | null = changetype<JIOException | null>(JThrowable.take());
            return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    request(command: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let connection: HttpURLConnection | null = changetype<HttpURLConnection | null>(new JURL().jinit_JURL_1(jstr(jstr(this.address) + jstr("preview/")) + jstr(command))!.openConnection()); if (JThrowable.pending !== null) return null;
        connection!.setConnectTimeout(GDNativePreview.CONNECT_MILLIS); if (JThrowable.pending !== null) return null;
        connection!.setReadTimeout(GDNativePreview.READ_MILLIS); if (JThrowable.pending !== null) return null;
        { let jrv_N79308: string | null = null;do {
            if (connection!.getResponseCode() != HttpURLConnection.HTTP_OK) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JIOException().jinit_JIOException_1(jstr(jstr(command) + jstr(" ")) + jstr(connection!.getResponseCode()))); break; }
            } if (JThrowable.pending !== null) break;
            let answer: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_0(); if (JThrowable.pending !== null) break;
            let input: JInputStream | null = connection!.getInputStream(); if (JThrowable.pending !== null) break;
            { let jrv_N79544: string | null = null;do {
                let next: i32 = input!.read0(); if (JThrowable.pending !== null) break;
                while (next != -1) {
                    answer!.append1((<u16>(next))); if (JThrowable.pending !== null) break;
                    { const jt = input!.read0(); if (JThrowable.pending !== null) break; next = jt; }; if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } while (false);
            { const jfin_N79547 = JThrowable.take();
                input!.close(); if (JThrowable.pending !== null) break; if (JThrowable.pending === null) JThrowable.pending = jfin_N79547;
            } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; { jrv_N79308 = jrv_N79544; if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; } } if (JThrowable.pending !== null) break; }
            { jrv_N79308 = JObject.jtoString(answer); if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
        } while (false);
        { const jfin_N79311 = JThrowable.take();
            connection!.disconnect(); if (JThrowable.pending !== null) return null; if (JThrowable.pending === null) JThrowable.pending = jfin_N79311;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return jrv_N79308; } if (JThrowable.pending !== null) return null; }
        return null;
    }
    

    open(): void {
        if (JThrowable.pending !== null) return;
        if (JString.equals1("true", JSystem.getProperty("allbinary.test.blockExternalLaunch"))) { if (JThrowable.pending !== null) return;
            this.logUtil!.putF(jstr("Blocked ") + jstr(this.address), this, "open"); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let system: string | null = JString.toLowerCase0(jsnp(JSystem.getProperty("os.name", ""))); if (JThrowable.pending !== null) return;
        let command: StaticArray<string | null> | null = null;
        if (JString.startsWith1(system, "windows")) { if (JThrowable.pending !== null) return;
            command = StaticArray.fromArray<string | null>(["rundll32", "url.dll,FileProtocolHandler", this.address]);
        } else { if (JThrowable.pending !== null) return; if (JString.startsWith1(system, "mac")) { if (JThrowable.pending !== null) return;
            command = StaticArray.fromArray<string | null>(["open", this.address]);
        } else { if (JThrowable.pending !== null) return;
            command = StaticArray.fromArray<string | null>(["xdg-open", this.address]);
        } } if (JThrowable.pending !== null) return;
        new ProcessBuilder().jinit_ProcessBuilder_1(command)!.start(); if (JThrowable.pending !== null) return;
    }
}

// A process waits when nobody reads what it prints. 
export class Output extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.canvas.Output";
    }
    input: JInputStream | null = null;

    jfields_Output(): void {
        
    }
        

        jinit_Output_1(input: JInputStream | null): Output {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Output();
            this.input = input;
            return this;
        }
        

        run(): void {
            if (JThrowable.pending !== null) return;
            let bytes: StaticArray<i8> | null = new StaticArray<i8>(4096);
            do {
                while ((this.input!.read1(bytes) >= 0) && JThrowable.pending === null) {
                } if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null && JThrowable.pending instanceof JIOException) {
                let closed: JIOException | null = changetype<JIOException | null>(JThrowable.take());
            } if (JThrowable.pending !== null) return;
        }
}

