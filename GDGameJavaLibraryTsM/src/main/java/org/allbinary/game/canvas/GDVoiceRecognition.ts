
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // The host decides whether and how to provide speech recognition. 
export class GDVoiceRecognition
            extends Object
         {
        

    private status_: string = "";

    private error_: string = "";

    private result_: string = "";

    private success_: boolean= false;

    private failed_: boolean= false;

    public listen(language: string){
this.reject("Speech recognition unavailable");
    
}


    begin(message: string){
this.success_= false;
    
this.failed_= false;
    
this.error_= "";
    
this.result_= "";
    
this.status_= message;
    
}


    reject(message: string){
this.begin(message);
    
this.error_= message;
    
this.failed_= true;
    
}


    recognized(text: string){
this.begin("Recognized");
    
this.result_= text;
    
this.success_= true;
    
}


    success(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.success_;
    
}


    failed(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.failed_;
    
}


    status(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.status_;
    
}


    error(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.error_;
    
}


    result(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.result_;
    
}


}

