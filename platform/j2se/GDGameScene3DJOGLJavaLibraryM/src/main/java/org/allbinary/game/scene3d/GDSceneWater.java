package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL2;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import javax.imageio.ImageIO;

/** Desktop water texture and draw bindings. */
final class GDSceneWater extends GDSceneWaveSurface {
    private static Pixels read(final String file) throws IOException {
        if (file.isEmpty()) { return new Pixels(0,0); }
        final BufferedImage image=ImageIO.read(new ByteArrayInputStream(GDGlbMesh.bytes(file)));
        if (image==null) { throw new IOException("Invalid normal map "+file); }
        final Pixels pixels=new Pixels(image.getWidth(),image.getHeight());
        image.getRGB(0,0,pixels.width,pixels.height,pixels.argb,0,pixels.width);
        return pixels;
    }

    GDSceneWater(final String map,final String color,final String crest,final double[] spec) throws IOException {
        super(GDSceneWater.read(map),color,crest,spec);
    }

    void draw(final GL2 gl,final double elapsed) {
        this.update(elapsed);
        gl.glDisable(GL2.GL_TEXTURE_2D);
        gl.glDisableClientState(GL2.GL_TEXTURE_COORD_ARRAY);
        gl.glEnableClientState(GL2.GL_VERTEX_ARRAY);
        gl.glEnableClientState(GL2.GL_COLOR_ARRAY);
        gl.glDepthMask(this.opaque);
        this.vertices.position(0);
        gl.glVertexPointer(3,GL2.GL_FLOAT,28,this.vertices);
        this.vertices.position(3);
        gl.glColorPointer(4,GL2.GL_FLOAT,28,this.vertices);
        gl.glDrawElements(GL2.GL_TRIANGLES,this.indices.capacity(),GL2.GL_UNSIGNED_SHORT,this.indices);
        gl.glDepthMask(true);
        gl.glDisableClientState(GL2.GL_COLOR_ARRAY);
        gl.glDisableClientState(GL2.GL_VERTEX_ARRAY);
        gl.glColor4f(1,1,1,1);
        gl.glEnable(GL2.GL_TEXTURE_2D);
    }
}
