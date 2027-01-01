// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;

namespace org.allbinary.game.canvas;

// Fixed-step ground and air motion on a Tiled polygon profile. 
public class GDHedgehogMotion
{
    public class Body
    {
        public double x;
        public double y;
        public double vx = 0.0;
        public double vy = 0.0;
        public bool grounded = false;
        public bool placed = false;
        public bool left = false;
        public bool right = false;
        public bool jump = false;
        public bool previousJump = false;
        public Body(GDGameLayer layer)
        {
            this.x = layer.getXP();
            this.y = layer.getYP();
        }

    }
    public class Profile
    {
        internal readonly ArrayList<int[]> edges = new ArrayList<int[]>();
        public Profile(string encoded)
        {
            int index = 0;
            while (index < encoded.Length) {
                int[] edge = new int[4];
                for (int i = 0; i < edge.Length; i++) {
                    int end = encoded.indexOf(',', index);
                    edge[i] = JavaOps.parseInt(encoded.Substring(index, (end) - (index)));
                    index = end + 1;
                }
                this.edges.add(edge);
            }
        }

        internal double support(double x, double bottom, double above, double below)
        {
            double nearest = double.PositiveInfinity;
            for (int i = 0; i < this.edges.size(); i++) {
                int[] edge = this.edges.get(i);
                if (x < ((double) edge[0]) || x >= ((double) edge[2])) {
                    continue;
                }
                double y = ((double) edge[1]) + (x - ((double) edge[0])) * ((double) (edge[3] - edge[1])) / ((double) (edge[2] - edge[0]));
                if (bottom - above <= y && y <= bottom + below) {
                    nearest = Math.Min(nearest, y);
                }
            }
            return nearest;
        }

    }
    private readonly IdentityHashMap<GDGameLayer, Body> bodies = new IdentityHashMap<GDGameLayer, Body>();
    private Body body(GDGameLayer layer)
    {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, new Body(layer));
        }
        return this.bodies.get(layer);
    }

    public virtual void reset()
    {
        this.bodies.clear();
    }

    public virtual void control(GDGameLayer layer, string control)
    {
        Body body = this.body(layer);
        if ("Left".Equals(control)) {
            body.left = true;
        } else if ("Right".Equals(control)) {
            body.right = true;
        } else if ("Jump".Equals(control)) {
            body.jump = true;
        }
    }

    private static double approach(double value, double target, double change)
    {
        return (value < target ? Math.Min(target, value + change) : Math.Max(target, value - change));
    }

    // throws Exception
    public virtual void step(GDGameLayer layer, GDInstructionState state, Profile profile, long milliseconds, string name, bool controls, double gravity, double jump, double maxSpeed, double fallLimit, double acceleration, double airAcceleration, double friction, double braking, double jumpReducer, double originToFoot, double sensor)
    {
        Body body = this.body(layer);
        GDObject anyType = layer.gdObject;
        double foot = anyType.height;
        if (controls) {
            body.left |= state.held("Left");
            body.right |= state.held("Right");
            body.jump |= state.held("Space");
        }
        if (global::java.lang.JavaMath.round(body.x) != layer.getXP() || global::java.lang.JavaMath.round(body.y) != layer.getYP()) {
            body.x = layer.getXP();
            body.y = layer.getYP();
            body.grounded = false;
        }
        if (!body.placed) {
            JavaOps.subSet(ref body.y, foot - originToFoot);
            body.placed = true;
        }
        int direction = ((body.right ? 1 : 0)) - ((body.left ? 1 : 0));
        if (!body.jump && body.previousJump && body.vy < -jump * jumpReducer) {
            body.vy = -jump * jumpReducer;
        }
        int steps = Math.Max(1, ((int) Math.Ceiling(Math.Min(100, milliseconds) / 8.0)));
        double dt = JavaOps.div(Math.Min(100, milliseconds) * 0.001, steps);
        for (int i = 0; i < steps; i++) {
            double bottom = body.y + foot;
            double rate = (body.grounded ? ((direction == 0 ? friction : ((body.vx * direction < 0 ? braking : acceleration)))) : airAcceleration);
            if (direction != 0 || body.grounded) {
                body.vx = GDHedgehogMotion.approach(body.vx, ((double) direction) * maxSpeed, rate * dt);
            }
            if (body.grounded && body.jump && !body.previousJump) {
                body.vy = -jump;
                body.grounded = false;
            }
            double dx = body.vx * dt;
            JavaOps.addSet(ref body.x, dx);
            body.vy = Math.Min(fallLimit, body.vy + gravity * dt);
            double dy = body.vy * dt;
            double snap = (body.grounded ? Math.Max(3, JavaOps.abs(dx) + 1) : 1);
            double surface = profile.support(body.x + sensor, bottom, snap, Math.Max(snap, dy));
            if (body.vy >= 0 && double.IsFinite(surface)) {
                body.y = surface - foot;
                body.vy = 0;
                body.grounded = true;
            } else {
                body.grounded = false;
                JavaOps.addSet(ref body.y, dy);
            }
        }
        anyType.setX(((int) global::java.lang.JavaMath.round(body.x)));
        anyType.setY(((int) global::java.lang.JavaMath.round(body.y)));
        layer.updatePosition();
        string prefix = "__behavior." + JavaText.of(name) + ".";
        state.variables.set(anyType, JavaText.of(prefix) + "GroundSpeed", body.vx);
        state.variables.set(anyType, JavaText.of(prefix) + "SpeedX", body.vx);
        state.variables.set(anyType, JavaText.of(prefix) + "SpeedY", body.vy);
        state.variables.set(anyType, JavaText.of(prefix) + "IsOnFloor", body.grounded);
        state.variables.set(anyType, JavaText.of(prefix) + "IsJumping", !body.grounded && body.vy < 0);
        state.variables.set(anyType, JavaText.of(prefix) + "IsLeftKeyPressed", body.left);
        state.variables.set(anyType, JavaText.of(prefix) + "IsRightKeyPressed", body.right);
        body.previousJump = body.jump;
        body.left = false;
        body.right = false;
        body.jump = false;
    }

}

