package org.allbinary.game.scene3d;

import android.content.res.AssetManager;
import android.graphics.BitmapFactory;
import android.opengl.GLES30;
import java.nio.FloatBuffer;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.ShortBuffer;
import java.util.ArrayList;
import java.util.HashMap;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.game.scene3d.GDGlesScene.GlesActor;
import org.json.JSONArray;
import org.json.JSONObject;

/** Android assets and ES 1.1 and ES 3 drawing for shared Terrain3D height and splat data. */
final class GDGlesTerrain extends GDSceneTerrainData {
    interface Factory {
        GDGlesTerrain create(final AssetManager assets) throws Exception;
    }

    private final int[] textureNames=new int[4];
    private final ArrayList<ShortBuffer> bands=new ArrayList<>();
    private final int rows;

    static byte[] read(final AssetManager assets,final String name) throws IOException {
        if (name.isEmpty()) { return new byte[0]; }
        try (final InputStream stream=assets.open(GDGlesScene.ROOT+name);
                final ByteArrayOutputStream output=new ByteArrayOutputStream()) {
            final byte[] block=new byte[8192];
            int count;
            while ((count=stream.read(block))!=-1) {
                if (output.size()+count>32*1024*1024) { throw new IOException("Terrain size exceeds native limit"); }
                output.write(block,0,count);
            }
            return output.toByteArray();
        }
    }

    private static ArrayList<HashMap<String,String>> edits(final AssetManager assets,final String name) throws Exception {
        final ArrayList<HashMap<String,String>> result=new ArrayList<>();
        if (name.isEmpty()) { return result; }
        final JSONArray array=new JSONArray(new String(GDGlesTerrain.read(assets,name),"UTF-8"));
        for (int i=0;i<array.length();i++) {
            final JSONObject item=array.getJSONObject(i);
            final HashMap<String,String> values=new HashMap<>();
            for (final String key:GDSceneTerrainBrush.KEYS) {
                if (item.has(key)) { values.put(key,item.getString(key)); }
            }
            result.add(values);
        }
        return result;
    }

    GDGlesTerrain(final AssetManager assets,final String image,final String data,final String type,final int seed,final int resolution,
            final double x,final double y,final double z,final double width,final double height,final double depth,final double repeat,
            final String edits,final String[] layers,final String[] layerColors,final boolean wetShore,
            final double shoreZ,final double shoreFade) throws Exception {
        super(image,GDGlesTerrain.read(assets,data),type,seed,resolution,x,y,z,width,height,depth,
                repeat,GDGlesTerrain.edits(assets,edits),layers,layerColors,wetShore,shoreZ,shoreFade);
        // Split by complete rows so shared edge vertices remain stable on ES devices with 16-bit indices.
        this.rows=Math.min(resolution,65536/this.stride-1);
        for (int first=0;first<resolution;first+=this.rows) {
            final int length=6*resolution*Math.min(this.rows,resolution-first);
            final ShortBuffer band=ByteBuffer.allocateDirect(2*length).order(ByteOrder.nativeOrder()).asShortBuffer();
            for (int n=0;n<length;n++) {
                final int vertex=this.triangles.get(first*6*resolution+n)-first*this.stride;
                if (vertex<0 || vertex>=65536) { throw new IOException("Terrain index exceeds range"); }
                band.put((short)vertex);
            }
            band.rewind();
            this.bands.add(band);
        }
    }

    void upload(final GL10 gl,final GDGlesScene scene) throws Exception {
        for (int i=0;i<this.textures.length;i++) {
            if (!this.active[i] || this.textures[i].isEmpty()) { continue; }
            final GlesActor tile=new GlesActor("",this.textures[i],new String[0],false,false,true,0,0,0,1,1,1,0,0);
            tile.textureKey=tile.asset+"#terrain";
            scene.prepare(gl,tile);
            this.textureNames[i]=scene.meshes.get(tile.textureKey).textureName();
        }
    }

    private final int[] buffers=new int[6];

    private float slope(final int start,final int end,final int axis) {
        return (this.vertices.get(3*start+2)-this.vertices.get(3*end+2))
                /(this.vertices.get(3*end+axis)-this.vertices.get(3*start+axis));
    }

