package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL;
import com.jogamp.opengl.GL2;
import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.nio.IntBuffer;
import java.util.HashMap;
import java.util.HashSet;

/** Heightfield from Terrain3D's relief and signed sculpt residuals. */
final class GDSceneTerrain {
    private final double left;
    private final double top;
    private final double width;
    private final double height;
    private final int resolution;
    private final int stride;
    private final float[] heights;
    private final FloatBuffer vertices;
    private final FloatBuffer[] colors=new FloatBuffer[4];
    private final String[] textures=new String[4];
    private final boolean[] holes;
    private final FloatBuffer coordinates;
    private final IntBuffer triangles;
    void collect(final HashSet<String> assets) {
        for (final String image : this.textures) { if (!image.isEmpty()) { assets.add(image); } }
    }

    private static double sample(final int x,final int y,final int seed) {
        int bits=x*374761393+y*668265263+seed*982451653;
        bits=(bits^(bits>>>13))*1274126177;
        return Integer.toUnsignedLong(bits^(bits>>>16))/4294967296.0;
    }

    private static double interpolate(final double start,final double end,final double fraction) {
        return start+fraction*(end-start);
    }

    private static double noise(final double x,final double y,final int seed) {
        final int i=(int)Math.floor(x);
        final int j=(int)Math.floor(y);
        final double a=x-i;
        final double b=y-j;
        final double tx=a*a*(3-2*a);
        final double ty=b*b*(3-2*b);
        return interpolate(interpolate(sample(i,j,seed),sample(i+1,j,seed),tx),
                interpolate(sample(i,j+1,seed),sample(i+1,j+1,seed),tx),ty);
    }

    private static double relief(final String type,final double x,final double y,final int seed) {
        if (type.equals("Flat")) { return 0; }
        final boolean hills="Hills".equals(type);
        if (!hills && !"Mountains".equals(type)) { throw new IllegalArgumentException("Unsupported relief "+type); }
        double frequency=hills?3:2.5;
        double amplitude=0.5;
        double sum=0;
        for (int i=0;i<5;i++) {
            sum+=amplitude*noise(x*frequency,y*frequency,seed+i);
            amplitude/=2;
            frequency*=2;
        }
        final double value=sum/0.96875;
        return hills?0.05+0.5*value*value:0.9*Math.pow(1-Math.abs(2*value-1),2.5);
    }

    private static int integer(final DataInputStream input) throws IOException {
        int result=0;
        for (int shift=0;shift<=28;shift+=7) {
            final int next=input.readUnsignedByte();
            result|=(next&127)<<shift;
            if (next<128) { return result; }
        }
        throw new IOException("Invalid terrain data");
    }

    private int[] residuals(final String resource) throws IOException {
        final int[] result=new int[this.heights.length];
        if (resource.isEmpty()) { return result; }
        try (final DataInputStream stream=new DataInputStream(new ByteArrayInputStream(GDGlbMesh.bytes(resource)))) {
            int zeros=0;
            for (int index=0;index<result.length;index++) {
                int delta=0;
                if (zeros>0) { zeros--; }
                else {
                    final int code=integer(stream);
                    if (code==0) {
                        zeros=integer(stream)-1;
                        if (zeros<0 || zeros>=result.length-index) { throw new IOException("Invalid zero run"); }
                    } else { delta=(code>>>1)^-(code&1); }
                }
                if (index%this.stride!=0) {
                    delta+=result[index-1];
                    if (index>=this.stride) { delta-=result[index-this.stride-1]; }
                }
                if (index>=this.stride) { delta+=result[index-this.stride]; }
                result[index]=delta;
            }
        }
        return result;
    }

