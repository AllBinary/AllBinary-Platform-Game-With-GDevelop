
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { Font } from '../../../../javax/microedition/lcdui/Font.js';
//not GWT import const Font

import { Graphics } from '../../../../javax/microedition/lcdui/Graphics.js';
//not GWT import const Graphics

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDRichText } from './GDRichText.js';
//sameFolderImports - not GWT import - same folder const GDRichText
import { GDGameLayer } from './GDGameLayer.js';
//sameFolderImports - not GWT import - same folder const GDGameLayer

function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
const jr$imul = globalThis.Math.imul;
function jr$regex(a: string, flags: string, isWhole?: boolean): RegExp { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0]!.length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$split(a: any, b: string, limit: number = 0): string[] { const c = jr$regex(b, 'g'); const d: string[] = []; let start = 0; let m; while ((limit <= 0 || d.length < limit - 1) && (m = c.exec(a)) !== null) { if (m[0]!.length === 0) { c.lastIndex++; if (m.index === 0 || m.index >= a.length) continue; } d.push(a.substring(start, m.index)); start = m.index + m[0]!.length; } if (d.length === 0) return [a]; d.push(a.substring(start)); if (limit === 0) while (d.length > 0 && d[d.length - 1] === '') d.pop(); return d; }
// Screen-space speech bubble with a multiline label and optional name tag. 
export class GDChatBubble
            extends Object
         {
        

    public static readonly NONE: GDChatBubble = new GDChatBubble("255;255;255", "");

    private readonly background: number;

    private readonly tag: number;

    private message: string = "";

    private title: string = "";

    private lines: string[] = [];

    private x: number= 0;

    private y: number= 0;

    private width: number= 0;

    private height: number= 0;

public constructor (background: string, tag: string){

            super();
        this.background= GDRichText.rgb(background);
    
this.tag= ((tag.length === 0) ? this.background : GDRichText.rgb(tag));
    
}


    public update(x: number, y: number, message: string, title: string){
this.x= x;
    
this.y= y;
    
this.title= title;
    

                        if(!(this.message === message))
                        
                                    {
                                    this.message= message;
    
this.lines= jr$split(message, "\n",  -1);
    

                                    }
                                
}


    private readonly style: GDRichText = new GDRichText();

    private readonly nameStyle: GDRichText = new GDRichText();

    private nameLayers: GDGameLayer[] = [];

    public nameLayer(layer: GDGameLayer){

                        if(this.nameLayers!.length == 0 || this.nameLayers[0] != layer)
                        
                                    {
                                    this.nameLayers= [
layer
                                                ];
    

                                    }
                                
}


    private pixels: number[] = [];

    private heading: number[] = [];

    paint(graphics: Graphics, layer: GDGameLayer){
this.style.size= (this.lines.length > 4 ? 16 : 20);
    
this.style.color= 0;
    

    let w: number = Math.max(100, (layer.gdObject!.width +48 | 0))!;;
    

    let h: number = Math.max(60, (layer.gdObject!.height +36 | 0))!;;
    

    let px: number = this.x -32 | 0;;
    

    let py: number = this.y -24 -h | 0;;
    

                        if(w != this.width || h != this.height)
                        
                                    {
                                    this.width= w;
    
this.height= h;
    
this.pixels= new Array(jr$imul(w, (h +24))).fill(0);
    




                        for (
    let row: number = 0;row < (h +24 | 0); row++)
        {

    let radius: number = Math.max(0, (10 -Math.min(row, (h -1 -row | 0)) | 0))!;;
    

    let inset: number = (row < h ? (10 -jr$d2i(Math.sqrt((100 -jr$imul(radius, radius) | 0))) | 0) : 0);;
    

    let start: number = (row < h ? inset : 32);;
    

    let end: number = (row < h ? (w -inset | 0) : (32 +h +24 -row | 0));;
    




                        for (
    let col: number = start;col < end; col++)
        {
this.pixels[jr$imul(row, w) +col]= -16777216 | this.background;
    
}

}


                                    }
                                
graphics.drawRGB(this.pixels, 0, w, px, py, w, (h +24 | 0), true);
    

                        if(!(this.title.length === 0))
                        
                                    {
                                    
    let labelWidth: number = 15 +this.title.length *10 | 0;;
    

                        if(this.heading.length != (labelWidth *24 | 0))
                        
                                    {
                                    this.heading= new Array((labelWidth *24 | 0)).fill(0);
    




                        for (
    let i: number = 0;i < this.heading.length; i++)
        {
this.heading[i]= -16777216 | this.tag;
    
}


                                    }
                                
graphics.drawRGB(this.heading, 0, labelWidth, (px -3 | 0), (py -15 | 0), labelWidth, 24, true);
    

                        if(this.nameLayers!.length != 0)
                        
                                    {
                                    this.nameStyle!.size= 15;
    
this.nameStyle!.color= 0xffffff;
    
this.nameStyle!.paint(graphics, this.nameLayers[0]!, (px +4 | 0), (py -12 | 0));
    

                                    }
                                

                                    }
                                

                        if(!this.style.paint(graphics, layer, (px +24 | 0), (py +18 | 0)))
                        
                                    {
                                    this.fallback(graphics);
    

                                    }
                                
}


    fallback(graphics: Graphics){

    let font: Font = graphics.getFont()!;;
    

    let row: number = font.getHeight()!;;
    

    let longest: number = font.stringWidth(this.title)!;;
    

                        for (const line of this.lines)
        {
longest= Math.max(longest, font.stringWidth(line));
    
}


    let left: number = this.x -32 | 0;;
    

    let top: number = this.y -24 -this.height | 0;;
    

    let previous: number = graphics.getColor()!;;
    
graphics.setColor(this.background);
    
graphics.fillRoundRect(left, top, (longest +48 | 0), (jr$imul(row, this.lines.length) +36 | 0), 20, 20);
    




                        for (
    let index: number = 0;index < 25; index++)
        {
graphics.drawLine(this.x, (this.y -index | 0), (this.x +index | 0), (this.y -index | 0));
    
}

graphics.setColor(0);
    




                        for (
    let index: number = 0;index < this.lines.length; index++)
        {
graphics.drawString(this.lines[index]!, (left +24 | 0), (top +18 +jr$imul(index, row) | 0), Graphics.LEFT | Graphics.TOP);
    
}


                        if(!(this.title.length === 0))
                        
                                    {
                                    graphics.setColor(this.tag);
    
graphics.fillRoundRect((left -3 | 0), (top -(row /2 | 0) | 0), (font.stringWidth(this.title) +16 | 0), (row +6 | 0), 10, 10);
    
graphics.setColor(0xffffff);
    
graphics.drawString(this.title, (left +4 | 0), (top -(row /2 | 0) +3 | 0), Graphics.LEFT | Graphics.TOP);
    

                                    }
                                
graphics.setColor(previous);
    
}


}

