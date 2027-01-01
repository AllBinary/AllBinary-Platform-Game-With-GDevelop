// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.init

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDTextInputFocus.dart';
import 'package:allbinary/org/allbinary/game/layout/GDClipboard.dart';
import 'package:allbinary/org/eclipse/swt/SWT.dart';
import 'package:allbinary/org/eclipse/swt/dnd/Clipboard.dart';
import 'package:allbinary/org/eclipse/swt/dnd/TextTransfer.dart';
import 'package:allbinary/org/eclipse/swt/dnd/Transfer.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Display.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Event.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Listener.dart';

class GDSwtClipboard extends GDClipboard {
    bool isWatching = false;

    // Java field initializers run after the base constructor
    void initFieldsGDSwtClipboard() {
    this.isWatching = false;
    }

    GDSwtClipboard() {
        this.initFieldsGDSwtClipboard();
    }
    

    @override
    void watchPaste() {
        final Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(JGDSwtClipboardAnon1((JGDSwtClipboardAnon1 jthis) {
                this.watch(display);
            }));
    }
    

    void watch(Display display) {
        if (this.isWatching || display.isDisposed()) {
            return;
        }
        this.isWatching = true;
        display.addFilter(SWT.KeyDown, JGDSwtClipboardAnon2((JGDSwtClipboardAnon2 jthis, dynamic event) {
                if (GDSwtClipboard.isTaken(display, event)) {
                    event.type = SWT.None;
                    event.doit = false;
                }
            }));
    }
    

    static bool isTaken(Display display, dynamic event) {
        final int keys = event.stateMask & SWT.MODIFIER_MASK;
        final bool isControl = keys == SWT.MOD1 || keys == (SWT.MOD1 | SWT.SHIFT);
        if (keys == SWT.MOD1 && event.keyCode == 118 || keys == SWT.SHIFT && event.keyCode == SWT.INSERT) {
            return GDSwtClipboard.paste(display);
        }
        if (keys == SWT.MOD1 && (event.keyCode == 99 || event.keyCode == 120)) {
            final String text = GDTextInputFocus.getInstance().copy(event.keyCode == 120);
            if (text.length > 0) {
                GDSwtClipboard.copy(display, text);
                return true;
            }
        }
        final int typed = (isControl && event.keyCode > 31 && event.keyCode < 127 ? ((event.keyCode) & 0xFFFF) : event.character);
        return GDTextInputFocus.getInstance().key(GDSwtClipboard.key(event.keyCode), (typed < 32 || typed == 127 ? 0 : typed), (keys & SWT.SHIFT) != 0, isControl);
    }
    

    static int key(int code) {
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
    

    static void copy(Display display, String text) {
        final Clipboard clipboard = Clipboard(display);
        try {
            clipboard.setContents(<Object?>[text], <Transfer?>[TextTransfer.getInstance()]);
        } finally {
            clipboard.dispose();
        }
    }
    

    static bool paste(Display display) {
        final Clipboard clipboard = Clipboard(display);
        try {
            final dynamic text = clipboard.getContents(TextTransfer.getInstance());
            return GDTextInputFocus.getInstance().paste((text == null ? "" : jToString(text)));
        } finally {
            clipboard.dispose();
        }
    }
}

// The Java anonymous class of Runnable: its methods call the closures of the creation site
class JGDSwtClipboardAnon1 implements Runnable {
    final Function jf_run_1;

    JGDSwtClipboardAnon1(this.jf_run_1);

    @override
    void run() {
        this.jf_run_1(this);
    }
}

// The Java anonymous class of Listener: its methods call the closures of the creation site
class JGDSwtClipboardAnon2 implements Listener {
    final Function jf_handleEvent_1;

    JGDSwtClipboardAnon2(this.jf_handleEvent_1);

    @override
    void handleEvent(dynamic event) {
        this.jf_handleEvent_1(this, event);
    }
}

