package org.allbinary.game.scene3d;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.nio.ShortBuffer;

/** Travelling water surface and normal-map lighting shared by native OpenGL renderers. */
class GDSceneWaveSurface {
    static final class Pixels {
        final int width;
        final int height;
        final int[] argb;

        Pixels(final int width,final int height) {
            this.width=width;
            this.height=height;
            this.argb=new int[width*height];
        }
    }

    private final Pixels normals;
    private final float[] color;
    private final float[] crest;
    private final double[] spec;
    private final int cols;
    private final int rows;
    final FloatBuffer vertices;
    final ShortBuffer indices;
    final boolean opaque;

    GDSceneWaveSurface(final Pixels normals,final String color,final String crest,final double[] spec) throws IOException {
        this.normals=normals;
        this.color=GDSceneLights.color(color);
        this.crest=GDSceneLights.color(crest);
        this.spec=spec;
        if (!(spec[7]>0 && spec[9]>0 && spec[3]>0 && spec[4]>0)) { throw new IOException("Water3D size"); }
        this.cols=Math.max(2,Math.min(200,(int)Math.ceil(5*spec[3]/spec[9])));
        this.rows=Math.max(2,Math.min(200,(int)Math.ceil(5*spec[4]/spec[9])));
        this.opaque=spec[6]>=255;
        this.vertices=ByteBuffer.allocateDirect(28*(this.cols+1)*(this.rows+1)).order(ByteOrder.nativeOrder()).asFloatBuffer();
        this.indices=ByteBuffer.allocateDirect(12*this.rows*this.cols).order(ByteOrder.nativeOrder()).asShortBuffer();
        for (int row=0;row<this.rows;row++) {
            for (int col=0;col<this.cols;col++) {
                final int i=row*(this.cols+1)+col;
                final int next=i+this.cols+1;
                this.indices.put((short)i).put((short)next).put((short)(i+1));
                this.indices.put((short)(i+1)).put((short)next).put((short)(next+1));
            }
        }
        this.indices.rewind();
        System.out.println("Water surface triangles="+2*this.rows*this.cols);
    }

    void update(final double elapsed) {
        final double[] p=this.spec;
        final double t=elapsed*p[10];
        final double c=Math.cos(Math.toRadians(-p[5]));
        final double s=Math.sin(Math.toRadians(-p[5]));
        this.vertices.clear();
        for (int j=0;j<=this.rows;j++) {
            final double y=p[4]*j/this.rows;
            final double dy=p[4]/2-y;
            final double swell=0.4*Math.cos(2*Math.PI*y/p[9]-t);
            for (int i=0;i<=this.cols;i++) {
                final double x=p[3]*i/this.cols;
                final double dx=x-p[3]/2;
                final double wave=0.6*Math.sin(2*Math.PI*x/p[9]+t)+swell;
                final double light;
                if (this.normals.argb.length==0) {
                    light=0.16+Math.max(0,wave-0.6)*1.8;
                } else {
                    final int u=(int)(((x/p[7]+t*0.02)%1)*this.normals.width);
                    final int v=(int)(((y/p[7]+t*0.015)%1)*this.normals.height);
                    final int red=(this.normals.argb[v*this.normals.width+u]>>16)&255;
                    light=Math.min(1,Math.max(0,red/255.0-0.4+wave*p[11]));
                }
                this.vertices.put((float)(p[0]+p[3]/2+c*dx-s*dy));
                this.vertices.put((float)(-p[1]-p[4]/2+s*dx+c*dy));
                this.vertices.put((float)(p[2]+p[8]*wave));
                for (int k=0;k<3;k++) { this.vertices.put((float)(this.color[k]+light*(this.crest[k]-this.color[k]))); }
                this.vertices.put((float)(p[6]/255.0));
            }
        }
        this.vertices.flip();
    }
}
