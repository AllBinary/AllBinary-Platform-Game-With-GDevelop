// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.io.File
// import java.io.IOException
// import org.allbinary.logic.io.file.AbFileSystem
// import org.allbinary.logic.io.file.FileSystem

// Native host opt-in. Only single folder names under existing, trusted roots are writable. 
@global export class GDNativeDirectories extends GDDirectories {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDNativeDirectories";
    }
    desktop: JFile | null = null;
    documents: JFile | null = null;

    jfields_GDNativeDirectories(): void {
    
    
    }
    

    static installConfigured(): void {
        if (JThrowable.pending !== null) return;
        let root: string | null = JSystem.getProperty("allbinary.gd.directoryRoot", ""); if (JThrowable.pending !== null) return;
        if (JString.isEmpty0(root)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        do {
            GDDirectories.install(new GDNativeDirectories().jinit_GDNativeDirectories_1(new JFile().jinit_JFile_1(root))); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let invalidRoot: JThrowable | null = changetype<JThrowable | null>(JThrowable.take());
            GDDirectories.install(new GDDirectories().jinit_GDDirectories_0()); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    jinit_GDNativeDirectories_1(root: JFile | null): GDNativeDirectories {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDDirectories_0();
        this.jfields_GDNativeDirectories();
        let approved: JFile | null = GDNativeDirectories.existing(root); if (JThrowable.pending !== null) return this;
        { const jt = GDNativeDirectories.existing(new JFile().jinit_JFile_2(approved, "Desktop")); if (JThrowable.pending !== null) return this; this.desktop = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = GDNativeDirectories.existing(new JFile().jinit_JFile_2(approved, "Documents")); if (JThrowable.pending !== null) return this; this.documents = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    static existing(directory: JFile | null): JFile | null {
        if (JThrowable.pending !== null) return null;
        if (!directory!.isAbsolute() || directory!.getParentFile() == null || !jnp(AbFileSystem.getInstance()).isDirectory(directory!.getPath()) || !JObject.jequals(directory, directory!.getCanonicalFile())) { if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JIOException().jinit_JIOException_1("Expected an existing, canonical directory")); return null; }
        } if (JThrowable.pending !== null) return null;
        return directory;
    }
    

    desktopPath(): string | null {
        if (JThrowable.pending !== null) return null;
        return this.desktop!.getPath();
    }
    

    documentsPath(): string | null {
        if (JThrowable.pending !== null) return null;
        return this.documents!.getPath();
    }
    

    static validLeaf(name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        if (JString.isEmpty0(name) || JString.length0(name) > 255 || !JString.equals1(name, JString.trim0(name)) || JString.endsWith1(name, ".")) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        for (let index: i32 = 0; (index < JString.length0(name)) && JThrowable.pending === null; index++) {
            let c: u16 = JString.charAt1(name, index); if (JThrowable.pending !== null) return false;
            if (!JCharacter.isLetterOrDigit(c) && c != (<u16>0x20) && c != (<u16>0x5F) && c != (<u16>0x2D) && c != (<u16>0x2E)) { if (JThrowable.pending !== null) return false;
                return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let dot: i32 = JString.indexOf1(name, (<u16>0x2E)); if (JThrowable.pending !== null) return false;
        let base: string | null = jnp(((dot < 0 ? name : JString.substring2(name, 0, dot)))).trim(); if (JThrowable.pending !== null) return false;
        if (JString.isEmpty0(base) || JString.equalsIgnoreCase1(base, "con") || JString.equalsIgnoreCase1(base, "prn") || JString.equalsIgnoreCase1(base, "aux") || JString.equalsIgnoreCase1(base, "nul")) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        return JString.length0(base) != 4 || !JCharacter.isDigit(JString.charAt1(base, 3)) || (!JString.regionMatches5(base, true, 0, "com", 0, 3) && !JString.regionMatches5(base, true, 0, "lpt", 0, 3));
    }
    

    makeDirectory(path: string | null): bool {
        if (JThrowable.pending !== null) return false;
        do {
            let parent: JFile | null = null;
            if (JString.startsWith1(path, this.desktopPath() + FileSystem.PathDelimiter())) { if (JThrowable.pending !== null) break;
                parent = this.desktop;
            } else { if (JThrowable.pending !== null) break; if (JString.startsWith1(path, this.documentsPath() + FileSystem.PathDelimiter())) { if (JThrowable.pending !== null) break;
                parent = this.documents;
            } else { if (JThrowable.pending !== null) break;
                return false;
            } } if (JThrowable.pending !== null) break;
            let leaf: string | null = JString.substring1(path, JString.length0(jsnp(parent!.getPath())) + 1); if (JThrowable.pending !== null) break;
            if (!GDNativeDirectories.validLeaf(leaf)) { if (JThrowable.pending !== null) break;
                return false;
            } if (JThrowable.pending !== null) break;
            let child: JFile | null = new JFile().jinit_JFile_2(GDNativeDirectories.existing(parent), leaf); if (JThrowable.pending !== null) break;
            if (!JObject.jequals(child, child!.getCanonicalFile()) || jnp(AbFileSystem.getInstance()).isDirectoryOrFile(child!.getPath())) { if (JThrowable.pending !== null) break;
                return false;
            } if (JThrowable.pending !== null) break;
            { const jrv = child!.mkdir(); if (JThrowable.pending !== null) break; return jrv; }
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let invalidDirectory: JThrowable | null = changetype<JThrowable | null>(JThrowable.take());
            return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
}

