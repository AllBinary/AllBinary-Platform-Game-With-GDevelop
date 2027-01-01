// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
class GDCurvePath : JObjectBase
{
    HashMap@ paths_GDCurvePath;
    WeakHashMap@ motions_GDCurvePath;

    // Java field initializers run after the super constructor
    void jfields_GDCurvePath()
    {
    @this.paths_GDCurvePath = HashMap().jinit_HashMap();
    @this.motions_GDCurvePath = WeakHashMap().jinit_WeakHashMap();
    }

    GDCurvePath@ jinit_GDCurvePath()
    {
        this.jfields_GDCurvePath();
        return this;
    }
    

    void create(string name, string svg)
    {
        GDCurvePath_Track@ track = GDCurvePath_Track().jinit_GDCurvePath_Track();
        track.parse(svg);
        this.paths_GDCurvePath.put(jbox(name), track);
    }
    

    double endpoint(string name, bool horizontal)
    {
        if (!this.paths_GDCurvePath.containsKey(jbox(name))) {
            return 0.0;
        }
        GDCurvePath_Track@ track = cast<GDCurvePath_Track>(this.paths_GDCurvePath.get(jbox(name)));
        return (horizontal ? track.x : track.y);
    }
    

    void scale(string name, double x, double y)
    {
        GDCurvePath_Track@ result = GDCurvePath_Track().jinit_GDCurvePath_Track();
        { Iterator@ jeach0 = (cast<GDCurvePath_Track>(this.paths_GDCurvePath.get(jbox(name)))).points.iterator(); while (jeach0.hasNext()) {
            double[]@ point = cast<double[]>(jeach0.next());
            result.add(x * point[0], y * point[1]);
        } }
        this.paths_GDCurvePath.put(jbox(name), result);
    }
    

    void assign(GDGameLayer@ owner, string name, bool repeat)
    {
        this.motions_GDCurvePath.put(owner, GDCurvePath_Motion().jinit_GDCurvePath_Motion(cast<GDCurvePath_Track>(this.paths_GDCurvePath.get(jbox(name))), owner, repeat));
    }
    

    void position(GDGameLayer@ owner, double offset)
    {
        if (this.motions_GDCurvePath.containsKey(owner)) {
            (cast<GDCurvePath_Motion>(this.motions_GDCurvePath.get(owner))).offset = offset;
        }
    }
    

    void accelerate(GDGameLayer@ owner, double target, double amount)
    {
        if (!this.motions_GDCurvePath.containsKey(owner)) {
            return;
        }
        GDCurvePath_Motion@ motion = cast<GDCurvePath_Motion>(this.motions_GDCurvePath.get(owner));
        motion.target = target;
        motion.acceleration = Math::abs(amount);
    }
    

    double speed(GDGameLayer@ owner)
    {
        return (this.motions_GDCurvePath.containsKey(owner) ? (cast<GDCurvePath_Motion>(this.motions_GDCurvePath.get(owner))).speed : 0);
    }
    

    double angle(GDGameLayer@ owner)
    {
        return (this.motions_GDCurvePath.containsKey(owner) ? (cast<GDCurvePath_Motion>(this.motions_GDCurvePath.get(owner))).angle : 0);
    }
    

    void step(GDGameLayer@ layer, int64 delta)
    {
        if (!this.motions_GDCurvePath.containsKey(layer)) {
            return;
        }
        GDCurvePath_Motion@ motion = cast<GDCurvePath_Motion>(this.motions_GDCurvePath.get(layer));
        double change = motion.acceleration * delta / 1000.0;
        motion.speed += Math::max(-change, Math::min(change, motion.target - motion.speed));
        GDCurvePath_Track@ track = motion.track;
        motion.offset += motion.speed * delta / 1000.0;
        if (motion.repeat) {
            motion.offset -= Math::floor(jdiv(track.length, motion.offset)) * double(track.length);
        } else {
            motion.offset = Math::max(0, Math::min(track.length, motion.offset));
        }
        int high = track.points.size() - 1;
        int low = 0;
        while (high - low > 1) {
            int middle = (high + low) / 2;
            if ((jarrayOf_Double(track.points.get(middle)))[2] < motion.offset) {
                low = middle;
            } else {
                high = middle;
            }
        }
        double[]@ a = jarrayOf_Double(track.points.get(low));
        double[]@ b = jarrayOf_Double(track.points.get(high));
        double t = (motion.offset - a[2]) / Math::max((4722366482869645.0 / 1125899906842624.0 / 4194304.0), b[2] - a[2]);
        motion.angle = Math::toDegrees(Math::atan2(b[1] - a[1], b[0] - a[0])) + double(((motion.speed < 0 ? 180 : 0)));
        if (motion.angle < 0) {
            motion.angle += 360;
        }
        layer.gdObject.setX(int(Math::round(motion.x + a[0] + (b[0] - a[0]) * t)));
        layer.gdObject.setY(int(Math::round(motion.y + a[1] + (b[1] - a[1]) * t)));
        layer.updatePosition();
    }
}

