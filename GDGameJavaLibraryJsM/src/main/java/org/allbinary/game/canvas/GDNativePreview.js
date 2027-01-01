/* Generated Code Do Not Modify */
var _a, _b;
var _c;
import { System } from '../../../../java/lang/System.js';
import { Integer } from '../../../../java/lang/Integer.js';
import { StringBuilder } from '../../../../java/lang/StringBuilder.js';
import { Thread } from '../../../../java/lang/Thread.js';
import { File } from '../../../../java/io/File.js';
//not GWT import const File
import { FileOutputStream } from '../../../../java/io/FileOutputStream.js';
//not GWT import const FileOutputStream
import { IOException } from '../../../../java/io/IOException.js';
//not GWT import const InputStream
import { HttpURLConnection } from '../../../../java/net/HttpURLConnection.js';
//not GWT import const HttpURLConnection
//not plain js import { URL } 
const URL = ((_c = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.net) === null || _b === void 0 ? void 0 : _b.URL) !== null && _c !== void 0 ? _c : class {
});
import { URLEncoder } from '../../../../java/net/URLEncoder.js';
//not GWT import const URLEncoder
//not plain js import { LogUtil } 
const LogUtil = globalThis.org.allbinary.logic.communication.log.LogUtil;
//Current folder imports from return types, extended types, and scope (deduplicated)
import { GDPreview } from './GDPreview.js';
//sameFolderImports - not GWT import - same folder const Process
import { ProcessBuilder } from './ProcessBuilder.js';
//sameFolderImports - not GWT import - same folder const ProcessBuilder
//import { Output } from './Output.js';
//sameFolderImports - not GWT import - same folder const Output
function jr$big(a) { return globalThis.BigInt(a); }
function jr$int(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.intValue(); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a - b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) - jr$big(b)); }
function jr$null() { throw new TypeError('null'); }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
export class GDNativePreview extends GDPreview {
    static installConfigured() {
        let home = System.getProperty("allbinary.gd.preview", "");
        ;
        if (home.length == 0 || !GDNativePreview.library(new File(home)).isFile()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        GDPreview.install(new GDNativePreview(new File(home), jr$int(Integer.getInteger("allbinary.gd.preview.port", 8097))));
        GDPreview.getInstance().load("");
    }
    static library(home) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return new File(new File(home, "lib"), "preview.jar");
    }
    constructor(home, port) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.lockObject = {};
        this.isShown = false;
        this.lastShow = 0;
        this.isRunning = false;
        this.lastProject = "";
        this.home = home.getAbsoluteFile();
        this.address = "http://127.0.0.1:" + port + "/";
    }
    load(path) {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 
        //mutex.withLock
        this.project = path;
        this.edited =
            null;
        this.shownEdited =
            null;
        this.start();
    }
    show$overload1() {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 
        //mutex.withLock
        if (this.isHeld()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.isShown = true;
        this.start();
    }
    show$overload2(path, text) {
        //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
        //synchronized(this.lockObject) 
        //mutex.withLock
        if (this.isHeld()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let isSame = (text ==
            null
            ? this.shownEdited ==
                null
            : (text === this.shownEdited));
        ;
        if (!isSame) {
            this.project = path;
            this.edited = text;
            this.shownEdited = text;
        }
        this.isShown = true;
        this.start();
    }
    isHeld() {
        let time = Date.now();
        ;
        let isHeld = jr$lsub(time, this.lastShow) < GDNativePreview.HELD_MILLIS;
        ;
        this.lastShow = time;
        //if statement needs to be on the same line and ternary does not work the same way.
        return isHeld;
    }
    start() {
        if (!this.isRunning) {
            this.isRunning = true;
            let thread = new Thread(this, "GDPreview");
            ;
            thread.setDaemon(true);
            thread.start();
        }
    }
    run() {
        while (true) {
            let nextProject;
            ;
            let nextEdited;
            ;
            let isNextShown = false;
            ;
            //TWB - This is not allowed for TypeScript native. Instead use Coroutine logic instead.
            //synchronized(this.lockObject) 
            //mutex.withLock
            nextProject = this.project;
            nextEdited = this.edited;
            isNextShown = this.isShown;
            this.project =
                null;
            this.edited =
                null;
            this.isShown = false;
            if (nextProject ==
                null
                && !isNextShown) {
                this.isRunning = false;
                //if statement needs to be on the same line and ternary does not work the same way.
                return;
            }
            try {
                let isNew = this.connect();
                ;
                let path = (nextProject ==
                    null
                    && isNew ? this.lastProject : nextProject);
                ;
                if (path !=
                    null
                    && path.length > 0) {
                    this.lastProject = path;
                    let file = new File(path);
                    ;
                    let command = GDNativePreview.LOAD + URLEncoder.encode(file.getAbsoluteFile().getParent(), GDNativePreview.ENCODING);
                    ;
                    if (nextEdited !=
                        null) {
                        command = command + GDNativePreview.EDITED + URLEncoder.encode(this.write(nextEdited).getPath(), GDNativePreview.ENCODING);
                    }
                    this.request(command);
                }
                if (isNextShown && !(this.request(GDNativePreview.SHOW) === GDNativePreview.OPEN)) {
                    this.open();
                }
            }
            catch (caught) {
                {
                    const e = caught;
                    this.logUtil.put("The preview server did not answer", this, "run", e);
                }
            }
        }
    }
    //@Throws(IOException.constructor)
    write(text) {
        let folder = new File(new File(this.home, "work"), "edited");
        ;
        folder.mkdirs();
        let file = new File(folder, "game.json");
        ;
        let output = new FileOutputStream(file);
        ;
        try {
            output.write(text.getBytes(GDNativePreview.ENCODING));
        }
        finally {
            output.close();
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return file;
    }
    //@Throws(Exception.constructor)
    connect() {
        if (this.isAnswering()) {
            if (this.request(GDNativePreview.STATUS).indexOf(GDNativePreview.PROTOCOL) >= 0) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return false;
            }
            this.request(GDNativePreview.STOP);
            for (let index = 0; index < GDNativePreview.TRIES && this.isAnswering(); index = index + 1 | 0) {
                Thread.sleep(GDNativePreview.TRY_MILLIS);
            }
        }
        let java = System.getProperty("allbinary.gd.preview.java", new File(new File(System.getProperty("java.home"), "bin"), "java").getPath());
        ;
        let builder = new ProcessBuilder([
            java, "-Xmx2500m", "-Dallbinary.preview.parent=true", "-Djava.io.tmpdir=" + new File(this.home, "work").getPath(), "-jar", GDNativePreview.library(this.home).getPath(), new URL(this.address).getPort() + "", this.home.getPath()
        ]);
        ;
        builder.directory(new File(new File(this.home, "templates"), "GDToolJavaLibraryM"));
        builder.redirectErrorStream(true);
        this.process = builder.start();
        let output = new Thread(new GDNativePreview.Output(this.process.getInputStream()), "GDPreviewOutput");
        ;
        output.setDaemon(true);
        output.start();
        for (let index = 0; index < GDNativePreview.TRIES; index++) {
            Thread.sleep(GDNativePreview.TRY_MILLIS);
            if (this.isAnswering()) {
                //if statement needs to be on the same line and ternary does not work the same way.
                return true;
            }
        }
        this.process.destroy();
        throw new IOException(this.address);
    }
    isAnswering() {
        try {
            this.request(GDNativePreview.STATUS);
            //if statement needs to be on the same line and ternary does not work the same way.
            return true;
        }
        catch (caught) {
            if (caught instanceof IOException) {
                const notStarted = caught;
                //if statement needs to be on the same line and ternary does not work the same way.
                return false;
            }
            else {
                throw caught;
            }
        }
    }
    //@Throws(IOException.constructor)
    request(command) {
        let connection = new URL(this.address + "preview/" + command).openConnection();
        ;
        connection.setConnectTimeout(GDNativePreview.CONNECT_MILLIS);
        connection.setReadTimeout(GDNativePreview.READ_MILLIS);
        try {
            if (connection.getResponseCode() != HttpURLConnection.HTTP_OK) {
                throw new IOException(command + " " + connection.getResponseCode());
            }
            let answer = new StringBuilder();
            ;
            let input = connection.getInputStream();
            ;
            try {
                let next = input.read();
                ;
                while (next != -1) {
                    answer.append(String.fromCharCode(next));
                    next = input.read();
                }
            }
            finally {
                input.close();
            }
            //if statement needs to be on the same line and ternary does not work the same way.
            return answer.toString();
            ;
        }
        finally {
            connection.disconnect();
        }
    }
    //@Throws(IOException.constructor)
    open() {
        if (("true" === System.getProperty("allbinary.test.blockExternalLaunch"))) {
            this.logUtil.putF("Blocked " + this.address, this, "open");
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let system = System.getProperty("os.name", "").toLowerCase();
        ;
        let command;
        ;
        if (system.startsWith("windows")) {
            command = [
                "rundll32", "url.dll,FileProtocolHandler", this.address
            ];
        }
        else if (system.startsWith("mac")) {
            command = [
                "open", this.address
            ];
        }
        else {
            command = [
                "xdg-open", this.address
            ];
        }
        new ProcessBuilder(command).start();
    }
}
// A process waits when nobody reads what it prints. 
//inner= member=true isStatic=static
GDNativePreview.Output = class Output extends Object {
    constructor(input) {
        super();
        this.input = input;
    }
    run() {
        let bytes = new Array(4096).fill(0);
        ;
        try {
            while (this.input.read(bytes) >= 0) {
            }
        }
        catch (caught) {
            if (caught instanceof IOException) {
                const closed = caught;
            }
            else {
                throw caught;
            }
        }
    }
};
GDNativePreview.LOAD = "load?project=";
GDNativePreview.EDITED = "&game=";
GDNativePreview.STOP = "stop";
GDNativePreview.PROTOCOL = "\"protocol\":3";
GDNativePreview.ENCODING = "UTF-8";
GDNativePreview.STATUS = "status";
GDNativePreview.SHOW = "show";
GDNativePreview.OPEN = "open";
GDNativePreview.HELD_MILLIS = 500;
GDNativePreview.TRIES = 100;
GDNativePreview.TRY_MILLIS = 200;
GDNativePreview.CONNECT_MILLIS = 1000;
GDNativePreview.READ_MILLIS = 5000;
