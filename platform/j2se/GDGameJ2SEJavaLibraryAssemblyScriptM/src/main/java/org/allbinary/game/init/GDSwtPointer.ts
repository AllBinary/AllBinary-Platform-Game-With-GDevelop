// Generated Code Do Not Modify
// package org.allbinary.game.init
// import org.allbinary.game.layout.GDPointer
// import org.eclipse.swt.SWT
// import org.eclipse.swt.graphics.Cursor
// import org.eclipse.swt.graphics.ImageData
// import org.eclipse.swt.graphics.PaletteData
// import org.eclipse.swt.widgets.EclipseDisplay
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
        display!.asyncExec(/* Otherwise - expression - LambdaExpr */ JavaCodeNotConvertedToAssemblyScript); if (JThrowable.pending !== null) return;
    }
    

    updateCursor(show: bool): void {
        if (JThrowable.pending !== null) return;
        let display: EclipseDisplay | null = EclipseDisplay.getDefault(); if (JThrowable.pending !== null) return;
        if (display!.isDisposed()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        display!.asyncExec(/* Otherwise - expression - LambdaExpr */ JavaCodeNotConvertedToAssemblyScript); if (JThrowable.pending !== null) return;
    }
}

