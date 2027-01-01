
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//not GWT import const Font

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
//import { Line } from './Line.js';
//sameFolderImports - not GWT import - same folder const Line
import { GDSettingsDialog } from './GDSettingsDialog.js';
//sameFolderImports - not GWT import - same folder const GDSettingsDialog

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
const jr$imul = globalThis.Math.imul;
function jr$int(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.intValue(); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a - b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) - jr$big(b)); }
function jr$null(): never { throw new TypeError('null'); }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Local queued dialogue and choices. The event sheet owns the results of each choice. 
export class GDDialogueBox
            extends Object
         {
        

//inner= member=true isStatic=static
static Line = class Line
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly speaker: string;

    private readonly body: string;

    private readonly portrait: string;

 constructor (speaker: string, body: string, portrait: string){

            super();
        this.speaker= speaker;
    
this.body= body;
    
this.portrait= portrait;
    
}


}
    public static readonly EMPTY: GDDialogueBox = new GDDialogueBox(0, false, false, false, false, false, false, false, "", 0, []);

    private static readonly WIDTH: number = 0;

    private static readonly HEIGHT: number = 1;

    private static readonly BODY_LEFT: number = 2;

    private static readonly BODY_TOP: number = 3;

    private static readonly BODY_WIDTH: number = 4;

    private static readonly FULL_LEFT: number = 5;

    private static readonly BUTTON_WIDTH: number = 6;

    private static readonly BUTTON_HEIGHT: number = 7;

    private static readonly SIDE_MARGIN: number = 8;

    private static readonly MINIMUM_WIDTH: number = 9;

    private static readonly GAP: number = 10;

    private readonly lines: ArrayList<Line> = new ArrayList();

    private readonly ids: ArrayList<string> = new ArrayList();

    private readonly labels: ArrayList<string> = new ArrayList();

    private readonly starts: ArrayList<Integer> = new ArrayList();

    private readonly ends: ArrayList<Integer> = new ArrayList();

    private readonly initialSpeed: number;

    private readonly openOnAdd: boolean;

    private readonly anywhere: boolean;

    private readonly initialPause: boolean;

    private readonly escape: boolean;

    private readonly initialPortrait: boolean;

    private readonly closeAtEnd: boolean;

    private readonly controls: boolean;

    private readonly widthMode: string;

    private readonly spacing: number;

    private readonly style: number[];

    private bounds: number[] = [];

    private current: number= 0;

    private focused: number= 0;

    private speed: number= 0.0;

    private revealed: number= 0.0;

    private priorScale: number = 1;

    private open_: boolean= false;

    private pause: boolean= false;

    private portrait_: boolean= false;

    private pendingClose: boolean= false;

    private layoutDirty: boolean= false;

    private picked_: string = "";

    private inputFrame: number =  -1;

    private openedFrame: number =  -1;

    private pickedFrame: number =  -1;

    private advancedFrame: number =  -1;

    private typedFrame: number =  -1;

    private finishedFrame: number =  -1;

