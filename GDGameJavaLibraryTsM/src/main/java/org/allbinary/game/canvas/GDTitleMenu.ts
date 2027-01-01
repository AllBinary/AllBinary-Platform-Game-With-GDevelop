
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState

function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Selection and hit areas for a sprite-backed GDevelop title menu. 
export class GDTitleMenu
            extends Object
         {
        

    public static readonly EMPTY: GDTitleMenu = new GDTitleMenu(false, false, [], []);

    private readonly horizontal: boolean;

    private readonly keyboard: boolean;

    private readonly names: string[];

    private readonly disabled: boolean[];

    private readonly bounds: number[];

    private selected: number= 0;

    private clicked_: string = "";

    private lastFrame: number =  -1;

    private focused: boolean= false;

    private initialized: boolean= false;

    private initialVisibility: boolean= false;

public constructor (horizontal: boolean, keyboard: boolean, names: string[], bounds: number[]){

            super();
        this.horizontal= horizontal;
    
this.keyboard= keyboard;
    
this.names= names;
    
this.disabled= new Array(names.length).fill(false);
    
this.bounds= bounds;
    
}


    public clicked(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.clicked_;
    
}


    move(step: number){




                        for (
    let i: number = 0;i < this.names.length; i++)
        {
this.selected= jr$rem((this.selected +step +this.names.length) | 0, this.names.length);
    

                        if(!this.disabled[this.selected]!)
                        
                                    {
                                    break;

                    

                                    }
                                
}

}


    enable(name: string, enabled: boolean){




                        for (
    let i: number = 0;i < this.names.length; i++)
        {

                        if((this.names[i] === name))
                        
                                    {
                                    this.disabled[i]= !enabled;
    

                        if(!enabled && this.selected == i)
                        
                                    {
                                    this.move(1);
    

                                    }
                                

                                    }
                                
}

}


    show(layer: GDGameLayer, visible: boolean){

                        if(!this.initialized)
                        
                                    {
                                    this.initialVisibility= visible;
    
this.initialized= true;
    

                                    }
                                
layer.setVisible(visible);
    
this.clicked_= "";
    
this.focused= false;
    
this.selected= 0;
    

                        if(this.disabled.length > 0 && this.disabled[0])
                        
                                    {
                                    this.move(1);
    

                                    }
                                
}


    public reset(layer: GDGameLayer){
this.lastFrame=  -1;
    




                        for (
    let i: number = 0;i < this.disabled.length; i++)
        {
this.disabled[i]= false;
    
}

this.show(layer, this.initialVisibility);
    
}


    input(state: GDInstructionState, layer: GDGameLayer): boolean{

                        if(!layer.isVisible() || this.names.length == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

                        if(this.lastFrame == state.frameIndex())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return !(this.clicked_.length === 0);
    

                                    }
                                
this.lastFrame= state.frameIndex();
    
this.clicked_= "";
    

    let hit: number = state.titleHit(layer, this.bounds)!;;
    

                        if(hit >= 0 &&  !this.disabled[hit]!)
                        
                                    {
                                    this.selected= hit;
    
this.focused= true;
    
this.clicked_= this.names[hit]!;
    

                                    }
                                
                             else 
                        if(this.keyboard)
                        
                                    {
                                    
    let next: boolean = state.justPressed((this.horizontal ? "Right" : "Down")) || state.justPressed((this.horizontal ? "d" : "s"));;
    

    let previous: boolean = state.justPressed((this.horizontal ? "Left" : "Up")) || state.justPressed((this.horizontal ? "a" : "w"));;
    

                        if(next || previous)
                        
                                    {
                                    this.move((next ? 1 :  -1));
    
this.focused= true;
    

                                    }
                                

                        if(!this.disabled[this.selected]! && (state.justPressed("Return") || state.justPressed("Space")))
                        
                                    {
                                    this.clicked_= this.names[this.selected]!;
    

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return !(this.clicked_.length === 0);
    
}


    public paint(graphics: Graphics, x: number, y: number){




                        for (
    let i: number = 0;i < this.names.length; i++)
        {

    let index: number = 2 +4 *i | 0;;
    

    let left: number = x +this.bounds[index] | 0;;
    

    let top: number = y +this.bounds[index +1] | 0;;
    

    let width: number = this.bounds[index +2]!;;
    

    let height: number = this.bounds[index +3]!;;
    

                        if(this.disabled[i])
                        
                                    {
                                    graphics.setColor(0x393939);
    




                        for (
    let row: number = 0;row < height; row= row +3 | 0)
        {
graphics.fillRect(left, (top +row | 0), width, 1);
    
}


                                    }
                                
                             else 
                        if(this.focused && i == this.selected)
                        
                                    {
                                    graphics.setColor(0xffffff);
    
graphics.drawRect((left -2 | 0), (top -2 | 0), (width +3 | 0), (height +3 | 0));
    

                                    }
                                
}

}


}

