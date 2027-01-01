// Generated Code Do Not Modify
// package org.allbinary.game.init
// import org.allbinary.game.canvas.GDProjectEditor
// import org.allbinary.game.layout.GDWindow
// import org.eclipse.swt.SWT
// import org.eclipse.swt.widgets.EclipseDisplay
// import org.eclipse.swt.widgets.Event
// import org.eclipse.swt.widgets.Listener
// import org.eclipse.swt.widgets.Shell

@global export class GDSwtWindow extends GDWindow {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtWindow";
    }
    isWatching: bool = false;

    jfields_GDSwtWindow(): void {
    this.isWatching = false;
    }

    jinit_GDSwtWindow_0(): GDSwtWindow {
        super.jinit_GDWindow_0();
        this.jfields_GDSwtWindow();
        return this;
    }
    

    watchClose(): void {
        if (JThrowable.pending !== null) return;
        let display: EclipseDisplay | null = EclipseDisplay.getDefault(); if (JThrowable.pending !== null) return;
        if (display!.isDisposed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        display!.asyncExec(new GDSwtWindow_Anon_watchClose_1().jinit_GDSwtWindow_Anon_watchClose_1_2(display, this)); if (JThrowable.pending !== null) return;
    }
    

    watch(display: EclipseDisplay | null): void {
        if (JThrowable.pending !== null) return;
        if (this.isWatching || display!.isDisposed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.isWatching = true;
        display!.addFilter(SWT.Close, new GDSwtWindow_Anon_watch_1().jinit_GDSwtWindow_Anon_watch_1_0()); if (JThrowable.pending !== null) return;
    }
    

    close(): void {
        if (JThrowable.pending !== null) return;
        let display: EclipseDisplay | null = EclipseDisplay.getDefault(); if (JThrowable.pending !== null) return;
        if (display!.isDisposed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        display!.asyncExec(new GDSwtWindow_Anon_close_1().jinit_GDSwtWindow_Anon_close_1_1(display)); if (JThrowable.pending !== null) return;
    }
    

    static closeShells(display: EclipseDisplay | null): void {
        if (JThrowable.pending !== null) return;
        if (display!.isDisposed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let shells: StaticArray<Shell | null> | null = display!.getShells(); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < shells!.length; index++) {
            if (!jnp(JArrays.get(shells, index)).isDisposed() && jnp(JArrays.get(shells, index)).getParent() == null) { if (JThrowable.pending !== null) return;
                jnp(JArrays.get(shells, index)).dispose(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

@global export class GDSwtWindow_Anon_watchClose_1 extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtWindow_Anon_watchClose_1";
    }
    display: EclipseDisplay | null = null;
    jouter: GDSwtWindow | null = null;

    jfields_GDSwtWindow_Anon_watchClose_1(): void {
        
        
    }
        

        jinit_GDSwtWindow_Anon_watchClose_1_2(display: EclipseDisplay | null, jouter: GDSwtWindow | null): GDSwtWindow_Anon_watchClose_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDSwtWindow_Anon_watchClose_1();
            this.display = display;
            this.jouter = jouter;
            return this;
        }
        

        run(): void {
            if (JThrowable.pending !== null) return;
            this.jouter!.watch(this.display); if (JThrowable.pending !== null) return;
        }
}

@global export class GDSwtWindow_Anon_watch_1 extends JObject implements Listener {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtWindow_Anon_watch_1";
    }
        

        jinit_GDSwtWindow_Anon_watch_1_0(): GDSwtWindow_Anon_watch_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            return this;
        }
        

        handleEvent(event: Event | null): void {
            if (JThrowable.pending !== null) return;
            if (!((event!.widget instanceof Shell))) {
                return;
            }
            let shell: Shell | null = changetype<Shell | null>(event!.widget);
            if (shell!.getParent() != null || jnp<GDProjectEditor | null>(GDProjectEditor.getInstance()).mayClose()) { if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            event!.doit = false;
            event!.type = SWT.None;
            if (shell!.getMinimized()) { if (JThrowable.pending !== null) return;
                shell!.setMinimized(false); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            shell!.setActive(); if (JThrowable.pending !== null) return;
        }
}

@global export class GDSwtWindow_Anon_close_1 extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtWindow_Anon_close_1";
    }
    display: EclipseDisplay | null = null;

    jfields_GDSwtWindow_Anon_close_1(): void {
        
    }
        

        jinit_GDSwtWindow_Anon_close_1_1(display: EclipseDisplay | null): GDSwtWindow_Anon_close_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDSwtWindow_Anon_close_1();
            this.display = display;
            return this;
        }
        

        run(): void {
            if (JThrowable.pending !== null) return;
            GDSwtWindow.closeShells(this.display); if (JThrowable.pending !== null) return;
        }
}

