// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Font = javax.microedition.lcdui.Font;
using Graphics = javax.microedition.lcdui.Graphics;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDWorldImage = org.allbinary.game.layer.GDWorldImage;

namespace org.allbinary.game.canvas;

// Passive GamepadTester row. Only the local input adapter updates controller state. 
public class GDGamepadTester
{
    public static readonly GDGamepadTester[] NONE = new GDGamepadTester[0];
    private const int CELL = 100;
    private const int MARKER = 16;
    private const int TRAVEL = 34;
    private const int WHITE = 0xffffff;
    private readonly GDInstructionState state;
    private readonly ArrayList<Control> controls = new ArrayList<Control>();
    private readonly int sceneWidth;
    private readonly int sceneHeight;
    private readonly int width;
    private readonly int height;
    public readonly int player;
    public class Control
    {
        public readonly string name;
        public readonly string frame;
        public readonly string button = null;
        public readonly int x;
        public readonly int y;
        public readonly GDWorldImage image;
        public Control(GDInstructionState state, string[] spec)
        {
            this.name = spec[0];
            this.frame = spec[1];
            this.image = state.worldImage(spec[2])[0];
            this.x = ((int) JavaOps.parseDouble(spec[3]));
            this.y = ((int) JavaOps.parseDouble(spec[4]));
            if (this.name.endsWith("_Button")) {
                this.button = this.name.Substring(0, (this.name.Length - 7) - (0));
            } else if ("LeftTrigger".Equals(this.name)) {
                this.button = "LT";
            } else if ("RightTrigger".Equals(this.name)) {
                this.button = "RT";
            } else {
                this.button = this.name;
            }
        }

    }
    public GDGamepadTester(GDInstructionState state, int player, string[][] specs, int width, int height, int sceneWidth, int sceneHeight)
    {
        this.state = state;
        this.player = player;
        this.width = width;
        this.height = height;
        this.sceneWidth = sceneWidth;
        this.sceneHeight = sceneHeight;
        foreach (string[] spec in specs) {
            if (spec.Length == 5 && !spec[2].isEmpty()) {
                this.controls.add(new Control(state, spec));
            }
        }
    }

    public virtual bool connected()
    {
        return !this.state.gamepadType(this.player).isEmpty();
    }

    public virtual string direction()
    {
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

    public virtual int offset(bool right, bool vertical)
    {
        return global::java.lang.JavaMath.round(GDGamepadTester.TRAVEL * this.state.axisValue(this.player, (right ? "Right" : "Left"), (vertical ? "Vertical" : "Horizontal")));
    }

    private void draw(Graphics graphics, Control control, int left, int top, double scale, int alpha, string direction)
    {
        if ("Dpad".Equals(control.name) && !direction.Equals(control.frame)) {
            return;
        }
        bool down = this.state.buttonHeld(this.player, control.button);
        int x = control.x;
        int y = control.y;
        int w = GDGamepadTester.CELL;
        int h = GDGamepadTester.CELL;
        if ("Cursor".Equals(control.frame)) {
            bool right = "RightStick".Equals(control.name);
            w = GDGamepadTester.MARKER;
            h = GDGamepadTester.MARKER;
            x += (GDGamepadTester.CELL - w) / 2 + this.offset(right, false);
            y += (GDGamepadTester.CELL - h) / 2 + this.offset(right, true);
        } else if ("Bar".Equals(control.frame)) {
            if (!down) {
                return;
            }
            x += 14;
            y += 90;
            w = 72;
            h = 6;
        }
        int screenX = left + ((int) global::java.lang.JavaMath.round(((double) x) * scale));
        int screenY = top + ((int) global::java.lang.JavaMath.round(((double) y) * scale));
        int screenW = ((int) global::java.lang.JavaMath.round(((double) w) * scale));
        int screenH = ((int) global::java.lang.JavaMath.round(((double) h) * scale));
        if (down && !"Bar".Equals(control.frame)) {
            graphics.setColor(unchecked((int) 0xfff7bd53));
            graphics.fillRect(screenX, screenY, screenW, screenH);
        }
        if (alpha == 255 && screenW == control.image.getSource().getWidth() && screenH == control.image.getSource().getHeight()) {
            graphics.drawImage(control.image.getSource(), screenX, screenY, Graphics.LEFT | Graphics.TOP);
        } else {
            control.image.draw(graphics, screenX, screenY, 0, screenW, screenH, alpha << 24 | GDGamepadTester.WHITE);
        }
    }

    public virtual void paint(Graphics graphics, GDGameLayer layer, int x, int y)
    {
        int alpha = ((int) layer.gdObject.opacity);
        if (alpha <= 0) {
            return;
        }
        int availableWidth = graphics.getClipWidth();
        int availableHeight = graphics.getClipHeight();
        double scale = (this.sceneWidth > 0 && this.sceneHeight > 0 && availableWidth > 0 && availableHeight > 0 ? Math.Min(1.0, Math.Min(((double) availableWidth) / ((double) this.sceneWidth), ((double) availableHeight) / ((double) this.sceneHeight))) : 1);
        int left = ((int) global::java.lang.JavaMath.round(((double) x) * scale));
        int top = ((int) global::java.lang.JavaMath.round(((double) y) * scale));
        int oldColor = graphics.getColor();
        Font oldFont = graphics.getFont();
        try {
            bool online = this.connected();
            graphics.setColor((online ? unchecked((int) 0xff404040) : unchecked((int) 0xff292929)));
            graphics.fillRect(left, top, ((int) global::java.lang.JavaMath.round(((double) this.width) * scale)), ((int) global::java.lang.JavaMath.round(((double) this.height) * scale)));
            string direction = this.direction();
            foreach (Control control in this.controls) {
                this.draw(graphics, control, left, top, scale, alpha, direction);
            }
            int center = left + ((int) global::java.lang.JavaMath.round(65.0 * scale));
            graphics.setColor((online ? unchecked((int) 0xffe4e4e4) : unchecked((int) 0xff989898)));
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.Max(12, ((int) (46.0 * scale)))));
            graphics.drawString("P" + this.player, center, top + ((int) (53.0 * scale)), Graphics.HCENTER | Graphics.TOP);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.Max(9, ((int) (16.0 * scale)))));
            graphics.drawString((online ? "Connected" : "Disconnected"), center, top + ((int) (123.0 * scale)), Graphics.HCENTER | Graphics.TOP);
        } finally {
            graphics.setFont(oldFont);
            graphics.setColor(oldColor);
        }
    }

}

