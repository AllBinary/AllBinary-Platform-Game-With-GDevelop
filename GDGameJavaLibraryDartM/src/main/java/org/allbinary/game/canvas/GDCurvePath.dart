// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/java/util/WeakHashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
class GDCurvePath {
    late HashMap paths;
    late WeakHashMap motions;

    // Java field initializers run after the base constructor
    void initFieldsGDCurvePath() {
    this.paths = HashMap();
    this.motions = WeakHashMap();
    }

    GDCurvePath() {
        this.initFieldsGDCurvePath();
    }
    

    void create(dynamic name, dynamic svg) {
        final Track track = Track();
        track.parse(svg);
        this.paths.put(name, track);
    }
    

    double endpoint(dynamic name, bool horizontal) {
        if (!this.paths.containsKey(name)) {
            return 0.0;
        }
        final Track track = this.paths.get(name);
        return (horizontal ? track.x : track.y);
    }
    

    void scale(dynamic name, double x, double y) {
        final Track result = Track();
        for (List<double> point in jiterate<List<double>>(this.paths.get(name).points)) {
            result.add(x * point[0], y * point[1]);
        }
        this.paths.put(name, result);
    }
    

    void assign(dynamic owner, dynamic name, bool repeat) {
        this.motions.put(owner, Motion(this.paths.get(name), owner, repeat));
    }
    

    void position(dynamic owner, double offset) {
        if (this.motions.containsKey(owner)) {
            this.motions.get(owner).offset = offset;
        }
    }
    

    void accelerate(dynamic owner, double target, double amount) {
        if (!this.motions.containsKey(owner)) {
            return;
        }
        final Motion motion = this.motions.get(owner);
        motion.target = target;
        motion.acceleration = (amount).abs();
    }
    

    double speed(dynamic owner) {
        return (this.motions.containsKey(owner) ? this.motions.get(owner).speed : 0.0);
    }
    

    double angle(dynamic owner) {
        return (this.motions.containsKey(owner) ? this.motions.get(owner).angle : 0.0);
    }
    

    void step(GDGameLayer layer, int delta) {
        if (!this.motions.containsKey(layer)) {
            return;
        }
        final Motion motion = this.motions.get(layer);
        final double change = motion.acceleration * (delta).toDouble() / 1000.0;
        motion.speed += JMath.maxDouble(-change, JMath.minDouble(change, motion.target - motion.speed));
        final Track track = motion.track;
        motion.offset += motion.speed * (delta).toDouble() / 1000.0;
        if (motion.repeat) {
            motion.offset -= JMath.floor(motion.offset / track.length) * track.length;
        } else {
            motion.offset = JMath.maxDouble(0.0, JMath.minDouble(track.length, motion.offset));
        }
        int high = track.points.size() - 1;
        int low = 0;
        while (jint(high - low) > 1) {
            final int middle = jint((high + low)) ~/ 2;
            if (track.points.get(middle)[2] < motion.offset) {
                low = middle;
            } else {
                high = middle;
            }
        }
        final List<double> a = track.points.get(low);
        final List<double> b = track.points.get(high);
        final double t = (motion.offset - a[2]) / JMath.maxDouble(0.000001, b[2] - a[2]);
        motion.angle = JMath.toDegrees(JMath.atan2(b[1] - a[1], b[0] - a[0])) + (((motion.speed < 0.0 ? 180 : 0))).toDouble();
        if (motion.angle < 0.0) {
            motion.angle += 360.0;
        }
        layer.gdObject.setX(jint(JMath.round(motion.x + a[0] + (b[0] - a[0]) * t)));
        layer.gdObject.setY(jint(JMath.round(motion.y + a[1] + (b[1] - a[1]) * t)));
        layer.updatePosition();
    }
}

class Track {
    late ArrayList points;
    double length = 0.0;
    double x = 0.0;
    double y = 0.0;
    double cx = 0.0;
    double cy = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsTrack() {
        this.points = ArrayList();
        this.length = 0.0;
        
        
        this.cx = 0.0;
        this.cy = 0.0;
    }

    Track() {
        this.initFieldsTrack();
    }
        

        void add(double x, double y) {
            if (!this.points.isEmpty()) {
                this.length += JMath.hypot(x - this.x, y - this.y);
            }
            this.x = x;
            this.y = y;
            this.points.add(jTagJavaArray('DOUBLE', <double>[x, y, this.length]));
        }
        

        void cubic(double a, double b, double c, double d, double e, double f) {
            final double startX = this.x;
            final double startY = this.y;
            for (int i = 1; i <= 48; i++) {
                final double t = (i).toDouble() / 48.0;
                final double u = 1.0 - t;
                this.add(u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f);
            }
            this.cx = c;
            this.cy = d;
        }
        

        void parse(dynamic svg) {
            int index = 0;
            int mode = 77;
            final List<double> values = jTagJavaArray('DOUBLE', List<double>.filled(6, 0.0));
            int count = 0;
            while (index < svg.length) {
                final int first = svg.codeUnitAt(index);
                if (Character.isWhitespace(first) || first == 44) {
                    index = jint(index + 1);
                    continue;
                }
                if (Character.isLetter(first)) {
                    mode = first;
                    index = jint(index + 1);
                    if (mode == 122 || mode == 90) {
                        this.add(this.points.get(0)[0], this.points.get(0)[1]);
                    }
                    continue;
                }
                final int start = index;
                if (first == 45 || first == 43) {
                    index = jint(index + 1);
                }
                while (index < svg.length && Character.isDigit(svg.codeUnitAt(index))) {
                    index = jint(index + 1);
                }
                if (index < svg.length && svg.codeUnitAt(index) == 46) {
                    index = jint(index + 1);
                    while (index < svg.length && Character.isDigit(svg.codeUnitAt(index))) {
                        index = jint(index + 1);
                    }
                }
                final double base = (Character.isLowerCase(mode) ? (((count).remainder(2) == 0 ? this.x : this.y)) : 0.0);
                values[count++] = base + Double.parseDouble(svg.substring(start, index));
                switch (Character.toUpperCase(mode)) {
                    case 77:
                    case 76:
                        if (count == 2) {
                            this.add(values[0], values[1]);
                            count = 0;
                        }
                        break;
                    case 67:
                        if (count == 6) {
                            this.cubic(values[0], values[1], values[2], values[3], values[4], values[5]);
                            count = 0;
                        }
                        break;
                    case 83:
                        if (count == 4) {
                            this.cubic(2.0 * this.x - this.cx, 2.0 * this.y - this.cy, values[0], values[1], values[2], values[3]);
                            count = 0;
                        }
                        break;
                    default:
                        throw JException('IllegalArgumentException', "Unsupported SVG command " + jchar(mode));
                }
            }
            if (count != 0 || this.length == 0.0) {
                throw JException('IllegalArgumentException', "Incomplete SVG path");
            }
        }
}

class Motion {
    dynamic track;
    double x = 0.0;
    double y = 0.0;
    bool repeat = false;
    double speed = 0.0;
    double target = 0.0;
    double acceleration = 0.0;
    double offset = 0.0;
    double angle = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsMotion() {
        
        
        
        
        this.speed = 0.0;
        this.target = 0.0;
        this.acceleration = 0.0;
        this.offset = 0.0;
        this.angle = 0.0;
    }
        

        Motion(dynamic track, dynamic layer, bool repeat) {
            this.initFieldsMotion();
            this.track = track;
            this.x = (layer.getXP()).toDouble() - track.points.get(0)[0];
            this.y = (layer.getYP()).toDouble() - track.points.get(0)[1];
            this.repeat = repeat;
        }
}

