/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { GDProjectEditor } from '../../../../org/allbinary/game/canvas/GDProjectEditor.js';
//not GWT import const GDProjectEditor
import { GDWindow } from '../../../../org/allbinary/game/layout/GDWindow.js';
//not GWT import const GDWindow
import { SWT } from '../../../../org/eclipse/swt/SWT.js';
//not GWT import const SWT
import { Display } from '../../../../org/eclipse/swt/widgets/Display.js';
//not GWT import const Listener
import { Shell } from '../../../../org/eclipse/swt/widgets/Shell.js';
//not GWT import const Shell
//Current folder imports from return types, extended types, and scope (deduplicated)
export class GDSwtWindow extends GDWindow {
    constructor() {
        super(...arguments);
        this.isWatching = false;
    }
    static closeShells(display) {
        if (display.isDisposed()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        let shells = display.getShells();
        ;
        for (let index = 0; index < shells.length; index++) {
            if (!shells[index].isDisposed() && shells[index].getParent() ==
                null) {
                shells[index].dispose();
            }
        }
    }
    watchClose() {
        let display = Display.getDefault();
        ;
        if (display.isDisposed()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        display.asyncExec(((outer$GDSwtWindow) => new class extends Object {
            run() {
                outer$GDSwtWindow.watch(display);
            }
        }())(this));
    }
    watch(display) {
        if (this.isWatching || display.isDisposed()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        this.isWatching = true;
        display.addFilter(SWT.Close, new class extends Object {
            handleEvent(event) {
                if (!(event.widget instanceof Shell)) {
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                let shell = event.widget;
                ;
                if (shell.getParent() !=
                    null
                    || GDProjectEditor.getInstance().mayClose()) {
                    //if statement needs to be on the same line and ternary does not work the same way.
                    return;
                }
                event.doit = false;
                event.type = SWT.None;
                if (shell.getMinimized()) {
                    shell.setMinimized(false);
                }
                shell.setActive();
            }
        }());
    }
    close() {
        let display = Display.getDefault();
        ;
        if (display.isDisposed()) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return;
        }
        display.asyncExec(new class extends Object {
            run() {
                GDSwtWindow.closeShells(display);
            }
        }());
    }
}
