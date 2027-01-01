// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.init

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDProjectEditor.dart';
import 'package:allbinary/org/allbinary/game/layout/GDWindow.dart';
import 'package:allbinary/org/eclipse/swt/SWT.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Display.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Event.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Listener.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Shell.dart';

class GDSwtWindow extends GDWindow {
    bool isWatching = false;

    // Java field initializers run after the base constructor
    void initFieldsGDSwtWindow() {
    this.isWatching = false;
    }

    GDSwtWindow() {
        this.initFieldsGDSwtWindow();
    }
    

    @override
    void watchClose() {
        final Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(JGDSwtWindowAnon1((JGDSwtWindowAnon1 jthis) {
                this.watch(display);
            }));
    }
    

    void watch(Display display) {
        if (this.isWatching || display.isDisposed()) {
            return;
        }
        this.isWatching = true;
        display.addFilter(SWT.Close, JGDSwtWindowAnon2((JGDSwtWindowAnon2 jthis, dynamic event) {
                if (!((event.widget is Shell))) {
                    return;
                }
                final Shell shell = (event.widget as Shell);
                if (shell.getParent() != null || GDProjectEditor.getInstance().mayClose()) {
                    return;
                }
                event.doit = false;
                event.type = SWT.None;
                if (shell.getMinimized()) {
                    shell.setMinimized(false);
                }
                shell.setActive();
            }));
    }
    

    @override
    void close() {
        final Display display = Display.getDefault();
        if (display.isDisposed()) {
            return;
        }
        display.asyncExec(JGDSwtWindowAnon3((JGDSwtWindowAnon3 jthis) {
                GDSwtWindow.closeShells(display);
            }));
    }
    

    static void closeShells(Display display) {
        if (display.isDisposed()) {
            return;
        }
        final List<Shell?> shells = display.getShells();
        for (int index = 0; index < shells.length; index++) {
            if (!shells[index]!.isDisposed() && shells[index]!.getParent() == null) {
                shells[index]!.dispose();
            }
        }
    }
}

// The Java anonymous class of Runnable: its methods call the closures of the creation site
class JGDSwtWindowAnon1 implements Runnable {
    final Function jf_run_1;

    JGDSwtWindowAnon1(this.jf_run_1);

    @override
    void run() {
        this.jf_run_1(this);
    }
}

// The Java anonymous class of Listener: its methods call the closures of the creation site
class JGDSwtWindowAnon2 implements Listener {
    final Function jf_handleEvent_1;

    JGDSwtWindowAnon2(this.jf_handleEvent_1);

    @override
    void handleEvent(dynamic event) {
        this.jf_handleEvent_1(this, event);
    }
}

// The Java anonymous class of Runnable: its methods call the closures of the creation site
class JGDSwtWindowAnon3 implements Runnable {
    final Function jf_run_1;

    JGDSwtWindowAnon3(this.jf_run_1);

    @override
    void run() {
        this.jf_run_1(this);
    }
}

