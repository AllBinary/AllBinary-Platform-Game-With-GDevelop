package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL;
import com.jogamp.opengl.GL2;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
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
    private int random;

    GDSceneVegetation(final GDJoglScene scene) { this.scene=scene; }

    private double next() {
        this.random^=this.random<<13;
        this.random^=this.random>>>17;
        this.random^=this.random<<5;
        return Integer.toUnsignedLong(this.random)/4294967296.0;
    }

    private static double number(final JSONObject spec,final String name,final double fallback) throws Exception {
        return spec.has(name) ? spec.getDouble(name) : fallback;
    }

    private static double paint(final JSONArray strokes,final double u,final double v,final double initial) throws Exception {
        double mask=initial;
        for (int i=0;i<strokes.length();i++) {
            final JSONObject edit=strokes.getJSONObject(i);
            final double x=number(edit,"x",0.5);
            final double y=number(edit,"y",0.5);
            final double dx=number(edit,"toX",x)-x;
            final double dy=number(edit,"toY",y)-y;
            final double r=number(edit,"radius",0.1);
            final double square=dx*dx+dy*dy;
            final double t=square==0 ? 0 : Math.max(0,Math.min(1,((u-x)*dx+(v-y)*dy)/square));
            final double a=u-x-dx*t;
            final double b=v-y-dy*t;
            if (a*a+b*b>=r*r) { continue; }
            final double weight=Math.min(1,2*(1-(a*a+b*b)/(r*r)))*number(edit,"strength",1);
            final double target="erase".equals(edit.getString("tool")) ? 0 : number(edit,"density",1);
            mask+=weight*(target-mask);
        }
        return mask;
    }

    void add(final String name,final String model,final String file,final double x,final double y,
            final double width,final double height) throws Exception {
        final JSONObject config=new JSONObject(new String(GDGlbMesh.bytes(file),StandardCharsets.UTF_8));
        final GDSceneTerrain ground=this.scene.terrains.get(this.scene.terrains.size()-1);
        final boolean grass=model.isEmpty();
        final JSONArray strokes=new JSONArray(config.optString("Edits","[]"));
        final double initial="Painted".equals(config.optString("Coverage")) ? 0 : 1;
        final double spacing=Math.max(100/Math.sqrt(number(config,"Density",0.3)),Math.sqrt(width*height/200000));
        final int cols=(int)Math.ceil(width/spacing);
        final int rows=(int)Math.ceil(height/spacing);
        final int seed=(int)number(config,"Seed",1);
        final double top=number(config,"MaxGroundZ",100000);
        final double bottom=number(config,"MinGroundZ",-100000);
        final double maxSlope=Math.tan(Math.toRadians(number(config,"MaxSlope",30)));
        final double size=number(config,"Size",100);
        final double min=number(config,"MinScale",0.8);
        final double max=number(config,"MaxScale",1.2);
        final double stem=number(config,"TrunkDiameter",0);
        final double blade=number(config,"BladeHeight",14);
        final double thickness=number(config,"BladeWidth",2);
        final float[] base=GDLighting3D.color(config.optString("BaseColor","40;62;22"));
        final float[] tip=GDLighting3D.color(config.optString("TipColor","112;130;52"));
        final FloatBuffer layer=ByteBuffer.allocateDirect(grass ? cols*rows*72 : 0).order(ByteOrder.nativeOrder()).asFloatBuffer();
        if (!grass && !this.scene.meshes.containsKey(model)) { this.scene.meshes.put(model,new GDGlbMesh(model)); }
        int count=0;
        for (int i=0;i<cols;i++) {
            for (int j=0;j<rows;j++) {
                int bits=i*374761393+j*668265263+seed*982451653;
                bits=(bits^(bits>>>13))*1274126177;
                this.random=bits^(bits>>>16);
                if (this.random==0) { this.random=1; }
                final double u=(i+this.next())*spacing;
                final double v=(j+this.next())*spacing;
                final double presence=this.next();
                final double growth=this.next();
                final double scale=min+(max-min)*this.next();
                final double angle=2*Math.PI*this.next();
                if (u>width || v>height || presence>=paint(strokes,u/width,v/height,initial)) { continue; }
                final double px=x+u;
                final double py=y+v;
                final double z=ground.ground(px,py);
                if (!Double.isFinite(z) || z>top || z<bottom || growth>ground.weight(px,py,1)) { continue; }
                if (Math.hypot(ground.ground(px+1,py)-z,ground.ground(px,py+1)-z)>maxSlope) { continue; }
                if (grass) {
                    final float dx=(float)(Math.cos(angle)*thickness/2);
                    final float dy=(float)(Math.sin(angle)*thickness/2);
                    layer.put((float)px-dx).put((float)-py-dy).put((float)z).put(base);
                    layer.put((float)px+dx).put((float)-py+dy).put((float)z).put(base);
                    layer.put((float)(px+dx*2)).put((float)-py).put((float)(z+scale*blade)).put(tip);
                    this.scene.grassCount++;
                } else {
                    final GDGlbMesh mesh=this.scene.meshes.get(model);
                    final double depth=size*scale;
                    final Piece item=new Piece(name,model,new String[0],true,false,false,px,py,z,
                            depth*mesh.width/mesh.height,depth*mesh.depth/mesh.height,depth,Math.toDegrees(angle),0);
                    item.modelRotationX=90;
                    item.collider=stem>0 && config.optBoolean("TrunkCollisions",false);
                    item.trunk=stem*scale;
                    this.scene.add(item);
                    this.scene.scatterCount++;
                }
                count++;
            }
        }
        if (grass) { layer.flip(); this.blades.add(layer); }
        System.out.println("Vegetation "+name+" count="+count);
    }

    void draw(final GL2 gl) {
        if (this.blades.isEmpty()) { return; }
        gl.glDisable(GL.GL_TEXTURE_2D);
        gl.glEnableClientState(GL2.GL_VERTEX_ARRAY);
        gl.glEnableClientState(GL2.GL_COLOR_ARRAY);
        for (final FloatBuffer layer : this.blades) {
            if (layer.limit()==0) { continue; }
            layer.position(0);
            gl.glVertexPointer(3,GL.GL_FLOAT,24,layer);
            layer.position(3);
            gl.glColorPointer(3,GL.GL_FLOAT,24,layer);
            gl.glDrawArrays(GL.GL_TRIANGLES,0,layer.limit()/6);
        }
        gl.glDisableClientState(GL2.GL_COLOR_ARRAY);
        gl.glDisableClientState(GL2.GL_VERTEX_ARRAY);
        gl.glColor4f(1,1,1,1);
        gl.glEnable(GL.GL_TEXTURE_2D);
    }
}
