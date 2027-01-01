// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Passive GamepadTester row. Only the local input adapter updates controller state. 
class GDGamepadTester : JObjectBase
{
    GDInstructionState@ state_GDGamepadTester;
    ArrayList@ controls_GDGamepadTester;
    int sceneWidth_GDGamepadTester;
    int sceneHeight_GDGamepadTester;
    int width_GDGamepadTester;
    int height_GDGamepadTester;
    int player;

    // Java field initializers run after the super constructor
    void jfields_GDGamepadTester()
    {
    
    @this.controls_GDGamepadTester = ArrayList().jinit_ArrayList();
    
    
    
    
    
    }
    

    GDGamepadTester@ jinit_GDGamepadTester(GDInstructionState@ state, int player, string[]@[]@ specs, int width, int height, int sceneWidth, int sceneHeight)
    {
        this.jfields_GDGamepadTester();
        @this.state_GDGamepadTester = state;
        this.player = player;
        this.width_GDGamepadTester = width;
        this.height_GDGamepadTester = height;
        this.sceneWidth_GDGamepadTester = sceneWidth;
        this.sceneHeight_GDGamepadTester = sceneHeight;
        { auto@ jeach0 = specs; for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
            string[]@ spec = jeach0[jindex0];
            if (int(spec.length()) == 5 && !spec[2].isEmpty()) {
                auto jo1 = this.controls_GDGamepadTester; jo1.add(GDGamepadTester_Control().jinit_GDGamepadTester_Control(state, spec));
            }
        } }
        return this;
    }
    

    bool connected()
    {
        return !this.state_GDGamepadTester.gamepadType(this.player).isEmpty();
    }
    

    string direction()
    {
        if (this.state_GDGamepadTester.buttonHeld(this.player, "Right")) {
            return "Right";
        }
        if (this.state_GDGamepadTester.buttonHeld(this.player, "Left")) {
            return "Left";
        }
        if (this.state_GDGamepadTester.buttonHeld(this.player, "Down")) {
            return "Down";
        }
        if (this.state_GDGamepadTester.buttonHeld(this.player, "Up")) {
            return "Up";
        }
        return "Default";
    }
    

    int offset(bool right, bool vertical)
    {
        return Math::round(float(GDGamepadTester::TRAVEL) * this.state_GDGamepadTester.axisValue(this.player, (right ? "Right" : "Left"), (vertical ? "Vertical" : "Horizontal")));
    }
    

    void draw(Graphics@ graphics, GDGamepadTester_Control@ control, int left, int top, double scale, int alpha, string direction)
    {
        if (("Dpad" == control.name) && !(direction == control.frame)) {
            return;
        }
        bool down = this.state_GDGamepadTester.buttonHeld(this.player, control.button);
        int x = control.x;
        int y = control.y;
        int w = GDGamepadTester::CELL;
        int h = GDGamepadTester::CELL;
        if (("Cursor" == control.frame)) {
            bool right = ("RightStick" == control.name);
            w = GDGamepadTester::MARKER;
            h = GDGamepadTester::MARKER;
            x += (GDGamepadTester::CELL - w) / 2 + this.offset(right, false);
            y += (GDGamepadTester::CELL - h) / 2 + this.offset(right, true);
        } else if (("Bar" == control.frame)) {
            if (!down) {
                return;
            }
            x += 14;
            y += 90;
            w = 72;
            h = 6;
        }
        int screenX = left + int(Math::round(double(x) * scale));
        int screenY = top + int(Math::round(double(y) * scale));
        int screenW = int(Math::round(double(w) * scale));
        int screenH = int(Math::round(double(h) * scale));
        if (down && !("Bar" == control.frame)) {
            graphics.setColor(int(0xfff7bd53));
            graphics.fillRect(screenX, screenY, screenW, screenH);
        }
        if (alpha == 255 && screenW == control.image.getSource().getWidth() && screenH == control.image.getSource().getHeight()) {
            graphics.drawImage(control.image.getSource(), screenX, screenY, Graphics::LEFT | Graphics::TOP);
        } else {
            control.image.draw(graphics, screenX, screenY, 0, screenW, screenH, alpha << 24 | GDGamepadTester::WHITE);
        }
    }
    

    void paint(Graphics@ graphics, GDGameLayer@ layer, int x, int y)
    {
        int alpha = int(jdoubleToInt(layer.gdObject.opacity));
        if (alpha <= 0) {
            return;
        }
        int availableWidth = graphics.getClipWidth();
        int availableHeight = graphics.getClipHeight();
        double scale = (this.sceneWidth_GDGamepadTester > 0 && this.sceneHeight_GDGamepadTester > 0 && availableWidth > 0 && availableHeight > 0 ? Math::min(1.0, Math::min((double(this.sceneWidth_GDGamepadTester) == 0 ? jdiv(double(this.sceneWidth_GDGamepadTester), double(availableWidth)) : double(availableWidth) / double(this.sceneWidth_GDGamepadTester)), (double(this.sceneHeight_GDGamepadTester) == 0 ? jdiv(double(this.sceneHeight_GDGamepadTester), double(availableHeight)) : double(availableHeight) / double(this.sceneHeight_GDGamepadTester)))) : 1);
        int left = int(Math::round(double(x) * scale));
        int top = int(Math::round(double(y) * scale));
        int oldColor = graphics.getColor();
        Font@ oldFont = graphics.getFont();
        {
            Throwable@ jfinally0;
            try {
            bool online = this.connected();
            graphics.setColor((online ? int(0xff404040) : int(0xff292929)));
            auto jo2 = int(Math::round(double(this.width_GDGamepadTester) * scale)); graphics.fillRect(left, top, jo2, int(Math::round(double(this.height_GDGamepadTester) * scale)));
            string direction = this.direction();
            { Iterator@ jeach1 = this.controls_GDGamepadTester.iterator(); while (jeach1.hasNext()) {
                GDGamepadTester_Control@ control = cast<GDGamepadTester_Control>(jeach1.next());
                this.draw(graphics, control, left, top, scale, alpha, direction);
            } }
            int center = left + int(Math::round(65.0 * scale));
            graphics.setColor((online ? int(0xffe4e4e4) : int(0xff989898)));
            graphics.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_BOLD, Math::max(12, int(jdoubleToInt((46.0 * scale))))));
            graphics.drawString("P" + jstr(this.player), center, top + int(jdoubleToInt((53.0 * scale))), Graphics::HCENTER | Graphics::TOP);
            graphics.setFont(Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_PLAIN, Math::max(9, int(jdoubleToInt((16.0 * scale))))));
            graphics.drawString((online ? "Connected" : "Disconnected"), center, top + int(jdoubleToInt((123.0 * scale))), Graphics::HCENTER | Graphics::TOP);
            } catch {
                @jfinally0 = jcatch();
            }
            graphics.setFont(oldFont);
            graphics.setColor(oldColor);
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
    }
}

