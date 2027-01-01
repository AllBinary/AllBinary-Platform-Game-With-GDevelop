/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;

/** Local queued dialogue and choices. The event sheet owns the results of each choice. */
@groovy.transform.CompileStatic
public final class GDDialogueBox {
    public static final GDDialogueBox EMPTY = new GDDialogueBox(0, false, false, false, false, false, false, false, '', 0, new int[0]);

    private static final class Line {
        private final String speaker;

        private final String body;

        private final String portrait;

        Line(final String speaker, final String body, final String portrait) {
            this.@speaker = speaker;
            this.@body = body;
            this.@portrait = portrait;
        }

    }

    private final ArrayList<Line> lines = new ArrayList<>();

    private final ArrayList<String> ids = new ArrayList<>();

    private final ArrayList<String> labels = new ArrayList<>();

    private final ArrayList<Integer> starts = new ArrayList<>();

    private final ArrayList<Integer> ends = new ArrayList<>();

    private final double initialSpeed;

    private final boolean openOnAdd;

    private final boolean anywhere;

    private final boolean initialPause;

    private final boolean escape;

    private final boolean initialPortrait;

    private final boolean closeAtEnd;

    private final boolean controls;

    private final String widthMode;

    private final int spacing;

    private final int[] style;

    private int[] bounds = new int[0];

    private int current;

    private int focused;

    private double speed;

    private double revealed;

    private double priorScale = 1;

    private boolean open;

    private boolean pause;

    private boolean portrait;

    private boolean pendingClose;

    private boolean layoutDirty;

    private String picked = '';

    private long inputFrame = -1;

    private long openedFrame = -1;

    private long pickedFrame = -1;

    private long advancedFrame = -1;

    private long typedFrame = -1;

    private long finishedFrame = -1;

    public GDDialogueBox(final double speed, final boolean openOnAdd, final boolean anywhere, final boolean pause, final boolean escape, final boolean portrait, final boolean closeAtEnd, final boolean controls, final String widthMode, final int spacing, final int[] style) {
        this.@initialSpeed = speed;
        this.@openOnAdd = openOnAdd;
        this.@anywhere = anywhere;
        this.@initialPause = pause;
        this.@escape = escape;
        this.@initialPortrait = portrait;
        this.@closeAtEnd = closeAtEnd;
        this.@controls = controls;
        this.@widthMode = widthMode;
        this.@spacing = spacing;
        this.@style = style;
        this.reset();
    }

    public void reset() {
        this.clear();
        this.@open = false;
        this.@pause = this.initialPause;
        this.@portrait = this.initialPortrait;
        this.@speed = this.initialSpeed;
        this.@inputFrame = -1;
        this.@openedFrame = -1;
        this.@pickedFrame = -1;
        this.@finishedFrame = -1;
        this.@advancedFrame = -1;
        this.@typedFrame = -1;
        this.@picked = '';
    }

    @groovy.transform.PackageScope void clear() {
        this.lines.clear();
        this.ids.clear();
        this.labels.clear();
        this.@current = 0;
        this.@focused = 0;
        this.@revealed = 0;
        this.@layoutDirty = true;
        this.@bounds = new int[0];
    }

    @groovy.transform.PackageScope void setPause(final GDInstructionState state, final boolean pause) {
        if (this.open && this.pause != pause) {
            if (pause) {
                this.@priorScale = state.@timeScale;
                state.@timeScale = 0;
            } else {
                state.@timeScale = this.priorScale;
            }
        }
        this.@pause = pause;
    }

    @groovy.transform.PackageScope void setPortrait(final boolean portrait) {
        this.@portrait = portrait;
        this.@layoutDirty = true;
    }

    @groovy.transform.PackageScope void setSpeed(final double speed) {
        this.@speed = speed;
        if (speed <= 0) {
            this.skip();
        }
    }

    @groovy.transform.PackageScope void open(final GDInstructionState state) {
        if (!this.open && this.pause) {
            this.@priorScale = state.@timeScale;
            state.@timeScale = 0;
        }
        this.@open = true;
        this.@openedFrame = state.frameIndex();
        this.@inputFrame = this.openedFrame;
        this.@pendingClose = false;
        this.@current = 0;
        this.loadLine();
    }

