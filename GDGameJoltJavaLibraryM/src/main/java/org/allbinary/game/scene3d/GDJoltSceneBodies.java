package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import jolt.math.FVec3;
import jolt.math.Quat;
import jolt.physics.Activation;
import jolt.physics.body.Body;
import jolt.physics.body.BodyInterface;
import jolt.physics.body.MutableBody;
import jolt.physics.collision.ContactListener;
import jolt.physics.collision.ContactListenerFn;
import jolt.physics.collision.ContactManifold;
import jolt.physics.collision.ContactSettings;
import jolt.physics.collision.ShapeContact;
import jolt.physics.collision.ValidateResult;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** Sync event edits before stepping, then return GD coordinates and selections to the scene. */
public final class GDJoltSceneBodies extends GDSceneRigidBodies implements ContactListenerFn {
    private static final class Entry {
        final Piece piece;
        final int id;
        final double width;
        final double height;
        final double depth;
        final double density;
        final boolean sphere;
        final boolean dynamic;

        Entry(final Piece piece, final GDJoltPhysics physics) {
            this.piece=piece;
            this.width=piece.width;
            this.height=piece.height;
            this.depth=piece.depth;
            this.density=piece.density;
            this.sphere=piece.sphere;
            this.dynamic=piece.pushable;
            final float x=(float)piece.centerX();
            final float y=(float)piece.centerY();
            final float z=(float)piece.centerZ();
            if (this.sphere) {
                this.id=physics.addSphere(x,y,z,(float)(Math.min(this.width,Math.min(this.height,this.depth))/2),
                        this.dynamic,(float)this.density);
            } else {
                this.id=physics.addBox(x,y,z,(float)this.width,(float)this.height,(float)this.depth,
                        (float)piece.angle,this.dynamic,(float)this.density);
            }
        }

        boolean matches(final Piece current) {
            return this.piece==current && this.width==current.width && this.height==current.height
                    && this.depth==current.depth && this.density==current.density
                    && this.sphere==current.sphere && this.dynamic==current.pushable;
        }
    }

    private final ArrayList<Entry> entries=new ArrayList<>();
    private final HashMap<Integer,Piece> owners=new HashMap<>();
    private final HashSet<Long> seen=new HashSet<>();
    private final ArrayList<Piece> contacts=new ArrayList<>();
    private final ArrayList<Piece> active=new ArrayList<>();
    private final ArrayList<Piece> specialObstacles=new ArrayList<>();
    private float scale=100;
    private GDJoltPhysics physics=new GDJoltPhysics(1,100);

    @Override public String library() { return "Jolt"; }

    @Override public ValidateResult onContactValidate(final Body a, final Body b, final ShapeContact hit) {
        final Piece first=this.owners.get(a.getId());
        final Piece second=this.owners.get(b.getId());
        if ((first.layers&second.masks)==0 || (second.layers&first.masks)==0) {
            return ValidateResult.REJECT_ALL_CONTACTS_FOR_THIS_BODY_PAIR;
        }
        return ValidateResult.ACCEPT_ALL_CONTACTS_FOR_THIS_BODY_PAIR;
    }

    @Override public void onContactAdded(final Body a, final Body b, final ContactManifold hit, final ContactSettings settings) {
        final long pair=((long)Math.min(a.getId(),b.getId())<<32) | (Math.max(a.getId(),b.getId())&0xffffffffL);
        if (this.seen.add(pair)) {
            this.contacts.add(this.owners.get(a.isDynamic() ? a.getId() : b.getId()));
            this.contacts.add(this.owners.get(a.isDynamic() ? b.getId() : a.getId()));
        }
    }

    @Override public void onContactPersisted(final Body a, final Body b, final ContactManifold hit, final ContactSettings settings) {
        this.onContactAdded(a,b,hit,settings);
    }

    private boolean supported(final ArrayList<Piece> pieces) {
        this.active.clear();
        this.specialObstacles.clear();
        boolean moving=false;
        for (final Piece p : pieces) {
            if (!p.physicsActive || (!p.collider && !p.kinematic && !p.pushable)) { continue; }
            if (!p.pushable && (p.capsule || p.meshCollider)) {
                this.specialObstacles.add(p);
                continue;
            }
            if (p.capsule || p.meshCollider || p.bullet || !p.carControllers.isEmpty()
                    || (!p.sphere && (p.pushable || p.rotationX!=0 || p.rotationY!=0))
                    || p.width<=0 || p.height<=0 || p.depth<=0 || p.density<=0 || p.worldScale<=0
                    || p.massOverride>0 || p.restitution<0 || p.restitution>1 || p.drag<0) { return false; }
            if (!this.active.isEmpty() && p.worldScale!=this.active.get(0).worldScale) { return false; }
            this.active.add(p);
            moving|=p.pushable;
        }
        return moving;
    }

