package org.allbinary.game.scene3d;

import android.util.Log;
import java.util.ArrayList;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.game.scene3d.GDGlesScene.GlesActor;

/** Draw authored prompt parts and text in the logical screen coordinates of the scene. */
final class GDGlesPrompt extends GDScenePromptState<GlesActor> {
    private final GDGlesScene scene;
    private final GDGlesLabel shortcut;
    private final GDGlesLabel message;
    private final ArrayList<GlesActor> images=new ArrayList<>();

    GDGlesPrompt(final GDGlesScene scene,final GlesActor box,final String[] art,final double[][] parts,
            final GDGlesLabel shortcut,final GDGlesLabel message,final boolean clickable,final boolean pointer) {
        super(box,art,parts,clickable,pointer);
        this.scene=scene;
        this.shortcut=shortcut;
        this.message=message;
        for (int i=0;i<art.length;i++) {
            final GlesActor image=new GlesActor(box.name,art[i],new String[0],false,false,false,0,0,0,
                    parts[i][2],parts[i][3],0,0,0);
            image.overlay=true;
            this.images.add(image);
        }
    }

    void prepare(final GL10 gl) throws Exception {
        for (final GlesActor image:this.images) { this.scene.prepare(gl,image); }
    }

    void anchor(final double x,final double y,final double z,final String text,final double seconds) {
        this.place(this.scene.project(x,y,z,true),this.scene.project(x,y,z,false));
        this.show(text,true,seconds);
    }

    void show(final String text,final boolean world,final double seconds) {
        final String description=this.disabled && !this.disabledReason.isEmpty() ? this.disabledReason : text;
        if (!this.message.value.equals(description)) { Log.i(GDGlesScene.TAG,this.box.name+" "+description); }
        this.shortcut.update(this.keyLabel);
        this.message.update(description);
        this.update(text,world,seconds,this.scene.pointerX,this.scene.pointerY,
                this.scene.key(this.key),this.scene.keyEdge(this.key),this.scene.pressed,this.scene.justPressed);
        if (this.triggered) { Log.i(GDGlesScene.TAG,this.box.name+" triggered "+text); }
    }

    private void drawPart(final GL10 gl,final int index,final double ratio) {
        final GlesActor image=this.images.get(index);
        final double[] size=this.parts[index];
        image.move(this.box.x+size[0],this.box.y+size[1]);
        image.resize(size[2]*ratio,size[3]);
        this.scene.meshes.get(image.textureKey).draw(gl,image);
    }

    void draw(final GL10 gl) {
        if (!this.box.visible || !this.scene.layerVisible(this.box.layer)) { return; }
        this.drawPart(gl,0,1);
        this.drawPart(gl,1,1);
        if (this.duration>0) {
            this.drawPart(gl,2,1);
            this.drawPart(gl,3,Math.min(1,this.held/this.duration));
        }
        if (this.anchored && this.pointer) { this.drawPart(gl,4,1); }
        this.shortcut.x=this.box.x+this.parts[1][0]+this.parts[1][2]/2;
        this.shortcut.y=this.box.y+this.parts[1][1]+this.parts[1][3]/2-this.shortcut.size*0.65;
        this.shortcut.draw(gl,this.scene);
        final double start=this.parts[5][0];
        this.message.scale=Math.min(1,(this.box.width-start-6)/Math.max(1,this.message.measure()));
        this.message.x=this.box.x+start;
        this.message.y=this.box.y+this.parts[5][1]-this.message.size*this.message.scale*0.65;
        this.message.draw(gl,this.scene);
    }
}