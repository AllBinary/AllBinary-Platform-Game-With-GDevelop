package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL2;
import java.awt.image.BufferedImage;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import org.allbinary.game.scene3d.GDSceneEventState.Button;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** Value tweens shared by legacy and current event actions. */
final class GDSceneTweenManager extends GDSceneTweenTracks<Piece> {
    private final HashMap<Button,Piece> sprites=new HashMap<>();
    private final HashMap<Piece,GDSceneLabel> texts=new HashMap<>();
    private final GDJoglScene scene;
    boolean enabled;

    GDSceneTweenManager(final GDJoglScene scene) { this.scene=scene; }

    void sprite(final Button button,final double width,final double height) {
        this.scene.overlayProxy(button.name,button.x,button.y,width,height);
        final Piece sprite=this.scene.last();
        this.sprites.put(button,sprite);
        this.views.put(sprite,new View(width,height));
    }

    void label(final String name, final double x, final double y, final GDSceneLabel label, final double size) {
        this.scene.overlayProxy(name,x,y,Math.max(1,label.textWidth(label.text)),size);
        final Piece p=this.scene.last();
        p.visible=true;
        this.texts.put(p,label);
        this.views.put(p,new View(p.width,size));
    }

    void text(final String name, final String value) {
        for (final Piece p : this.texts.keySet()) {
            if (p.matches(name) && (!this.scene.selection.containsKey(name) || this.scene.selection.get(name)==p)) {
                this.texts.get(p).update(value);
            }
        }
    }

    void collect(final HashSet<String> assets,final HashMap<String,BufferedImage> images) {
        for (final GDSceneLabel text : this.texts.values()) { assets.add(text.name); images.put(text.name,text.bitmap); }
    }

    void centerText(final String name,final double x) {
        for (final Piece piece : this.texts.keySet()) {
            if (!piece.matches(name)) { continue; }
            final GDSceneLabel label=this.texts.get(piece);
            piece.x=x-label.textWidth(label.text)*piece.height/(2*this.views.get(piece).height);
        }
    }

    boolean draw(final GL2 gl, final Button button, final BufferedImage image) {
        if (!this.sprites.containsKey(button)) { return false; }
        final Piece p=this.sprites.get(button);
        final View view=this.views.get(p);
        if (p.width>0 && p.height>0 && view.opacity>0) {
            gl.glPushMatrix();
            gl.glTranslated(p.x+p.width/2,p.y+p.height/2,0);
            gl.glRotated(p.angle,0,0,1);
            gl.glScaled(p.width/image.getWidth(),p.height/image.getHeight(),1);
            gl.glColor4f(view.color[0],view.color[1],view.color[2],(float)(view.opacity/255));
            this.scene.overlay(gl,button.image,0,0);
            gl.glColor4f(1,1,1,1);
            gl.glPopMatrix();
        }
        return true;
    }

    void drawLabels(final GL2 gl, final HashMap<String,Integer> textures) {
        for (final Piece p : this.texts.keySet()) {
            if (!p.visible || !this.scene.visibleLayer(p.layer) || !this.scene.pieces.contains(p)) { continue; }
            final GDSceneLabel text=this.texts.get(p);
            this.scene.refreshLabel(gl,text.name,text);
            final double scale=p.height/this.views.get(p).height;
            gl.glPushMatrix();
            gl.glTranslated(p.x,p.y,0);
            gl.glScaled(scale,scale,1);
            this.scene.overlay(gl,text.name,text.bitmap.getWidth()/2.0,text.bitmap.getHeight()/2.0);
            gl.glPopMatrix();
        }
    }
    boolean click(final String group) {
        if (!this.enabled || !this.scene.releasedLeft || !this.scene.clickName.isEmpty() && !this.scene.belongs(this.scene.clickName,group)) { return false; }
        for (final Piece p : this.views.keySet()) {
            if (this.scene.belongs(p.name,group) && this.scene.pointerOnLayerX()>=p.x
                    && this.scene.pointerOnLayerX()<p.x+p.width && this.scene.pointerOnLayerY()>=p.y
                    && this.scene.pointerOnLayerY()<p.y+p.height) {
                this.scene.selection.put(group,p);
                return true;
            }
        }
        return this.scene.cursorRay(group,100000);
    }

    void flag(final String group,final String field,final boolean enabled) {
        if (this.scene.selection.containsKey(group)) {
            this.scene.selection.get(group).variables.put(field,enabled?1.0:0.0);
        } else {
            for (final Piece p : this.scene.pieces) {
                if (this.scene.belongs(p.name,group)) { p.variables.put(field,enabled?1.0:0.0); }
            }
        }
    }

}
