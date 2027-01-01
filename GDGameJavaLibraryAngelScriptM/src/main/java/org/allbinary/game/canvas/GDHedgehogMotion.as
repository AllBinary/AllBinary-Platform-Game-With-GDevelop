// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Fixed-step ground and air motion on a Tiled polygon profile. 
class GDHedgehogMotion : JObjectBase
{
    IdentityHashMap@ bodies_GDHedgehogMotion;

    // Java field initializers run after the super constructor
    void jfields_GDHedgehogMotion()
    {
    @this.bodies_GDHedgehogMotion = IdentityHashMap().jinit_IdentityHashMap();
    }

    GDHedgehogMotion@ jinit_GDHedgehogMotion()
    {
        this.jfields_GDHedgehogMotion();
        return this;
    }
    

    GDHedgehogMotion_Body@ body(GDGameLayer@ layer)
    {
        if (!this.bodies_GDHedgehogMotion.containsKey(layer)) {
            this.bodies_GDHedgehogMotion.put(layer, GDHedgehogMotion_Body().jinit_GDHedgehogMotion_Body(layer));
        }
        return (cast<GDHedgehogMotion_Body>(this.bodies_GDHedgehogMotion.get(layer)));
    }
    

    void reset()
    {
        this.bodies_GDHedgehogMotion.clear();
    }
    

    void control(GDGameLayer@ layer, string control)
    {
        GDHedgehogMotion_Body@ body = this.body(layer);
        if (("Left" == control)) {
            body.left = true;
        } else if (("Right" == control)) {
            body.right = true;
        } else if (("Jump" == control)) {
            body.jump = true;
        }
    }
    

    void step(GDGameLayer@ layer, GDInstructionState@ state, GDHedgehogMotion_Profile@ profile, int64 milliseconds, string name, bool controls, double gravity, double jump, double maxSpeed, double fallLimit, double acceleration, double airAcceleration, double friction, double braking, double jumpReducer, double originToFoot, double sensor)
    {
        GDHedgehogMotion_Body@ body = this.body(layer);
        GDObject@ anyType = layer.gdObject;
        double foot = double(anyType.height);
        if (controls) {
            auto jo1 = body.left; body.left = jbor(jo1, state.held("Left"));
            auto jo2 = body.right; body.right = jbor(jo2, state.held("Right"));
            auto jo3 = body.jump; body.jump = jbor(jo3, state.held("Space"));
        }
        if (Math::round(body.x) != layer.getXP() || Math::round(body.y) != layer.getYP()) {
            body.x = layer.getXP();
            body.y = layer.getYP();
            body.grounded = false;
        }
        if (!body.placed) {
            body.y -= foot - originToFoot;
            body.placed = true;
        }
        int direction = ((body.right ? 1 : 0)) - ((body.left ? 1 : 0));
        if (!body.jump && body.previousJump && body.vy < -jump * jumpReducer) {
            body.vy = -jump * jumpReducer;
        }
        int steps = Math::max(1, int(jdoubleToInt(Math::ceil(Math::min(100, milliseconds) / 8.0))));
        double dt = (steps == 0 ? jdiv(steps, Math::min(100, milliseconds) * (4611686018427388.0 / 1125899906842624.0 / 4096.0)) : Math::min(100, milliseconds) * (4611686018427388.0 / 1125899906842624.0 / 4096.0) / steps);
        for (int i = 0; i < steps; i++) {
            double bottom = body.y + foot;
            double rate = (body.grounded ? ((direction == 0 ? friction : ((body.vx * direction < 0 ? braking : acceleration)))) : airAcceleration);
            if (direction != 0 || body.grounded) {
                body.vx = GDHedgehogMotion::approach(body.vx, double(direction) * maxSpeed, rate * dt);
            }
            if (body.grounded && body.jump && !body.previousJump) {
                body.vy = -jump;
                body.grounded = false;
            }
            double dx = body.vx * dt;
            body.x += dx;
            body.vy = Math::min(fallLimit, body.vy + gravity * dt);
            double dy = body.vy * dt;
            double snap = (body.grounded ? Math::max(3, Math::abs(dx) + 1) : 1);
            double surface = profile.support(body.x + sensor, bottom, snap, Math::max(snap, dy));
            if (0 <= body.vy && Double::isFinite(surface)) {
                body.y = surface - foot;
                body.vy = 0;
                body.grounded = true;
            } else {
                body.grounded = false;
                body.y += dy;
            }
        }
        anyType.setX(int(Math::round(body.x)));
        anyType.setY(int(Math::round(body.y)));
        layer.updatePosition();
        string prefix = "__behavior." + name + ".";
        state.variables.set(anyType, prefix + "GroundSpeed", Double::valueOf(body.vx));
        state.variables.set(anyType, prefix + "SpeedX", Double::valueOf(body.vx));
        state.variables.set(anyType, prefix + "SpeedY", Double::valueOf(body.vy));
        state.variables.set(anyType, prefix + "IsOnFloor", Boolean::valueOf(body.grounded));
        state.variables.set(anyType, prefix + "IsJumping", Boolean::valueOf(!body.grounded && body.vy < 0));
        state.variables.set(anyType, prefix + "IsLeftKeyPressed", Boolean::valueOf(body.left));
        state.variables.set(anyType, prefix + "IsRightKeyPressed", Boolean::valueOf(body.right));
        body.previousJump = body.jump;
        body.left = false;
        body.right = false;
        body.jump = false;
    }
}

namespace GDHedgehogMotion
{
    

    double approach(double value, double target, double change)
    {
        return (value < target ? Math::min(target, value + change) : Math::max(target, value - change));
    }
}

class GDHedgehogMotion_Body : JObjectBase
{
    double x;
    double y;
    double vx;
    double vy;
    bool grounded;
    bool placed;
    bool left;
    bool right;
    bool jump;
    bool previousJump;
        

        GDHedgehogMotion_Body@ jinit_GDHedgehogMotion_Body(GDGameLayer@ layer)
        {
            this.x = double(layer.getXP());
            this.y = double(layer.getYP());
            return this;
        }
}

class GDHedgehogMotion_Profile : JObjectBase
{
    ArrayList@ edges_Profile;

    // Java field initializers run after the super constructor
    void jfields_GDHedgehogMotion_Profile()
    {
        @this.edges_Profile = ArrayList().jinit_ArrayList();
    }
        

        GDHedgehogMotion_Profile@ jinit_GDHedgehogMotion_Profile(string encoded)
        {
            this.jfields_GDHedgehogMotion_Profile();
            int index = 0;
            while (index < int(encoded.length())) {
                int[]@ edge = array<int>(4);
                for (int i = 0; i < int(edge.length()); i++) {
                    int end = String::indexOf(encoded, uint16(','), index);
                    edge[i] = Integer::parseInt(String::substring(encoded, index, end));
                    index = end + 1;
                }
                this.edges_Profile.add(jbox(edge));
            }
            return this;
        }
        

        double support(double x, double bottom, double above, double below)
        {
            double nearest = Double::POSITIVE_INFINITY;
            for (int i = 0; i < this.edges_Profile.size(); i++) {
                int[]@ edge = jarrayOf_Int(this.edges_Profile.get(i));
                if (x < double(edge[0]) || double(edge[2]) <= x) {
                    continue;
                }
                double y = double(edge[1]) + jdiv(double((edge[2] - edge[0])), (x - double(edge[0])) * double((edge[3] - edge[1])));
                if (bottom - above <= y && y <= bottom + below) {
                    nearest = Math::min(nearest, y);
                }
            }
            return nearest;
        }
}

