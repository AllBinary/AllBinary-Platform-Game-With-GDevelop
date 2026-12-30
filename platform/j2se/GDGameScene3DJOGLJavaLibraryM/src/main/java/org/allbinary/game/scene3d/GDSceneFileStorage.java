package org.allbinary.game.scene3d;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.Properties;

/** Project, group and file names in events are property keys only. */
final class GDSceneFileStorage extends GDSceneStorage {
    private static final Object LOCK = new Object();
    private static final File FOLDER = new File(System.getProperty("user.home"),".allbinary");
    private static final File FILE = new File(GDSceneFileStorage.FOLDER,"scene3d.properties");

    private static Properties read() {
        final Properties data = new Properties();
        if (!GDSceneFileStorage.FILE.exists()) {
            return data;
        }
        try {
            final FileInputStream stream = new FileInputStream(GDSceneFileStorage.FILE);
            try {
                data.load(stream);
            } finally {
                stream.close();
            }
        } catch (final IOException error) {
            throw new IllegalStateException("Read scene storage",error);
        }
        return data;
    }

    @Override
    String get(final String key) {
        synchronized (GDSceneFileStorage.LOCK) {
            return GDSceneFileStorage.read().getProperty(key,"");
        }
    }

    @Override
    void put(final String key, final String value) {
        synchronized (GDSceneFileStorage.LOCK) {
            final Properties data = GDSceneFileStorage.read();
            if (value.equals(data.getProperty(key))) {
                return;
            }
            data.setProperty(key,value);
            try {
                if (!GDSceneFileStorage.FOLDER.isDirectory() && !GDSceneFileStorage.FOLDER.mkdirs()) {
                    throw new IOException("Cannot create scene storage directory");
                }
                final File staging = File.createTempFile("scene3d-", ".tmp",GDSceneFileStorage.FOLDER);
                try {
                    final FileOutputStream stream = new FileOutputStream(staging);
                    try {
                        data.store(stream,"AllBinary Scene3D");
                    } finally {
                        stream.close();
                    }
                    GDSceneFileStorage.commit(staging);
                } finally {
                    if (staging.exists() && !staging.delete()) {
                        staging.deleteOnExit();
                    }
                }
            } catch (final IOException error) {
                throw new IllegalStateException("Write scene storage",error);
            }
        }
    }

    private static void commit(final File staging) throws IOException {
        if (staging.renameTo(GDSceneFileStorage.FILE)) {
            return;
        }
        // Windows does not replace the destination in File.renameTo.
        final File backup = File.createTempFile("scene3d-", ".bak",GDSceneFileStorage.FOLDER);
        if (!backup.delete() || !GDSceneFileStorage.FILE.renameTo(backup)) {
            throw new IOException("Cannot back up scene storage");
        }
        if (!staging.renameTo(GDSceneFileStorage.FILE)) {
            if (!backup.renameTo(GDSceneFileStorage.FILE)) {
                throw new IOException("Previous scene storage retained in " + backup);
            }
            throw new IOException("Cannot replace scene storage");
        }
        if (!backup.delete()) {
            backup.deleteOnExit();
        }
    }
}
