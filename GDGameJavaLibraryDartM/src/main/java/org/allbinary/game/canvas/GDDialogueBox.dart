// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSettingsDialog.dart';

// Local queued dialogue and choices. The event sheet owns the results of each choice. 
class GDDialogueBox {
    static final GDDialogueBox EMPTY = GDDialogueBox(0.0, false, false, false, false, false, false, false, "", 0, jTagJavaArray('INT', List<int>.filled(0, 0)));
    static const int WIDTH = 0;
    static const int HEIGHT = 1;
    static const int BODY_LEFT = 2;
    static const int BODY_TOP = 3;
    static const int BODY_WIDTH = 4;
    static const int FULL_LEFT = 5;
    static const int BUTTON_WIDTH = 6;
    static const int BUTTON_HEIGHT = 7;
    static const int SIDE_MARGIN = 8;
    static const int MINIMUM_WIDTH = 9;
    static const int GAP = 10;
    dynamic lines;
    dynamic ids;
    late ArrayList labels;
    late ArrayList starts;
    late ArrayList ends;
    double initialSpeed = 0.0;
    bool openOnAdd = false;
    bool anywhere = false;
    bool initialPause = false;
    bool escape = false;
    bool initialPortrait = false;
    bool closeAtEnd = false;
    bool controls = false;
    late String widthMode;
    int spacing = 0;
    late List<int> style;
    dynamic bounds;
    int current = 0;
    int focused = 0;
    double speed = 0.0;
    double revealed = 0.0;
    double priorScale = 0.0;
    bool open_jfield = false;
    bool pause = false;
    bool portrait_jfield = false;
    bool pendingClose = false;
    bool layoutDirty = false;
    late String picked_jfield;
    int inputFrame = 0;
    int openedFrame = 0;
    int pickedFrame = 0;
    int advancedFrame = 0;
    int typedFrame = 0;
    int finishedFrame = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDDialogueBox() {
    this.lines = ArrayList();
    this.ids = ArrayList();
    this.labels = ArrayList();
    this.starts = ArrayList();
    this.ends = ArrayList();
    
    
    
    
    
    
    
    
    
    
    
    this.bounds = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.current = 0;
    this.focused = 0;
    this.speed = 0.0;
    this.revealed = 0.0;
    this.priorScale = 1.0;
    this.open_jfield = false;
    this.pause = false;
    
    this.pendingClose = false;
    this.layoutDirty = false;
    this.picked_jfield = "";
    this.inputFrame = -1;
    this.openedFrame = -1;
    this.pickedFrame = -1;
    this.advancedFrame = -1;
    this.typedFrame = -1;
    this.finishedFrame = -1;
    }
    

    GDDialogueBox(double speed, bool openOnAdd, bool anywhere, bool pause, bool escape, bool portrait, bool closeAtEnd, bool controls, String widthMode, int spacing, List<int> style) {
        this.initFieldsGDDialogueBox();
        this.initialSpeed = speed;
        this.openOnAdd = openOnAdd;
        this.anywhere = anywhere;
        this.initialPause = pause;
        this.escape = escape;
        this.initialPortrait = portrait;
        this.closeAtEnd = closeAtEnd;
        this.controls = controls;
        this.widthMode = widthMode;
        this.spacing = spacing;
        this.style = style;
        this.reset();
    }
    

    void reset() {
        this.clear();
        this.open_jfield = false;
        this.pause = this.initialPause;
        this.portrait_jfield = this.initialPortrait;
        this.speed = this.initialSpeed;
        this.inputFrame = -1;
        this.openedFrame = -1;
        this.pickedFrame = -1;
        this.finishedFrame = -1;
        this.advancedFrame = -1;
        this.typedFrame = -1;
        this.picked_jfield = "";
    }
    

    void clear() {
        this.lines.clear();
        this.ids.clear();
        this.labels.clear();
        this.current = 0;
        this.focused = 0;
        this.revealed = 0.0;
        this.layoutDirty = true;
        this.bounds = jTagJavaArray('INT', List<int>.filled(0, 0));
    }
    

    void setPause(GDInstructionState state, bool pause) {
        if (this.open_jfield && this.pause != pause) {
            if (pause) {
                this.priorScale = state.timeScale;
                state.timeScale = 0.0;
            } else {
                state.timeScale = this.priorScale;
            }
        }
        this.pause = pause;
    }
    

    void setPortrait(bool portrait) {
        this.portrait_jfield = portrait;
        this.layoutDirty = true;
    }
    

