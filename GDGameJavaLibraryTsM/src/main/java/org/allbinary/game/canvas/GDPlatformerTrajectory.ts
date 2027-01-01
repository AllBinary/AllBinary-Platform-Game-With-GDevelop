
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
export class GDPlatformerTrajectory
            extends Object
         {
        

    public static jumpY(time: number, sustain: number, speed: number, gravity: number, maxFall: number): number{

                        if(gravity <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return  -speed *time;
    

                                    }
                                

    let fallTime: number = Math.min(time, maxFall /gravity)!;;
    

    let falling: number = gravity *fallTime *fallTime /2 +maxFall *(time -fallTime);;
    

    let held: number = Math.min(time, sustain)!;;
    

    let decay: number = Math.min(time -held, speed /gravity)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return falling -speed *(held +decay) +gravity *decay *decay /2;
    
}


    public static peakTime(sustain: number, speed: number, gravity: number, maxFall: number): number{

                        if(gravity <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(speed <= Math.min(maxFall, gravity *sustain))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return speed /gravity;
    

                                    }
                                

    let peak: number = (sustain +speed /gravity) /2;;
    

                        if(peak <= maxFall /gravity)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return peak;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return sustain +(speed -maxFall) /gravity;
    
}


    public static speedForHeight(height: number, sustain: number, gravity: number, maxFall: number): number{

                        if(gravity <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let energy: number = 2 *Math.abs(height) *gravity;;
    

    let heldSpeed: number = Math.sqrt(energy)!;;
    

    let change: number = gravity *sustain;;
    

                        if(heldSpeed <= Math.min(change, maxFall))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return heldSpeed;
    

                                    }
                                

    let common: number = Math.sqrt(2 *(change *change +energy))!;;
    

                        if(common <= 2 *maxFall)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return common -change;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return maxFall -change +Math.sqrt(Math.max(0, change *change +energy -maxFall *maxFall));
    
}


    public static crossingTime(y: number, descending: boolean, sustain: number, speed: number, gravity: number, maxFall: number): number{

                        if(gravity <= 0 || maxFall <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let peak: number = GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall)!;;
    

                        if(y <= GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return peak;
    

                                    }
                                

                        if(!descending && y >= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let left: number = (descending ? peak : 0);;
    

    let right: number = (descending ? Math.max(sustain +speed /gravity, maxFall /gravity) : peak);;
    

                        if(descending)
                        
                                    {
                                    
    let terminalY: number = GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall)!;;
    

                        if(y >= terminalY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return right +(y -terminalY) /maxFall;
    

                                    }
                                

                                    }
                                




                        for (
    let i: number = 0;i < 48; i++)
        {

    let middle: number = (left +right) /2;;
    

                        if((GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y) == descending)
                        
                                    {
                                    left= middle;
    

                                    }
                                
                        else {
                            right= middle;
    

                        }
                            
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (left +right) /2;
    
}


private constructor (){

            super();
        }


}

