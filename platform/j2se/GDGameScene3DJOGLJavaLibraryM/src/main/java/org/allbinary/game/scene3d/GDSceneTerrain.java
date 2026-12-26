package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL;
import com.jogamp.opengl.GL2;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import org.json.me.JSONArray;
import org.json.me.JSONObject;

/** Desktop resources and draw calls for the shared terrain heightfield. */
final class GDSceneTerrain extends GDSceneTerrainData {
    private static ArrayList<HashMap<String,String>> strokes(final String resource) throws Exception {
        final ArrayList<HashMap<String,String>> result=new ArrayList<>();
        if (resource.isEmpty()) { return result; }
        final JSONArray edits=new JSONArray(new String(GDGlbMesh.bytes(resource),StandardCharsets.UTF_8));
        for (int i=0;i<edits.length();i++) {
            final JSONObject item=edits.getJSONObject(i);
            final HashMap<String,String> edit=new HashMap<>();
            for (final String key:GDSceneTerrainBrush.KEYS) {
                if (item.has(key)) { edit.put(key,item.get(key).toString()); }
            }
            result.add(edit);
        }
        return result;
    }

    GDSceneTerrain(final String image,final String data,final String type,final int seed,final int resolution,
            final double x,final double y,final double z,final double width,final double height,final double depth,final double repeat,
            final String edits,final String[] layers,final String[] layerColors,final boolean wetShore,
            final double shoreZ,final double shoreFade) throws Exception {
        super(image,data.isEmpty() ? new byte[0] : GDGlbMesh.bytes(data),type,seed,resolution,x,y,z,width,height,depth,
                repeat,GDSceneTerrain.strokes(edits),layers,layerColors,wetShore,shoreZ,shoreFade);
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
            if (!this.active[layer]) { continue; }
            if (this.textures[layer].isEmpty()) { gl.glDisable(GL.GL_TEXTURE_2D); }
            else {
                gl.glEnable(GL.GL_TEXTURE_2D);
                gl.glBindTexture(GL.GL_TEXTURE_2D,ids.get(this.textures[layer]));
            }
            gl.glColorPointer(4,GL.GL_FLOAT,0,this.colors[layer]);
            gl.glDrawElements(GL.GL_TRIANGLES,this.triangles.capacity(),GL.GL_UNSIGNED_INT,this.triangles);
        }
        gl.glEnable(GL.GL_TEXTURE_2D);
        gl.glDisableClientState(GL2.GL_TEXTURE_COORD_ARRAY);
        gl.glDisableClientState(GL2.GL_COLOR_ARRAY);
        gl.glDisableClientState(GL2.GL_VERTEX_ARRAY);
        gl.glColor4f(1,1,1,1);
    }
}
