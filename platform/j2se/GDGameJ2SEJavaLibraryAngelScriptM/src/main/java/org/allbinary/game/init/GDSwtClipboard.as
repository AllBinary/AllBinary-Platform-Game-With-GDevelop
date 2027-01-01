// Generated Code Do Not Modify
// package org.allbinary.game.init

class GDSwtClipboard : GDClipboard
{
    bool isWatching_GDSwtClipboard;

    GDSwtClipboard@ jinit_GDSwtClipboard()
    {
        this.jinit_GDClipboard();
        return this;
    }
    

    void watchPaste()
    {
        SwtDisplay@ display = SwtDisplay::getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(GDSwtClipboard_j1().jinit_GDSwtClipboard_j1(this, display));
    }
    

    void watch(SwtDisplay@ display)
    {
        if (this.isWatching_GDSwtClipboard || display.isDisposed()) {
            return;
        }
        this.isWatching_GDSwtClipboard = true;
        display.addFilter(SwtSWT::KeyDown, GDSwtClipboard_j2().jinit_GDSwtClipboard_j2(this, display));
    }
}

namespace GDSwtClipboard
{
    

    bool isTaken(SwtDisplay@ display, SwtEvent@ event)
    {
        int keys = event.stateMask & SwtSWT::MODIFIER_MASK;
        bool isControl = keys == SwtSWT::MOD1 || keys == (SwtSWT::MOD1 | SwtSWT::SHIFT);
        if (keys == SwtSWT::MOD1 && event.keyCode == uint16('v') || keys == SwtSWT::SHIFT && event.keyCode == SwtSWT::INSERT) {
            return GDSwtClipboard::paste(display);
        }
        if (keys == SwtSWT::MOD1 && (event.keyCode == uint16('c') || event.keyCode == uint16('x'))) {
            string text = GDTextInputFocus::getInstance().copy(event.keyCode == uint16('x'));
            if (int(text.length()) > 0) {
                GDSwtClipboard::copy(display, text);
                return true;
            }
        }
        uint16 typed = (isControl && event.keyCode > 31 && event.keyCode < 127 ? uint16(event.keyCode) : event.character);
        return GDTextInputFocus::getInstance().key(GDSwtClipboard::key(event.keyCode), (typed < 32 || typed == 127 ? uint16(0) : typed), (keys & SwtSWT::SHIFT) != 0, isControl);
    }
    

    int key(int code)
    {
        if (code == SwtSWT::BS) {
            return GDTextInputFocus::KEY_BACKSPACE;
        }
        if (code == SwtSWT::DEL) {
            return GDTextInputFocus::KEY_DELETE;
        }
        if (code == SwtSWT::ARROW_LEFT) {
            return GDTextInputFocus::KEY_LEFT;
        }
        if (code == SwtSWT::ARROW_RIGHT) {
            return GDTextInputFocus::KEY_RIGHT;
        }
        if (code == SwtSWT::HOME) {
            return GDTextInputFocus::KEY_HOME;
        }
        if (code == SwtSWT::END) {
            return GDTextInputFocus::KEY_END;
        }
        if (code == SwtSWT::CR || code == SwtSWT::KEYPAD_CR) {
            return GDTextInputFocus::KEY_ENTER;
        }
        return (code == SwtSWT::ESC ? GDTextInputFocus::KEY_ESCAPE : GDTextInputFocus::KEY_NONE);
    }
    

    void copy(SwtDisplay@ display, string text)
    {
        SwtClipboard@ clipboard = SwtClipboard().jinit_SwtClipboard(display);
        {
            Throwable@ jfinally0;
            try {
            clipboard.setContents(array<JObject@> = {jbox(text)}, array<SwtTransfer@> = {SwtTextTransfer::getInstance()});
            } catch {
                @jfinally0 = jcatch();
            }
            clipboard.dispose();
            if (jfinally0 !is null) { jthrow(jfinally0); }
        }
    }
    

    bool paste(SwtDisplay@ display)
    {
        SwtClipboard@ clipboard = SwtClipboard().jinit_SwtClipboard(display);
        {
            Throwable@ jfinally1; bool jfdone1 = false;
            try {
            JObject@ text = clipboard.getContents(SwtTextTransfer::getInstance());
            { auto jreturn = GDTextInputFocus::getInstance().paste((text is null ? "" : text.toString())); jfdone1 = true; {
            clipboard.dispose();
        } return jreturn; }
            } catch {
                @jfinally1 = jcatch();
            } if (!jfdone1) {
            clipboard.dispose(); }
            if (jfinally1 !is null) { jthrow(jfinally1); }
        }
        return false;
    }
}

class GDSwtClipboard_j1 : JObjectBase, Runnable
{
    GDSwtClipboard@ jouter;
    SwtDisplay@ display;

    GDSwtClipboard_j1@ jinit_GDSwtClipboard_j1(GDSwtClipboard@ jouter, SwtDisplay@ display)
    {
        @this.jouter = jouter;
        @this.display = display;
        return this;
    }


            void run()
            {
                this.jouter.watch(this.display);
            }
}

class GDSwtClipboard_j2 : JObjectBase, SwtListener
{
    GDSwtClipboard@ jouter;
    SwtDisplay@ display;

    GDSwtClipboard_j2@ jinit_GDSwtClipboard_j2(GDSwtClipboard@ jouter, SwtDisplay@ display)
    {
        @this.jouter = jouter;
        @this.display = display;
        return this;
    }


            void handleEvent(SwtEvent@ event)
            {
                if (GDSwtClipboard::isTaken(this.display, event)) {
                    event.type = SwtSWT::None;
                    event.doit = false;
                }
            }
}

