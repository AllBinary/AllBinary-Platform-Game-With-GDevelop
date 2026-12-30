// Generated Code Do Not Modify
// package org.allbinary.game.init
// import java.nio.file.Files
// import java.nio.file.Path
// import java.nio.file.Paths
// import org.allbinary.game.layout.GDScreenshot
// import org.eclipse.swt.SWT
// import org.eclipse.swt.graphics.ImageData
// import org.eclipse.swt.graphics.ImageLoader
// import org.eclipse.swt.widgets.EclipseDisplay
// import org.microemu.device.DeviceFactory
// import org.microemu.device.swt.SwtDeviceDisplay
// import org.microemu.device.swt.SwtMutableImage

@global export class GDSwtScreenshot extends GDScreenshot {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtScreenshot";
    }

    jinit_GDSwtScreenshot_0(): GDSwtScreenshot {
        super.jinit_GDScreenshot_0();
        return this;
    }
    

    save(filename: string | null): void {
        if (JThrowable.pending !== null) return;
        let target: Path | null = jnp(jnp(Paths.get(filename)).toAbsolutePath()).normalize(); if (JThrowable.pending !== null) return;
        let display: EclipseDisplay | null = EclipseDisplay.getDefault(); if (JThrowable.pending !== null) return;
        let loader: ImageLoader | null = new ImageLoader().jinit_ImageLoader_0(); if (JThrowable.pending !== null) return;
        display!.syncExec(new GDSwtScreenshot_Anon_save_1().jinit_GDSwtScreenshot_Anon_save_1_1(loader)); if (JThrowable.pending !== null) return;
        Files.createDirectories(target!.getParent()); if (JThrowable.pending !== null) return;
        loader!.save(JObject.jtoString(target), SWT.IMAGE_PNG); if (JThrowable.pending !== null) return;
    }
}

@global export class GDSwtScreenshot_Anon_save_1 extends JObject implements JRunnable {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtScreenshot_Anon_save_1";
    }
    loader: ImageLoader | null = null;

    jfields_GDSwtScreenshot_Anon_save_1(): void {
        
    }
        

        jinit_GDSwtScreenshot_Anon_save_1_1(loader: ImageLoader | null): GDSwtScreenshot_Anon_save_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_GDSwtScreenshot_Anon_save_1();
            this.loader = loader;
            return this;
        }
        

        run(): void {
            if (JThrowable.pending !== null) return;
            let device: SwtDeviceDisplay | null = changetype<SwtDeviceDisplay | null>(jnp<Device | null>(DeviceFactory.getDevice()).getDeviceDisplay()); if (JThrowable.pending !== null) return;
            let frame: SwtMutableImage | null = device!.getDisplayImage(); if (JThrowable.pending !== null) return;
            if (frame == null || frame!.image!.isDisposed()) { if (JThrowable.pending !== null) return;
                { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1("No game frame available")); return; }
            } if (JThrowable.pending !== null) return;
            { const jo = this.loader; const jt = StaticArray.fromArray<ImageData | null>([frame!.image!.getImageData()]); if (JThrowable.pending !== null) return; jo!.data = jt; }; if (JThrowable.pending !== null) return;
        }
}

