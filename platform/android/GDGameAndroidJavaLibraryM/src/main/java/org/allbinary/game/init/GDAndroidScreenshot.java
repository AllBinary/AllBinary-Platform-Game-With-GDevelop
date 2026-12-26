package org.allbinary.game.init;

import android.content.Context;
import android.graphics.Bitmap;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import javax.microedition.lcdui.Image;
import org.allbinary.data.resource.ResourceUtil;
import org.allbinary.game.layout.GDScreenshot;

/** Save only the last complete game canvas in this application's private files directory. */
final class GDAndroidScreenshot extends GDScreenshot {
    private Image published = Image.createImageD();
    private boolean available;

    // The next draw uses a different buffer. A save cannot see a partial repaint.
    synchronized Image publish(final Image completed) {
        final Image reusable = this.available && this.published.getWidth() == completed.getWidth()
                && this.published.getHeight() == completed.getHeight()
                ? this.published : Image.createImageWH(completed.getWidth(), completed.getHeight());
        this.published = completed;
        this.available = true;
        return reusable;
    }

    private File files() {
        final Context context = ResourceUtil.getInstance().getContext();
        if (context == null) { throw new IllegalStateException("Missing Android application context"); }
        final File files = context.getFilesDir();
        if (files == null) { throw new IllegalStateException("Missing private application directory"); }
        return files;
    }

    @Override
    public String desktopPath() {
        return new File(this.files(), "screenshots").getAbsolutePath();
    }

    @Override
    public synchronized void save(final String filename) throws IOException {
        if (!this.available) { throw new IllegalStateException("No game frame available"); }
        final File directory = new File(this.files().getCanonicalFile(), "screenshots");
        final String name = new File(filename).getName();
        final File target = new File(directory, name);
        if (name.isEmpty() || ".".equals(name) || "..".equals(name) || name.indexOf('\\') >= 0
                || filename.indexOf(0) >= 0
                || (!name.equals(filename) && !new File(this.desktopPath(), name).getPath().equals(filename))) {
            throw new IOException("Expected a private screenshot filename");
        }
        if (!directory.equals(directory.getCanonicalFile()) || !target.equals(target.getCanonicalFile())) {
            throw new IOException("Screenshot path must not follow a link");
        }
        if (!directory.isDirectory() && !directory.mkdir() && !directory.isDirectory()) {
            throw new IOException("Cannot create the private screenshot directory");
        }

        // Publish the PNG only after successful compression so a failed save keeps the previous file.
        final File temporary = File.createTempFile("frame-", ".tmp", directory);
        try {
            try (final FileOutputStream out = new FileOutputStream(temporary)) {
                if (!this.published.getBitmap().compress(Bitmap.CompressFormat.PNG, 100, out)) {
                    throw new IOException("PNG encoding failed");
                }
            }
            if (!temporary.renameTo(target)) { throw new IOException("Cannot publish screenshot"); }
        } finally {
            if (temporary.exists()) { temporary.delete(); }
        }
    }
}
