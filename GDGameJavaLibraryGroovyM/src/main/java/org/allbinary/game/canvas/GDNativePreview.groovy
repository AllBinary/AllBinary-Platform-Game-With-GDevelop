/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import org.allbinary.logic.communication.log.LogUtil;

/**  * Native host opt-in. The preview server is a process of its own that stays ready between two previews, so the editor  * does not wait for it. It is in the folder allbinary.gd.preview, that has lib, runtime, templates, types, tsc and work.  */
@groovy.transform.CompileStatic
public final class GDNativePreview extends GDPreview implements Runnable {
    private static final String LOAD = 'load?project=';

    private static final String EDITED = '&game=';

    private static final String STOP = 'stop';

    //A server of an older editor that still runs cannot do what this one needs
    private static final String PROTOCOL = '\"protocol\":3';

    private static final String ENCODING = 'UTF-8';

    private static final String STATUS = 'status';

    private static final String SHOW = 'show';

    private static final String OPEN = 'open';

    //A held button asks again for each frame
    private static final int HELD_MILLIS = 500;

    private static final int TRIES = 100;

    private static final int TRY_MILLIS = 200;

    private static final int CONNECT_MILLIS = 1000;

    private static final int READ_MILLIS = 5000;

    private final LogUtil logUtil = LogUtil.getInstance();

    private final Object lockObject = new Object();

    private final File home;

    private final String address;

    private String project;

    //What the server shows when it is not in the file of the project
    private String edited;

    private String shownEdited;

    private boolean isShown;

    private long lastShow;

    private boolean isRunning;

    //The server ends with the input it has from this process
    private Process process;

    //A server that has to start again needs the project again
    private String lastProject = '';

    public static void installConfigured() {
        final String home = System.getProperty('allbinary.gd.preview', '');
        if (home.length() == 0 || !GDNativePreview.library(new File(home)).isFile()) {
            return;
        }
        GDPreview.install(new GDNativePreview(new File(home), Integer.getInteger('allbinary.gd.preview.port', 8097).intValue()));
        GDPreview.getInstance().load('');
    }

    public GDNativePreview(final File home, final int port) {
        this.@home = home.getAbsoluteFile();
        this.@address = 'http://127.0.0.1:' + port + '/';
    }

    private static File library(final File home) {
        return new File(new File(home, 'lib'), 'preview.jar');
    }

    /** An empty path only starts the server. */
    @Override
    public void load(final String path) {
        synchronized (this.lockObject) {
            this.@project = path;
            this.@edited = null;
            this.@shownEdited = null;
            this.start();
        }
    }

    @Override
    public void show() {
        synchronized (this.lockObject) {
            if (this.isHeld()) {
                return;
            }
            this.@isShown = true;
            this.start();
        }
    }

    @Override
    public void show(final String path, final String text) {
        synchronized (this.lockObject) {
            if (this.isHeld()) {
                return;
            }
            final boolean isSame = text == null ? this.shownEdited == null : text.equals(this.shownEdited);
            if (!isSame) {
                this.@project = path;
                this.@edited = text;
                this.@shownEdited = text;
            }
            this.@isShown = true;
            this.start();
        }
    }

    private boolean isHeld() {
        final long time = System.currentTimeMillis();
        final boolean isHeld = time - this.lastShow < GDNativePreview.HELD_MILLIS;
        this.@lastShow = time;
        return isHeld;
    }

    private void start() {
        if (!this.isRunning) {
            this.@isRunning = true;
            final Thread thread = new Thread(this, 'GDPreview');
            thread.setDaemon(true);
            thread.start();
        }
    }

    public void run() {
        while (true) {
            final String nextProject;
            final String nextEdited;
            final boolean isNextShown;
            synchronized (this.lockObject) {
                nextProject = this.project;
                nextEdited = this.edited;
                isNextShown = this.isShown;
                this.@project = null;
                this.@edited = null;
                this.@isShown = false;
                if (nextProject == null && !isNextShown) {
                    this.@isRunning = false;
                    return;
                }
            }
            try {
                final boolean isNew = this.connect();
                final String path = nextProject == null && isNew ? this.lastProject : nextProject;
                if (path != null && path.length() > 0) {
                    this.@lastProject = path;
                    final File file = new File(path);
                    String command = GDNativePreview.LOAD + URLEncoder.encode(file.getAbsoluteFile().getParent(), GDNativePreview.ENCODING);
                    if (nextEdited != null) {
                        command = command + GDNativePreview.EDITED + URLEncoder.encode(this.write(nextEdited).getPath(), GDNativePreview.ENCODING);
                    }
                    this.request(command);
                }
                if (isNextShown && !this.request(GDNativePreview.SHOW).equals(GDNativePreview.OPEN)) {
                    this.open();
                }
            } catch (final Exception e) {
                this.logUtil.put('The preview server did not answer', this, 'run', e);
            }
        }
    }