    private void syncShapes() {
        final float units=(float)this.active.get(0).worldScale;
        boolean rebuild=this.scale!=units || this.active.size()!=this.entries.size();
        for (int i=0;!rebuild && i<this.active.size();i++) {
            rebuild=!this.entries.get(i).matches(this.active.get(i));
        }
        if (!rebuild) { return; }
        this.physics.close();
        this.scale=units;
        this.physics=new GDJoltPhysics(this.active.size(),units);
        this.physics.setGravity(0,0,-1);
        this.physics.getWorld().setContactListener(ContactListener.of(this));
        this.entries.clear();
        this.owners.clear();
        for (final Piece p : this.active) {
            final Entry entry=new Entry(p,this.physics);
            this.entries.add(entry);
            this.owners.put(entry.id,p);
        }
    }

    @Override void update(final ArrayList<Piece> pieces, final GDSceneSphereMotion<Piece> spheres,
                         final double seconds, final boolean projectiles) {
        if (projectiles || !spheres.active || seconds<=0 || !this.supported(pieces)) {
            super.update(pieces,spheres,seconds,projectiles);
            return;
        }
        this.syncShapes();
        spheres.clearContacts();
        this.seen.clear();
        this.contacts.clear();
        int steps=Math.max(1,(int)Math.ceil(seconds*120));
        for (final Piece p : pieces) {
            p.rotationX+=p.spin[0]*seconds;
            p.rotationY+=p.spin[1]*seconds;
            p.angle+=p.spin[2]*seconds;
            if (p.sphere && p.pushable) {
                final double speed=Math.hypot(Math.hypot(p.vx,p.vy),p.falling);
                final double radius=Math.min(p.width,Math.min(p.height,p.depth))/2;
                steps=Math.max(steps,(int)Math.ceil(seconds*speed/Math.max(1,radius*0.5)));
            }
        }
        for (int i=0;i<steps;i++) {
            this.advance(spheres,(float)(seconds/steps));
        }
        for (int i=0;i<this.contacts.size();i+=2) {
            spheres.recordContact(this.contacts.get(i),this.contacts.get(i+1));
        }
    }

    private void advance(final GDSceneSphereMotion<Piece> spheres, final float seconds) {
        final BodyInterface bodies=this.physics.getWorld().getBodyInterface();
        for (final Entry e : this.entries) {
            final Piece p=e.piece;
            bodies.setPositionAndRotation(e.id,FVec3.of((float)p.centerX()/this.scale,(float)p.centerZ()/this.scale,
                    -(float)p.centerY()/this.scale),Quat.ofRotation(FVec3.sAxisY(),(float)Math.toRadians(p.angle)),
                    e.dynamic ? Activation.ACTIVATE : Activation.DONT_ACTIVATE);
            final MutableBody body=bodies.getBody(e.id);
            body.setRestitution((float)p.restitution);
            body.setFriction(0);
            if (e.dynamic) {
                body.setLinearDamping((float)p.drag);
                body.setGravityFactor((float)p.bodyGravity/this.scale);
                this.physics.setVelocity(e.id,(float)p.vx,(float)p.vy,-(float)p.falling);
            }
        }
        this.physics.step(seconds);
        for (final Entry e : this.entries) {
            if (!e.dynamic) { continue; }
            final Piece p=e.piece;
            final float[] position=this.physics.getPosition(e.id);
            p.x+=position[0]-p.centerX();
            p.y+=position[1]-p.centerY();
            p.z+=position[2]-p.centerZ();
            final FVec3 velocity=bodies.getBody(e.id).getLinearVelocity();
            p.vx=velocity.getX()*this.scale;
            p.vy=-velocity.getZ()*this.scale;
            p.falling=-velocity.getY()*this.scale;
            for (final Piece obstacle : this.specialObstacles) {
                if ((p.layers&obstacle.masks)!=0 && (obstacle.layers&p.masks)!=0) {
                    spheres.resolve(p,obstacle,Math.min(p.width,Math.min(p.height,p.depth))/2);
                }
            }
        }
    }
}