class GDCurvePath_Track : JObjectBase
{
    ArrayList@ points;
    double length;
    double x;
    double y;
    double cx;
    double cy;

    // Java field initializers run after the super constructor
    void jfields_GDCurvePath_Track()
    {
        @this.points = ArrayList().jinit_ArrayList();
        
        
        
        
        
    }

    GDCurvePath_Track@ jinit_GDCurvePath_Track()
    {
        this.jfields_GDCurvePath_Track();
        return this;
    }
        

        void add(double x, double y)
        {
            if (!this.points.isEmpty()) {
                this.length = int(jdoubleToInt(this.length + Math::hypot(x - this.x, y - this.y)));
            }
            this.x = x;
            this.y = y;
            this.points.add(jbox(array<double> = {x, y, double(this.length)}));
        }
        

        void cubic(double a, double b, double c, double d, double e, double f)
        {
            double startX = this.x;
            double startY = this.y;
            for (int i = 1; i <= 48; i++) {
                double t = double(i) / 48.0;
                double u = 1.0 - t;
                this.add(u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f);
            }
            this.cx = c;
            this.cy = d;
        }
        

        void parse(string svg)
        {
            int index = 0;
            uint16 mode = uint16('M');
            double[]@ values = array<double>(6);
            int count = 0;
            while (index < int(svg.length())) {
                uint16 first = String::charAt(svg, index);
                if (Character::isWhitespace(first) || first == uint16(',')) {
                    index++;
                    continue;
                }
                if (Character::isLetter(first)) {
                    mode = first;
                    index++;
                    if (mode == uint16('z') || mode == uint16('Z')) {
                        this.add((jarrayOf_Double(this.points.get(0)))[0], (jarrayOf_Double(this.points.get(0)))[1]);
                    }
                    continue;
                }
                int start = index;
                if (first == uint16('-') || first == uint16('+')) {
                    index++;
                }
                while (index < int(svg.length()) && Character::isDigit(String::charAt(svg, index))) {
                    index++;
                }
                if (index < int(svg.length()) && String::charAt(svg, index) == uint16('.')) {
                    index++;
                    while (index < int(svg.length()) && Character::isDigit(String::charAt(svg, index))) {
                        index++;
                    }
                }
                double base = (Character::isLowerCase(mode) ? ((count % 2 == 0 ? this.x : this.y)) : 0);
                auto jo1 = count++; values[jo1] = base + Double::parseDouble(String::substring(svg, start, index));
                switch (Character::toUpperCase(mode)) {
                case uint16('M'):
                case uint16('L'):
                        if (count == 2) {
                            this.add(values[0], values[1]);
                            count = 0;
                        }
                        break;
                case uint16('C'):
                        if (count == 6) {
                            this.cubic(values[0], values[1], values[2], values[3], values[4], values[5]);
                            count = 0;
                        }
                        break;
                case uint16('S'):
                        if (count == 4) {
                            this.cubic(2.0 * this.x - this.cx, 2.0 * this.y - this.cy, values[0], values[1], values[2], values[3]);
                            count = 0;
                        }
                        break;
                default:
                        jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Unsupported SVG command " + jcharToString(mode)));
                }
            }
            if (count != 0 || this.length == 0) {
                jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Incomplete SVG path"));
            }
        }
}

class GDCurvePath_Motion : JObjectBase
{
    GDCurvePath_Track@ track;
    double x;
    double y;
    bool repeat;
    double speed;
    double target;
    double acceleration;
    double offset;
    double angle;
        

        GDCurvePath_Motion@ jinit_GDCurvePath_Motion(GDCurvePath_Track@ track, GDGameLayer@ layer, bool repeat)
        {
            @this.track = track;
            this.x = layer.getXP() - (jarrayOf_Double(track.points.get(0)))[0];
            this.y = layer.getYP() - (jarrayOf_Double(track.points.get(0)))[1];
            this.repeat = repeat;
            return this;
        }
}

