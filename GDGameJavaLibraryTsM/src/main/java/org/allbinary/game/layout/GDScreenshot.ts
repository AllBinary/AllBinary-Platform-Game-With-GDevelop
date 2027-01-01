
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            //not plain js import { UnsupportedOperationException }
            const UnsupportedOperationException = (globalThis.java?.lang?.UnsupportedOperationException ?? class extends Error { override name = 'java.lang.UnsupportedOperationException'; }) as any;
        
            import { System } from '../../../../java/lang/System.js';
        
import { File } from '../../../../java/io/File.js';
//not GWT import const File

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Capture the game's published frame through the current rendering backend. 
export class GDScreenshot
            extends Object
         {
        

    private static backend: GDScreenshot = new GDScreenshot();

    public static install(service: GDScreenshot){
GDScreenshot.backend= service;
    
}


    public static getInstance(): GDScreenshot{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDScreenshot.backend;
    
}


    public desktopPath(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new File(System.getProperty("user.home"), "Desktop").getPath();;
    
}


                //@Throws(Exception.constructor)
            
    public save(filename: string){



                            throw new UnsupportedOperationException("No screenshot backend installed");
                    
}


}

