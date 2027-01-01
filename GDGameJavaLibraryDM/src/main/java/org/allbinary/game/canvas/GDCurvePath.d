// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDCurvePath;

import jall;
static import java_util_ArrayList;
static import java_util_HashMap;
static import java_util_WeakHashMap;
static import org_allbinary_game_layer_GDGameLayer;

//Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior.
final class GDCurvePath : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias HashMap = java_util_HashMap.HashMap;
    alias WeakHashMap = java_util_WeakHashMap.WeakHashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private HashMap paths; alias paths_jfield = paths;
    private WeakHashMap motions; alias motions_jfield = motions;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDCurvePath()
{
    this.paths = new HashMap();
    this.motions = new WeakHashMap();
}

this()
{
    this.jfields_GDCurvePath();
}
    

    void create(string name, string svg)
    {
        GDCurvePath.Track track = new GDCurvePath.Track();
        track.parse(svg);
        this.paths.put(jbox(name), track);
    }
    

    double endpoint(string name, bool horizontal)
    {
        if (!this.paths.containsKey(jbox(name))) {
            return 0.0;
        }
        GDCurvePath.Track track = jcast!(GDCurvePath.Track)(this.paths.get(jbox(name)));
        return (horizontal ? track.x : track.y);
    }
    

    void scale(string name, double x, double y)
    {
        GDCurvePath.Track result = new GDCurvePath.Track();
        foreach (double[] point; jiterableOf!(double[])((jcast!(GDCurvePath.Track)(this.paths.get(jbox(name)))).points)) {
            result.add(x * point[0], y * point[1]);
        }
        this.paths.put(jbox(name), result);
    }
    

    void assign(GDGameLayer owner, string name, bool repeat)
    {
        this.motions.put(owner, new GDCurvePath.Motion(jcast!(GDCurvePath.Track)(this.paths.get(jbox(name))), owner, repeat));
    }
    

    void position(GDGameLayer owner, double offset)
    {
        if (this.motions.containsKey(owner)) {
            (jcast!(GDCurvePath.Motion)(this.motions.get(owner))).offset = offset;
        }
    }
    

    void accelerate(GDGameLayer owner, double target, double amount)
    {
        if (!this.motions.containsKey(owner)) {
            return;
        }
        GDCurvePath.Motion motion = jcast!(GDCurvePath.Motion)(this.motions.get(owner));
        motion.target_jfield = target;
        motion.acceleration = Math.abs(amount);
    }
    

    double speed(GDGameLayer owner)
    {
        return (this.motions.containsKey(owner) ? (jcast!(GDCurvePath.Motion)(this.motions.get(owner))).speed : 0);
    }
    

    double angle(GDGameLayer owner)
    {
        return (this.motions.containsKey(owner) ? (jcast!(GDCurvePath.Motion)(this.motions.get(owner))).angle : 0);
    }
    

    void step(GDGameLayer layer, long delta)
    {
        if (!this.motions.containsKey(layer)) {
            return;
        }
        GDCurvePath.Motion motion = jcast!(GDCurvePath.Motion)(this.motions.get(layer));
        double change = motion.acceleration * delta / 1000.0;
        jop!"+"(motion.speed, Math.max(-change, Math.min(change, motion.target_jfield - motion.speed)));
        GDCurvePath.Track track = motion.track;
        jop!"+"(motion.offset, motion.speed * delta / 1000.0);
        if (motion.repeat) {
            jop!"-"(motion.offset, Math.floor(jdiv(motion.offset, cast(int) track.length)) * cast(double) (cast(int) track.length));
        } else {
            motion.offset = Math.max(0, Math.min(cast(int) track.length, motion.offset));
        }
        int high = track.points.size() - 1;
        int low = 0;
        while (high - low > 1) {
            int middle = (high + low) / 2;
            if ((jarrayOf!(double[])(track.points.get(middle)))[2] < motion.offset) {
                low = middle;
            } else {
                high = middle;
            }
        }
        double[] a = jarrayOf!(double[])(track.points.get(low));
        double[] b = jarrayOf!(double[])(track.points.get(high));
        double t = jdiv((motion.offset - a[2]), Math.max(0.000001, b[2] - a[2]));
        motion.angle = Math.toDegrees(Math.atan2(b[1] - a[1], b[0] - a[0])) + cast(double) (((motion.speed < 0 ? 180 : 0)));
        if (motion.angle < 0) {
            jop!"+"(motion.angle, 360);
        }
        layer.gdObject.setX(jprim!(int)(Math.round(motion.x + a[0] + (b[0] - a[0]) * t)));
        layer.gdObject.setY(jprim!(int)(Math.round(motion.y + a[1] + (b[1] - a[1]) * t)));
        layer.updatePosition();
    }

    static final class Track : JObjectBase
    {
        ArrayList points; alias points_jfield = points;
        double length = 0; alias length_jfield = length;
        double x = 0; alias x_jfield = x;
        double y = 0; alias y_jfield = y;
        double cx = 0; alias cx_jfield = cx;
        double cy = 0; alias cy_jfield = cy;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Track()
    {
        this.points = new ArrayList();
    }

    this()
    {
        this.jfields_Track();
    }
        

        void add(double x, double y)
        {
            if (!this.points.isEmpty()) {
                jop!"+"(this.length, Math.hypot(x - this.x, y - this.y));
            }
            this.x = x;
            this.y = y;
            this.points.add(jboxAny(jtyped(cast(double[])[x, y, cast(double) (this.length)])));
        }
        

        void cubic(double a, double b, double c, double d, double e, double f)
        {
            double startX = this.x;
            double startY = this.y;
            for (int i = 1; i <= 48; i++) {
                double t = cast(double) (i) / 48.0;
                double u = 1.0 - t;
                this.add(u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f);
            }
            this.cx = c;
            this.cy = d;
        }
        

        void parse(string svg)
        {
            int index = 0;
            wchar mode = cast(wchar) 'M';
            double[] values = jnewArray!(double[])(6);
            int count = 0;
            while (index < jlength(svg)) {
                wchar first = jstring_charAt(svg, index);
                if (Character.isWhitespace(first) || first == cast(wchar) ',') {
                    index++;
                    continue;
                }
                if (Character.isLetter(first)) {
                    mode = first;
                    index++;
                    if (mode == cast(wchar) 'z' || mode == cast(wchar) 'Z') {
                        this.add((jarrayOf!(double[])(this.points.get(0)))[0], (jarrayOf!(double[])(this.points.get(0)))[1]);
                    }
                    continue;
                }
                int start = index;
                if (first == cast(wchar) '-' || first == cast(wchar) '+') {
                    index++;
                }
                while (index < jlength(svg) && Character.isDigit(jstring_charAt(svg, index))) {
                    index++;
                }
                if (index < jlength(svg) && jstring_charAt(svg, index) == cast(wchar) '.') {
                    index++;
                    while (index < jlength(svg) && Character.isDigit(jstring_charAt(svg, index))) {
                        index++;
                    }
                }
                double base = (Character.isLowerCase(mode) ? ((count % 2 == 0 ? this.x : this.y)) : 0);
                values[count++] = base + Double.parseDouble(jstring_substring(svg, start, index));
                switch (Character.toUpperCase(mode)) {
                case cast(wchar) 'M':
                case cast(wchar) 'L': {
                        if (count == 2) {
                            this.add(values[0], values[1]);
                            count = 0;
                        }
                        break;
                }
                case cast(wchar) 'C': {
                        if (count == 6) {
                            this.cubic(values[0], values[1], values[2], values[3], values[4], values[5]);
                            count = 0;
                        }
                        break;
                }
                case cast(wchar) 'S': {
                        if (count == 4) {
                            this.cubic(2.0 * this.x - this.cx, 2.0 * this.y - this.cy, values[0], values[1], values[2], values[3]);
                            count = 0;
                        }
                        break;
                }
                default: {
                        throw jthrowable(new JIllegalArgumentException("Unsupported SVG command " ~ jstr(mode)));
                }
                }
            }
            if (count != 0 || this.length == 0) {
                throw jthrowable(new JIllegalArgumentException("Incomplete SVG path"));
            }
        }
    }

    static final class Motion : JObjectBase
    {
        GDCurvePath.Track track; alias track_jfield = track;
        double x = 0; alias x_jfield = x;
        double y = 0; alias y_jfield = y;
        bool repeat; alias repeat_jfield = repeat;
        double speed = 0; alias speed_jfield = speed;
        double target = 0; alias target_jfield = target;
        double acceleration = 0; alias acceleration_jfield = acceleration;
        double offset = 0; alias offset_jfield = offset;
        double angle = 0; alias angle_jfield = angle;
        

        this(GDCurvePath.Track track, GDGameLayer layer, bool repeat)
        {
            this.track = track;
            this.x = layer.getXP() - (jarrayOf!(double[])(track.points.get(0)))[0];
            this.y = layer.getYP() - (jarrayOf!(double[])(track.points.get(0)))[1];
            this.repeat = repeat;
        }
    }
}

