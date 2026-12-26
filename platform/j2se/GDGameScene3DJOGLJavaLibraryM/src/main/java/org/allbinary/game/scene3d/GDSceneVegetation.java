package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL;
import com.jogamp.opengl.GL2;
import java.nio.FloatBuffer;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import org.allbinary.game.scene3d.GDJoglScene.Piece;
import org.json.me.JSONArray;
import org.json.me.JSONObject;

/** Terrain3D ground cover seeded by placement cell and weighted by the authored terrain. */
final class GDSceneVegetation {
    private final GDJoglScene scene;
    private final ArrayList<FloatBuffer> blades=new ArrayList<>();
    private final GDSceneScatter scatter=new GDSceneScatter();

    GDSceneVegetation(final GDJoglScene scene) { this.scene=scene; }

    void add(final String name,final String model,final String file,final double x,final double y,
            final double width,final double height) throws Exception {
        final JSONObject config=new JSONObject(new String(GDGlbMesh.bytes(file),StandardCharsets.UTF_8));
        final GDSceneTerrain ground=this.scene.terrains.get(this.scene.terrains.size()-1);
        final boolean grass=model.isEmpty();
        final JSONArray edits=new JSONArray(config.optString("Edits","[]"));
        final ArrayList<GDSceneScatter.Values> strokes=new ArrayList<>();
        for (int i=0;i<edits.length();i++) { strokes.add(edits.getJSONObject(i)::optString); }
        if (!grass && !this.scene.meshes.containsKey(model)) { this.scene.meshes.put(model,new GDGlbMesh(model)); }
        final boolean collision=config.optBoolean("TrunkCollisions",false);
        final FloatBuffer layer=this.scatter.populate(name,config::optString,strokes,ground,grass,x,y,width,height,
                (px,py,z,depth,angle,stem) -> {
                    final GDGlbMesh mesh=this.scene.meshes.get(model);
                    final Piece item=new Piece(name,model,new String[0],true,false,false,px,py,z,
                            depth*mesh.width/mesh.height,depth*mesh.depth/mesh.height,depth,angle,0);
                    item.modelRotationX=90;
                    item.collider=stem>0 && collision;
                    item.trunk=stem;
                    this.scene.add(item);
                    this.scene.scatterCount++;
                });
        if (grass) {
            this.blades.add(layer);
            this.scene.grassCount+=layer.limit()/21;
        }
    }

    void draw(final GL2 gl) {
        if (this.blades.isEmpty()) { return; }
        gl.glDisable(GL.GL_TEXTURE_2D);
        gl.glEnableClientState(GL2.GL_VERTEX_ARRAY);
        gl.glEnableClientState(GL2.GL_COLOR_ARRAY);
        for (final FloatBuffer layer : this.blades) {
            if (layer.limit()==0) { continue; }
            layer.position(0);
            gl.glVertexPointer(3,GL.GL_FLOAT,28,layer);
            layer.position(3);
            gl.glColorPointer(4,GL.GL_FLOAT,28,layer);
            gl.glDrawArrays(GL.GL_TRIANGLES,0,layer.limit()/7);
        }
        gl.glDisableClientState(GL2.GL_COLOR_ARRAY);
        gl.glDisableClientState(GL2.GL_VERTEX_ARRAY);
        gl.glColor4f(1,1,1,1);
        gl.glEnable(GL.GL_TEXTURE_2D);
    }
}
