// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.init

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layout/GDPointer.dart';
import 'package:allbinary/org/eclipse/swt/SWT.dart';
import 'package:allbinary/org/eclipse/swt/graphics/Cursor.dart';
import 'package:allbinary/org/eclipse/swt/graphics/ImageData.dart';
import 'package:allbinary/org/eclipse/swt/graphics/PaletteData.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Display.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Event.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Listener.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Shell.dart';

class GDSwtPointer extends GDPointer {
    bool tracking = false;

    // Java field initializers run after the base constructor
    void initFieldsGDSwtPointer() {
    this.tracking = false;
    }

    GDSwtPointer() {
        this.initFieldsGDSwtPointer();
    }
    

    @override
    void watchButtons() {
        final Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(JGDSwtPointerAnon1((JGDSwtPointerAnon1 jthis) {
                this.track(display);
            }));
    }
    

    void track(Display display) {
        if (this.tracking || display.isDisposed()) {
            return;
        }
        this.tracking = true;
        display.addFilter(SWT.MouseDown, JGDSwtPointerAnon2((JGDSwtPointerAnon2 jthis, dynamic event) {
                this.recordButton(event.button);
            }));
    }
    

    @override
    void updateCursor(bool show) {
        final Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(JGDSwtPointerAnon3((JGDSwtPointerAnon3 jthis) {
                this.updateShells(display, show);
            }));
    }
    

    void updateShells(Display display, bool show) {
        final dynamic key = 'GDSwtPointer';
        for (Shell shell in jiterate<Shell>(display.getShells())) {
            if (shell.isDisposed() || shell.getParent() != null) {
                continue;
            }
            if (show) {
                if ((shell.getData(key) is Cursor)) {
                    shell.setCursor(jJavaCast<Cursor>(shell.getData(jstr(key) + ".original")));
                }
            } else {
                if (!((shell.getData(key) is Cursor))) {
                    shell.setData(key, this.hiddenCursor(display, shell));
                }
                if (!jsame(shell.getCursor(), shell.getData(key))) {
                    shell.setData(jstr(key) + ".original", shell.getCursor());
                    shell.setCursor(jJavaCast<Cursor>(shell.getData(key)));
                }
            }
        }
    }
    

    Cursor hiddenCursor(Display display, Shell shell) {
        final ImageData image = ImageData(16, 16, 24, PaletteData.with3(0xff0000, 0xff00, 0xff));
        image.alphaData = jTagJavaArray('BYTE', List<int>.filled(256, 0));
        final Cursor hidden = Cursor.with4(display, image, 0, 0);
        shell.addListener(SWT.Dispose, JGDSwtPointerAnon4((JGDSwtPointerAnon4 jthis, dynamic event) {
                hidden.dispose();
            }));
        return hidden;
    }
}

// The Java anonymous class of Runnable: its methods call the closures of the creation site
class JGDSwtPointerAnon1 implements Runnable {
    final Function jf_run_1;

    JGDSwtPointerAnon1(this.jf_run_1);

    @override
    void run() {
        this.jf_run_1(this);
    }
}

// The Java anonymous class of Listener: its methods call the closures of the creation site
class JGDSwtPointerAnon2 implements Listener {
    final Function jf_handleEvent_1;

    JGDSwtPointerAnon2(this.jf_handleEvent_1);

    @override
    void handleEvent(dynamic event) {
        this.jf_handleEvent_1(this, event);
    }
}

// The Java anonymous class of Runnable: its methods call the closures of the creation site
class JGDSwtPointerAnon3 implements Runnable {
    final Function jf_run_1;

    JGDSwtPointerAnon3(this.jf_run_1);

    @override
    void run() {
        this.jf_run_1(this);
    }
}

// The Java anonymous class of Listener: its methods call the closures of the creation site
class JGDSwtPointerAnon4 implements Listener {
    final Function jf_handleEvent_1;

    JGDSwtPointerAnon4(this.jf_handleEvent_1);

    @override
    void handleEvent(dynamic event) {
        this.jf_handleEvent_1(this, event);
    }
}