    void setSpeed(double speed) {
        this.speed = speed;
        if (speed <= 0.0) {
            this.skip();
        }
    }
    

    void open(GDInstructionState state) {
        if (!this.open_jfield && this.pause) {
            this.priorScale = state.timeScale;
            state.timeScale = 0.0;
        }
        this.open_jfield = true;
        this.openedFrame = state.frameIndex();
        this.inputFrame = this.openedFrame;
        this.pendingClose = false;
        this.current = 0;
        this.loadLine();
    }
    

    void close(dynamic state) {
        if (this.open_jfield && this.pause) {
            state.timeScale = this.priorScale;
        }
        this.open_jfield = false;
        this.pendingClose = false;
    }
    

    void addLine(GDInstructionState state, dynamic speaker, dynamic body, dynamic portrait, bool replace) {
        if (replace) {
            this.clear();
        }
        this.lines.add(Line(speaker, body, portrait));
        this.pendingClose = false;
        if (!this.open_jfield && (this.openOnAdd || replace)) {
            this.open(state);
        } else if (this.lines.size() == 1) {
            this.loadLine();
        }
    }
    

    void addChoice(dynamic id, dynamic label) {
        this.ids.add(id);
        this.labels.add(label);
        this.layoutDirty = true;
    }
    

    void loadLine() {
        this.focused = 0;
        this.revealed = 0.0;
        this.layoutDirty = true;
        if (this.speed <= 0.0) {
            this.skip();
        }
    }
    

    void skip() {
        if (this.current < this.lines.size()) {
            this.revealed = (this.lines.get(this.current).body.length).toDouble();
        }
    }
    

    bool typing() {
        return this.open_jfield && this.current < this.lines.size() && this.revealed < (this.lines.get(this.current).body.length).toDouble();
    }
    

    bool waiting() {
        return this.open_jfield && !this.typing() && jint(this.current + 1) == this.lines.size() && !this.ids.isEmpty();
    }
    

    bool isOpen() {
        return this.open_jfield;
    }
    

    bool finished(int frame) {
        return this.finishedFrame == frame;
    }
    

    bool advanced(int frame) {
        return this.advancedFrame == frame;
    }
    

    bool typed(int frame) {
        return this.typedFrame == frame;
    }
    

    bool chose(int frame) {
        return this.pickedFrame == frame;
    }
    

    String picked(int frame) {
        return (this.chose(frame) ? this.picked_jfield : "");
    }
    

    String focusedChoice() {
        return (this.waiting() ? this.ids.get(this.focused) : "");
    }
    

    String speaker() {
        return (this.lines.isEmpty() ? "" : this.lines.get(this.current).speaker);
    }
    

    String portrait() {
        return (this.lines.isEmpty() ? "" : this.lines.get(this.current).portrait_jfield);
    }
    

    int lineIndex() {
        return this.current;
    }
    

    int lineCount() {
        return this.lines.size();
    }
    

    void advance(dynamic state) {
        if (!this.open_jfield || this.lines.isEmpty()) {
            return;
        }
        if (this.typing()) {
            this.skip();
        } else if (this.waiting()) {
            this.picked_jfield = this.ids.get(this.focused);
            this.pickedFrame = state.frameIndex();
            this.clear();
            this.pendingClose = this.closeAtEnd;
        } else if (jint(this.current + 1) < this.lines.size()) {
            this.current = jint(this.current + 1);
            this.advancedFrame = state.frameIndex();
            this.loadLine();
        } else {
            this.finishedFrame = state.frameIndex();
            this.clear();
            if (this.closeAtEnd) {
                this.close(state);
            }
        }
    }
    

