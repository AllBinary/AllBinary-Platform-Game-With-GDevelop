package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** BombBehavior and PlayerBehavior state for local grid arenas. */
final class GDSceneBombs {
    private static final class Player {
        final int id;
        final double x;
        final double y;
        int capacity=1;
        int range=1;
        int initialCapacity=1;
        int initialRange=1;
        double invincibleUntil;
        double respawnAt;
        boolean dead;
        double previousX;
        double previousY;
        Player(final Piece body, final int id) {
            this.id=id;
            this.x=body.x;
            this.y=body.y;
            this.previousX=body.x;
            this.previousY=body.y;
        }
    }

    private final GDJoglScene scene;
    private final HashMap<Piece,Player> players=new HashMap<>();
    private final HashSet<Piece> barriers=new HashSet<>();
    private final HashSet<Piece> charges=new HashSet<>();
    private final HashMap<Piece,Piece> attached=new HashMap<>();
    private final HashMap<Piece,HashSet<Piece>> passThrough=new HashMap<>();
    private final HashMap<Piece,Double> flames=new HashMap<>();
    private final HashSet<Piece> pickups=new HashSet<>();
    double fuse=3;
    private double cell=60;

    GDSceneBombs(final GDJoglScene scene) { this.scene=scene; }
    void body(final String name,final double x,final double y,final double width,final double height) {
        this.scene.overlayProxy(name,x,y,width,height);
    }
    void player(final Piece p,final int number) {
        this.players.put(p,new Player(p,number));
        this.cell=p.width;
    }
    void obstacle(final Piece p) { this.barriers.add(p); }
    void configure(final String name,final boolean capacity,final int value) {
        for (final Piece p : this.scene.matching(name)) {
            final Player state=this.players.get(p);
            if (capacity) { state.capacity=value; state.initialCapacity=value; }
            else { state.range=value; state.initialRange=value; }
        }
    }
    int id(final Piece p) {
        if (this.players.containsKey(p)) { return this.players.get(p).id; }
        return p.variables.getOrDefault("PlayerId",0.0).intValue();
    }

    boolean enabled() { return !this.players.isEmpty(); }
    Piece currentPlayer() {
        for (final Piece p : this.scene.selection.values()) {
            if (this.players.containsKey(p)) { return p; }
        }
        throw new IllegalStateException("Expected a selected player");
    }
    boolean dead(final Piece p) { return this.players.get(p).dead; }
    boolean invincible(final Piece p) { return this.scene.timeFromStart()<this.players.get(p).invincibleUntil; }
    void dead(final Piece p,final boolean value) {
        final Player state=this.players.get(p);
        state.dead=value;
        if (value) { state.respawnAt=this.scene.timeFromStart()+1.5; }
    }
    void hide(final Piece model,final Piece p) {
        if (this.dead(p)) { model.visible=false; }
    }
    boolean canRespawn(final Piece p) { return this.scene.timeFromStart()>=this.players.get(p).respawnAt; }
    void respawn(final Piece p) {
        final Player state=this.players.get(p);
        p.move(state.x,state.y);
        state.invincibleUntil=this.scene.timeFromStart()+p.variables.getOrDefault("InvincibilityTime",0.0);
    }
    void follow(final Piece model,final Piece p) {
        model.move(GDJoglScene.centerX(p),GDJoglScene.centerY(p));
        model.visible=!this.dead(p) && (!this.invincible(p) || ((int)(this.scene.timeFromStart()*10))%2==0);
        model.angle=p.angle;
    }
    void attach(final Piece model,final Piece p) { this.attached.put(p,model); }

    private double snappedX(final Piece p) { return 10+Math.round((p.x-10)/this.cell)*this.cell; }
    private double snappedY(final Piece p) { return Math.round(p.y/this.cell)*this.cell; }
    boolean canPlace(final Piece p) {
        if (this.dead(p)) { return false; }
        int used=0;
        for (final Piece charge : this.charges) {
            if (charge.x==this.snappedX(p) && charge.y==this.snappedY(p)) { return false; }
            if (this.id(charge)==this.id(p)) { used++; }
        }
        return used<this.players.get(p).capacity;
    }

