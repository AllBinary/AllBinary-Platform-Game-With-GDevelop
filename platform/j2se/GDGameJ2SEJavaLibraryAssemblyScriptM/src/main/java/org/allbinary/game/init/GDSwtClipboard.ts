// Generated Code Do Not Modify
// package org.allbinary.game.init
// import org.allbinary.game.canvas.GDTextInputFocus
// import org.allbinary.game.layout.GDClipboard
// import org.eclipse.swt.SWT
// import org.eclipse.swt.dnd.Clipboard
// import org.eclipse.swt.dnd.TextTransfer
// import org.eclipse.swt.dnd.Transfer
// import org.eclipse.swt.widgets.EclipseDisplay
// import org.eclipse.swt.widgets.Event
// import org.eclipse.swt.widgets.Listener

@global export class GDSwtClipboard extends GDClipboard {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtClipboard";
    }
    isWatching: bool = false;

    jfields_GDSwtClipboard(): void {
    this.isWatching = false;
    }

    jinit_GDSwtClipboard_0(): GDSwtClipboard {
        super.jinit_GDClipboard_0();
        this.jfields_GDSwtClipboard();
        return this;
    }
    

    watchPaste(): void {
        if (JThrowable.pending !== null) return;
        let display: EclipseDisplay | null = EclipseDisplay.getDefault(); if (JThrowable.pending !== null) return;
        if (display!.isDisposed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        display!.asyncExec(new GDSwtClipboard_Anon_watchPaste_1().jinit_GDSwtClipboard_Anon_watchPaste_1_2(display, this)); if (JThrowable.pending !== null) return;
    }
    

    watch(display: EclipseDisplay | null): void {
        if (JThrowable.pending !== null) return;
        if (this.isWatching || display!.isDisposed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.isWatching = true;
        display!.addFilter(SWT.KeyDown, new GDSwtClipboard_Anon_watch_1().jinit_GDSwtClipboard_Anon_watch_1_1(display)); if (JThrowable.pending !== null) return;
    }
    

    static isTaken(display: EclipseDisplay | null, event: Event | null): bool {
        if (JThrowable.pending !== null) return false;
        let keys: i32 = event!.stateMask & SWT.MODIFIER_MASK;
        let isControl: bool = keys == SWT.MOD1 || keys == (SWT.MOD1 | SWT.SHIFT);
        if (keys == SWT.MOD1 && event!.keyCode == (<u16>0x76) || keys == SWT.SHIFT && event!.keyCode == SWT.INSERT) {
            return GDSwtClipboard.paste(display);
        } if (JThrowable.pending !== null) return false;
        if (keys == SWT.MOD1 && (event!.keyCode == (<u16>0x63) || event!.keyCode == (<u16>0x78))) {
            let text: string | null = jnp<GDTextInputFocus | null>(GDTextInputFocus.getInstance()).copy(event!.keyCode == (<u16>0x78)); if (JThrowable.pending !== null) return false;
            if (JString.length0(text) > 0) { if (JThrowable.pending !== null) return false;
                GDSwtClipboard.copy(display, text); if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let typed: u16 = (isControl && event!.keyCode > 31 && event!.keyCode < 127 ? (<u16>(event!.keyCode)) : event!.character);
        return jnp<GDTextInputFocus | null>(GDTextInputFocus.getInstance()).key(GDSwtClipboard.key(event!.keyCode), (typed < 32 || typed == 127 ? (<u16>(0)) : typed), (keys & SWT.SHIFT) != 0, isControl);
    }
    

    static key(code: i32): i32 {
        if (code == SWT.BS) {
            return GDTextInputFocus.KEY_BACKSPACE;
        }
        if (code == SWT.DEL) {
            return GDTextInputFocus.KEY_DELETE;
        }
        if (code == SWT.ARROW_LEFT) {
            return GDTextInputFocus.KEY_LEFT;
        }
        if (code == SWT.ARROW_RIGHT) {
            return GDTextInputFocus.KEY_RIGHT;
        }
        if (code == SWT.HOME) {
            return GDTextInputFocus.KEY_HOME;
        }
        if (code == SWT.END) {
            return GDTextInputFocus.KEY_END;
        }
        if (code == SWT.CR || code == SWT.KEYPAD_CR) {
            return GDTextInputFocus.KEY_ENTER;
        }
        return (code == SWT.ESC ? GDTextInputFocus.KEY_ESCAPE : GDTextInputFocus.KEY_NONE);
    }
    

    static copy(display: EclipseDisplay | null, text: string | null): void {
        if (JThrowable.pending !== null) return;
        let clipboard: Clipboard | null = new Clipboard().jinit_Clipboard_1(display); if (JThrowable.pending !== null) return;
        { do {
            clipboard!.setContents_2(StaticArray.fromArray<Object | null>([text]), StaticArray.fromArray<Transfer | null>([TextTransfer.getInstance()])); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N96767 = JThrowable.take();
            clipboard!.dispose(); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N96767;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
    

    static paste(display: EclipseDisplay | null): bool {
        if (JThrowable.pending !== null) return false;
        let clipboard: Clipboard | null = new Clipboard().jinit_Clipboard_1(display); if (JThrowable.pending !== null) return false;
        { let jrv_N97036: bool = false;do {
            let text: Object | null = clipboard!.getContents_1(TextTransfer.getInstance()); if (JThrowable.pending !== null) break;
            { jrv_N97036 = jnp<GDTextInputFocus | null>(GDTextInputFocus.getInstance()).paste((text == null ? "" : JObject.jtoString(text))); if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
        } while (false);
        { const jfin_N97039 = JThrowable.take();
            clipboard!.dispose(); if (JThrowable.pending !== null) return false; if (JThrowable.pending === null) JThrowable.pending = jfin_N97039;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return jrv_N97036; } if (JThrowable.pending !== null) return false; }
        return false;
    }
}

@global export class GDSwtClipboard_Anon_watchPaste_1 extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtClipboard_Anon_watchPaste_1";
    }
    display: EclipseDisplay | null = null;
    jouter: GDSwtClipboard | null = null;

    jfields_GDSwtClipboard_Anon_watchPaste_1(): void {
        
        
    }
        

        jinit_GDSwtClipboard_Anon_watchPaste_1_2(display: EclipseDisplay | null, jouter: GDSwtClipboard | null): GDSwtClipboard_Anon_watchPaste_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDSwtClipboard_Anon_watchPaste_1();
            this.display = display;
            this.jouter = jouter;
            return this;
        }
        

        run(): void {
            if (JThrowable.pending !== null) return;
            this.jouter!.watch(this.display); if (JThrowable.pending !== null) return;
        }
}

@global export class GDSwtClipboard_Anon_watch_1 extends JObject implements Listener {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtClipboard_Anon_watch_1";
    }
    display: EclipseDisplay | null = null;

    jfields_GDSwtClipboard_Anon_watch_1(): void {
        
    }
        

        jinit_GDSwtClipboard_Anon_watch_1_1(display: EclipseDisplay | null): GDSwtClipboard_Anon_watch_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDSwtClipboard_Anon_watch_1();
            this.display = display;
            return this;
        }
        

        handleEvent(event: Event | null): void {
            if (JThrowable.pending !== null) return;
            if (GDSwtClipboard.isTaken(this.display, event)) { if (JThrowable.pending !== null) return;
                event!.type = SWT.None;
                event!.doit = false;
            } if (JThrowable.pending !== null) return;
        }
}