    GDSceneTerrain(final String image,final String data,final String type,final int seed,final int resolution,
            final double x,final double y,final double z,final double width,final double height,final double depth,final double repeat,
            final String edits,final String[] layers) throws Exception {
        if (width<=0 || height<=0 || repeat<=0 || resolution<1 || resolution>1024) { throw new IOException("Invalid terrain dimensions"); }
        this.textures[0]=image;
        System.arraycopy(layers,0,this.textures,1,3);
        this.left=x;
        this.top=y;
        this.width=width;
        this.height=height;
        this.resolution=resolution;
        this.stride=resolution+1;
        final int total=this.stride*this.stride;
        this.heights=new float[total];
        this.vertices=ByteBuffer.allocateDirect(12*total).order(ByteOrder.nativeOrder()).asFloatBuffer();
        this.holes=new boolean[total];
        for (int layer=0;layer<4;layer++) {
            if (!this.textures[layer].isEmpty()) {
                this.colors[layer]=ByteBuffer.allocateDirect(16*total).order(ByteOrder.nativeOrder()).asFloatBuffer();
            }
        }
        this.coordinates=ByteBuffer.allocateDirect(8*total).order(ByteOrder.nativeOrder()).asFloatBuffer();
        this.triangles=ByteBuffer.allocateDirect(24*resolution*resolution).order(ByteOrder.nativeOrder()).asIntBuffer();
        for (int row=0;row<=resolution;row++) {
            for (int col=0;col<=resolution;col++) {
                this.heights[row*this.stride+col]=(float)relief(type,col/(double)resolution,row/(double)resolution,seed);
            }
        }
        final GDSceneTerrainBrush brushes=new GDSceneTerrainBrush(resolution,this.heights);
        brushes.apply(edits);
        final int[] changes=this.residuals(data);
        double highest=Double.NEGATIVE_INFINITY;
        double lowest=Double.POSITIVE_INFINITY;
        for (int j=0;j<=resolution;j++) {
            for (int i=0;i<=resolution;i++) {
                final double u=i/(double)resolution;
                final double v=j/(double)resolution;
                final int index=j*this.stride+i;
                final float base=this.heights[index];
                final int offset=index*4;
                this.holes[index]=(brushes.splat[offset]|brushes.splat[offset+1]|brushes.splat[offset+2]|brushes.splat[offset+3])==0;
                final double fraction=Math.max(0,Math.min(1,base+changes[index]/65535.0));
                final float surface=(float)(z+depth*fraction);
                this.heights[index]=surface;
                highest=Math.max(highest,surface);
                lowest=Math.min(lowest,surface);
                this.vertices.put((float)(x+u*width)).put((float)(-y-v*height)).put(surface);
                this.coordinates.put((float)(u*width/repeat)).put((float)(v*height/repeat));
                if (i<resolution && j<resolution) {
                    this.triangles.put(index).put(index+this.stride).put(index+1);
                    this.triangles.put(index+1).put(index+this.stride).put(index+this.stride+1);
                }
            }
        }
        for (int i=0;i<total;i++) {
            final double dx=i%this.stride==0?0:(this.heights[i]-this.heights[i-1])*resolution/width;
            final double dy=i<this.stride?0:(this.heights[i]-this.heights[i-this.stride])*resolution/height;
            final float brightness=(float)(0.5+0.5*Math.max(0,(1-dx*0.5-dy*0.5)/Math.sqrt(1+dx*dx+dy*dy)));
            int sum=0;
            for (int layer=0;layer<4;layer++) {
                final int amount=brushes.splat[i*4+layer]&255;
                sum+=amount;
                if (!this.textures[layer].isEmpty()) {
                    this.colors[layer].put(brightness).put(brightness).put(brightness).put(sum==0 ? 0 : amount/(float)sum);
                } else if (amount!=0) { throw new IOException("Painted terrain layer without a texture"); }
            }
        }
        this.vertices.rewind();
        for (int layer=0;layer<4;layer++) {
            if (!this.textures[layer].isEmpty()) { this.colors[layer].rewind(); }
        }
        this.coordinates.rewind();
        this.triangles.rewind();
        System.out.println("Terrain resolution="+resolution+" min="+lowest+" max="+highest+" triangles="+this.triangles.capacity()/3);
    }

    double ground(final double x,final double y) {
        final double u=(x-this.left)*this.resolution/this.width;
        final double v=(y-this.top)*this.resolution/this.height;
        if (u<0 || v<0 || u>this.resolution || v>this.resolution) { return Double.NEGATIVE_INFINITY; }
        if (this.holes[(int)Math.round(v)*this.stride+(int)Math.round(u)]) { return Double.NEGATIVE_INFINITY; }
        final int i=Math.min(this.resolution-1,(int)u);
        final int j=Math.min(this.resolution-1,(int)v);
        final double dx=u-i;
        final double dy=v-j;
        final int at=i+j*this.stride;
        final float right=this.heights[at+1];
        final float below=this.heights[at+this.stride];
        if (dx+dy<=1) {
            final float origin=this.heights[at];
            return origin+dx*(right-origin)+dy*(below-origin);
        }
        final float far=this.heights[at+this.stride+1];
        return far+(1-dx)*(below-far)+(1-dy)*(right-far);
    }

    void draw(final GL2 gl,final HashMap<String,Integer> ids) {
        gl.glEnable(GL2.GL_ALPHA_TEST);
        gl.glAlphaFunc(GL2.GL_GREATER,0);
        gl.glDepthFunc(GL.GL_LEQUAL);
        gl.glEnableClientState(GL2.GL_VERTEX_ARRAY);
        gl.glEnableClientState(GL2.GL_COLOR_ARRAY);
        gl.glEnableClientState(GL2.GL_TEXTURE_COORD_ARRAY);
        gl.glVertexPointer(3,GL.GL_FLOAT,0,this.vertices);
        gl.glTexCoordPointer(2,GL.GL_FLOAT,0,this.coordinates);
        for (int layer=0;layer<4;layer++) {
            if (this.textures[layer].isEmpty()) { continue; }
            gl.glBindTexture(GL.GL_TEXTURE_2D,ids.get(this.textures[layer]));
            gl.glColorPointer(4,GL.GL_FLOAT,0,this.colors[layer]);
            gl.glDrawElements(GL.GL_TRIANGLES,this.triangles.capacity(),GL.GL_UNSIGNED_INT,this.triangles);
        }
        gl.glDisableClientState(GL2.GL_TEXTURE_COORD_ARRAY);
        gl.glDisableClientState(GL2.GL_COLOR_ARRAY);
        gl.glDisableClientState(GL2.GL_VERTEX_ARRAY);
        gl.glColor4f(1,1,1,1);
    }
}