    void place(final Piece p, final String name) {
        this.body(name,this.snappedX(p),this.snappedY(p),this.cell,this.cell);
        final Piece charge=this.scene.last();
        charge.variables.put("PlayerId",(double)this.id(p));
        charge.variables.put("Range",(double)this.players.get(p).range);
        charge.variables.put("Due",this.scene.timeFromStart()+this.fuse);
        this.charges.add(charge);
        this.passThrough.put(charge,new HashSet<>());
        this.scene.selection.put(name,charge);
    }
    void allow(final Piece p,final Piece charge) {
        if (this.passThrough.containsKey(charge)) { this.passThrough.get(charge).add(p); }
    }
    void separate(final String name) {
        for (final Piece charge : this.charges) {
            final HashSet<Piece> allowed=this.passThrough.get(charge);
            for (final Piece p : this.scene.matching(name)) {
                if (!this.scene.overlapPair(charge,p)) { allowed.remove(p); }
                else if (!allowed.contains(p)) {
                    final Player state=this.players.get(p);
                    p.move(state.previousX,state.previousY);
                }
            }
        }
    }
    boolean ready(final String name) {
        for (final Piece charge : this.charges) {
            if (charge.matches(name) && charge.variables.get("Due")<=this.scene.timeFromStart()) { return true; }
        }
        return false;
    }
    void explode(final String name,final String flame,final String obstacles,final String emitter) {
        for (final Piece p : new ArrayList<>(this.charges)) {
            if (p.matches(name) && p.variables.get("Due")<=this.scene.timeFromStart()) { this.detonate(p,flame,obstacles,emitter); }
        }
    }
    void chain(final String name,final String flame,final String obstacles,final String emitter) {
        boolean changed=true;
        while (changed) {
            changed=false;
            for (final Piece p : new ArrayList<>(this.charges)) {
                if (!p.matches(name)) { continue; }
                for (final Piece cell : this.flames.keySet()) {
                    if (cell.matches(flame) && this.scene.overlapPair(cell,p)) {
                        this.detonate(p,flame,obstacles,emitter);
                        changed=true;
                        break;
                    }
                }
            }
        }
    }
    private void detonate(final Piece p,final String flame,final String obstacles,final String emitter) {
        final int range=p.variables.get("Range").intValue();
        this.charges.remove(p);
        this.passThrough.remove(p);
        this.scene.pieces.remove(p);
        if (this.attached.containsKey(p)) { this.scene.pieces.remove(this.attached.remove(p)); }
        this.ignite(p,flame,emitter,0,0,0);
        for (int axis=0;axis<2;axis++) {
            for (int direction=-1;direction<=1;direction+=2) {
                for (int i=1;i<=range;i++) {
                    final Piece box=this.ignite(p,flame,emitter,i,axis==0?direction:0,axis==1?direction:0);
                    boolean blocked=false;
                    for (final Piece other : this.barriers) {
                        if (other.matches(obstacles) && this.scene.overlapPair(box,other)) { blocked=true; break; }
                    }
                    if (blocked) { break; }
                }
            }
        }
    }
    private Piece ignite(final Piece charge,final String flame,final String emitter,final int step,final int dx,final int dy) {
        final double x=GDJoglScene.centerX(charge)+step*dx*this.cell;
        final double y=GDJoglScene.centerY(charge)+step*dy*this.cell;
        this.body(flame,x-this.cell/4,y-this.cell/4,this.cell/2,this.cell/2);
        final Piece box=this.scene.last();
        box.variables.put("PlayerId",(double)this.id(charge));
        box.variables.put("DirectionX",(double)dx);
        box.variables.put("DirectionY",(double)dy);
        this.flames.put(box,this.scene.timeFromStart()+0.9);
        this.scene.emit(emitter,x,y);
        return box;
    }

    void bonus(final String name,final double x,final double y,final int type) {
        this.scene.createObject(name,x+5,y+5);
        final Piece item=this.scene.last();
        item.variables.put("Type",(double)type);
        this.pickups.add(item);
    }
    void collect(final Piece p,final Piece bonus) {
        final Player player=this.players.get(p);
        if (bonus.variables.getOrDefault("Type",0.0)==1) { player.capacity++; }
        else { player.range++; }
        this.pickups.remove(bonus);
        this.scene.pieces.remove(bonus);
    }
    void resetPowers(final Piece p,final String name) {
        final Player state=this.players.get(p);
        state.capacity=state.initialCapacity;
        state.range=state.initialRange;
    }
    private final HashMap<GDJoglScene.Emitter,Piece> follows=new HashMap<>();
    void bindBurst(final String name,final Piece p) { this.follows.put(this.scene.emitters.get(name),p); }

    void advance(final double seconds) {
        if (this.players.isEmpty()) { return; }
        this.players.keySet().removeIf(p -> !this.scene.pieces.contains(p));
        this.barriers.removeIf(p -> !this.scene.pieces.contains(p));
        this.flames.entrySet().removeIf(entry -> {
            if (this.scene.timeFromStart()<entry.getValue()) { return false; }
            this.scene.pieces.remove(entry.getKey());
            return true;
        });
        for (final Piece p : this.players.keySet()) {
            final Player player=this.players.get(p);
            player.previousX=p.x;
            player.previousY=p.y;
            if (player.dead) { continue; }
            final int x=(this.scene.key(p.text("Keys.Right"))?1:0)-(this.scene.key(p.text("Keys.Left"))?1:0);
            final int y=(this.scene.key(p.text("Keys.Down"))?1:0)-(this.scene.key(p.text("Keys.Up"))?1:0);
            if (x==0 && y==0) { continue; }
            p.angle=Math.toDegrees(Math.atan2(y,x));
            final double step=seconds*p.variables.get("TopDownSpeed")/Math.hypot(x,y);
            if (x!=0) { this.move(p,x*step,true); }
            if (y!=0) { this.move(p,y*step,false); }
        }
        for (final GDJoglScene.Emitter e : this.follows.keySet()) {
            final Piece actor=this.follows.get(e);
            e.centerX=GDJoglScene.centerX(actor);
            e.centerY=GDJoglScene.centerY(actor)-15;
        }
    }

    private void move(final Piece player,final double step, final boolean horizontal) {
        double allowed=step;
        for (final Piece barrier : this.barriers) {
            final double x=GDJoglScene.centerX(barrier)-GDJoglScene.centerX(player);
            final double y=GDJoglScene.centerY(barrier)-GDJoglScene.centerY(player);
            final double rad=Math.toRadians(barrier.angle);
            final double w=Math.abs(Math.cos(rad))*barrier.width+Math.abs(Math.sin(rad))*barrier.height;
            final double h=Math.abs(Math.sin(rad))*barrier.width+Math.abs(Math.cos(rad))*barrier.height;
            final double width=(player.width+w)*0.5;
            final double height=(player.height+h)*0.5;
            if (horizontal?Math.abs(y)>=height-0.01:Math.abs(x)>=width-0.01) { continue; }
            final double delta=horizontal?x:y;
            final double gap=Math.abs(delta)-(horizontal?width:height);
            if (step*delta>0 && gap>=-0.01 && gap<Math.abs(allowed)) { allowed=Math.copySign(Math.max(gap,0),step); }
        }
        if (horizontal) { player.x+=allowed; } else { player.y+=allowed; }
    }
}
