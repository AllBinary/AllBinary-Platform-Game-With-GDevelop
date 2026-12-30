package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.jbox2d.collision.shapes.CircleShape;
import org.jbox2d.common.Vec2;
import org.jbox2d.dynamics.Body;
import org.jbox2d.dynamics.BodyDef;
import org.jbox2d.dynamics.BodyType;
import org.jbox2d.dynamics.World;

public final class GDPhysicsContactsTest extends TestCase {
    public void testIntermediateImpactAndPersistentOverlap() {
        final World world=World.create(new Vec2());
        final CircleShape shape=new CircleShape();
        shape.setRadius(0.5f);
        final BodyDef definition=new BodyDef();
        final Body sensor=world.createBody(definition);
        sensor.createFixtureFromShape(shape,0).setSensor(true);
        definition.type=BodyType.DYNAMIC;
        final Body actor=world.createBody(definition);
        actor.createFixtureFromShape(shape,1);
        final GDPhysicsContacts contacts=new GDPhysicsContacts();
        contacts.begin(actor);
        world.step(1f/60,8,4);
        contacts.sample(actor);
        assertTrue(contacts.touching(sensor,true));
        contacts.begin(actor);
        world.step(1f/60,8,4);
        contacts.sample(actor);
        assertTrue(contacts.touching(sensor,false));
        assertFalse(contacts.touching(sensor,true));
        actor.setTransform(Vec2.of(4,0),0);
        world.step(1f/60,8,4);
        contacts.begin(actor);
        actor.setTransform(new Vec2(),0);
        world.step(1f/60,8,4);
        contacts.sample(actor);
        actor.setTransform(Vec2.of(4,0),0);
        world.step(1f/60,8,4);
        contacts.sample(actor);
        assertTrue(contacts.touching(sensor,true));
        contacts.begin(actor);
        world.step(1f/60,8,4);
        contacts.sample(actor);
        assertFalse(contacts.touching(sensor,false));
    }
}
