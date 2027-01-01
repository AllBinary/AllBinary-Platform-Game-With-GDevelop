
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//not GWT import const Font

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDWorldImage } from '../../../../org/allbinary/game/layer/GDWorldImage.js';
//not GWT import const GDWorldImage

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
//import { Control } from './Control.js';
//sameFolderImports - not GWT import - same folder const Control

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$nfe(a: any): never { const e: any = new Error(a === null || a === undefined ? 'Cannot parse null string' : a === '' ? 'empty String' : 'For input string: "' + a + '"'); e.name = 'java.lang.NumberFormatException'; throw e; }
function jr$null(): never { throw new TypeError('null'); }
function jr$pd(a: any): number { if (a === null || a === undefined) jr$null(); const m = /^([+-]?(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)[fFdD]?$/.exec(a.trim()); if (m) return Number(m[1]); const b = a.trim(); return /^[+-]?NaN$/.test(b) ? NaN : /^[+-]?Infinity$/.test(b) ? Number(b) : jr$nfe(b); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
// Passive GamepadTester row. Only the local input adapter updates controller state. 
export class GDGamepadTester
            extends Object
         {
        

//inner= member=true isStatic=static
static Control = class Control
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly name: string;

    readonly frame: string;

    readonly button: string;

    readonly x: number;

    readonly y: number;

    readonly image: GDWorldImage;

 constructor (state: GDInstructionState, spec: string[]){

            super();
        this.name= spec[0]!;
    
this.frame= spec[1]!;
    
this.image= state.worldImage(spec[2]!)[0]!;
    
this.x= jr$d2i(jr$pd(spec[3]!));
    
this.y= jr$d2i(jr$pd(spec[4]!));
    

                        if(this.name.endsWith("_Button"))
                        
                                    {
                                    this.button= this.name.substring(0, (this.name.length -7 | 0));
    

                                    }
                                
                             else 
                        if(("LeftTrigger" === this.name))
                        
                                    {
                                    this.button= "LT";
    

                                    }
                                
                             else 
                        if(("RightTrigger" === this.name))
                        
                                    {
                                    this.button= "RT";
    

                                    }
                                
                        else {
                            this.button= this.name;
    

                        }
                            
}


}
    public static readonly NONE: GDGamepadTester[] = [];

    private static readonly CELL: number = 100;

    private static readonly MARKER: number = 16;

    private static readonly TRAVEL: number = 34;

    private static readonly WHITE: number = 0xffffff;

    private readonly state: GDInstructionState;

    private readonly controls: ArrayList<Control> = new ArrayList();

    private readonly sceneWidth: number;

    private readonly sceneHeight: number;

    private readonly width: number;

    private readonly height: number;

    readonly player: number;

 constructor (state: GDInstructionState, player: number, specs: string[][], width: number, height: number, sceneWidth: number, sceneHeight: number){

            super();
        this.state= state;
    
this.player= player;
    
this.width= width;
    
this.height= height;
    
this.sceneWidth= sceneWidth;
    
this.sceneHeight= sceneHeight;
    

                        for (const spec of specs)
        {

                        if(spec.length == 5 &&  !(spec[2].length === 0))
                        
                                    {
                                    this.controls.add(new GDGamepadTester.Control(state, spec));
    

                                    }
                                
}

}


    connected(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return !(this.state.gamepadType(this.player).length === 0);
    
}


    direction(): string{

                        if(this.state.buttonHeld(this.player, "Right"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "Right";
    

                                    }
                                

                        if(this.state.buttonHeld(this.player, "Left"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "Left";
    

                                    }
                                

                        if(this.state.buttonHeld(this.player, "Down"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "Down";
    

                                    }
                                

                        if(this.state.buttonHeld(this.player, "Up"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "Up";
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "Default";
    
}


    offset(right: boolean, vertical: boolean): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.round(jr$fround(GDGamepadTester.TRAVEL *this.state.axisValue(this.player, (right ? "Right" : "Left"), (vertical ? "Vertical" : "Horizontal"))));;
    
}


    draw(graphics: Graphics, control: Control, left: number, top: number, scale: number, alpha: number, direction: string){

                        if(("Dpad" === control.name) &&  !(direction === control.frame))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let down: boolean = this.state.buttonHeld(this.player, control.button)!;;
    

    let x: number = control.x;;
    

    let y: number = control.y;;
    

    let w: number = GDGamepadTester.CELL;;
    

    let h: number = GDGamepadTester.CELL;;
    

                        if(("Cursor" === control.frame))
                        
                                    {
                                    
    let right: boolean = ("RightStick" === control.name)!;;
    
w= GDGamepadTester.MARKER;
    
h= GDGamepadTester.MARKER;
    
x= x +(((GDGamepadTester.CELL -w | 0) /2 | 0) +this.offset(right, false)) | 0;
    
y= y +(((GDGamepadTester.CELL -h | 0) /2 | 0) +this.offset(right, true)) | 0;
    

                                    }
                                
                             else 
                        if(("Bar" === control.frame))
                        
                                    {
                                    
                        if(!down)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
x= x +14 | 0;
    
y= y +90 | 0;
    
w= 72;
    
h= 6;
    

                                    }
                                

    let screenX: number = left +jr$l2i(jr$d2l(Math.round(x *scale))) | 0;;
    

    let screenY: number = top +jr$l2i(jr$d2l(Math.round(y *scale))) | 0;;
    

    let screenW: number = jr$l2i(jr$d2l(Math.round(w *scale)));;
    

    let screenH: number = jr$l2i(jr$d2l(Math.round(h *scale)));;
    

                        if(down &&  !("Bar" === control.frame))
                        
                                    {
                                    graphics.setColor(-541357);
    
graphics.fillRect(screenX, screenY, screenW, screenH);
    

                                    }
                                

                        if(alpha == 255 && screenW == control.image.getSource()!.getWidth() && screenH == control.image.getSource()!.getHeight())
                        
                                    {
                                    graphics.drawImage(control.image.getSource(), screenX, screenY, Graphics.LEFT | Graphics.TOP);
    

                                    }
                                
                        else {
                            control.image.draw$overload2(graphics, screenX, screenY, 0, screenW, screenH, alpha<<24 | GDGamepadTester.WHITE);
    

                        }
                            
}


    public paint(graphics: Graphics, layer: GDGameLayer, x: number, y: number){

    let alpha: number = jr$d2i(layer.gdObject!.opacity);;
    

                        if(alpha <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let availableWidth: number = graphics.getClipWidth()!;;
    

    let availableHeight: number = graphics.getClipHeight()!;;
    

    let scale: number = (this.sceneWidth > 0 && this.sceneHeight > 0 && availableWidth > 0 && availableHeight > 0 ? Math.min(1.0, Math.min(availableWidth /this.sceneWidth, availableHeight /this.sceneHeight)) : 1);;
    

    let left: number = jr$l2i(jr$d2l(Math.round(x *scale)));;
    

    let top: number = jr$l2i(jr$d2l(Math.round(y *scale)));;
    

    let oldColor: number = graphics.getColor()!;;
    

    let oldFont: Font = graphics.getFont()!;;
    

 try { 
    let online: boolean = this.connected()!;;
    
graphics.setColor((online ? -12566464 : -14079703));
    
graphics.fillRect(left, top, jr$l2i(jr$d2l(Math.round(this.width *scale))), jr$l2i(jr$d2l(Math.round(this.height *scale))));
    

    let direction: string = this.direction()!;;
    

                        for (const control of this.controls)
        {
this.draw(graphics, control, left, top, scale, alpha, direction);
    
}


    let center: number = left +jr$l2i(jr$d2l(Math.round(65 *scale))) | 0;;
    
graphics.setColor((online ? -1776412 : -6776680));
    
graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(12, jr$d2i(46 *scale))));
    
graphics.drawString("P" +this.player, center, (top +jr$d2i(53 *scale) | 0), Graphics.HCENTER | Graphics.TOP);
    
graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(9, jr$d2i(16 *scale))));
    
graphics.drawString((online ? "Connected" : "Disconnected"), center, (top +jr$d2i(123 *scale) | 0), Graphics.HCENTER | Graphics.TOP);
    
 }
 finally { graphics.setFont(oldFont);
    
graphics.setColor(oldColor);
    
 }
}


}

