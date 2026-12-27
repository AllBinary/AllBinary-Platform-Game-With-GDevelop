package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL2;
import java.awt.image.BufferedImage;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;

/** Instances of sprite and text templates created on overlay layers at runtime. */
final class GDSceneOverlays extends GDSceneEventState.OverlayState {
    private final HashMap<String,GDSceneLabel> labels=new HashMap<>();

    void label(final String name,final String font,final double size,final String color) throws Exception {
        this.labelNames.add(name);
        this.labels.put(name,new GDSceneLabel(name,0,0,font,size,color,""));
    }
    void collect(final HashSet<String> assets,final HashMap<String,BufferedImage> images) {
        for (final LinkedHashMap<String,Frame> frames : this.sprites.values()) {
            for (final Frame frame : frames.values()) { assets.add(frame.image); }
        }
        for (final GDSceneLabel label : this.labels.values()) { assets.add(label.name); images.put(label.name,label.bitmap); }
    }
    void draw(final GDJoglScene scene,final GL2 gl,final HashMap<String,Integer> textures,final HashMap<String,BufferedImage> images) {
        for (final Instance item : this.instances) {
            if (!scene.visibleLayer(item.layer)) { continue; }
            if (this.labels.containsKey(item.name)) {
                final GDSceneLabel label=this.labels.get(item.name);
                label.update(item.value);
                label.refresh(gl,textures.get(item.name));
                scene.overlay(gl,item.name,item.x+label.bitmap.getWidth()*0.5,item.y+label.bitmap.getHeight()*0.5);
            } else {
                final Frame frame=this.sprites.get(item.name).get(item.value);
                final BufferedImage image=images.get(frame.image);
                scene.overlay(gl,frame.image,item.x-frame.x+image.getWidth()*0.5,item.y-frame.y+image.getHeight()*0.5);
            }
        }
    }
}
