// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDHedgehogMotion;

import jall;
static import java_util_ArrayList;
static import java_util_IdentityHashMap;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_canvas_GDInstructionState;

//Fixed-step ground and air motion on a Tiled polygon profile.
final class GDHedgehogMotion : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias IdentityHashMap = java_util_IdentityHashMap.IdentityHashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private IdentityHashMap bodies; alias bodies_jfield = bodies;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDHedgehogMotion()
{
    this.bodies = new IdentityHashMap();
}

this()
{
    this.jfields_GDHedgehogMotion();
}
    

    private GDHedgehogMotion.Body body_(GDGameLayer layer)
    {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, new GDHedgehogMotion.Body(layer));
        }
        return (jcast!(GDHedgehogMotion.Body)(this.bodies.get(layer)));
    }
    

    void reset()
    {
        this.bodies.clear();
    }
    

    void control(GDGameLayer layer, string control)
    {
        GDHedgehogMotion.Body body_ = this.body_(layer);
        if (jstring_equals("Left", control)) {
            body_.left_jfield = true;
        } else if (jstring_equals("Right", control)) {
            body_.right = true;
        } else if (jstring_equals("Jump", control)) {
            body_.jump = true;
        }
    }
    

    static double approach(double value, double target, double change)
    {
        return (value < target ? Math.min(target, value + change) : Math.max(target, value - change));
    }
    

    void step(GDGameLayer layer, GDInstructionState state, GDHedgehogMotion.Profile profile, long milliseconds, string name, bool controls, double gravity, double jump, double maxSpeed, double fallLimit, double acceleration, double airAcceleration, double friction, double braking, double jumpReducer, double originToFoot, double sensor)
    {
        GDHedgehogMotion.Body body_ = this.body_(layer);
        GDObject anyType = layer.gdObject;
        double foot = cast(double) (anyType.height_jfield);
        if (controls) {
            jold(body_.left_jfield).op!"|"(state.held("Left"));
            jold(body_.right).op!"|"(state.held("Right"));
            jold(body_.jump).op!"|"(state.held("Space"));
        }
        if (Math.round(body_.x) != layer.getXP() || Math.round(body_.y) != layer.getYP()) {
            body_.x = layer.getXP();
            body_.y = layer.getYP();
            body_.grounded = false;
        }
        if (!body_.placed) {
            jop!"-"(body_.y, foot - originToFoot);
            body_.placed = true;
        }
        int direction = ((body_.right ? 1 : 0)) - ((body_.left_jfield ? 1 : 0));
        if (!body_.jump && body_.previousJump && body_.vy < -jump * jumpReducer) {
            body_.vy = -jump * jumpReducer;
        }
        int steps = Math.max(1, jdoubleToInt(Math.ceil(Math.min(100, milliseconds) / 8.0)));
        double dt = jdiv(Math.min(100, milliseconds) * 0.001, steps);
        for (int i = 0; i < steps; i++) {
            double bottom = body_.y + foot;
            double rate = (body_.grounded ? ((direction == 0 ? friction : ((body_.vx * direction < 0 ? braking : acceleration)))) : airAcceleration);
            if (direction != 0 || body_.grounded) {
                body_.vx = GDHedgehogMotion.approach(body_.vx, cast(double) (direction) * maxSpeed, rate * dt);
            }
            if (body_.grounded && body_.jump && !body_.previousJump) {
                body_.vy = -jump;
                body_.grounded = false;
            }
            double dx = body_.vx * dt;
            jop!"+"(body_.x, dx);
            body_.vy = Math.min(fallLimit, body_.vy + gravity * dt);
            double dy = body_.vy * dt;
            double snap = (body_.grounded ? Math.max(3, Math.abs(dx) + 1) : 1);
            double surface = profile.support(body_.x + sensor, bottom, snap, Math.max(snap, dy));
            if (body_.vy >= 0 && Double.isFinite(surface)) {
                body_.y = surface - foot;
                body_.vy = 0;
                body_.grounded = true;
            } else {
                body_.grounded = false;
                jop!"+"(body_.y, dy);
            }
        }
        anyType.setX(jprim!(int)(Math.round(body_.x)));
        anyType.setY(jprim!(int)(Math.round(body_.y)));
        layer.updatePosition();
        string prefix = "__behavior." ~ jstr(name) ~ ".";
        state.variables.set(anyType, jstr(prefix) ~ "GroundSpeed", Double.valueOf(body_.vx));
        state.variables.set(anyType, jstr(prefix) ~ "SpeedX", Double.valueOf(body_.vx));
        state.variables.set(anyType, jstr(prefix) ~ "SpeedY", Double.valueOf(body_.vy));
        state.variables.set(anyType, jstr(prefix) ~ "IsOnFloor", Boolean.valueOf(body_.grounded));
        state.variables.set(anyType, jstr(prefix) ~ "IsJumping", Boolean.valueOf(!body_.grounded && body_.vy < 0));
        state.variables.set(anyType, jstr(prefix) ~ "IsLeftKeyPressed", Boolean.valueOf(body_.left_jfield));
        state.variables.set(anyType, jstr(prefix) ~ "IsRightKeyPressed", Boolean.valueOf(body_.right));
        body_.previousJump = body_.jump;
        body_.left_jfield = false;
        body_.right = false;
        body_.jump = false;
    }

    static final class Body : JObjectBase
    {
        double x = 0; alias x_jfield = x;
        double y = 0; alias y_jfield = y;
        double vx = 0; alias vx_jfield = vx;
        double vy = 0; alias vy_jfield = vy;
        bool grounded; alias grounded_jfield = grounded;
        bool placed; alias placed_jfield = placed;
        bool left; alias left_jfield = left;
        bool right; alias right_jfield = right;
        bool jump; alias jump_jfield = jump;
        bool previousJump; alias previousJump_jfield = previousJump;
        

        this(GDGameLayer layer)
        {
            this.x = cast(double) (layer.getXP());
            this.y = cast(double) (layer.getYP());
        }
    }

    static final class Profile : JObjectBase
    {
        private ArrayList edges; alias edges_jfield = edges;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Profile()
    {
        this.edges = new ArrayList();
    }
        

        this(string encoded)
        {
            this.jfields_Profile();
            int index = 0;
            while (index < jlength(encoded)) {
                int[] edge = new int[](4);
                for (int i = 0; i < cast(int) edge.length; i++) {
                    int end = jstring_indexOf(encoded, cast(wchar) ',', index);
                    edge[i] = Integer.parseInt(jstring_substring(encoded, index, end));
                    index = end + 1;
                }
                this.edges.add(jboxAny(edge));
            }
        }
        

        private double support(double x, double bottom, double above, double below)
        {
            double nearest = Double.POSITIVE_INFINITY;
            for (int i = 0; i < this.edges.size(); i++) {
                int[] edge = jarrayOf!(int[])(this.edges.get(i));
                if (x < cast(double) (edge[0]) || x >= cast(double) (edge[2])) {
                    continue;
                }
                double y = cast(double) (edge[1]) + (x - cast(double) (edge[0])) * cast(double) ((edge[3] - edge[1])) / cast(double) ((edge[2] - edge[0]));
                if (bottom - above <= y && y <= bottom + below) {
                    nearest = Math.min(nearest, y);
                }
            }
            return nearest;
        }
    }
}

