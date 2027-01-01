// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
class GDFlashTransition {
    static final List<GDFlashTransition?> NONE = List<GDFlashTransition?>.filled(0, null);
    late GDInstructionState clock;
    int start = 0;
    int duration = 0;
    int color = 0;
    int opacity = 0;
    late String type;
    dynamic direction;
    dynamic row;

    // Java field initializers run after the base constructor
    void initFieldsGDFlashTransition() {
    
    
    
    
    
    
    
    this.row = jTagJavaArray('INT', List<int>.filled(0, 0));
    }
    

    GDFlashTransition(GDInstructionState clock, int color, double seconds, dynamic type, dynamic direction, int opacity) {
        this.initFieldsGDFlashTransition();
        this.clock = clock;
        this.start = clock.sceneTime();
        this.duration = JMath.maxInt(0, JMath.round(seconds * 1000.0));
        this.color = color & 0xffffff;
        this.opacity = (opacity <= 0 ? 255 : (255 < opacity ? 255 : opacity));
        this.type = (type.isEmpty ? "Flash" : type);
        this.direction = direction;
    }
    

    bool ended() {
        return this.clock.sceneTime() - this.start >= this.duration;
    }
    

    double progress() {
        final int elapsed = JMath.maxInt(0, this.clock.sceneTime() - this.start);
        final double t = (this.duration == 0 ? 1.0 : JMath.minDouble(1.0, (elapsed).toDouble() / (this.duration).toDouble()));
        if ((this.direction == "Backward")) {
            return 1.0 - t;
        }
        if ((this.direction == "Both")) {
            return JMath.minDouble(2.0 * t, 2.0 * (1.0 - t));
        }
        return t;
    }
    

    void paint(dynamic graphics) {
        final double progress = this.progress();
        if (progress <= 0.0) {
            return;
        }
        final int left = graphics.getClipX();
        final int top = graphics.getClipY();
        final int width = graphics.getClipWidth();
        final int height = graphics.getClipHeight();
        if (width <= 0 || height <= 0) {
            return;
        }
        final int alpha = ((this.type == "Flash") ? jint(JMath.round(progress * (this.opacity).toDouble())) : this.opacity);
        if (alpha == 0) {
            return;
        }
        final int w = ((this.type == "Horizontal") ? jint(JMath.round(progress * (width).toDouble())) : width);
        final int h = ((this.type == "Vertical") ? jint(JMath.round(progress * (height).toDouble())) : height);
        if (w == 0 || h == 0) {
            return;
        }
        final bool circle = (this.type == "Circular") && progress < 1.0;
        final int radius = JMath.toInt32(JMath.ceil((JMath.hypot((width).toDouble(), (height).toDouble()) * 0.5 + 1.0) * progress));
        if (alpha == 255) {
            final int original = graphics.getColor();
            try {
                graphics.setColor(-16777216 | this.color);
                if (circle) {
                    graphics.fillArc(jint(left + width ~/ 2 - radius), jint(top + height ~/ 2 - radius), jint(radius * 2), jint(radius * 2), 0, 360);
                } else {
                    graphics.fillRect(left, top, w, h);
                }
            } finally {
                graphics.setColor(original);
            }
            return;
        }
        if (this.row.length < w) {
            this.row = jTagJavaArray('INT', List<int>.filled(w, 0));
        }
        Arrays.fill(this.row, jint((alpha << 24) | this.color));
        for (int y = 0; y < h; y++) {
            int inset = 0;
            if (circle) {
                final int dy = jint(y - height ~/ 2);
                if (jint((dy).abs()) >= radius) {
                    continue;
                }
                final int half = JMath.toInt32(JMath.sqrt((radius).toDouble() * (radius).toDouble() - (dy).toDouble() * (dy).toDouble()));
                inset = JMath.maxInt(0, jint(width ~/ 2 - half));
            }
            graphics.drawRGB(this.row, 0, w, jint(left + inset), jint(top + y), jint(w - 2 * inset), 1, true);
        }
    }
}

