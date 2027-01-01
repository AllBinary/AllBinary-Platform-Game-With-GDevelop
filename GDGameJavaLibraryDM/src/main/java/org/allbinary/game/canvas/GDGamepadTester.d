// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDGamepadTester;

import jall;
static import java_util_ArrayList;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDWorldImage;
static import org_allbinary_game_canvas_GDInstructionState;

//Passive GamepadTester row. Only the local input adapter updates controller state.
final class GDGamepadTester : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private GDInstructionState state; alias state_jfield = state;
    private ArrayList controls; alias controls_jfield = controls;
    private int sceneWidth; alias sceneWidth_jfield = sceneWidth;
    private int sceneHeight; alias sceneHeight_jfield = sceneHeight;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    int player; alias player_jfield = player;
    private static __gshared GDGamepadTester[] jcell_NONE;
    static ref GDGamepadTester[] NONE() { jclinit(); return jcell_NONE; }
    enum int CELL = 100;
    enum int MARKER = 16;
    enum int TRAVEL = 34;
    enum int WHITE = 0xffffff;
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NONE = jnewArray!(GDGamepadTester[])(0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGamepadTester()
{
    this.controls = new ArrayList();
}
    

    this(GDInstructionState state, int player, string[][] specs, int width, int height, int sceneWidth, int sceneHeight)
    {
        this.jfields_GDGamepadTester();
        this.state = state;
        this.player = player;
        this.width_jfield = width;
        this.height_jfield = height;
        this.sceneWidth = sceneWidth;
        this.sceneHeight = sceneHeight;
        foreach (string[] spec; specs) {
            if (cast(int) spec.length == 5 && !jstring_isEmpty(spec[2])) {
                this.controls.add(new GDGamepadTester.Control(state, spec));
            }
        }
    }
    

    bool connected()
    {
        return !jstring_isEmpty(this.state.gamepadType(this.player));
    }
    

    string direction()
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
    

    int offset(bool right, bool vertical)
    {
        return Math.round(cast(float) (GDGamepadTester.TRAVEL) * this.state.axisValue(this.player, (right ? "Right" : "Left"), (vertical ? "Vertical" : "Horizontal")));
    }
    

    private void draw(Graphics graphics, GDGamepadTester.Control control, int left, int top, double scale, int alpha, string direction)
    {
        if (jstring_equals("Dpad", control.name) && !jstring_equals(direction, control.frame)) {
            return;
        }
        bool down = this.state.buttonHeld(this.player, control.button);
        int x = control.x;
        int y = control.y;
        int w = GDGamepadTester.CELL;
        int h = GDGamepadTester.CELL;
        if (jstring_equals("Cursor", control.frame)) {
            bool right = jstring_equals("RightStick", control.name);
            w = GDGamepadTester.MARKER;
            h = GDGamepadTester.MARKER;
            x += (GDGamepadTester.CELL - w) / 2 + this.offset(right, false);
            y += (GDGamepadTester.CELL - h) / 2 + this.offset(right, true);
        } else if (jstring_equals("Bar", control.frame)) {
            if (!down) {
                return;
            }
            x += 14;
            y += 90;
            w = 72;
            h = 6;
        }
        int screenX = left + jprim!(int)(Math.round(cast(double) (x) * scale));
        int screenY = top + jprim!(int)(Math.round(cast(double) (y) * scale));
        int screenW = jprim!(int)(Math.round(cast(double) (w) * scale));
        int screenH = jprim!(int)(Math.round(cast(double) (h) * scale));
        if (down && !jstring_equals("Bar", control.frame)) {
            graphics.setColor(cast(int) 0xfff7bd53);
            graphics.fillRect(screenX, screenY, screenW, screenH);
        }
        if (alpha == 255 && screenW == control.image.getSource().getWidth() && screenH == control.image.getSource().getHeight()) {
            graphics.drawImage(control.image.getSource(), screenX, screenY, Graphics.LEFT | Graphics.TOP);
        } else {
            control.image.draw(graphics, screenX, screenY, 0, screenW, screenH, alpha << 24 | GDGamepadTester.WHITE);
        }
    }
    

    void paint(Graphics graphics, GDGameLayer layer, int x, int y)
    {
        int alpha = jprim!(int)(layer.gdObject.opacity);
        if (alpha <= 0) {
            return;
        }
        int availableWidth = graphics.getClipWidth();
        int availableHeight = graphics.getClipHeight();
        double scale = (this.sceneWidth > 0 && this.sceneHeight > 0 && availableWidth > 0 && availableHeight > 0 ? Math.min(1.0, Math.min(cast(double) (availableWidth) / cast(double) (this.sceneWidth), cast(double) (availableHeight) / cast(double) (this.sceneHeight))) : 1);
        int left = jprim!(int)(Math.round(cast(double) (x) * scale));
        int top = jprim!(int)(Math.round(cast(double) (y) * scale));
        int oldColor = graphics.getColor();
        Font oldFont = graphics.getFont();
        { bool jthrown0; void jfinally0() {
            graphics.setFont(oldFont);
            graphics.setColor(oldColor);
        }
        try {
            bool online = this.connected();
            graphics.setColor((online ? cast(int) 0xff404040 : cast(int) 0xff292929));
            graphics.fillRect(left, top, jprim!(int)(Math.round(cast(double) (this.width_jfield) * scale)), jprim!(int)(Math.round(cast(double) (this.height_jfield) * scale)));
            string direction = this.direction();
            foreach (GDGamepadTester.Control control; jiterableOf!(GDGamepadTester.Control)(this.controls)) {
                this.draw(graphics, control, left, top, scale, alpha, direction);
            }
            int center = left + jprim!(int)(Math.round(65.0 * scale));
            graphics.setColor((online ? cast(int) 0xffe4e4e4 : cast(int) 0xff989898));
            graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, jdoubleToInt((46.0 * scale)))));
            graphics.drawString("P" ~ jstr(this.player), center, top + jdoubleToInt((53.0 * scale)), Graphics.HCENTER | Graphics.TOP);
            graphics.setFont(Font.getFont_jstatic(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(9, jdoubleToInt((16.0 * scale)))));
            graphics.drawString((online ? "Connected" : "Disconnected"), center, top + jdoubleToInt((123.0 * scale)), Graphics.HCENTER | Graphics.TOP);
        } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
    }

    static final class Control : JObjectBase
    {
        string name; alias name_jfield = name;
        string frame; alias frame_jfield = frame;
        string button; alias button_jfield = button;
        int x; alias x_jfield = x;
        int y; alias y_jfield = y;
        GDWorldImage image; alias image_jfield = image;
        

        this(GDInstructionState state, string[] spec)
        {
            this.name = spec[0];
            this.frame = spec[1];
            this.image = state.worldImage(spec[2])[0];
            this.x = jprim!(int)(Double.parseDouble(spec[3]));
            this.y = jprim!(int)(Double.parseDouble(spec[4]));
            if (jstring_endsWith(this.name, "_Button")) {
                this.button = jstring_substring(this.name, 0, jlength(this.name) - 7);
            } else if (jstring_equals("LeftTrigger", this.name)) {
                this.button = "LT";
            } else if (jstring_equals("RightTrigger", this.name)) {
                this.button = "RT";
            } else {
                this.button = this.name;
            }
        }
    }
}

