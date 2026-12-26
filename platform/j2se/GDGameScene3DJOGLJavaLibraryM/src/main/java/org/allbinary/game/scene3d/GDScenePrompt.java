package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL2;
import java.awt.image.BufferedImage;
import java.util.HashMap;
import java.util.HashSet;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** A named interaction, optionally anchored to a projected world location. */
final class GDScenePrompt {
    private final GDJoglScene scene;
    private final Piece box;
    private final GDSceneLabel shortcut;
    private final GDSceneLabel message;
    private final String[] art;
    private final double[][] parts;
    private final boolean clickable;
    private final boolean pointer;
    private String previous="";
    private double held;
    private boolean consumed;
    private boolean anchored;
    boolean triggered;
    String key="e";
    String keyLabel="E";
    String gamepad="";
    String gamepadLabel="";
    String disabledReason="";
    boolean disabled;
    double duration;

    GDScenePrompt(final GDJoglScene scene, final Piece box, final String[] art, final double[][] parts,
            final GDSceneLabel shortcut, final GDSceneLabel message, final boolean clickable, final boolean pointer) {
        this.scene=scene;
        this.box=box;
        this.art=art;
        this.parts=parts;
        this.shortcut=shortcut;
        this.message=message;
        this.clickable=clickable;
        this.pointer=pointer;
    }

    void collect(final HashSet<String> assets, final HashMap<String,BufferedImage> images) {
        for (final String asset : this.art) { assets.add(asset); }
        for (final GDSceneLabel label : new GDSceneLabel[]{this.shortcut,this.message}) {
            assets.add(label.name);
            images.put(label.name,label.bitmap);
        }
    }

    void begin() {
        this.box.visible=false;
        this.triggered=false;
    }

    void clear() {
        this.begin();
        this.held=0;
        this.consumed=false;
        this.previous="";
    }

    void anchor(final double x, final double y, final double z, final String text, final double seconds) {
        final int[] view=this.scene.project(x,y,z);
        this.box.x=view[0]*this.scene.width/(double)this.scene.viewportWidth()-this.box.width/2;
        this.box.y=view[1]*this.scene.height/(double)this.scene.viewportHeight()-this.box.height-(this.pointer?this.parts[4][3]:0);
        this.show(text,true,seconds);
    }

    void show(final String text, final boolean world, final double seconds) {
        this.anchored=world;
        this.box.visible=true;
        this.shortcut.update(this.keyLabel);
        this.message.update(this.disabled && !this.disabledReason.isEmpty()?this.disabledReason:text);
        final double x=this.scene.pointerOnLayerX()-this.box.x;
        final double y=this.scene.pointerOnLayerY()-this.box.y;
        final boolean over=this.clickable && x>=0 && x<this.box.width && y>=0 && y<this.box.height;
        final boolean down=this.scene.key(this.key) || over && this.scene.pressed;
        if (!down || this.disabled || !this.previous.equals(text)) {
            this.held=0;
            this.consumed=false;
        }
        this.previous=text;
        if (this.disabled || this.consumed) { return; }
        if (this.duration>0) {
            if (down) { this.held+=seconds; }
            this.triggered=this.held>=this.duration;
        } else {
            this.triggered=this.scene.keyEdge(this.key) || over && this.scene.justPressed;
        }
        if (this.triggered) { this.consumed=true; }
    }

    private void drawPart(final GL2 gl, final HashMap<String,BufferedImage> images, final int index, final double ratio) {
        final double[] part=this.parts[index];
        this.scene.widgets.image(gl,this.art[index],this.box.x+part[0],this.box.y+part[1],
                part[2]*ratio,part[3],images.get(this.art[index]));
    }

    void draw(final GL2 gl, final HashMap<String,Integer> textures, final HashMap<String,BufferedImage> images) {
        if (!this.box.visible || !this.scene.visibleLayer(this.box.layer)) { return; }
        this.drawPart(gl,images,0,1);
        this.drawPart(gl,images,1,1);
        if (this.duration>0) {
            this.drawPart(gl,images,2,1);
            this.drawPart(gl,images,3,Math.min(1,this.held/this.duration));
        }
        if (this.anchored && this.pointer) { this.drawPart(gl,images,4,1); }
        this.shortcut.refresh(gl,textures.get(this.shortcut.name));
        this.message.refresh(gl,textures.get(this.message.name));
        this.scene.overlay(gl,this.shortcut.name,this.box.x+this.parts[1][0]+this.parts[1][2]/2,
                this.box.y+this.parts[1][1]+this.parts[1][3]/2+this.shortcut.bitmap.getHeight()*0.12);
        final double start=this.parts[5][0];
        final double scale=Math.min(1,(this.box.width-start-6)/Math.max(1,this.message.textWidth(this.message.text)));
        gl.glPushMatrix();
        gl.glTranslated(this.box.x+start,this.box.y+this.parts[5][1],0);
        gl.glScaled(scale,scale,1);
        this.scene.overlay(gl,this.message.name,this.message.bitmap.getWidth()/2.0,this.message.bitmap.getHeight()*0.12);
        gl.glPopMatrix();
    }
}