public constructor (speed: number, openOnAdd: boolean, anywhere: boolean, pause: boolean, escape: boolean, portrait: boolean, closeAtEnd: boolean, controls: boolean, widthMode: string, spacing: number, style: number[]){

            super();
        this.initialSpeed= speed;
    
this.openOnAdd= openOnAdd;
    
this.anywhere= anywhere;
    
this.initialPause= pause;
    
this.escape= escape;
    
this.initialPortrait= portrait;
    
this.closeAtEnd= closeAtEnd;
    
this.controls= controls;
    
this.widthMode= widthMode;
    
this.spacing= spacing;
    
this.style= style;
    
this.reset();
    
}


    public reset(){
this.clear();
    
this.open_= false;
    
this.pause= this.initialPause;
    
this.portrait_= this.initialPortrait;
    
this.speed= this.initialSpeed;
    
this.inputFrame=  -1;
    
this.openedFrame=  -1;
    
this.pickedFrame=  -1;
    
this.finishedFrame=  -1;
    
this.advancedFrame=  -1;
    
this.typedFrame=  -1;
    
this.picked_= "";
    
}


    clear(){
this.lines.clear();
    
this.ids.clear();
    
this.labels.clear();
    
this.current= 0;
    
this.focused= 0;
    
this.revealed= 0;
    
this.layoutDirty= true;
    
this.bounds= [];
    
}


    setPause(state: GDInstructionState, pause: boolean){

                        if(this.open_ && this.pause != pause)
                        
                                    {
                                    
                        if(pause)
                        
                                    {
                                    this.priorScale= state.timeScale;
    
state.timeScale= 0;
    

                                    }
                                
                        else {
                            state.timeScale= this.priorScale;
    

                        }
                            

                                    }
                                
this.pause= pause;
    
}


    setPortrait(portrait: boolean){
this.portrait_= portrait;
    
this.layoutDirty= true;
    
}


    setSpeed(speed: number){
this.speed= speed;
    

                        if(speed <= 0)
                        
                                    {
                                    this.skip();
    

                                    }
                                
}


    open(state: GDInstructionState){

                        if(!this.open_ && this.pause)
                        
                                    {
                                    this.priorScale= state.timeScale;
    
state.timeScale= 0;
    

                                    }
                                
this.open_= true;
    
this.openedFrame= state.frameIndex();
    
this.inputFrame= this.openedFrame;
    
this.pendingClose= false;
    
this.current= 0;
    
this.loadLine();
    
}


    close(state: GDInstructionState){

                        if(this.open_ && this.pause)
                        
                                    {
                                    state.timeScale= this.priorScale;
    

                                    }
                                
this.open_= false;
    
this.pendingClose= false;
    
}


    addLine(state: GDInstructionState, speaker: string, body: string, portrait: string, replace: boolean){

                        if(replace)
                        
                                    {
                                    this.clear();
    

                                    }
                                
this.lines.add(new GDDialogueBox.Line(speaker, body, portrait));
    
this.pendingClose= false;
    

                        if(!this.open_ && (this.openOnAdd || replace))
                        
                                    {
                                    this.open(state);
    

                                    }
                                
                             else 
                        if(this.lines.length == 1)
                        
                                    {
                                    this.loadLine();
    

                                    }
                                
}


    addChoice(id: string, label: string){
this.ids.add(id);
    
this.labels.add(label);
    
this.layoutDirty= true;
    
}


    loadLine(){
this.focused= 0;
    
this.revealed= 0;
    
this.layoutDirty= true;
    

                        if(this.speed <= 0)
                        
                                    {
                                    this.skip();
    

                                    }
                                
}


    skip(){

                        if(this.current < this.lines.length)
                        
                                    {
                                    this.revealed= this.lines.get(this.current)!.body.length;
    

                                    }
                                
}


    typing(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.open_ && this.current < this.lines.length && this.revealed < this.lines.get(this.current)!.body.length;
    
}


    waiting(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.open_ &&  !this.typing() && (this.current +1 | 0) == this.lines.length &&  !this.ids.isEmpty();
    
}


    isOpen(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.open_;
    
}


    finished(frame: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.finishedFrame == frame;
    
}


    advanced(frame: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.advancedFrame == frame;
    
}


    typed(frame: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.typedFrame == frame;
    
}


    chose(frame: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pickedFrame == frame;
    
}


    picked(frame: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.chose(frame) ? this.picked_ : "");
    
}


    focusedChoice(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.waiting() ? this.ids.get(this.focused) : "");
    
}


    speaker(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.lines.isEmpty() ? "" : this.lines.get(this.current)!.speaker);
    
}


    portrait(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.lines.isEmpty() ? "" : this.lines.get(this.current)!.portrait);
    
}


    lineIndex(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.current;
    
}


    lineCount(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.lines.length;;
    
}


    advance(state: GDInstructionState){

                        if(!this.open_ || this.lines.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.typing())
                        
                                    {
                                    this.skip();
    

                                    }
                                
                             else 
                        if(this.waiting())
                        
                                    {
                                    this.picked_= this.ids.get(this.focused);
    
this.pickedFrame= state.frameIndex();
    
this.clear();
    
this.pendingClose= this.closeAtEnd;
    

                                    }
                                
                             else 
                        if((this.current +1 | 0) < this.lines.length)
                        
                                    {
                                    this.current= this.current +1 | 0;
    
this.advancedFrame= state.frameIndex();
    
this.loadLine();
    

                                    }
                                
                        else {
                            this.finishedFrame= state.frameIndex();
    
this.clear();
    

                        if(this.closeAtEnd)
                        
                                    {
                                    this.close(state);
    

                                    }
                                

                        }
                            
}


    input(state: GDInstructionState, layer: GDGameLayer){

    let frame: number = state.frameIndex()!;;
    

                        if(!this.open_ || this.inputFrame == frame)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.inputFrame= frame;
    

                        if(this.pendingClose)
                        
                                    {
                                    this.close(state);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.typing())
                        
                                    {
                                    
    let before: number = jr$d2i(this.revealed);;
    
this.revealed= Math.min(this.lines.get(this.current)!.body.length, this.revealed +this.speed *state.dialogueDelta);
    

                        if(jr$d2i(this.revealed) > before)
                        
                                    {
                                    this.typedFrame= frame;
    

                                    }
                                

                                    }
                                

                        if(!this.controls ||  !layer.isVisible() ||  !state.layerVisible(layer.gdObject!.gdLayerName) || jr$lsub(frame, this.openedFrame) < 2)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.escape && state.justPressed("Escape"))
                        
                                    {
                                    this.close(state);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.waiting())
                        
                                    {
                                    
                        if(this.bounds.length != (2 +4 *this.ids.length | 0))
                        
                                    {
                                    this.choiceBounds(layer.getYP(), []);
    

                                    }
                                

    let hit: number = state.titleHit(layer, this.bounds)!;;
    

                        if(hit >= 0)
                        
                                    {
                                    this.focused= hit;
    
this.advance(state);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(state.justPressed("Up") || state.justPressed("w"))
                        
                                    {
                                    this.focused= jr$rem((this.focused +this.ids.length -1) | 0, this.ids.length);
    

                                    }
                                
                             else 
                        if(state.justPressed("Down") || state.justPressed("s"))
                        
                                    {
                                    this.focused= jr$rem((this.focused +1) | 0, this.ids.length);
    

                                    }
                                

                                    }
                                
                             else 
                        if((this.anywhere ? state.hasDialogueClick() : state.clicked(layer)))
                        
                                    {
                                    this.advance(state);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(state.justPressed("Space") || state.justPressed("Return"))
                        
                                    {
                                    this.advance(state);
    

                                    }
                                
}


    choiceBounds(originY: number, measured: number[]){

    let width: number = this.style[GDDialogueBox.WIDTH]!;;
    

    let height: number = this.style[GDDialogueBox.HEIGHT]!;;
    

    let margin: number = this.style[GDDialogueBox.SIDE_MARGIN]!;;
    

    let h: number = this.style[GDDialogueBox.BUTTON_HEIGHT]!;;
    

    let stack: number = jr$imul(this.ids.length, (h +this.spacing)) -this.spacing | 0;;
    

    let gap: number = this.style[GDDialogueBox.GAP]!;;
    

    let top: number = (originY >= (stack +gap +8 | 0) ? ( -stack -gap | 0) : (height +gap | 0));;
    

    let shape: number[] = new Array((2 +4 *this.ids.length | 0)).fill(0);;
    
shape[0]= width;
    
shape[1]= height;
    

    let widest: number = 0;;
    

                        for (const label of measured)
        {
widest= Math.max(widest, label);
    
}





                        for (
    let i: number = 0;i < this.ids.length; i++)
        {

    let w: number = this.style[GDDialogueBox.BUTTON_WIDTH]!;;
    

                        if(i < measured.length && this.widthMode!.startsWith("Fit to"))
                        
                                    {
                                    
    let text: number = ((this.widthMode === "Fit to each label") ? measured[i] : widest);;
    
w= Math.min((width -2 *margin | 0), Math.max(this.style[GDDialogueBox.MINIMUM_WIDTH]!, (text +h | 0)));
    

                                    }
                                

    let start: number = 2 +i *4 | 0;;
    
shape[start]= width -margin -w | 0;
    
shape[start +1]= top +jr$imul(i, (h +this.spacing)) | 0;
    
shape[start +2]= w;
    
shape[start +3]= h;
    
}

this.bounds= shape;
    
}


    layoutBodyText(text: string, font: Font, width: number){
this.starts.clear();
    
this.ends.clear();
    

    let first: number = 0;;
    

        while(first < text.length)
        {

    let end: number = first;;
    

    let space: number =  -1;;
    

        while(end < text.length && text[end] != '\n')
        {

                        if(end > first && font.stringWidth(text.substring(first, (end +1 | 0))) > width)
                        
                                    {
                                    break;

                    

                                    }
                                

                        if(text[end] == ' ')
                        
                                    {
                                    space= end;
    

                                    }
                                
end= end +1 | 0;
    
}


                        if(end < text.length && text[end] != '\n' && space > first)
                        
                                    {
                                    end= space;
    

                                    }
                                
this.starts.add(first);
    
this.ends.add(end);
    
first= end;
    

        while(first < text.length && text[first] == ' ')
        {
first= first +1 | 0;
    
}


                        if(first < text.length && text[first] == '\n')
                        
                                    {
                                    first= first +1 | 0;
    

                                    }
                                
}

}


    public paint(graphics: Graphics, x: number, y: number, width: number, height: number){

                        if(!this.open_ || this.lines.isEmpty() || width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let line = this.lines.get(this.current)!;;
    

    let previous: Font = graphics.getFont()!;;
    

    let color: number = graphics.getColor()!;;
    

    let sx: number = width /this.style[GDDialogueBox.WIDTH];;
    

    let sy: number = height /this.style[GDDialogueBox.HEIGHT];;
    

    let hasPortrait: boolean = this.portrait_ &&  !(line.portrait.length === 0) && this.style[GDDialogueBox.FULL_LEFT] < this.style[GDDialogueBox.BODY_LEFT];;
    

    let left: number = (hasPortrait ? this.style[GDDialogueBox.BODY_LEFT] : this.style[GDDialogueBox.FULL_LEFT]);;
    

    let textWidth: number = Math.max(1, jr$d2i((this.style[GDDialogueBox.BODY_WIDTH] +this.style[GDDialogueBox.BODY_LEFT] -left | 0) *sx))!;;
    

    let top: number = y +jr$d2i(this.style[GDDialogueBox.BODY_TOP] *sy) | 0;;
    

    let accent: number = (this.style[GDDialogueBox.WIDTH] > 800 ? 0x296451 : 0x246181);;
    

 try { 
    let normal: Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, Math.max(10, (height /11 | 0)))!;;
    

    let bold: Font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, Math.max(10, (height /11 | 0)))!;;
    

                        if(this.layoutDirty)
                        
                                    {
                                    this.layoutBodyText(line.body, normal, textWidth);
    

    let widths: number[] = new Array(this.labels.length).fill(0);;
    




                        for (
    let i: number = 0;i < widths.length; i++)
        {
widths[i]= jr$d2i(Math.ceil(bold.stringWidth(this.labels.get(i)) /sx));
    
}

this.choiceBounds(jr$d2i(y /sy), widths);
    
this.layoutDirty= false;
    

                                    }
                                
GDSettingsDialog.box(graphics, x, (y +(height /8 | 0) | 0), width, ((height *7 | 0) /8 | 0), accent);
    
GDSettingsDialog.box(graphics, (x +4 | 0), (y +(height /8 | 0) +4 | 0), (width -8 | 0), ((height *7 | 0) /8 | 0) -8, 0x162338);
    
graphics.setFont(bold);
    

                        if(!(line.speaker.length === 0))
                        
                                    {
                                    
    let plate: number = Math.min(((width *4 | 0) /5 | 0), Math.max((width /4 | 0), (bold.stringWidth(line.speaker) +40 | 0)))!;;
    
GDSettingsDialog.box(graphics, (x +(width /16 | 0) | 0), y, plate, (height /4 | 0), accent);
    
GDSettingsDialog.center(graphics, line.speaker, (x +(width /16 | 0) +(plate /2 | 0) | 0), (y +(height /8 | 0) | 0));
    

                                    }
                                

                        if(hasPortrait)
                        
                                    {
                                    
    let inset: number = x +jr$d2i(this.style[GDDialogueBox.FULL_LEFT] *sx) | 0;;
    

    let size: number = jr$d2i((left -this.style[GDDialogueBox.FULL_LEFT] | 0) *sx) -14 | 0;;
    
GDSettingsDialog.box(graphics, inset, top, size, size, accent);
    
GDSettingsDialog.center(graphics, line.portrait, (inset +(size /2 | 0) | 0), (top +(size /2 | 0) | 0));
    

                                    }
                                
graphics.setFont(normal);
    




                        for (
    let i: number = 0;i < this.starts.length; i++)
        {

    let start: number = jr$int(this.starts.get(i));;
    

    let end: number = Math.min(jr$int(this.ends.get(i)), jr$d2i(this.revealed))!;;
    

                        if(end <= start)
                        
                                    {
                                    

                        continue

                                    }
                                
GDSettingsDialog.text(graphics, line.body.substring(start, end), (x +jr$d2i(left *sx) | 0), (top +jr$imul(i, normal.getHeight()) +(normal.getHeight() /2 | 0) | 0), 0xffffff);
    
}


                        if(this.waiting())
                        
                                    {
                                    graphics.setFont(bold);
    




                        for (
    let i: number = 0;i < this.ids.length; i++)
        {

    let start: number = 2 +4 *i | 0;;
    

    let bx: number = x +jr$d2i(this.bounds[start] *sx) | 0;;
    

    let by: number = y +jr$d2i(this.bounds[start +1] *sy) | 0;;
    

    let w: number = jr$d2i(this.bounds[start +2] *sx);;
    

    let h: number = jr$d2i(this.bounds[start +3] *sy);;
    
GDSettingsDialog.box(graphics, bx, by, w, h, (i == this.focused ? 0x8c5b26 : accent));
    
GDSettingsDialog.center(graphics, this.labels.get(i), (bx +(w /2 | 0) | 0), (by +(h /2 | 0) | 0));
    
}


                                    }
                                
                             else 
                        if(!this.typing())
                        
                                    {
                                    GDSettingsDialog.text(graphics, ">", (x +width -46 | 0), (y +height -34 | 0), 0xffdc84);
    

                                    }
                                
 }
 finally { graphics.setFont(previous);
    
graphics.setColor(color);
    
 }
}


}

