// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
using StringTools;
using jre.lang.JavaStringMethods;

// Local queued dialogue and choices. The event sheet owns the results of each choice. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDDialogueBox {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDDialogueBox(0, false, false, false, false, false, false, false, "", 0, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]));
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDDialogueBox;
    private static function get_EMPTY() : GDDialogueBox { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDDialogueBox
    #else
    public static final EMPTY : GDDialogueBox = new GDDialogueBox(0, false, false, false, false, false, false, false, "", 0, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]))
    #end
    ;
    private final lines : ArrayList<GDDialogueBox_Line> = new ArrayList();
    private final ids : ArrayList<String> = new ArrayList();
    private final labels : ArrayList<String> = new ArrayList();
    private final starts : ArrayList<Null<Int>> = new ArrayList();
    private final ends : ArrayList<Null<Int>> = new ArrayList();
    private final initialSpeed : Float;
    private final openOnAdd : Bool;
    private final anywhere : Bool;
    private final initialPause : Bool;
    private final escape : Bool;
    private final initialPortrait : Bool;
    private final closeAtEnd : Bool;
    private final controls : Bool;
    private final widthMode : String;
    private final spacing : Int;
    private final style : haxe.ds.Vector<Int>;
    private var bounds : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var current : Int = 0;
    private var focused : Int = 0;
    private var speed : Float = 0.0;
    private var revealed : Float = 0.0;
    private var priorScale : Float = 1.0;
    private var openField : Bool = false;
    private var pause : Bool = false;
    private var portraitField : Bool;
    private var pendingClose : Bool = false;
    private var layoutDirty : Bool = false;
    private var pickedField : String = "";
    private var inputFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var openedFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var pickedFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var advancedFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var typedFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var finishedFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    public function new(speed : Float, openOnAdd : Bool, anywhere : Bool, pause : Bool, escape : Bool, portrait : Bool, closeAtEnd : Bool, controls : Bool, widthMode : String, spacing : Int, style : haxe.ds.Vector<Int>) {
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

    public function reset() : Void {
        this.clear();
        this.openField = false;
        this.pause = this.initialPause;
        this.portraitField = this.initialPortrait;
        this.speed = this.initialSpeed;
        this.inputFrame = haxe.Int64.ofInt(-1);
        this.openedFrame = haxe.Int64.ofInt(-1);
        this.pickedFrame = haxe.Int64.ofInt(-1);
        this.finishedFrame = haxe.Int64.ofInt(-1);
        this.advancedFrame = haxe.Int64.ofInt(-1);
        this.typedFrame = haxe.Int64.ofInt(-1);
        this.pickedField = "";
    }

    public function clear() : Void {
        this.lines.clear();
        this.ids.clear();
        this.labels.clear();
        this.current = 0;
        this.focused = 0;
        this.revealed = 0.0;
        this.layoutDirty = true;
        this.bounds = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    }

    public function setPause(state : GDInstructionState, pause : Bool) : Void {
        if (this.openField && this.pause != pause) {
            if (pause) {
                this.priorScale = jre.lang.JavaNumber.toFloat(state.timeScale);
                state.timeScale = 0;
            } else {
                state.timeScale = this.priorScale;
            }
        }
        this.pause = pause;
    }

    public function setPortrait(portrait : Bool) : Void {
        this.portraitField = portrait;
        this.layoutDirty = true;
    }

    public function setSpeed(speed : Float) : Void {
        this.speed = speed;
        if (speed <= 0.0) {
            this.skip();
        }
    }

    public function open(state : GDInstructionState) : Void {
        if (!this.openField && this.pause) {
            this.priorScale = jre.lang.JavaNumber.toFloat(state.timeScale);
            state.timeScale = 0;
        }
        this.openField = true;
        this.openedFrame = state.frameIndex();
        this.inputFrame = this.openedFrame;
        this.pendingClose = false;
        this.current = 0;
        this.loadLine();
    }

    public function close(state : GDInstructionState) : Void {
        if (this.openField && this.pause) {
            state.timeScale = this.priorScale;
        }
        this.openField = false;
        this.pendingClose = false;
    }

    public function addLine(state : GDInstructionState, speaker : String, body : String, portrait : String, replace : Bool) : Void {
        if (replace) {
            this.clear();
        }
        this.lines.add(new GDDialogueBox_Line(speaker, body, portrait));
        this.pendingClose = false;
        if (!this.openField && (this.openOnAdd || replace)) {
            this.open(state);
        } else if (this.lines.size() == 1) {
            this.loadLine();
        }
    }

    public function addChoice(id : String, label : String) : Void {
        this.ids.add(id);
        this.labels.add(label);
        this.layoutDirty = true;
    }

    private function loadLine() : Void {
        this.focused = 0;
        this.revealed = 0.0;
        this.layoutDirty = true;
        if (this.speed <= 0.0) {
            this.skip();
        }
    }

    public function skip() : Void {
        if (this.current < this.lines.size()) {
            this.revealed = jre.lang.JavaString.length(this.lines.get(this.current).body);
        }
    }

    public function typing() : Bool {
        return this.openField && this.current < this.lines.size() && this.revealed < jre.lang.JavaString.length(this.lines.get(this.current).body);
    }

    public function waiting() : Bool {
        return this.openField && !this.typing() && this.current + 1 == this.lines.size() && !this.ids.isEmpty();
    }

    public function isOpen() : Bool {
        return this.openField;
    }

    public function finished(frame : haxe.Int64) : Bool {
        return this.finishedFrame == frame;
    }

    public function advanced(frame : haxe.Int64) : Bool {
        return this.advancedFrame == frame;
    }

    public function typed(frame : haxe.Int64) : Bool {
        return this.typedFrame == frame;
    }

    public function chose(frame : haxe.Int64) : Bool {
        return this.pickedFrame == frame;
    }

    public function picked(frame : haxe.Int64) : String {
        return (this.chose(frame) ? this.pickedField : "");
    }

    public function focusedChoice() : String {
        return (this.waiting() ? this.ids.get(this.focused) : "");
    }

    public function speaker() : String {
        return (this.lines.isEmpty() ? "" : this.lines.get(this.current).speaker);
    }

    public function portrait() : String {
        return (this.lines.isEmpty() ? "" : this.lines.get(this.current).portraitField);
    }

    public function lineIndex() : Int {
        return this.current;
    }

    public function lineCount() : Int {
        return this.lines.size();
    }

    public function advance(state : GDInstructionState) : Void {
        if (!this.openField || this.lines.isEmpty()) {
            return;
        }
        if (this.typing()) {
            this.skip();
        } else if (this.waiting()) {
            this.pickedField = this.ids.get(this.focused);
            this.pickedFrame = state.frameIndex();
            this.clear();
            this.pendingClose = this.closeAtEnd;
        } else if (this.current + 1 < this.lines.size()) {
            this.current++;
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

    public function input(state : GDInstructionState, layer : GDGameLayer) : Void {
        final frame : haxe.Int64 = state.frameIndex();
        if (!this.openField || this.inputFrame == frame) {
            return;
        }
        this.inputFrame = frame;
        if (this.pendingClose) {
            this.close(state);
            return;
        }
        if (this.typing()) {
            final before : Int = jre.lang.JavaMath.d2i(this.revealed);
            this.revealed = jre.lang.JavaMath.dmin(jre.lang.JavaString.length(this.lines.get(this.current).body), this.revealed + this.speed* jre.lang.JavaNumber.toFloat(state.dialogueDelta));
            if (jre.lang.JavaMath.d2i(this.revealed) > before) {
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
            if (this.bounds.length != 2 + jre.lang.JavaNumber.toInt(4 * this.ids.size())) {
                this.choiceBounds(layer.getYP(), haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]));
            }
            final hit : Int = state.titleHit(layer, this.bounds);
            if (hit >= 0) {
                this.focused = hit;
                this.advance(state);
                return;
            }
            if (state.justPressed("Up") || state.justPressed("w")) {
                this.focused = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.irem((this.focused + this.ids.size() - 1), this.ids.size()));
            } else if (state.justPressed("Down") || state.justPressed("s")) {
                this.focused = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.irem((this.focused + 1), this.ids.size()));
            }
        } else if ((this.anywhere ? state.hasDialogueClick() : state.clicked(layer))) {
            this.advance(state);
            return;
        }
        if (state.justPressed("Space") || state.justPressed("Return")) {
            this.advance(state);
        }
    }

    private static final WIDTH : Int = 0;
    private static final HEIGHT : Int = 1;
    private static final BODY_LEFT : Int = 2;
    private static final BODY_TOP : Int = 3;
    private static final BODY_WIDTH : Int = 4;
    private static final FULL_LEFT : Int = 5;
    private static final BUTTON_WIDTH : Int = 6;
    private static final BUTTON_HEIGHT : Int = 7;
    private static final SIDE_MARGIN : Int = 8;
    private static final MINIMUM_WIDTH : Int = 9;
    private static final GAP : Int = 10;
    private function choiceBounds(originY : Int, measured : haxe.ds.Vector<Int>) : Void {
        final width : Int = this.style[GDDialogueBox.WIDTH];
        final height : Int = this.style[GDDialogueBox.HEIGHT];
        final margin : Int = this.style[GDDialogueBox.SIDE_MARGIN];
        final h : Int = this.style[GDDialogueBox.BUTTON_HEIGHT];
        final stack : Int = jre.lang.JavaNumber.toInt(this.ids.size() * (h + this.spacing)) - this.spacing;
        final gap : Int = this.style[GDDialogueBox.GAP];
        final top : Int = (originY >= stack + gap + 8 ? -stack - gap : height + gap);
        final shape : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...2 + jre.lang.JavaNumber.toInt(4 * this.ids.size())) 0]);
        shape[0] = width;
        shape[1] = height;
        var widest : Int = 0;
        for (jforeachN74443 in jre.lang.JavaIterable.of(measured)) {
            var label : Int = jforeachN74443;
            widest = jre.lang.JavaMath.imax(widest, label);
        }
        for (i in 0...this.ids.size()) {
            var w : Int = this.style[GDDialogueBox.BUTTON_WIDTH];
            if (i < measured.length && StringTools.startsWith(this.widthMode, "Fit to")) {
                final text : Int = ((this.widthMode == "Fit to each label") ? measured[i] : widest);
                w = jre.lang.JavaMath.min(width - 2 * margin, jre.lang.JavaMath.imax(this.style[GDDialogueBox.MINIMUM_WIDTH], text + h));
            }
            final start : Int = 2 + i * 4;
            shape[start] = width - margin - w;
            shape[start + 1] = top + i * (h + this.spacing);
            shape[start + 2] = w;
            shape[start + 3] = h;
        }
        this.bounds = shape;
    }

    private function layoutBodyText(text : String, font : Font, width : Int) : Void {
        this.starts.clear();
        this.ends.clear();
        var first : Int = 0;
        while (first < text.length) {
            var end : Int = first;
            var space : Int = -1;
            while (end < text.length && text.charCodeAt(end) != "\n".code) {
                if (end > first && font.stringWidth(text.substring(first, end + 1)) > width) {
                    break;
                }
                if (text.charCodeAt(end) == " ".code) {
                    space = end;
                }
                end++;
            }
            if (end < text.length && text.charCodeAt(end) != "\n".code && space > first) {
                end = space;
            }
            this.starts.add(first);
            this.ends.add(end);
            first = end;
            while (first < text.length && text.charCodeAt(first) == " ".code) {
                first++;
            }
            if (first < text.length && text.charCodeAt(first) == "\n".code) {
                first++;
            }
        }
    }

    public function paint(graphics : Graphics, x : Int, y : Int, width : Int, height : Int) : Void {
        if (!this.openField || this.lines.isEmpty() || width <= 0 || height <= 0) {
            return;
        }
        final line : GDDialogueBox_Line = this.lines.get(this.current);
        final previous : Font = graphics.getFont();
        final color : Int = graphics.getColor();
        final sx : Float = width / this.style[GDDialogueBox.WIDTH];
        final sy : Float = height / this.style[GDDialogueBox.HEIGHT];
        final hasPortrait : Bool = this.portraitField && !line.portraitField.isEmpty() && this.style[GDDialogueBox.FULL_LEFT] < this.style[GDDialogueBox.BODY_LEFT];
        final left : Int = (hasPortrait ? this.style[GDDialogueBox.BODY_LEFT] : this.style[GDDialogueBox.FULL_LEFT]);
        final textWidth : Int = jre.lang.JavaMath.imax(1, jre.lang.JavaMath.d2i(((this.style[GDDialogueBox.BODY_WIDTH] + this.style[GDDialogueBox.BODY_LEFT] - left) * sx)));
        final top : Int = y + jre.lang.JavaMath.d2i((this.style[GDDialogueBox.BODY_TOP] * sy));
        final accent : Int = (this.style[GDDialogueBox.WIDTH] > 800 ? 0x296451 : 0x246181);
        var jfin_N77381 : Int = 0; var jfinExc_N77381 : Dynamic = null;
        do {
            try {
            {
            final normal : Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, jre.lang.JavaMath.imax(10, Std.int(height / 11)));
            final bold : Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, jre.lang.JavaMath.imax(10, Std.int(height / 11)));
            if (this.layoutDirty) {
                this.layoutBodyText(line.body, normal, textWidth);
                final widths : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.labels.size()) 0]);
                for (i in 0...widths.length) {
                    widths[i] = jre.lang.JavaMath.d2i(Math.fceil(jre.lang.JavaNumber.toFloat(bold.stringWidth(this.labels.get(i))) /sx));
                }
                this.choiceBounds(jre.lang.JavaMath.d2i((y / sy)), widths);
                this.layoutDirty = false;
            }
            GDSettingsDialog.box(graphics, x, y + Std.int(height / 8), width, Std.int(height * 7 / 8), accent);
            GDSettingsDialog.box(graphics, x + 4, y + Std.int(height / 8) + 4, width - 8, Std.int(height * 7 / 8) - 8, 0x162338);
            graphics.setFont(bold);
            if (!line.speaker.isEmpty()) {
                final plate : Int = jre.lang.JavaMath.min(Std.int(width * 4 / 5), jre.lang.JavaMath.max(Std.int(width / 4), bold.stringWidth(line.speaker) + 40));
                GDSettingsDialog.box(graphics, x + Std.int(width / 16), y, plate, Std.int(height / 4), accent);
                GDSettingsDialog.center(graphics, line.speaker, x + Std.int(width / 16) + Std.int(plate / 2), y + Std.int(height / 8));
            }
            if (hasPortrait) {
                final inset : Int = x + jre.lang.JavaMath.d2i((this.style[GDDialogueBox.FULL_LEFT] * sx));
                final size : Int = jre.lang.JavaMath.d2i(((left - this.style[GDDialogueBox.FULL_LEFT]) * sx)) - 14;
                GDSettingsDialog.box(graphics, inset, top, size, size, accent);
                GDSettingsDialog.center(graphics, line.portraitField, inset + Std.int(size / 2), top + Std.int(size / 2));
            }
            graphics.setFont(normal);
            for (i in 0...this.starts.size()) {
                final start : Int = this.starts.get(i);
                final end : Int = jre.lang.JavaMath.min(this.ends.get(i), jre.lang.JavaMath.d2i(this.revealed));
                if (end <= start) {
                    continue;
                }
                GDSettingsDialog.text(graphics, line.body.substring(start, end), x + jre.lang.JavaMath.d2i((left * sx)), top + i * normal.getHeight() + jre.lang.JavaNumber.divide(normal.getHeight(), 2), 0xffffff);
            }
            if (this.waiting()) {
                graphics.setFont(bold);
                for (i in 0...this.ids.size()) {
                    final start : Int = 2 + 4 * i;
                    final bx : Int = x + jre.lang.JavaMath.d2i((this.bounds[start] * sx));
                    final by : Int = y + jre.lang.JavaMath.d2i((this.bounds[start + 1] * sy));
                    final w : Int = jre.lang.JavaMath.d2i((this.bounds[start + 2] * sx));
                    final h : Int = jre.lang.JavaMath.d2i((this.bounds[start + 3] * sy));
                    GDSettingsDialog.box(graphics, bx, by, w, h, (i == this.focused ? 0x8c5b26 : accent));
                    GDSettingsDialog.center(graphics, this.labels.get(i), bx + Std.int(w / 2), by + Std.int(h / 2));
                }
            } else if (!this.typing()) {
                GDSettingsDialog.text(graphics, ">", x + width - 46, y + height - 34, 0xffdc84);
            }
        }
            } catch (jfinx_N77381 : Dynamic) { jfin_N77381 = 1; jfinExc_N77381 = jfinx_N77381; }
        } while (false);
        {
            graphics.setFont(previous);
            graphics.setColor(color);
        }
        if (jfin_N77381 == 1) throw jfinExc_N77381;
    }

}

