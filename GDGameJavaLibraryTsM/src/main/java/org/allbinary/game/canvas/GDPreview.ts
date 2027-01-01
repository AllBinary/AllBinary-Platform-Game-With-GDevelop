
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
export class GDPreview
            extends Object
         {
        

    private static service: GDPreview = new GDPreview();

    public static install(service: GDPreview){
GDPreview.service= service;
    
}


    public static getInstance(): GDPreview{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDPreview.service;
    
}


    public load(path: string){
}

show(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'string') return this.show$overload2(args[0], args[1]);
   
    if (args.length === 0) return this.show$overload1();
   
   throw new TypeError('No matching overload: show'); }
  
    public show$overload1(){
}


    public show$overload2(path: string, text: string){
}


}