    void uploadLit(final AssetManager assets) throws IOException {
        final int count=this.vertices.capacity()/3;
        final FloatBuffer data=GDGlesMesh.floats(8*count);
        for (int i=0;i<count;i++) {
            final int col=i%this.stride;
            final float dx=this.slope(col==0 ? i : i-1,col==this.stride-1 ? i : i+1,0);
            final float dy=this.slope(Math.max(col,i-this.stride),Math.min(count-this.stride+col,i+this.stride),1);
            data.put(this.vertices.get(3*i)).put(this.vertices.get(3*i+1)).put(this.vertices.get(3*i+2));
            data.put(dx).put(dy).put(1);
            data.put(this.coordinates.get(2*i)).put(this.coordinates.get(2*i+1));
        }
        data.rewind();
        GLES30.glGenBuffers(this.buffers.length,this.buffers,0);
        GLES30.glBindBuffer(GLES30.GL_ARRAY_BUFFER,this.buffers[0]);
        GLES30.glBufferData(GLES30.GL_ARRAY_BUFFER,data.capacity()*4,data,GLES30.GL_STATIC_DRAW);
        this.triangles.rewind();
        GLES30.glBindBuffer(GLES30.GL_ELEMENT_ARRAY_BUFFER,this.buffers[1]);
        GLES30.glBufferData(GLES30.GL_ELEMENT_ARRAY_BUFFER,this.triangles.limit()*4,this.triangles,GLES30.GL_STATIC_DRAW);
        GLES30.glBindBuffer(GLES30.GL_ELEMENT_ARRAY_BUFFER,0);
        for (int i=0;i<this.textures.length;i++) {
            if (!this.active[i]) { continue; }
            this.colors[i].rewind();
            GLES30.glBindBuffer(GLES30.GL_ARRAY_BUFFER,this.buffers[i+2]);
            GLES30.glBufferData(GLES30.GL_ARRAY_BUFFER,16*count,this.colors[i],GLES30.GL_STATIC_DRAW);
            if (!this.textures[i].isEmpty()) {
                try (final InputStream input=assets.open(GDGlesScene.ROOT+this.textures[i])) {
                    this.textureNames[i]=GDGlesLighting.texture(BitmapFactory.decodeStream(input),true);
                }
            }
        }
    }

    void drawLit(final int textured) {
        GLES30.glBindBuffer(GLES30.GL_ARRAY_BUFFER,this.buffers[0]);
        GLES30.glBindBuffer(GLES30.GL_ELEMENT_ARRAY_BUFFER,this.buffers[1]);
        for (int i=0;i<4;i++) { GLES30.glEnableVertexAttribArray(i); }
        GLES30.glVertexAttribPointer(0,3,GLES30.GL_FLOAT,false,32,0);
        GLES30.glVertexAttribPointer(1,3,GLES30.GL_FLOAT,false,32,12);
        GLES30.glVertexAttribPointer(2,2,GLES30.GL_FLOAT,false,32,24);
        GLES30.glDepthFunc(GLES30.GL_LEQUAL);
        GLES30.glEnable(GLES30.GL_BLEND);
        GLES30.glBlendFunc(GLES30.GL_SRC_ALPHA,GLES30.GL_ONE_MINUS_SRC_ALPHA);
        for (int i=0;i<this.textures.length;i++) {
            if (!this.active[i]) { continue; }
            GLES30.glUniform1i(textured,this.textureNames[i]==0 ? 0 : 1);
            GLES30.glBindTexture(GLES30.GL_TEXTURE_2D,this.textureNames[i]);
            GLES30.glBindBuffer(GLES30.GL_ARRAY_BUFFER,this.buffers[i+2]);
            GLES30.glVertexAttribPointer(3,4,GLES30.GL_FLOAT,false,16,0);
            GLES30.glDrawElements(GLES30.GL_TRIANGLES,this.triangles.limit(),GLES30.GL_UNSIGNED_INT,0);
        }
        GLES30.glBindBuffer(GLES30.GL_ELEMENT_ARRAY_BUFFER,0);
        GLES30.glDisable(GLES30.GL_BLEND);
        GLES30.glDepthFunc(GLES30.GL_LESS);
    }

    void draw(final GL10 gl) {
        gl.glEnable(GL10.GL_ALPHA_TEST);
        gl.glAlphaFunc(GL10.GL_GREATER,0);
        gl.glEnableClientState(GL10.GL_COLOR_ARRAY);
        gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
        for (int i=0;i<4;i++) {
            if (!this.active[i]) { continue; }
            if (this.textureNames[i]==0) { gl.glDisable(GL10.GL_TEXTURE_2D); }
            else {
                gl.glEnable(GL10.GL_TEXTURE_2D);
                gl.glBindTexture(GL10.GL_TEXTURE_2D,this.textureNames[i]);
            }
            for (int n=0;n<this.bands.size();n++) {
                final int offset=n*this.rows*this.stride;
                this.vertices.position(offset*3);
                this.coordinates.position(offset*2);
                this.colors[i].position(offset*4);
                gl.glVertexPointer(3,GL10.GL_FLOAT,0,this.vertices);
                gl.glTexCoordPointer(2,GL10.GL_FLOAT,0,this.coordinates);
                gl.glColorPointer(4,GL10.GL_FLOAT,0,this.colors[i]);
                final ShortBuffer band=this.bands.get(n);
                gl.glDrawElements(GL10.GL_TRIANGLES,band.capacity(),GL10.GL_UNSIGNED_SHORT,band);
            }
        }
        gl.glDisable(GL10.GL_ALPHA_TEST);
    }
}
