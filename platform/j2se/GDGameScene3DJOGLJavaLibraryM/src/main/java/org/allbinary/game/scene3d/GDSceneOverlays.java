package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL2;
import java.awt.image.BufferedImage;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;

/** Instances of sprite and text templates created on overlay layers at runtime. */
final class GDSceneOverlays {
    private static final class Frame {
        final String image;
        final double x;
        final double y;
        Frame(final String image,final double x,final double y) {
            this.image=image;
            this.x=x;
            this.y=y;
        }
    }
    private static final class Instance {
        final String name;
        final String layer;
        final double x;
        final double y;
        String value="";
        Instance(final String name,final String layer,final double x,final double y) {
            this.name=name;
            this.layer=layer;
            this.x=x;
            this.y=y;
        }
    }
    boolean enabled;
    private final HashMap<String,LinkedHashMap<String,Frame>> sprites=new HashMap<>();
    private final HashMap<String,GDSceneLabel> labels=new HashMap<>();
    private final ArrayList<Instance> instances=new ArrayList<>();

    void sprite(final String name,final String animation,final String image,final double ox,final double oy) {
        this.sprites.computeIfAbsent(name,key -> new LinkedHashMap<>()).put(animation,new Frame(image,ox,oy));
    }
    void label(final String name,final String font,final double size,final String color) throws Exception {
        this.labels.put(name,new GDSceneLabel(name,0,0,font,size,color,""));
    }
    void collect(final HashSet<String> assets,final HashMap<String,BufferedImage> images) {
        for (final LinkedHashMap<String,Frame> frames : this.sprites.values()) {
            for (final Frame frame : frames.values()) { assets.add(frame.image); }
        }
        for (final GDSceneLabel label : this.labels.values()) { assets.add(label.name); images.put(label.name,label.bitmap); }
    }
    void create(final String name,final double x,final double y,final String layer) {
        final Instance instance=new Instance(name,layer,x,y);
        if (this.sprites.containsKey(name)) { instance.value=this.sprites.get(name).keySet().iterator().next(); }
        this.instances.add(instance);
    }
    void value(final String name,final String value) {
        for (int i=this.instances.size()-1;i>=0;i--) {
            final Instance item=this.instances.get(i);
            if (item.name.equals(name)) { item.value=value; return; }
        }
    }
    String valueAt(final String name,final int index) {
        int found=0;
        for (final Instance item : this.instances) {
            if (item.name.equals(name) && found++==index) { return item.value; }
        }
        return "";
    }
    boolean delete(final String name) {
        if (!this.sprites.containsKey(name) && !this.labels.containsKey(name)) { return false; }
        this.instances.removeIf(item -> item.name.equals(name));
        return true;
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
