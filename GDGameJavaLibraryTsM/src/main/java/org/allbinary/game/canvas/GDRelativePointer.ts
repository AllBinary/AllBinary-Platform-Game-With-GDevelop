
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
import { GPoint } from '../../../../org/allbinary/graphics/GPoint.js';
//not GWT import const GPoint

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
export class GDRelativePointer
            extends Object
         {
        

    private static readonly DEFAULT_TOUCH_SPEED: number = 2;

    private active_: boolean= false;

    private contact: boolean= false;

    private releaseWithContact: boolean= false;

    private contactId: number= 0;

    private x: number= 0;

    private y: number= 0;

    private sampled: boolean= false;

    dx: number= 0.0;

    dy: number= 0.0;

    touchSpeed: number = GDRelativePointer.DEFAULT_TOUCH_SPEED;

    active(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.active_;
    
}


    request(mouseX: number, mouseY: number){

                        if(this.active_)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.active_= true;
    
this.releaseWithContact= this.contact;
    

                        if(!this.contact)
                        
                                    {
                                    this.x= mouseX;
    
this.y= mouseY;
    

                                    }
                                
this.sampled= true;
    
this.dx= 0;
    
this.dy= 0;
    
}


    exit(){
this.active_= false;
    
this.releaseWithContact= false;
    
this.dx= 0;
    
this.dy= 0;
    
}


    reset(){
this.exit();
    
this.contact= false;
    
this.sampled= false;
    
this.touchSpeed= GDRelativePointer.DEFAULT_TOUCH_SPEED;
    
}


    pressed(id: number, point: GPoint){

                        if(this.contact && this.contactId != id)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.contact= true;
    
this.contactId= id;
    
this.x= point.getX();
    
this.y= point.getY();
    
this.sampled= true;
    
}


    moved(id: number, point: GPoint, ended: boolean){

                        if(!this.contact || id != this.contactId)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.active_)
                        
                                    {
                                    this.dx += (point.getX() -this.x | 0) *this.touchSpeed;
    
this.dy += (point.getY() -this.y | 0) *this.touchSpeed;
    

                                    }
                                
this.x= point.getX();
    
this.y= point.getY();
    
this.sampled= true;
    

                        if(ended)
                        
                                    {
                                    this.contact= false;
    

                        if(this.releaseWithContact)
                        
                                    {
                                    this.exit();
    

                                    }
                                

                                    }
                                
}


    hover(mouseX: number, mouseY: number){

                        if(!this.active_ || this.contact || this.sampled)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.dx += mouseX -this.x | 0;
    
this.dy += mouseY -this.y | 0;
    
this.x= mouseX;
    
this.y= mouseY;
    
this.sampled= true;
    
}


    finishFrame(){
this.sampled= false;
    
this.dx= 0;
    
this.dy= 0;
    
}


}

