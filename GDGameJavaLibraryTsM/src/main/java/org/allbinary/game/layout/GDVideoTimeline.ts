
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Playback clock for an imported silent clip with equally sized strips of video frames. 
export class GDVideoTimeline
            extends Object
         {
        

    public static readonly EMPTY: GDVideoTimeline = new GDVideoTimeline(0, 1, 1, false, 0);

    private readonly frames: number;

    private readonly stripSize: number;

    private readonly rate: number;

    private time_: number= 0.0;

    private playing_: boolean= false;

    private loop_: boolean= false;

    private muted_: boolean= false;

    private toggleHeld: boolean= false;

    private playingAtToggle: boolean= false;

    private volume_: number= 0.0;

public constructor (frames: number, stripSize: number, rate: number, loop: boolean, volume: number){

            super();
        
                        if(frames < 0 || stripSize < 1 ||  !(rate > 0))
                        
                                    {
                                    


                            throw new IllegalArgumentException("Invalid video dimensions");
                    

                                    }
                                
this.frames= frames;
    
this.stripSize= stripSize;
    
this.rate= rate;
    
this.loop_= loop;
    
this.volume_= Math.max(0, Math.min(100, volume));
    
}


    public toggleRequested(down: boolean): boolean{

    let edge: boolean = down &&  !this.toggleHeld && this.frames > 0;;
    

                        if(edge)
                        
                                    {
                                    this.playingAtToggle= this.playing_;
    

                                    }
                                
this.toggleHeld= down && this.frames > 0;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return edge;
    
}


    public play(){

                        if(this.frames == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.time_ >= this.duration())
                        
                                    {
                                    this.time_= 0;
    

                                    }
                                
this.playing_= true;
    
}


    public pause(){
this.playing_= false;
    
}


    public playing(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.playing_;
    
}


    public wasPlaying(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.playingAtToggle;
    
}


    public looping(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.loop_;
    
}


    public muted(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.muted_;
    
}


    public loop(enabled: boolean){

                        if(this.frames > 0)
                        
                                    {
                                    this.loop_= enabled;
    

                                    }
                                
}


    public mute(enabled: boolean){

                        if(this.frames > 0)
                        
                                    {
                                    this.muted_= enabled;
    

                                    }
                                
}

volume(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number') return this.volume$overload1(args[0]);
   
    if (args.length === 0) return this.volume$overload2();
   
   throw new TypeError('No matching overload: volume'); }
  
    public volume$overload1(value: number){

                        if(this.frames > 0)
                        
                                    {
                                    this.volume_= Math.max(0, Math.min(100, value));
    

                                    }
                                
}


    public volume$overload2(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.volume_;
    
}


    public duration(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.frames /this.rate;
    
}


    public time(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.time_;
    
}


    public seek(seconds: number){

                        if(this.frames > 0 &&  !Number.isNaN(seconds))
                        
                                    {
                                    this.time_= Math.max(0, Math.min(this.duration(), seconds));
    

                                    }
                                
}


    public advance(milliseconds: number){

                        if(!this.playing_ || milliseconds <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.time_ += Number(milliseconds) *0.001;
    

                        if(this.time_ >= this.duration())
                        
                                    {
                                    
                        if(this.loop_)
                        
                                    {
                                    this.time_ %= this.duration();
    

                                    }
                                
                        else {
                            this.time_= this.duration();
    
this.playing_= false;
    

                        }
                            

                                    }
                                
}


    frame(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max(0, Math.min((this.frames -1 | 0), jr$d2i(this.time_ *this.rate)));;
    
}


    public strip(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$div(this.frame(), this.stripSize);
    
}


    public offset(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$rem(this.frame(), this.stripSize);
    
}


}

