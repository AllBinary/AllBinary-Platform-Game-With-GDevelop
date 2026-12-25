package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL;
import com.jogamp.opengl.GL2;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import javax.imageio.ImageIO;

/** Transparent water mesh with travelling waves and normal-map highlights. */
final class GDSceneWater {
    private final BufferedImage[] normals;
    private final float[] color;
    private final float[] crest;
    private final double[] spec;
    private final int cols;
    private final int rows;

    GDSceneWater(final String map,final String color,final String crest,final double[] spec) throws IOException {
        this.normals=map.isEmpty() ? new BufferedImage[0] : new BufferedImage[]{ImageIO.read(new ByteArrayInputStream(GDGlbMesh.bytes(map)))};
        this.color=GDLighting3D.color(color);
        this.crest=GDLighting3D.color(crest);
        this.spec=spec;
        if (!(spec[7]>0 && spec[9]>0 && spec[3]>0 && spec[4]>0)) { throw new IOException("Water3D size"); }
        this.cols=Math.max(2,Math.min(200,(int)Math.ceil(5*spec[3]/spec[9])));
        this.rows=Math.max(2,Math.min(200,(int)Math.ceil(5*spec[4]/spec[9])));
        System.out.println("Water surface triangles="+2*this.rows*this.cols);
    }

    private void point(final GL2 gl,final int i,final int j,final double t) {
        final double[] p=this.spec;
        final double x=p[3]*i/this.cols;
        final double y=p[4]*j/this.rows;
        final double wave=0.6*Math.sin(2*Math.PI*x/p[9]+t)+0.4*Math.cos(2*Math.PI*y/p[9]-t);
        final double light;
        if (this.normals.length==0) {
            light=0.16+Math.max(0,wave-0.6)*1.8;
        } else {
            final BufferedImage map=this.normals[0];
            final int u=(int)(((x/p[7]+t*0.02)%1)*map.getWidth());
            final int v=(int)(((y/p[7]+t*0.015)%1)*map.getHeight());
            light=Math.min(1,Math.max(0,(map.getRGB(u,v)>>16&255)/255.0-0.4+wave*p[11]));
        }
        gl.glColor4d(this.color[0]+light*(this.crest[0]-this.color[0]),this.color[1]+light*(this.crest[1]-this.color[1]),
                this.color[2]+light*(this.crest[2]-this.color[2]),p[6]/255.0);
        gl.glVertex3d(x-p[3]/2,p[4]/2-y,p[8]*wave);
    }

    void draw(final GL2 gl,final double elapsed) {
        final double[] p=this.spec;
        gl.glPushMatrix();
        gl.glTranslated(p[0]+p[3]/2,-p[1]-p[4]/2,p[2]);
        gl.glRotated(-p[5],0,0,1);
        gl.glDisable(GL.GL_TEXTURE_2D);
        gl.glDepthMask(p[6]>=255);
        for (int j=0;j<this.rows;j++) {
            gl.glBegin(GL.GL_TRIANGLE_STRIP);
            for (int i=0;i<=this.cols;i++) {
                this.point(gl,i,j,elapsed*p[10]);
                this.point(gl,i,j+1,elapsed*p[10]);
            }
            gl.glEnd();
        }
        gl.glColor4f(1,1,1,1);
        gl.glDepthMask(true);
        gl.glEnable(GL.GL_TEXTURE_2D);
        gl.glPopMatrix();
    }
}
