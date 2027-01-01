// Generated Code Do Not Modify
// package org.allbinary.game.init
// import org.allbinary.game.layout.GDPointer
// import org.eclipse.swt.SWT
// import org.eclipse.swt.graphics.Cursor
// import org.eclipse.swt.graphics.ImageData
// import org.eclipse.swt.graphics.PaletteData
// import org.eclipse.swt.widgets.EclipseDisplay
// import org.eclipse.swt.widgets.Event
// import org.eclipse.swt.widgets.Listener
// import org.eclipse.swt.widgets.Shell

@global export class GDSwtPointer extends GDPointer {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtPointer";
    }
    tracking: bool = false;

    jfields_GDSwtPointer(): void {
    this.tracking = false;
    }

    jinit_GDSwtPointer_0(): GDSwtPointer {
        super.jinit_GDPointer_0();
        this.jfields_GDSwtPointer();
        return this;
    }
    

    watchButtons(): void {
        if (JThrowable.pending !== null) return;
        let display: EclipseDisplay | null = EclipseDisplay.getDefault(); if (JThrowable.pending !== null) return;
        if (display!.isDisposed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        display!.asyncExec(new GDSwtPointer_Anon_watchButtons_1().jinit_GDSwtPointer_Anon_watchButtons_1_2(display, this)); if (JThrowable.pending !== null) return;
    }
    

    track(display: EclipseDisplay | null): void {
        if (JThrowable.pending !== null) return;
        if (this.tracking || display!.isDisposed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.tracking = true;
        display!.addFilter(SWT.MouseDown, new GDSwtPointer_Anon_track_1().jinit_GDSwtPointer_Anon_track_1_1(this)); if (JThrowable.pending !== null) return;
    }
    

    updateCursor(show: bool): void {
        if (JThrowable.pending !== null) return;
        let display: EclipseDisplay | null = EclipseDisplay.getDefault(); if (JThrowable.pending !== null) return;
        if (display!.isDisposed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        display!.asyncExec(new GDSwtPointer_Anon_updateCursor_1().jinit_GDSwtPointer_Anon_updateCursor_1_3(display, show, this)); if (JThrowable.pending !== null) return;
    }
    

    updateShells(display: EclipseDisplay | null, show: bool): void {
        if (JThrowable.pending !== null) return;
        let key: string | null = JClass.ofName("GDSwtPointer")!.getName(); if (JThrowable.pending !== null) return;
        const jiterable_1 = display!.getShells(); if (JThrowable.pending !== null) return;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let shell: Shell | null = changetype<Shell | null>(jiterator_1.next());
            if (shell!.isDisposed() || shell!.getParent() != null) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            if (show) {
                if ((shell!.getData(key) instanceof Cursor)) { if (JThrowable.pending !== null) return;
                    shell!.setCursor(changetype<Cursor | null>(shell!.getData(jstr(key) + jstr(".original")))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else {
                if (!((shell!.getData(key) instanceof Cursor))) { if (JThrowable.pending !== null) return;
                    shell!.setData(key, this.hiddenCursor(display, shell)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                if (shell!.getCursor() != shell!.getData(key)) { if (JThrowable.pending !== null) return;
                    shell!.setData(jstr(key) + jstr(".original"), shell!.getCursor()); if (JThrowable.pending !== null) return;
                    shell!.setCursor(changetype<Cursor | null>(shell!.getData(key))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    hiddenCursor(display: EclipseDisplay | null, shell: Shell | null): Cursor | null {
        if (JThrowable.pending !== null) return null;
        let image: ImageData | null = new ImageData().jinit_ImageData_4(16, 16, 24, new PaletteData().jinit_PaletteData_3(0xff0000, 0xff00, 0xff)); if (JThrowable.pending !== null) return null;
        image!.alphaData = new StaticArray<i8>(256);
        let hidden: Cursor | null = new Cursor().jinit_Cursor_4(display, image, 0, 0); if (JThrowable.pending !== null) return null;
        shell!.addListener(SWT.Dispose, new GDSwtPointer_Anon_hiddenCursor_1().jinit_GDSwtPointer_Anon_hiddenCursor_1_1(hidden)); if (JThrowable.pending !== null) return null;
        return hidden;
    }
}

@global export class GDSwtPointer_Anon_watchButtons_1 extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtPointer_Anon_watchButtons_1";
    }
    display: EclipseDisplay | null = null;
    jouter: GDSwtPointer | null = null;

    jfields_GDSwtPointer_Anon_watchButtons_1(): void {
        
        
    }
        

        jinit_GDSwtPointer_Anon_watchButtons_1_2(display: EclipseDisplay | null, jouter: GDSwtPointer | null): GDSwtPointer_Anon_watchButtons_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDSwtPointer_Anon_watchButtons_1();
            this.display = display;
            this.jouter = jouter;
            return this;
        }
        

        run(): void {
            if (JThrowable.pending !== null) return;
            this.jouter!.track(this.display); if (JThrowable.pending !== null) return;
        }
}

@global export class GDSwtPointer_Anon_track_1 extends JObject implements Listener {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtPointer_Anon_track_1";
    }
    jouter: GDSwtPointer | null = null;

    jfields_GDSwtPointer_Anon_track_1(): void {
        
    }
        

        jinit_GDSwtPointer_Anon_track_1_1(jouter: GDSwtPointer | null): GDSwtPointer_Anon_track_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDSwtPointer_Anon_track_1();
            this.jouter = jouter;
            return this;
        }
        

        handleEvent(event: Event | null): void {
            if (JThrowable.pending !== null) return;
            this.jouter!.recordButton(event!.button); if (JThrowable.pending !== null) return;
        }
}

@global export class GDSwtPointer_Anon_updateCursor_1 extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtPointer_Anon_updateCursor_1";
    }
    display: EclipseDisplay | null = null;
    show: bool = false;
    jouter: GDSwtPointer | null = null;

    jfields_GDSwtPointer_Anon_updateCursor_1(): void {
        
        
        
    }
        

        jinit_GDSwtPointer_Anon_updateCursor_1_3(display: EclipseDisplay | null, show: bool, jouter: GDSwtPointer | null): GDSwtPointer_Anon_updateCursor_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDSwtPointer_Anon_updateCursor_1();
            this.display = display;
            this.show = show;
            this.jouter = jouter;
            return this;
        }
        

        run(): void {
            if (JThrowable.pending !== null) return;
            this.jouter!.updateShells(this.display, this.show); if (JThrowable.pending !== null) return;
        }
}

@global export class GDSwtPointer_Anon_hiddenCursor_1 extends JObject implements Listener {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtPointer_Anon_hiddenCursor_1";
    }
    hidden: Cursor | null = null;

    jfields_GDSwtPointer_Anon_hiddenCursor_1(): void {
        
    }
        

        jinit_GDSwtPointer_Anon_hiddenCursor_1_1(hidden: Cursor | null): GDSwtPointer_Anon_hiddenCursor_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDSwtPointer_Anon_hiddenCursor_1();
            this.hidden = hidden;
            return this;
        }
        

        handleEvent(event: Event | null): void {
            if (JThrowable.pending !== null) return;
            this.hidden!.dispose(); if (JThrowable.pending !== null) return;
        }
}

