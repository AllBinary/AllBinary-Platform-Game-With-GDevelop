// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSettingsDialog.dart';

// Score and retry controls for the GameOverDialog extension. 
class GDGameOverDialog {
    static final GDGameOverDialog EMPTY = GDGameOverDialog("", "", "", 0, jTagJavaArray('INT', List<int>.filled(0, 0)));
    late String header;
    late String highScore;
    late String retry;
    int maximum = 0;
    dynamic bounds;
    bool ready = false;
    late String scoreLabel;
    late String challenge;

    // Java field initializers run after the base constructor
    void initFieldsGDGameOverDialog() {
    
    
    
    
    
    this.ready = false;
    this.scoreLabel = "";
    this.challenge = "";
    }
    

    GDGameOverDialog(String header, String highScore, String retry, int maximum, List<int> bounds) {
        this.initFieldsGDGameOverDialog();
        this.header = header;
        this.highScore = highScore;
        this.retry = retry;
        this.maximum = maximum;
        this.bounds = bounds;
    }
    

    void reset() {
        this.ready = false;
    }
    

    void setScore(int score) {
        this.scoreLabel = "You got " + jstr(score) + " points!";
        this.challenge = (score < this.maximum ? "Can you get " + jstr(this.maximum) + " points?" : this.highScore);
        this.ready = true;
    }
    

    bool retryClicked(GDInstructionState state, GDGameLayer layer) {
        return this.ready && layer.isVisible() && state.titleHit(layer, this.bounds) == 0;
    }
    

    void paint(dynamic graphics, int x, int y, int width, int height) {
        if (!this.ready || width <= 0 || height <= 0 || this.bounds[0] <= 0 || this.bounds[1] <= 0) {
            return;
        }
        final dynamic font = graphics.getFont();
        final int color = graphics.getColor();
        try {
            final int center = jint(x + width ~/ 2);
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.maxInt(12, height ~/ 11)));
            GDSettingsDialog.center(graphics, this.header, center, jint(y + height ~/ 4));
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, JMath.maxInt(10, height ~/ 16)));
            GDSettingsDialog.center(graphics, this.scoreLabel, center, jint(y + jint(height * 2) ~/ 5));
            GDSettingsDialog.center(graphics, this.challenge, center, jint(y + jint(height * 3) ~/ 5));
            final int left = jint(x + jint(this.bounds[2] * width) ~/ this.bounds[0]);
            final int top = jint(y + jint(this.bounds[3] * height) ~/ this.bounds[1]);
            final int w = jint(jint(this.bounds[4] * width) ~/ this.bounds[0]);
            final int h = jint(jint(this.bounds[5] * height) ~/ this.bounds[1]);
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2);
            GDSettingsDialog.center(graphics, this.retry, jint(left + w ~/ 2), jint(top + h ~/ 2));
        } finally {
            graphics.setFont(font);
            graphics.setColor(color);
        }
    }
}