    @groovy.transform.PackageScope void close(final GDInstructionState state) {
        if (this.open && this.pause) {
            state.@timeScale = this.priorScale;
        }
        this.@open = false;
        this.@pendingClose = false;
    }

    @groovy.transform.PackageScope void addLine(final GDInstructionState state, final String speaker, final String body, final String portrait, final boolean replace) {
        if (replace) {
            this.clear();
        }
        this.lines.add(new Line(speaker, body, portrait));
        this.@pendingClose = false;
        if (!this.open && (this.openOnAdd || replace)) {
            this.open(state);
        } else if (this.lines.size() == 1) {
            this.loadLine();
        }
    }

    @groovy.transform.PackageScope void addChoice(final String id, final String label) {
        this.ids.add(id);
        this.labels.add(label);
        this.@layoutDirty = true;
    }

    private void loadLine() {
        this.@focused = 0;
        this.@revealed = 0;
        this.@layoutDirty = true;
        if (this.speed <= 0) {
            this.skip();
        }
    }

    @groovy.transform.PackageScope void skip() {
        if (this.current < this.lines.size()) {
            this.@revealed = this.lines.get(this.current).@body.length();
        }
    }

    @groovy.transform.PackageScope boolean typing() {
        return this.open && this.current < this.lines.size() && this.revealed < this.lines.get(this.current).@body.length();
    }

    @groovy.transform.PackageScope boolean waiting() {
        return this.open && !this.typing() && this.current + 1 == this.lines.size() && !this.ids.isEmpty();
    }

    @groovy.transform.PackageScope boolean isOpen() {
        return this.open;
    }

    @groovy.transform.PackageScope boolean finished(final long frame) {
        return this.finishedFrame == frame;
    }

    @groovy.transform.PackageScope boolean advanced(final long frame) {
        return this.advancedFrame == frame;
    }

    @groovy.transform.PackageScope boolean typed(final long frame) {
        return this.typedFrame == frame;
    }

    @groovy.transform.PackageScope boolean chose(final long frame) {
        return this.pickedFrame == frame;
    }

    @groovy.transform.PackageScope String picked(final long frame) {
        return this.chose(frame) ? this.picked : '';
    }

    @groovy.transform.PackageScope String focusedChoice() {
        return this.waiting() ? this.ids.get(this.focused) : '';
    }

    @groovy.transform.PackageScope String speaker() {
        return this.lines.isEmpty() ? '' : this.lines.get(this.current).@speaker;
    }

    @groovy.transform.PackageScope String portrait() {
        return this.lines.isEmpty() ? '' : this.lines.get(this.current).@portrait;
    }

    @groovy.transform.PackageScope int lineIndex() {
        return this.current;
    }

    @groovy.transform.PackageScope int lineCount() {
        return this.lines.size();
    }

    @groovy.transform.PackageScope void advance(final GDInstructionState state) {
        if (!this.open || this.lines.isEmpty()) {
            return;
        }
        if (this.typing()) {
            this.skip();
        } else if (this.waiting()) {
            this.@picked = this.ids.get(this.focused);
            this.@pickedFrame = state.frameIndex();
            this.clear();
            this.@pendingClose = this.closeAtEnd;
        } else if (this.current + 1 < this.lines.size()) {
            this.current++;
            this.@advancedFrame = state.frameIndex();
            this.loadLine();
        } else {
            this.@finishedFrame = state.frameIndex();
            this.clear();
            if (this.closeAtEnd) {
                this.close(state);
            }
        }
    }