    void input(dynamic state, GDGameLayer layer) {
        final int frame = state.frameIndex();
        if (!this.open_jfield || this.inputFrame == frame) {
            return;
        }
        this.inputFrame = frame;
        if (this.pendingClose) {
            this.close(state);
            return;
        }
        if (this.typing()) {
            final int before = JMath.toInt32(this.revealed);
            this.revealed = JMath.minDouble((this.lines.get(this.current).body.length).toDouble(), this.revealed + this.speed * state.dialogueDelta);
            if (JMath.toInt32(this.revealed) > before) {
                this.typedFrame = frame;
            }
        }
        if (!this.controls || !layer.isVisible() || !state.layerVisible(layer.gdObject.gdLayerName) || frame - this.openedFrame < 2) {
            return;
        }
        if (this.escape && state.justPressed("Escape")) {
            this.close(state);
            return;
        }
        if (this.waiting()) {
            if (this.bounds.length != jint(2 + 4 * (this.ids.size() as int))) {
                this.choiceBounds(layer.getYP(), jTagJavaArray('INT', List<int>.filled(0, 0)));
            }
            final int hit = state.titleHit(layer, this.bounds);
            if (hit >= 0) {
                this.focused = hit;
                this.advance(state);
                return;
            }
            if (state.justPressed("Up") || state.justPressed("w")) {
                this.focused = (jint((this.focused + (this.ids.size() as int) - 1))).remainder((this.ids.size() as int));
            } else if (state.justPressed("Down") || state.justPressed("s")) {
                this.focused = (jint((this.focused + 1))).remainder((this.ids.size() as int));
            }
        } else if ((this.anywhere ? state.hasDialogueClick() : state.clicked(layer))) {
            this.advance(state);
            return;
        }
        if (state.justPressed("Space") || state.justPressed("Return")) {
            this.advance(state);
        }
    }
    

    void choiceBounds(int originY, List<int> measured) {
        final int width = this.style[GDDialogueBox.WIDTH];
        final int height = this.style[GDDialogueBox.HEIGHT];
        final int margin = this.style[GDDialogueBox.SIDE_MARGIN];
        final int h = this.style[GDDialogueBox.BUTTON_HEIGHT];
        final int stack = jint(this.ids.size() * (h + this.spacing) - this.spacing);
        final int gap = this.style[GDDialogueBox.GAP];
        final int top = (originY >= jint(stack + gap + 8) ? jint(-stack - gap) : jint(height + gap));
        final List<int> shape = jTagJavaArray('INT', List<int>.filled(jint(2 + 4 * (this.ids.size() as int)), 0));
        shape[0] = width;
        shape[1] = height;
        int widest = 0;
        for (int label in jiterate<int>(measured)) {
            widest = (widest > label ? widest : label);
        }
        for (int i = 0; i < this.ids.size(); i++) {
            int w = this.style[GDDialogueBox.BUTTON_WIDTH];
            if (i < measured.length && this.widthMode.startsWith("Fit to")) {
                final int text = ((this.widthMode == "Fit to each label") ? measured[i] : widest);
                w = JMath.minInt(jint(width - 2 * margin), JMath.maxInt(this.style[GDDialogueBox.MINIMUM_WIDTH], jint(text + h)));
            }
            final int start = jint(2 + i * 4);
            shape[start] = jint(width - margin - w);
            shape[start + 1] = jint(top + i * (h + this.spacing));
            shape[start + 2] = w;
            shape[start + 3] = h;
        }
        this.bounds = shape;
    }
    

    void layoutBodyText(String text, Font font, int width) {
        this.starts.clear();
        this.ends.clear();
        int first = 0;
        while (first < text.length) {
            int end = first;
            int space = -1;
            while (end < text.length && text.codeUnitAt(end) != 10) {
                if (end > first && font.stringWidth(text.substring(first, jint(end + 1))) > width) {
                    break;
                }
                if (text.codeUnitAt(end) == 32) {
                    space = end;
                }
                end = jint(end + 1);
            }
            if (end < text.length && text.codeUnitAt(end) != 10 && space > first) {
                end = space;
            }
            this.starts.add(first);
            this.ends.add(end);
            first = end;
            while (first < text.length && text.codeUnitAt(first) == 32) {
                first = jint(first + 1);
            }
            if (first < text.length && text.codeUnitAt(first) == 10) {
                first = jint(first + 1);
            }
        }
    }
    

