package org.allbinary.game.scene3d;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import java.io.IOException;
import java.io.InputStream;
import javax.microedition.khronos.opengles.GL10;

/** Android normal-map loading and indexed water drawing. */
final class GDGlesWater extends GDSceneWaveSurface {
    interface Factory {
        GDGlesWater create(final AssetManager assets) throws IOException;
    }

    private static Pixels read(final AssetManager assets,final String file) throws IOException {
        if (file.isEmpty()) { return new Pixels(0,0); }
        try (final InputStream input=assets.open(GDGlesScene.ROOT+file)) {
            final Bitmap image=BitmapFactory.decodeStream(input);
            if (image==null) { throw new IOException("Invalid normal map "+file); }
            final Pixels pixels=new Pixels(image.getWidth(),image.getHeight());
            image.getPixels(pixels.argb,0,pixels.width,0,0,pixels.width,pixels.height);
            image.recycle();
            return pixels;
        }
    }

    GDGlesWater(final AssetManager assets,final String map,final String color,final String crest,final double[] spec) throws IOException {
        super(GDGlesWater.read(assets,map),color,crest,spec);
    }

    void draw(final GL10 gl,final double elapsed) {
        this.update(elapsed);
        gl.glDisable(GL10.GL_TEXTURE_2D);
        gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
        gl.glEnableClientState(GL10.GL_VERTEX_ARRAY);
        gl.glEnableClientState(GL10.GL_COLOR_ARRAY);
        gl.glDepthMask(this.opaque);
        this.vertices.position(0);
        gl.glVertexPointer(3,GL10.GL_FLOAT,28,this.vertices);
        this.vertices.position(3);
        gl.glColorPointer(4,GL10.GL_FLOAT,28,this.vertices);
        gl.glDrawElements(GL10.GL_TRIANGLES,this.indices.capacity(),GL10.GL_UNSIGNED_SHORT,this.indices);
        gl.glDepthMask(true);
        gl.glDisableClientState(GL10.GL_COLOR_ARRAY);
        gl.glColor4f(1,1,1,1);
        gl.glEnable(GL10.GL_TEXTURE_2D);
    }
}