    @groovy.transform.PackageScope void input(final GDInstructionState state, final GDGameLayer layer) {
        final long frame = state.frameIndex();
        if (!this.open || this.inputFrame == frame) {
            return;
        }
        this.@inputFrame = frame;
        if (this.pendingClose) {
            this.close(state);
            return;
        }
        if (this.typing()) {
            final int before = ((int) this.revealed);
            this.@revealed = Math.min(this.lines.get(this.current).@body.length(), this.revealed + this.speed * state.@dialogueDelta);
            if (((int) this.revealed) > before) {
                this.@typedFrame = frame;
            }
        }
        if (!this.controls || !layer.isVisible() || !state.layerVisible(layer.@gdObject.@gdLayerName) || frame - this.openedFrame < 2) {
            return;
        }
        if (this.escape && state.justPressed('Escape')) {
            this.close(state);
            return;
        }
        if (this.waiting()) {
            if (this.bounds.length != 2 + 4 * this.ids.size()) {
                this.choiceBounds(layer.getYP(), new int[0]);
            }
            final int hit = state.titleHit(layer, this.bounds);
            if (hit >= 0) {
                this.@focused = hit;
                this.advance(state);
                return;
            }
            if (state.justPressed('Up') || state.justPressed('w')) {
                this.@focused = (this.focused + this.ids.size() - 1) % this.ids.size();
            } else if (state.justPressed('Down') || state.justPressed('s')) {
                this.@focused = (this.focused + 1) % this.ids.size();
            }
        } else if (this.anywhere ? state.hasDialogueClick() : state.clicked(layer)) {
            this.advance(state);
            return;
        }
        if (state.justPressed('Space') || state.justPressed('Return')) {
            this.advance(state);
        }
    }

    private static final int WIDTH = 0;

    private static final int HEIGHT = 1;

    private static final int BODY_LEFT = 2;

    private static final int BODY_TOP = 3;

    private static final int BODY_WIDTH = 4;

    private static final int FULL_LEFT = 5;

    private static final int BUTTON_WIDTH = 6;

    private static final int BUTTON_HEIGHT = 7;

    private static final int SIDE_MARGIN = 8;

    private static final int MINIMUM_WIDTH = 9;

    private static final int GAP = 10;

    private void choiceBounds(final int originY, final int[] measured) {
        final int width = this.style[GDDialogueBox.WIDTH];
        final int height = this.style[GDDialogueBox.HEIGHT];
        final int margin = this.style[GDDialogueBox.SIDE_MARGIN];
        final int h = this.style[GDDialogueBox.BUTTON_HEIGHT];
        final int stack = this.ids.size() * (h + this.spacing) - this.spacing;
        final int gap = this.style[GDDialogueBox.GAP];
        final int top = originY >= stack + gap + 8 ? -stack - gap : height + gap;
        final int[] shape = new int[2 + 4 * this.ids.size()];
        shape[0] = width;
        shape[1] = height;
        int widest = 0;
        for (final int label : measured) {
            widest = Math.max(widest, label);
        }
        for (int i = 0; i < this.ids.size(); i++) {
            int w = this.style[GDDialogueBox.BUTTON_WIDTH];
            if (i < measured.length && this.widthMode.startsWith('Fit to')) {
                final int text = this.widthMode.equals('Fit to each label') ? measured[i] : widest;
                w = Math.min(width - 2 * margin, Math.max(this.style[GDDialogueBox.MINIMUM_WIDTH], text + h));
            }
            final int start = 2 + i * 4;
            shape[start] = width - margin - w;
            shape[start + 1] = top + i * (h + this.spacing);
            shape[start + 2] = w;
            shape[start + 3] = h;
        }
        this.@bounds = shape;
    }

    // Keep source offsets so that revealing a word never causes preceding lines to reflow.
    private void layoutBodyText(final String text, final Font font, final int width) {
        this.starts.clear();
        this.ends.clear();
        int first = 0;
        while (first < text.length()) {
            int end = first;
            int space = -1;
            while (end < text.length() && text.charAt(end) != ('\n' as char)) {
                if (end > first && font.stringWidth(text.substring(first, end + 1)) > width) {
                    break;
                }
                if (text.charAt(end) == (' ' as char)) {
                    space = end;
                }
                end++;
            }
            if (end < text.length() && text.charAt(end) != ('\n' as char) && space > first) {
                end = space;
            }
            this.starts.add(first);
            this.ends.add(end);
            first = end;
            while (first < text.length() && text.charAt(first) == (' ' as char)) {
                first++;
            }
            if (first < text.length() && text.charAt(first) == ('\n' as char)) {
                first++;
            }
        }
    }

