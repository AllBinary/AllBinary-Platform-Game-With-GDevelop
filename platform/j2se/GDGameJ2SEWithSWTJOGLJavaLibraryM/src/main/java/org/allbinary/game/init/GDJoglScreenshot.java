package org.allbinary.game.init;

import com.jogamp.opengl.GL;
import com.jogamp.opengl.GL2;
import java.io.File;
import java.nio.ByteBuffer;
import org.allbinary.game.layout.GDScreenshot;
import org.allbinary.graphics.threed.GLHolder;
import org.allbinary.graphics.threed.SWTJOGLProcessor;
import org.eclipse.swt.SWT;
import org.eclipse.swt.graphics.ImageData;
import org.eclipse.swt.graphics.ImageLoader;
import org.eclipse.swt.graphics.PaletteData;
import org.eclipse.swt.graphics.Point;
import org.eclipse.swt.widgets.Display;

/** Saves the last frame that OpenGL showed. */
public final class GDJoglScreenshot extends GDScreenshot {
    @Override
    public void save(final String filename) throws Exception {
        final File target = new File(filename).getAbsoluteFile();
        final ImageLoader loader = new ImageLoader();
        Display.getDefault().syncExec(new Runnable() {
            public void run() {
                loader.data = new ImageData[] {GDJoglScreenshot.this.read(SWTJOGLProcessor.getInstance().glHolder)};
            }
        });
        target.getParentFile().mkdirs();
        loader.save(target.toString(), SWT.IMAGE_PNG);
    }

    private ImageData read(final GLHolder holder) {
        if (!holder.isCreated || holder.canvas.isDisposed()) {
            throw new IllegalStateException("No game frame available");
        }
        final Point size = holder.canvas.getSize();
        final ByteBuffer pixels = ByteBuffer.allocateDirect(size.x * size.y * 3);
        holder.canvas.setCurrent();
        holder.context.makeCurrent();
        try {
            final GL2 gl = holder.context.getGL().getGL2();
            gl.glPixelStorei(GL.GL_PACK_ALIGNMENT, 1);
            gl.glReadBuffer(GL.GL_FRONT);
            gl.glReadPixels(0, 0, size.x, size.y, GL.GL_RGB, GL.GL_UNSIGNED_BYTE, pixels);
            gl.glReadBuffer(GL.GL_BACK);
        } finally {
            holder.context.release();
        }
        final ImageData image = new ImageData(size.x, size.y, 24, new PaletteData(0xff0000, 0xff00, 0xff));
        // OpenGL starts with the bottom row.
        for (int y = 0; y < size.y; y++) {
            pixels.position((size.y - 1 - y) * size.x * 3);
            pixels.get(image.data, y * image.bytesPerLine, size.x * 3);
        }
        return image;
    }
}
