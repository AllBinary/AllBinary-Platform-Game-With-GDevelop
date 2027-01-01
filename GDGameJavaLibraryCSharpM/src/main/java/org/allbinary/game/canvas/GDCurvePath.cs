// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;

namespace org.allbinary.game.canvas;

// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
public class GDCurvePath
{
    public class Track
    {
        public readonly ArrayList<double[]> points = new ArrayList<double[]>();
        public double length = 0.0;
        public double x;
        public double y;
        public double cx = 0.0;
        public double cy = 0.0;
        public virtual void add(double x, double y)
        {
            if (!this.points.isEmpty()) {
                this.length += global::java.lang.JavaMath.hypot(x - this.x, y - this.y);
            }
            this.x = x;
            this.y = y;
            this.points.add(new double[] { x, y, ((double) this.length) });
        }

        public virtual void cubic(double a, double b, double c, double d, double e, double f)
        {
            double startX = this.x;
            double startY = this.y;
            for (int i = 1; i <= 48; i++) {
                double t = ((double) i) / 48.0;
                double u = 1.0 - t;
                this.add(u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f);
            }
            this.cx = c;
            this.cy = d;
        }

        public virtual void parse(string svg)
        {
            int index = 0;
            char mode = 'M';
            double[] values = new double[6];
            int count = 0;
            while (index < svg.Length) {
                char first = svg[index];
                if (global::java.lang.JavaCharacter.isWhitespace(first) || first == ',') {
                    index++;
                    continue;
                }
                if (global::java.lang.JavaCharacter.isLetter(first)) {
                    mode = first;
                    index++;
                    if (mode == 'z' || mode == 'Z') {
                        this.add(this.points.get(0)[0], this.points.get(0)[1]);
                    }
                    continue;
                }
                int start = index;
                if (first == '-' || first == '+') {
                    index++;
                }
                while (index < svg.Length && global::java.lang.JavaCharacter.isDigit(svg[index])) {
                    index++;
                }
                if (index < svg.Length && svg[index] == '.') {
                    index++;
                    while (index < svg.Length && global::java.lang.JavaCharacter.isDigit(svg[index])) {
                        index++;
                    }
                }
                double @base = (global::java.lang.JavaCharacter.isLowerCase(mode) ? ((count % 2 == 0 ? this.x : this.y)) : 0);
                values[count++] = @base + JavaOps.parseDouble(svg.Substring(start, (index) - (start)));
                switch (global::java.lang.JavaCharacter.toUpperCase(mode)) {
                    case 'M':
                    case 'L':
                        if (count == 2) {
                            this.add(values[0], values[1]);
                            count = 0;
                        }
                        break;
                    case 'C':
                        if (count == 6) {
                            this.cubic(values[0], values[1], values[2], values[3], values[4], values[5]);
                            count = 0;
                        }
                        break;
                    case 'S':
                        if (count == 4) {
                            this.cubic(2.0 * this.x - this.cx, 2.0 * this.y - this.cy, values[0], values[1], values[2], values[3]);
                            count = 0;
                        }
                        break;
                    default:
                        throw new ArgumentException("Unsupported SVG command " + mode);
                }
            }
            if (count != 0 || this.length == 0) {
                throw new ArgumentException("Incomplete SVG path");
            }
        }

            public double Length { get => length; set => length = value; }

    }
    public class Motion
    {
        public readonly Track track;
        public readonly double x;
        public readonly double y;
        public readonly bool repeat;
        public double speed = 0.0;
        public double target = 0.0;
        public double acceleration = 0.0;
        public double offset = 0.0;
        public double angle = 0.0;
        public Motion(Track track, GDGameLayer layer, bool repeat)
        {
            this.track = track;
            this.x = layer.getXP() - track.points.get(0)[0];
            this.y = layer.getYP() - track.points.get(0)[1];
            this.repeat = repeat;
        }

    }
    private readonly HashMap<string, Track> paths = new HashMap<string, Track>();
    private readonly WeakHashMap<GDGameLayer, Motion> motions = new WeakHashMap<GDGameLayer, Motion>();
    public virtual void create(string name, string svg)
    {
        Track track = new Track();
        track.parse(svg);
        this.paths.put(name, track);
    }

    public virtual double endpoint(string name, bool horizontal)
    {
        if (!this.paths.containsKey(name)) {
            return 0.0;
        }
        Track track = this.paths.get(name);
        return (horizontal ? track.x : track.y);
    }

    public virtual void scale(string name, double x, double y)
    {
        Track result = new Track();
        foreach (double[] point in this.paths.get(name).points) {
            result.add(x * point[0], y * point[1]);
        }
        this.paths.put(name, result);
    }

    public virtual void assign(GDGameLayer owner, string name, bool repeat)
    {
        this.motions.put(owner, new Motion(this.paths.get(name), owner, repeat));
    }

    public virtual void position(GDGameLayer owner, double offset)
    {
        if (this.motions.containsKey(owner)) {
            this.motions.get(owner).offset = offset;
        }
    }

    public virtual void accelerate(GDGameLayer owner, double target, double amount)
    {
        if (!this.motions.containsKey(owner)) {
            return;
        }
        Motion motion = this.motions.get(owner);
        motion.target = target;
        motion.acceleration = JavaOps.abs(amount);
    }

    public virtual double speed(GDGameLayer owner)
    {
        return (this.motions.containsKey(owner) ? this.motions.get(owner).speed : 0);
    }

    public virtual double angle(GDGameLayer owner)
    {
        return (this.motions.containsKey(owner) ? this.motions.get(owner).angle : 0);
    }

    // throws Exception
    public virtual void step(GDGameLayer layer, long delta)
    {
        if (!this.motions.containsKey(layer)) {
            return;
        }
        Motion motion = this.motions.get(layer);
        double change = motion.acceleration * delta / 1000.0;
        motion.speed += Math.Max(-change, Math.Min(change, motion.target - motion.speed));
        Track track = motion.track;
        motion.offset += motion.speed * delta / 1000.0;
        if (motion.repeat) {
            motion.offset -= Math.Floor(JavaOps.div(motion.offset, track.length)) * track.length;
        } else {
            motion.offset = Math.Max(0, Math.Min(track.length, motion.offset));
        }
        int high = track.points.size() - 1;
        int low = 0;
        while (high - low > 1) {
            int middle = (high + low) / 2;
            if (track.points.get(middle)[2] < motion.offset) {
                low = middle;
            } else {
                high = middle;
            }
        }
        double[] a = track.points.get(low);
        double[] b = track.points.get(high);
        double t = JavaOps.div((motion.offset - a[2]), Math.Max(0.000001, b[2] - a[2]));
        motion.angle = ((Math.Atan2(b[1] - a[1], b[0] - a[0])) * 57.29577951308232) + ((motion.speed < 0 ? 180 : 0));
        if (motion.angle < 0) {
            JavaOps.addSet(ref motion.angle, 360);
        }
        layer.gdObject.setX(((int) global::java.lang.JavaMath.round(motion.x + a[0] + (b[0] - a[0]) * t)));
        layer.gdObject.setY(((int) global::java.lang.JavaMath.round(motion.y + a[1] + (b[1] - a[1]) * t)));
        layer.updatePosition();
    }

}

