package org.allbinary.game.scene3d;

import android.opengl.GLES30;
import java.nio.FloatBuffer;
import java.util.ArrayList;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.game.scene3d.GDGlesScene.GlesActor;
import org.json.JSONArray;
import org.json.JSONObject;

/** Upload authored terrain layers and place their deterministic instances on first surface creation. */
final class GDGlesVegetation {
    private static final class Layer {
        final String name;
        final int terrain;
        final String model;
        final String file;
        final double x;
        final double y;
        final double width;
        final double height;
        Layer(final int terrain,final String name,final String model,final String file,final double x,final double y,
                final double width,final double height) {
            this.terrain=terrain;
            this.name=name;
            this.model=model;
            this.file=file;
            this.x=x;
            this.y=y;
            this.width=width;
            this.height=height;
        }
    }

    private final GDGlesScene owner;
    private final ArrayList<Layer> pending=new ArrayList<>();

    GDGlesVegetation(final GDGlesScene owner) { this.owner=owner; }
    private final ArrayList<FloatBuffer> grass=new ArrayList<>();
    private final GDSceneScatter scatter=new GDSceneScatter();

    void add(final String name,final String model,final String file,final double x,final double y,
            final double width,final double height) {
        this.pending.add(new Layer(this.owner.terrains.size()-1,name,model,file,x,y,width,height));
    }

    void prepare(final GDGlesScene scene,final GL10 gl,final ArrayList<GDGlesTerrain> terrains) throws Exception {
        for (final Layer layer:this.pending) {
            final GDGlesTerrain ground=terrains.get(layer.terrain);
            final JSONObject config=new JSONObject(new String(GDGlesTerrain.read(scene.assets,layer.file),"UTF-8"));
            final JSONArray edits=new JSONArray(config.optString("Edits","[]"));
            final ArrayList<GDSceneScatter.Values> strokes=new ArrayList<>();
            for (int i=0;i<edits.length();i++) { strokes.add(edits.getJSONObject(i)::optString); }
            final boolean blades=layer.model.isEmpty();
            if (!blades && !scene.meshes.containsKey(layer.model)) {
                scene.prepare(gl,new GlesActor(layer.name,layer.model,new String[0],true,false,false,0,0,0,1,1,1,0,0));
            }
            final boolean collision=config.optBoolean("TrunkCollisions",false);
            final FloatBuffer buffer=this.scatter.populate(layer.name,config::optString,strokes,ground,blades,
                    layer.x,layer.y,layer.width,layer.height,(x,y,z,depth,angle,stem) -> {
                        final GDGlesMesh mesh=scene.meshes.get(layer.model);
                        final double scale=depth/mesh.extent(1);
                        final GlesActor item=new GlesActor(layer.name,layer.model,new String[0],true,false,false,
                                x,y,z,scale*mesh.extent(0),scale*mesh.extent(2),depth,angle,0);
                        item.modelRotationX=90;
                        item.collider=stem>0 && collision;
                        item.trunk=stem;
                        scene.add(item);
                    });
            if (blades) { this.grass.add(buffer); }
        }
        this.pending.clear();
    }

    private int[] buffers=new int[0];

    void uploadLit() {
        this.buffers=new int[this.grass.size()];
        if (this.buffers.length==0) { return; }
        GLES30.glGenBuffers(this.buffers.length,this.buffers,0);
        for (int i=0;i<this.buffers.length;i++) {
            final FloatBuffer data=this.grass.get(i);
            data.rewind();
            GLES30.glBindBuffer(GLES30.GL_ARRAY_BUFFER,this.buffers[i]);
            GLES30.glBufferData(GLES30.GL_ARRAY_BUFFER,data.limit()*4,data,GLES30.GL_STATIC_DRAW);
        }
    }

    void drawLit(final int textured) {
        if (this.buffers.length==0) { return; }
        GLES30.glUniform1i(textured,0);
        GLES30.glEnableVertexAttribArray(0);
        GLES30.glDisableVertexAttribArray(1);
        GLES30.glVertexAttrib3f(1,0,0,1);
        GLES30.glDisableVertexAttribArray(2);
        GLES30.glEnableVertexAttribArray(3);
        for (int i=0;i<this.buffers.length;i++) {
            GLES30.glBindBuffer(GLES30.GL_ARRAY_BUFFER,this.buffers[i]);
            GLES30.glVertexAttribPointer(0,3,GLES30.GL_FLOAT,false,28,0);
            GLES30.glVertexAttribPointer(3,4,GLES30.GL_FLOAT,false,28,12);
            GLES30.glDrawArrays(GLES30.GL_TRIANGLES,0,this.grass.get(i).limit()/7);
        }
    }

    void draw(final GL10 gl) {
        if (this.grass.isEmpty()) { return; }
        gl.glDisable(GL10.GL_TEXTURE_2D);
        gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
        gl.glEnableClientState(GL10.GL_COLOR_ARRAY);
        for (final FloatBuffer layer:this.grass) {
            if (layer.limit()==0) { continue; }
            layer.position(0);
            gl.glVertexPointer(3,GL10.GL_FLOAT,28,layer);
            layer.position(3);
            gl.glColorPointer(4,GL10.GL_FLOAT,28,layer);
            gl.glDrawArrays(GL10.GL_TRIANGLES,0,layer.limit()/7);
        }
    }
}