    public void paint(final Graphics graphics, final int x, final int y, final int width, final int height) {
        if (!this.open || this.lines.isEmpty() || width <= 0 || height <= 0) {
            return;
        }
        final Line line = this.lines.get(this.current);
        final Font previous = graphics.getFont();
        final int color = graphics.getColor();
        final double sx = ((double) width) / this.style[GDDialogueBox.WIDTH];
        final double sy = ((double) height) / this.style[GDDialogueBox.HEIGHT];
        final boolean hasPortrait = this.portrait && !line.@portrait.isEmpty() && this.style[GDDialogueBox.FULL_LEFT] < this.style[GDDialogueBox.BODY_LEFT];
        final int left = hasPortrait ? this.style[GDDialogueBox.BODY_LEFT] : this.style[GDDialogueBox.FULL_LEFT];
        final int textWidth = Math.max(1, ((int) ((this.style[GDDialogueBox.BODY_WIDTH] + this.style[GDDialogueBox.BODY_LEFT] - left) * sx)));
        final int top = y + ((int) (this.style[GDDialogueBox.BODY_TOP] * sy));
        final int accent = this.style[GDDialogueBox.WIDTH] > 800 ? 0x296451 : 0x246181;
        try {
            final Font normal = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, Math.divideExact(height, 11)));
            final Font bold = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(10, Math.divideExact(height, 11)));
            if (this.layoutDirty) {
                this.layoutBodyText(line.@body, normal, textWidth);
                final int[] widths = new int[this.labels.size()];
                for (int i = 0; i < widths.length; i++) {
                    widths[i] = ((int) Math.ceil(bold.stringWidth(this.labels.get(i)) / sx));
                }
                this.choiceBounds(((int) (y / sy)), widths);
                this.@layoutDirty = false;
            }
            GDSettingsDialog.box(graphics, x, y + Math.divideExact(height, 8), width, Math.divideExact(height * 7, 8), accent);
            GDSettingsDialog.box(graphics, x + 4, y + Math.divideExact(height, 8) + 4, width - 8, Math.divideExact(height * 7, 8) - 8, 0x162338);
            graphics.setFont(bold);
            if (!line.@speaker.isEmpty()) {
                final int plate = Math.min(Math.divideExact(width * 4, 5), Math.max(Math.divideExact(width, 4), bold.stringWidth(line.@speaker) + 40));
                GDSettingsDialog.box(graphics, x + Math.divideExact(width, 16), y, plate, Math.divideExact(height, 4), accent);
                GDSettingsDialog.center(graphics, line.@speaker, x + Math.divideExact(width, 16) + Math.divideExact(plate, 2), y + Math.divideExact(height, 8));
            }
            if (hasPortrait) {
                final int inset = x + ((int) (this.style[GDDialogueBox.FULL_LEFT] * sx));
                final int size = ((int) ((left - this.style[GDDialogueBox.FULL_LEFT]) * sx)) - 14;
                GDSettingsDialog.box(graphics, inset, top, size, size, accent);
                GDSettingsDialog.center(graphics, line.@portrait, inset + Math.divideExact(size, 2), top + Math.divideExact(size, 2));
            }
            graphics.setFont(normal);
            for (int i = 0; i < this.starts.size(); i++) {
                final int start = this.starts.get(i);
                final int end = Math.min(this.ends.get(i), ((int) this.revealed));
                if (end <= start) {
                    continue;
                }
                GDSettingsDialog.text(graphics, line.@body.substring(start, end), x + ((int) (left * sx)), top + i * normal.getHeight() + Math.divideExact(normal.getHeight(), 2), 0xffffff);
            }
            if (this.waiting()) {
                graphics.setFont(bold);
                for (int i = 0; i < this.ids.size(); i++) {
                    final int start = 2 + 4 * i;
                    final int bx = x + ((int) (this.bounds[start] * sx));
                    final int by = y + ((int) (this.bounds[start + 1] * sy));
                    final int w = ((int) (this.bounds[start + 2] * sx));
                    final int h = ((int) (this.bounds[start + 3] * sy));
                    GDSettingsDialog.box(graphics, bx, by, w, h, i == this.focused ? 0x8c5b26 : accent);
                    GDSettingsDialog.center(graphics, this.labels.get(i), bx + Math.divideExact(w, 2), by + Math.divideExact(h, 2));
                }
            } else if (!this.typing()) {
                GDSettingsDialog.text(graphics, '>', x + width - 46, y + height - 34, 0xffdc84);
            }
        } finally {
            graphics.setFont(previous);
            graphics.setColor(color);
        }
    }

}


