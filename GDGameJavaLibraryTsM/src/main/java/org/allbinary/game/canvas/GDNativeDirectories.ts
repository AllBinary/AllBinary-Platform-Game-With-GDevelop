
        /* Generated Code Do Not Modify */

        


            //import { SecurityException } from '../../../../java/lang/SecurityException.js';
            const SecurityException = (globalThis.java?.lang?.SecurityException ?? class {}) as typeof globalThis.java.lang.SecurityException;
        
            import { System } from '../../../../java/lang/System.js';
        
import { File } from '../../../../java/io/File.js';
//not GWT import const File

import { IOException } from '../../../../java/io/IOException.js';
//not GWT import const IOException

import { AbFileSystem } from '../../../../org/allbinary/logic/io/file/AbFileSystem.js';
//not GWT import const AbFileSystem

import { FileSystem } from '../../../../org/allbinary/logic/io/file/FileSystem.js';
//not GWT import const FileSystem

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDDirectories } from './GDDirectories.js';
//sameFolderImports - not GWT import - same folder const GDDirectories

function jr$eq(a: any, b: any): boolean { if (a === null || a === undefined) jr$null(); if (typeof a === 'object') return typeof a.equals === 'function' ? a.equals(b) : a === b; return a === b || typeof a === 'number' && b !== null && typeof b === 'object' && typeof b.intValue === 'function' && b.intValue() === a; }
function jr$null(): never { throw new TypeError('null'); }
function jr$seqi(a: any, b: any): boolean { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
// Native host opt-in. Only single folder names under existing, trusted roots are writable. 
export class GDNativeDirectories extends GDDirectories {
        

    public static installConfigured(){

    let root: string = System.getProperty("allbinary.gd.directoryRoot", "")!;;
    

                        if((root.length === 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

 try { GDDirectories.install(new GDNativeDirectories(new File(root)));
    
 }
 catch (caught: any) {
 if (typeof IOException === 'function' && caught instanceof IOException || typeof SecurityException === 'function' && caught instanceof SecurityException) {
  const invalidRoot = caught;
  
GDDirectories.install(new GDDirectories());
    

 }
  else { throw caught; } }
 
}


                //@Throws(IOException.constructor)
            
    static existing(directory: File): File{

                        if(!directory.isAbsolute() || directory.getParentFile() == 
                                    null
                                 ||  !AbFileSystem.getInstance()!.isDirectory(directory.getPath()) ||  !jr$eq(directory, directory.getCanonicalFile()))
                        
                                    {
                                    


                            throw new IOException("Expected an existing, canonical directory");
                    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return directory;
    
}


    static validLeaf(name: string): boolean{

                        if((name.length === 0) || name.length > 255 ||  !(name === name.trim()) || name.endsWith("."))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                




                        for (
    let index: number = 0;index < name.length; index++)
        {

    let c: string = name[index]!;;
    

                        if(!/[\p{L}\p{Nd}]/u.test(c) && c != ' ' && c != '_' && c != '-' && c != '.')
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                
}


    let dot: number = name.indexOf('.')!;;
    

    let base: string = (dot < 0 ? name : name.substring(0, dot)).trim()!;;
    

                        if((base.length === 0) || jr$seqi(base, "con") || jr$seqi(base, "prn") || jr$seqi(base, "aux") || jr$seqi(base, "nul"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return base.length != 4 ||  !/\p{Nd}/u.test(base[3]) || (!base.regionMatches(true, 0, "com", 0, 3) &&  !base.regionMatches(true, 0, "lpt", 0, 3));
    
}


    private readonly desktop: File;

    private readonly documents: File;

public constructor (root: File){

            super();
        
    let approved: File = GDNativeDirectories.existing(root)!;;
    
this.desktop= GDNativeDirectories.existing(new File(approved, "Desktop"));
    
this.documents= GDNativeDirectories.existing(new File(approved, "Documents"));
    
}


    public desktopPath(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.desktop.getPath();;
    
}


    public documentsPath(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.documents.getPath();;
    
}


    public makeDirectory(path: string): boolean{

 try { 
    let parent: File;;
    

                        if(path.startsWith(this.desktopPath() +FileSystem.PathDelimiter()))
                        
                                    {
                                    parent= this.desktop;
    

                                    }
                                
                             else 
                        if(path.startsWith(this.documentsPath() +FileSystem.PathDelimiter()))
                        
                                    {
                                    parent= this.documents;
    

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                        }
                            

    let leaf: string = path.substring((parent.getPath()!.length +1 | 0))!;;
    

                        if(!GDNativeDirectories.validLeaf(leaf))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let child: File = new File(GDNativeDirectories.existing(parent), leaf);;
    

                        if(!jr$eq(child, child.getCanonicalFile()) || AbFileSystem.getInstance()!.isDirectoryOrFile(child.getPath()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return child.mkdir();;
    
 }
 catch (caught: any) {
 if (typeof IOException === 'function' && caught instanceof IOException || typeof SecurityException === 'function' && caught instanceof SecurityException) {
  const invalidDirectory = caught;
  



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

 }
  else { throw caught; } }
 
}


}

