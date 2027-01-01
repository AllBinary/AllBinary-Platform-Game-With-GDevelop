// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// Passive GamepadTester row. Only the local input adapter updates controller state. 
class GDGamepadTester {
    static final List<GDGamepadTester?> NONE = List<GDGamepadTester?>.filled(0, null);
    static const int CELL = 100;
    static const int MARKER = 16;
    static const int TRAVEL = 34;
    static const int WHITE = 0xffffff;
    late GDInstructionState state;
    dynamic controls;
    int sceneWidth = 0;
    int sceneHeight = 0;
    int width = 0;
    int height = 0;
    int player = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDGamepadTester() {
    
    this.controls = ArrayList();
    
    
    
    
    
    }
    

    GDGamepadTester(GDInstructionState state, int player, List<List<String?>?> specs, int width, int height, int sceneWidth, int sceneHeight) {
        this.initFieldsGDGamepadTester();
        this.state = state;
        this.player = player;
        this.width = width;
        this.height = height;
        this.sceneWidth = sceneWidth;
        this.sceneHeight = sceneHeight;
        for (List<String?> spec in jiterate<List<String?>>(specs)) {
            if (spec.length == 5 && !spec[2]!.isEmpty) {
                this.controls.add(Control(state, spec));
            }
        }
    }
    

    bool connected() {
        return !this.state.gamepadType(this.player).isEmpty;
    }
    

    String direction() {
        if (this.state.buttonHeld(this.player, "Right")) {
            return "Right";
        }
        if (this.state.buttonHeld(this.player, "Left")) {
            return "Left";
        }
        if (this.state.buttonHeld(this.player, "Down")) {
            return "Down";
        }
        if (this.state.buttonHeld(this.player, "Up")) {
            return "Up";
        }
        return "Default";
    }
    

    int offset(bool right, bool vertical) {
        return jsaturate(JMath.round(jfloat((GDGamepadTester.TRAVEL).toDouble() * this.state.axisValue(this.player, (right ? "Right" : "Left"), (vertical ? "Vertical" : "Horizontal")))));
    }
    

    void draw(dynamic graphics, Control control, int left, int top, double scale, int alpha, dynamic direction) {
        if (("Dpad" == control.name) && !(direction == control.frame)) {
            return;
        }
        final bool down = this.state.buttonHeld(this.player, control.button);
        int x = control.x;
        int y = control.y;
        int w = GDGamepadTester.CELL;
        int h = GDGamepadTester.CELL;
        if (("Cursor" == control.frame)) {
            final bool right = ("RightStick" == control.name);
            w = GDGamepadTester.MARKER;
            h = GDGamepadTester.MARKER;
            x = jint(x + (jint((GDGamepadTester.CELL - w)) ~/ 2 + (this.offset(right, false) as int)));
            y = jint(y + (jint((GDGamepadTester.CELL - h)) ~/ 2 + (this.offset(right, true) as int)));
        } else if (("Bar" == control.frame)) {
            if (!down) {
                return;
            }
            x = jint(x + 14);
            y = jint(y + 90);
            w = 72;
            h = 6;
        }
        final int screenX = jint(left + jint(JMath.round((x).toDouble() * scale)));
        final int screenY = jint(top + jint(JMath.round((y).toDouble() * scale)));
        final int screenW = jint(JMath.round((w).toDouble() * scale));
        final int screenH = jint(JMath.round((h).toDouble() * scale));
        if (down && !("Bar" == control.frame)) {
            graphics.setColor(-541357);
            graphics.fillRect(screenX, screenY, screenW, screenH);
        }
        if (alpha == 255 && screenW == control.image.getSource().getWidth() && screenH == control.image.getSource().getHeight()) {
            graphics.drawImage(control.image.getSource(), screenX, screenY, Graphics.LEFT | Graphics.TOP);
        } else {
            control.image.draw(graphics, screenX, screenY, 0, screenW, screenH, jint(alpha << 24 | GDGamepadTester.WHITE));
        }
    }
    

    void paint(dynamic graphics, dynamic layer, int x, int y) {
        final int alpha = JMath.toInt32(layer.gdObject.opacity);
        if (alpha <= 0) {
            return;
        }
        final int availableWidth = graphics.getClipWidth();
        final int availableHeight = graphics.getClipHeight();
        final double scale = (this.sceneWidth > 0 && this.sceneHeight > 0 && availableWidth > 0 && availableHeight > 0 ? JMath.minDouble(1.0, JMath.minDouble((availableWidth).toDouble() / (this.sceneWidth).toDouble(), (availableHeight).toDouble() / (this.sceneHeight).toDouble())) : 1.0);
        final int left = jint(JMath.round((x).toDouble() * scale));
        final int top = jint(JMath.round((y).toDouble() * scale));
        final int oldColor = graphics.getColor();
        final dynamic oldFont = graphics.getFont();
        try {
            final bool online = this.connected();
            graphics.setColor((online ? -12566464 : -14079703));
            graphics.fillRect(left, top, jint(JMath.round((this.width).toDouble() * scale)), jint(JMath.round((this.height).toDouble() * scale)));
            final String direction = this.direction();
            for (Control control in jiterate<Control>(this.controls)) {
                this.draw(graphics, control, left, top, scale, alpha, direction);
            }
            final int center = jint(left + jint(JMath.round(65.0 * scale)));
            graphics.setColor((online ? -1776412 : -6776680));
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.maxInt(12, JMath.toInt32((46.0 * scale)))));
            graphics.drawString("P" + jstr(this.player), center, jint(top + JMath.toInt32((53.0 * scale))), Graphics.HCENTER | Graphics.TOP);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, JMath.maxInt(9, JMath.toInt32((16.0 * scale)))));
            graphics.drawString((online ? "Connected" : "Disconnected"), center, jint(top + JMath.toInt32((123.0 * scale))), Graphics.HCENTER | Graphics.TOP);
        } finally {
            graphics.setFont(oldFont);
            graphics.setColor(oldColor);
        }
    }
}

class Control {
    dynamic name;
    dynamic frame;
    late String button;
    int x = 0;
    int y = 0;
    dynamic image;

    // Java field initializers run after the base constructor
    void initFieldsControl() {
        
        
        
        
        
        
    }
        

        Control(dynamic state, List<String?> spec) {
            this.initFieldsControl();
            this.name = (spec[0] as dynamic);
            this.frame = (spec[1] as dynamic);
            this.image = (state.worldImage((spec[2] as dynamic))[0] as dynamic);
            this.x = JMath.toInt32(Double.parseDouble((spec[3] as dynamic)));
            this.y = JMath.toInt32(Double.parseDouble((spec[4] as dynamic)));
            if (this.name.endsWith("_Button")) {
                this.button = this.name.substring(0, this.name.length - 7);
            } else if (("LeftTrigger" == this.name)) {
                this.button = "LT";
            } else if (("RightTrigger" == this.name)) {
                this.button = "RT";
            } else {
                this.button = this.name;
            }
        }
}