    void paint(dynamic graphics, int x, int y, int width, int height) {
        if (!this.open_jfield || this.lines.isEmpty() || width <= 0 || height <= 0) {
            return;
        }
        final Line line = this.lines.get(this.current);
        final dynamic previous = graphics.getFont();
        final int color = graphics.getColor();
        final double sx = (width).toDouble() / (this.style[GDDialogueBox.WIDTH]).toDouble();
        final double sy = (height).toDouble() / (this.style[GDDialogueBox.HEIGHT]).toDouble();
        final bool hasPortrait = this.portrait_jfield && !line.portrait_jfield.isEmpty && this.style[GDDialogueBox.FULL_LEFT] < this.style[GDDialogueBox.BODY_LEFT];
        final int left = (hasPortrait ? this.style[GDDialogueBox.BODY_LEFT] : this.style[GDDialogueBox.FULL_LEFT]);
        final int textWidth = JMath.maxInt(1, JMath.toInt32(((jint((this.style[GDDialogueBox.BODY_WIDTH] + (this.style[GDDialogueBox.BODY_LEFT] as int) - left))).toDouble() * sx)));
        final int top = jint(y + JMath.toInt32(((this.style[GDDialogueBox.BODY_TOP]).toDouble() * sy)));
        final int accent = (this.style[GDDialogueBox.WIDTH] > 800 ? 0x296451 : 0x246181);
        try {
            final Font normal = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, JMath.maxInt(10, height ~/ 11));
            final Font bold = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.maxInt(10, height ~/ 11));
            if (this.layoutDirty) {
                this.layoutBodyText(line.body, normal, textWidth);
                final List<int> widths = jTagJavaArray('INT', List<int>.filled(this.labels.size(), 0));
                for (int i = 0; i < widths.length; i++) {
                    widths[i] = JMath.toInt32(JMath.ceil((bold.stringWidth(this.labels.get(i))).toDouble() / sx));
                }
                this.choiceBounds(JMath.toInt32(((y).toDouble() / sy)), widths);
                this.layoutDirty = false;
            }
            GDSettingsDialog.box(graphics, x, jint(y + height ~/ 8), width, jint(height * 7) ~/ 8, accent);
            GDSettingsDialog.box(graphics, jint(x + 4), jint(y + height ~/ 8 + 4), jint(width - 8), jint(height * 7) ~/ 8 - 8, 0x162338);
            graphics.setFont(bold);
            if (!line.speaker.isEmpty) {
                final int plate = JMath.minInt(jint(width * 4) ~/ 5, JMath.maxInt(width ~/ 4, jint(bold.stringWidth(line.speaker) + 40)));
                GDSettingsDialog.box(graphics, jint(x + width ~/ 16), y, plate, height ~/ 4, accent);
                GDSettingsDialog.center(graphics, line.speaker, jint(x + width ~/ 16 + plate ~/ 2), jint(y + height ~/ 8));
            }
            if (hasPortrait) {
                final int inset = jint(x + JMath.toInt32(((this.style[GDDialogueBox.FULL_LEFT]).toDouble() * sx)));
                final int size = jint(JMath.toInt32(((jint((left - (this.style[GDDialogueBox.FULL_LEFT] as int)))).toDouble() * sx)) - 14);
                GDSettingsDialog.box(graphics, inset, top, size, size, accent);
                GDSettingsDialog.center(graphics, line.portrait_jfield, jint(inset + size ~/ 2), jint(top + size ~/ 2));
            }
            graphics.setFont(normal);
            for (int i = 0; i < this.starts.size(); i++) {
                final int start = this.starts.get(i);
                final int end = JMath.minInt(this.ends.get(i), JMath.toInt32(this.revealed));
                if (end <= start) {
                    continue;
                }
                GDSettingsDialog.text(graphics, line.body.substring(start, end), jint(x + JMath.toInt32(((left).toDouble() * sx))), jint(top + i * (normal.getHeight() as int) + (normal.getHeight() ~/ 2 as int)), 0xffffff);
            }
            if (this.waiting()) {
                graphics.setFont(bold);
                for (int i = 0; i < this.ids.size(); i++) {
                    final int start = jint(2 + 4 * i);
                    final int bx = jint(x + JMath.toInt32(((this.bounds[start]).toDouble() * sx)));
                    final int by = jint(y + JMath.toInt32(((this.bounds[start + 1]).toDouble() * sy)));
                    final int w = JMath.toInt32(((this.bounds[start + 2]).toDouble() * sx));
                    final int h = JMath.toInt32(((this.bounds[start + 3]).toDouble() * sy));
                    GDSettingsDialog.box(graphics, bx, by, w, h, (i == this.focused ? 0x8c5b26 : accent));
                    GDSettingsDialog.center(graphics, this.labels.get(i), jint(bx + w ~/ 2), jint(by + h ~/ 2));
                }
            } else if (!this.typing()) {
                GDSettingsDialog.text(graphics, ">", jint(x + width - 46), jint(y + height - 34), 0xffdc84);
            }
        } finally {
            graphics.setFont(previous);
            graphics.setColor(color);
        }
    }
}

class Line {
    dynamic speaker;
    dynamic body;
    dynamic portrait_jfield;

    // Java field initializers run after the base constructor
    void initFieldsLine() {
        
        
        
    }
        

        Line(dynamic speaker, dynamic body, dynamic portrait) {
            this.initFieldsLine();
            this.speaker = speaker;
            this.body = body;
            this.portrait_jfield = portrait;
        }
}

