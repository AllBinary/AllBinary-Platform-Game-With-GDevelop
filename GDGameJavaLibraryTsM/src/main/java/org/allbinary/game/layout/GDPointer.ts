
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
export class GDPointer
            extends Object
         {
        

    private static instance: GDPointer = new GDPointer();

    public static getInstance(): GDPointer{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDPointer.instance;
    
}


    public static install(pointer: GDPointer){
GDPointer.instance= pointer;
    
}


    private visible: boolean = true;

    private latestButton_: number = 1;

    private rightPresses_: number= 0;

    public watchButtons(){
}


    recordButton(button: number){

                        if(button == 3)
                        
                                    {
                                    this.rightPresses_= this.rightPresses_ +1 | 0;
    

                                    }
                                
this.latestButton_= button;
    
}


    public rightPresses(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.rightPresses_;
    
}


    public latestButton(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.latestButton_;
    
}


    public setVisible(show: boolean){

                        if(this.visible != show)
                        
                                    {
                                    this.visible= show;
    
this.updateCursor(show);
    

                                    }
                                
}


    updateCursor(show: boolean){
}


}

