/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDWorldImage;

/** Passive GamepadTester row. Only the local input adapter updates controller state. */
@groovy.transform.CompileStatic
public final class GDGamepadTester {
    public static final GDGamepadTester[] NONE = new GDGamepadTester[0];

    private static final int CELL = 100;

    private static final int MARKER = 16;

    private static final int TRAVEL = 34;

    private static final int WHITE = 0xffffff;

    private final GDInstructionState state;

    private final ArrayList<Control> controls = new ArrayList<>();

    private final int sceneWidth;

    private final int sceneHeight;

    private final int width;

    private final int height;

    @groovy.transform.PackageScope final int player;

    private static final class Control {
        @groovy.transform.PackageScope final String name;

        @groovy.transform.PackageScope final String frame;

        @groovy.transform.PackageScope final String button;

        @groovy.transform.PackageScope final int x;

        @groovy.transform.PackageScope final int y;

        @groovy.transform.PackageScope final GDWorldImage image;

        Control(final GDInstructionState state, final String[] spec) throws Exception {
            this.@name = spec[0];
            this.@frame = spec[1];
            this.@image = state.worldImage(spec[2])[0];
            this.@x = ((int) Double.parseDouble(spec[3]));
            this.@y = ((int) Double.parseDouble(spec[4]));
            if (this.name.endsWith('_Button')) {
                this.@button = this.name.substring(0, this.name.length() - 7);
            } else if ('LeftTrigger'.equals(this.name)) {
                this.@button = 'LT';
            } else if ('RightTrigger'.equals(this.name)) {
                this.@button = 'RT';
            } else {
                this.@button = this.name;
            }
        }

    }

    GDGamepadTester(final GDInstructionState state, final int player, final String[][] specs, final int width, final int height, final int sceneWidth, final int sceneHeight) throws Exception {
        this.@state = state;
        this.@player = player;
        this.@width = width;
        this.@height = height;
        this.@sceneWidth = sceneWidth;
        this.@sceneHeight = sceneHeight;
        for (final String[] spec : specs) {
            if (spec.length == 5 && !spec[2].isEmpty()) {
                this.controls.add(new Control(state, spec));
            }
        }
    }

    @groovy.transform.PackageScope boolean connected() {
        return !this.state.gamepadType(this.player).isEmpty();
    }

    @groovy.transform.PackageScope String direction() {
        if (this.state.buttonHeld(this.player, 'Right')) {
            return 'Right';
        }
        if (this.state.buttonHeld(this.player, 'Left')) {
            return 'Left';
        }
        if (this.state.buttonHeld(this.player, 'Down')) {
            return 'Down';
        }
        if (this.state.buttonHeld(this.player, 'Up')) {
            return 'Up';
        }
        return 'Default';
    }

    @groovy.transform.PackageScope int offset(final boolean right, final boolean vertical) {
        return Math.round(((float) (GDGamepadTester.TRAVEL * this.state.axisValue(this.player, right ? 'Right' : 'Left', vertical ? 'Vertical' : 'Horizontal'))));
    }

    private void draw(final Graphics graphics, final Control control, final int left, final int top, final double scale, final int alpha, final String direction) {
        if ('Dpad'.equals(control.@name) && !direction.equals(control.@frame)) {
            return;
        }
        final boolean down = this.state.buttonHeld(this.player, control.@button);
        int x = control.@x;
        int y = control.@y;
        int w = GDGamepadTester.CELL;
        int h = GDGamepadTester.CELL;
        if ('Cursor'.equals(control.@frame)) {
            final boolean right = 'RightStick'.equals(control.@name);
            w = GDGamepadTester.MARKER;
            h = GDGamepadTester.MARKER;
            x += Math.divideExact((GDGamepadTester.CELL - w), 2) + this.offset(right, false);
            y += Math.divideExact((GDGamepadTester.CELL - h), 2) + this.offset(right, true);
        } else if ('Bar'.equals(control.@frame)) {
            // The AllBinary adapter supplies digital trigger state.
            if (!down) {
                return;
            }
            x += 14;
            y += 90;
            w = 72;
            h = 6;
        }
        final int screenX = left + ((int) Math.round(x * scale));
        final int screenY = top + ((int) Math.round(y * scale));
        final int screenW = ((int) Math.round(w * scale));
        final int screenH = ((int) Math.round(h * scale));
        if (down && !'Bar'.equals(control.@frame)) {
            graphics.setColor(((int) 0xfff7bd53L));
            graphics.fillRect(screenX, screenY, screenW, screenH);
        }
        if (alpha == 255 && screenW == control.@image.getSource().getWidth() && screenH == control.@image.getSource().getHeight()) {
            graphics.drawImage(control.@image.getSource(), screenX, screenY, Graphics.LEFT | Graphics.TOP);
        } else {
            control.@image.draw(graphics, screenX, screenY, 0, screenW, screenH, alpha << 24 | GDGamepadTester.WHITE);
        }
    }

    public void paint(final Graphics graphics, final GDGameLayer layer, final int x, final int y) {
        final int alpha = ((int) layer.@gdObject.@opacity);
        if (alpha <= 0) {
            return;
        }
        final int availableWidth = graphics.getClipWidth();
        final int availableHeight = graphics.getClipHeight();
        final double scale = this.sceneWidth > 0 && this.sceneHeight > 0 && availableWidth > 0 && availableHeight > 0 ? Math.min(1.0d, Math.min(((double) availableWidth) / this.sceneWidth, ((double) availableHeight) / this.sceneHeight)) : 1;
        final int left = ((int) Math.round(x * scale));
        final int top = ((int) Math.round(y * scale));
        final int oldColor = graphics.getColor();
        final Font oldFont = graphics.getFont();
        try {
            final boolean online = this.connected();
            // already carries the row opacity, so leave the graphics context opaque.
            graphics.setColor(online ? ((int) 0xff404040L) : ((int) 0xff292929L));
            graphics.fillRect(left, top, ((int) Math.round(this.width * scale)), ((int) Math.round(this.height * scale)));
            final String direction = this.direction();
            for (final Control control : this.controls) {
                this.draw(graphics, control, left, top, scale, alpha, direction);
            }
            final int center = left + ((int) Math.round(65 * scale));
            graphics.setColor(online ? ((int) 0xffe4e4e4L) : ((int) 0xff989898L));
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, ((int) (46 * scale)))));
            graphics.drawString('P' + this.player, center, top + ((int) (53 * scale)), Graphics.HCENTER | Graphics.TOP);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(9, ((int) (16 * scale)))));
            graphics.drawString(online ? 'Connected' : 'Disconnected', center, top + ((int) (123 * scale)), Graphics.HCENTER | Graphics.TOP);
        } finally {
            graphics.setFont(oldFont);
            graphics.setColor(oldColor);
        }
    }

}


