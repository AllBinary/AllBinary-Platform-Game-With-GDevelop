
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//not GWT import const Font

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
import { GDSettingsDialog } from './GDSettingsDialog.js';
//sameFolderImports - not GWT import - same folder const GDSettingsDialog

function jr$div(a: number, b: number): number { if (b === 0) jr$zero(); return a / b | 0; }
const jr$imul = globalThis.Math.imul;
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Score and retry controls for the GameOverDialog extension. 
export class GDGameOverDialog
            extends Object
         {
        

    public static readonly EMPTY: GDGameOverDialog = new GDGameOverDialog("", "", "", 0, []);

    private readonly header: string;

    private readonly highScore: string;

    private readonly retry: string;

    private readonly maximum: number;

    private readonly bounds: number[];

    private ready: boolean= false;

    private scoreLabel: string = "";

    private challenge: string = "";

public constructor (header: string, highScore: string, retry: string, maximum: number, bounds: number[]){

            super();
        this.header= header;
    
this.highScore= highScore;
    
this.retry= retry;
    
this.maximum= maximum;
    
this.bounds= bounds;
    
}


    public reset(){
this.ready= false;
    
}


    setScore(score: number){
this.scoreLabel= "You got " +score +" points!";
    
this.challenge= (score < this.maximum ? "Can you get " +this.maximum +" points?" : this.highScore);
    
this.ready= true;
    
}


    retryClicked(state: GDInstructionState, layer: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.ready && layer.isVisible() && state.titleHit(layer, this.bounds) == 0;
    
}


    public paint(graphics: Graphics, x: number, y: number, width: number, height: number){

                        if(!this.ready || width <= 0 || height <= 0 || this.bounds[0] <= 0 || this.bounds[1] <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let font: Font = graphics.getFont()!;;
    

    let color: number = graphics.getColor()!;;
    

 try { 
    let center: number = x +(width /2 | 0) | 0;;
    
GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b);
    
graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, (height /11 | 0))));
    
GDSettingsDialog.center(graphics, this.header, center, (y +(height /4 | 0) | 0));
    
graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, (height /16 | 0))));
    
GDSettingsDialog.center(graphics, this.scoreLabel, center, (y +((height *2 | 0) /5 | 0) | 0));
    
GDSettingsDialog.center(graphics, this.challenge, center, (y +((height *3 | 0) /5 | 0) | 0));
    

    let left: number = x +jr$div(jr$imul(this.bounds[2], width), this.bounds[0]) | 0;;
    

    let top: number = y +jr$div(jr$imul(this.bounds[3], height), this.bounds[1]) | 0;;
    

    let w: number = jr$div(jr$imul(this.bounds[4], width), this.bounds[0]);;
    

    let h: number = jr$div(jr$imul(this.bounds[5], height), this.bounds[1]);;
    
GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2);
    
GDSettingsDialog.center(graphics, this.retry, (left +(w /2 | 0) | 0), (top +(h /2 | 0) | 0));
    
 }
 finally { graphics.setFont(font);
    
graphics.setColor(color);
    
 }
}


}