    /** The file of the project stays as it is. */
    private File write(final String text) throws IOException {
        final File folder = new File(new File(this.home, 'work'), 'edited');
        folder.mkdirs();
        final File file = new File(folder, 'game.json');
        final FileOutputStream output = new FileOutputStream(file);
        try {
            output.write(text.getBytes(GDNativePreview.ENCODING));
        } finally {
            output.close();
        }
        return file;
    }

    /** Returns whether the server is a new one. */
    private boolean connect() throws Exception {
        if (this.isAnswering()) {
            if (this.request(GDNativePreview.STATUS).indexOf(GDNativePreview.PROTOCOL) >= 0) {
                return false;
            }
            this.request(GDNativePreview.STOP);
            for (int index = 0; index < GDNativePreview.TRIES && this.isAnswering(); index++) {
                Thread.sleep(GDNativePreview.TRY_MILLIS);
            }
        }
        final String java = System.getProperty('allbinary.gd.preview.java', new File(new File(System.getProperty('java.home'), 'bin'), 'java').getPath());
        final ProcessBuilder builder = new ProcessBuilder(new String[] {java, '-Xmx2500m', '-Dallbinary.preview.parent=true', '-Djava.io.tmpdir=' + new File(this.home, 'work').getPath(), '-jar', GDNativePreview.library(this.home).getPath(), new URL(this.address).getPort() + '', this.home.getPath()});
        //The templates have paths from here
        builder.directory(new File(new File(this.home, 'templates'), 'GDToolJavaLibraryM'));
        builder.redirectErrorStream(true);
        this.@process = builder.start();
        final Thread output = new Thread(new Output(this.process.getInputStream()), 'GDPreviewOutput');
        output.setDaemon(true);
        output.start();
        for (int index = 0; index < GDNativePreview.TRIES; index++) {
            Thread.sleep(GDNativePreview.TRY_MILLIS);
            if (this.isAnswering()) {
                return true;
            }
        }
        this.process.destroy();
        throw new IOException(this.address);
    }

    private boolean isAnswering() {
        try {
            this.request(GDNativePreview.STATUS);
            return true;
        } catch (final IOException notStarted) {
            return false;
        }
    }

    private String request(final String command) throws IOException {
        final HttpURLConnection connection = ((HttpURLConnection) new URL(this.address + 'preview/' + command).openConnection());
        connection.setConnectTimeout(GDNativePreview.CONNECT_MILLIS);
        connection.setReadTimeout(GDNativePreview.READ_MILLIS);
        try {
            if (connection.getResponseCode() != HttpURLConnection.HTTP_OK) {
                throw new IOException(command + ' ' + connection.getResponseCode());
            }
            final StringBuilder answer = new StringBuilder();
            final InputStream input = connection.getInputStream();
            try {
                int next = input.read();
                while (next != -1) {
                    answer.append(((char) next));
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

    private void open() throws IOException {
        if ('true'.equals(System.getProperty('allbinary.test.blockExternalLaunch'))) {
            this.logUtil.putF('Blocked ' + this.address, this, 'open');
            return;
        }
        final String system = System.getProperty('os.name', '').toLowerCase();
        final String[] command;
        if (system.startsWith('windows')) {
            command = new String[] {'rundll32', 'url.dll,FileProtocolHandler', this.address};
        } else if (system.startsWith('mac')) {
            command = new String[] {'open', this.address};
        } else {
            command = new String[] {'xdg-open', this.address};
        }
        new ProcessBuilder(command).start();
    }

    /** A process waits when nobody reads what it prints. */
    private static final class Output implements Runnable {
        private final InputStream input;

        private Output(final InputStream input) {
            this.@input = input;
        }

        public void run() {
            final byte[] bytes = new byte[4096];
            try {
                while (this.input.read(bytes) >= 0) {
                }
            } catch (final IOException closed) {
            }
        }

    }

}


