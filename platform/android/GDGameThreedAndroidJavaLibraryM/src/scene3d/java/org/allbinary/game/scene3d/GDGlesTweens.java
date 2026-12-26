package org.allbinary.game.scene3d;

import android.util.Log;
import java.util.ArrayList;
import java.util.HashMap;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.game.scene3d.GDGlesScene.GlesActor;
import org.allbinary.game.scene3d.GDGlesScene.GlesButton;

/** GLES bindings for the shared numeric animation channels, text and sprite hit testing. */
final class GDGlesTweens extends GDSceneTweenTracks<GlesActor> {
    private final GDGlesScene scene;
    private final HashMap<GlesActor,GDGlesLabel> texts=new HashMap<>();
    private final ArrayList<Pending> scheduled=new ArrayList<>();
    boolean enabled;
    private double now;

    private static final class Pending {
        final double due;
        final Runnable action;
        Pending(final double due,final Runnable action) {
            this.due=due;
            this.action=action;
        }
    }

    GDGlesTweens(final GDGlesScene scene) { this.scene=scene; }

    void delay(final double seconds,final Runnable action) { this.scheduled.add(new Pending(this.now+seconds,action)); }

    void sprite(final GlesButton button,final double width,final double height) {
        button.width=width;
        button.height=height;
        button.overlay=true;
        this.views.put(button,new View(width,height));
        this.scene.add(button);
    }

    void label(final String name,final double x,final double y,final GDGlesLabel text,final double size) {
        final double width=Math.max(1,text.measure());
        final GlesActor actor=new GlesActor(name,"",new String[0],false,false,false,x,y,0,width,size,0,0,0);
        actor.overlay=true;
        this.views.put(actor,new View(width,size));
        this.scene.add(actor);
        this.texts.put(actor,text);
    }

    void draw(final GL10 gl) {
        this.texts.entrySet().removeIf(entry -> {
            if (this.scene.pieces.contains(entry.getKey())) { return false; }
            final String key="#text:"+entry.getValue().name;
            if (this.scene.meshes.containsKey(key)) { this.scene.meshes.remove(key).release(gl); }
            this.views.remove(entry.getKey());
            return true;
        });
        for (final GlesActor actor:this.texts.keySet()) {
            if (!actor.visible || !this.scene.layerVisible(actor.layer)) { continue; }
            final GDGlesLabel text=this.texts.get(actor);
            text.x=actor.x;
            text.y=actor.y;
            text.scale=actor.height/this.views.get(actor).height;
            text.draw(gl,this.scene);
        }
    }

    void text(final String name,final String value) {
        for (final GlesActor actor:this.texts.keySet()) {
            if (!actor.matches(name) || !this.scene.pieces.contains(actor)) { continue; }
            if (this.scene.selection.containsKey(name) && this.scene.selection.get(name)!=actor) { continue; }
            final GDGlesLabel label=this.texts.get(actor);
            if (!value.equals(label.value)) {
                label.update(value);
                Log.d(GDGlesScene.TAG,"Updated "+label.name+" at "+actor.x+","+actor.y);
            }
        }
    }

    boolean click(final String group) {
        if (!this.enabled || !this.scene.releasedLeft) { return false; }
        if (!this.scene.clickName.isEmpty() && !this.scene.belongs(this.scene.clickName,group)) { return false; }
        for (final GlesActor actor:this.views.keySet()) {
            if (!actor.visible || !this.scene.layerVisible(actor.layer) || !this.scene.belongs(actor.name,group)) { continue; }
            if (this.scene.pointerX>=actor.x && this.scene.pointerX<actor.x+actor.width
                    && this.scene.pointerY>=actor.y && this.scene.pointerY<actor.y+actor.height) {
                this.scene.selection.put(group,actor);
                return true;
            }
        }
        return this.scene.pickModel(group);
    }

    void flag(final String group,final String name,final boolean value) { this.scene.flag(group,name,value); }

    @Override
    void start(final GlesActor actor,final String key,final String property,final double to,final String curve,final double duration) {
        super.start(actor,key,property,to,curve,duration);
        Log.d(GDGlesScene.TAG,"Tween "+actor.name+" "+property+" to "+to+" in "+duration);
    }

    @Override
    void advance(final double seconds) {
        super.advance(seconds);
        this.now+=seconds;
        for (int i=0;i<this.scheduled.size();) {
            if (this.scheduled.get(i).due<=this.now) { this.scheduled.remove(i).action.run(); }
            else { i++; }
        }
        for (final GlesActor actor:this.views.keySet()) {
            final View view=this.views.get(actor);
            actor.opacity=(float)(view.opacity/255);
            actor.tint=view.color;
        }
    }
}