namespace GDGamepadTester
{
    const int CELL = 100;
    const int MARKER = 16;
    const int TRAVEL = 34;
    const int WHITE = int(0xffffff);

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NONE = array<GDGamepadTester@>(0);
        
        
        
        
    }

    GDGamepadTester@[]@ jcell_NONE;
    GDGamepadTester@[]@ get_NONE() property { jclinit(); return jcell_NONE; }
    void set_NONE(GDGamepadTester@[]@ value) property { jclinit(); @jcell_NONE = value; }
}

class GDGamepadTester_Control : JObjectBase
{
    string name;
    string frame;
    string button;
    int x;
    int y;
    GDWorldImage@ image;
        

        GDGamepadTester_Control@ jinit_GDGamepadTester_Control(GDInstructionState@ state, string[]@ spec)
        {
            this.name = spec[0];
            this.frame = spec[1];
            @this.image = state.worldImage(spec[2])[0];
            this.x = int(jdoubleToInt(Double::parseDouble(spec[3])));
            this.y = int(jdoubleToInt(Double::parseDouble(spec[4])));
            if (String::endsWith(this.name, "_Button")) {
                this.button = String::substring(this.name, 0, int(this.name.length()) - 7);
            } else if (("LeftTrigger" == this.name)) {
                this.button = "LT";
            } else if (("RightTrigger" == this.name)) {
                this.button = "RT";
            } else {
                this.button = this.name;
            }
            return this;
        }
}

