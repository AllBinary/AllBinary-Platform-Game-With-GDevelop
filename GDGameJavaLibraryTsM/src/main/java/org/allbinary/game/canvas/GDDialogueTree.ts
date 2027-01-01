
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { System } from '../../../../java/lang/System.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
            import { StringBuilder } from '../../../../java/lang/StringBuilder.js';
        
import { IOException } from '../../../../java/io/IOException.js';
//not GWT import const IOException

import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { HashSet } from '../../../../java/util/HashSet.js';
//not GWT import const HashSet

import { JSONArray } from '../../../../org/json/me/JSONArray.js';
//not GWT import const JSONArray

import { JSONObject } from '../../../../org/json/me/JSONObject.js';
//not GWT import const JSONObject

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDInstruction } from './GDInstruction.js';
//sameFolderImports - not GWT import - same folder const GDInstruction

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$bool(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.booleanValue ? a.booleanValue() : a.valueOf(); }
function jr$bstr(a: any, b: number = 0, c: number = a.length, d: string = 'utf-8'): string { return new TextDecoder(d, { ignoreBOM: true }).decode(Uint8Array.from(a.slice(b, b + c))); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$int(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.intValue(); }
function jr$ladd(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a + b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) + jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$null(): never { throw new TypeError('null'); }
function jr$regex(a: string, flags: string, isWhole?: boolean): RegExp { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0]!.length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$seqi(a: any, b: any): boolean { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
function jr$split(a: any, b: string, limit: number = 0): string[] { const c = jr$regex(b, 'g'); const d: string[] = []; let start = 0; let m; while ((limit <= 0 || d.length < limit - 1) && (m = c.exec(a)) !== null) { if (m[0]!.length === 0) { c.lastIndex++; if (m.index === 0 || m.index >= a.length) continue; } d.push(a.substring(start, m.index)); start = m.index + m[0]!.length; } if (d.length === 0) return [a]; d.push(a.substring(start)); if (limit === 0) while (d.length > 0 && d[d.length - 1] === '') d.pop(); return d; }
function jr$srep(a: any, b: any, c: any): string { const d = String(b); const e = String(c); return d === '' ? e + a.split('').join(e) + (a === '' ? '' : e) : a.split(d).join(e); }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
export class GDDialogueTree
            extends Object
         {
        

    private static readonly RESOURCES: HashMap<string, string> = new HashMap<string, string>();

    private static readonly HEX: string = "0123456789abcdef";

                //@Throws(IOException.constructor)
            
    public static register(name: string, chunks: string[]){

    let count: number = 0;;
    

                        for (const chunk of chunks)
        {

                        if((chunk.length&1) != 0)
                        
                                    {
                                    


                            throw new IOException("Incomplete dialogue data");
                    

                                    }
                                
count= count +(chunk.length /2 | 0) | 0;
    
}


    let bytes: number[] = new Array(count).fill(0);;
    

    let index: number = 0;;
    

                        for (const chunk of chunks)
        {




                        for (
    let i: number = 0;i < chunk.length; i= i +2 | 0)
        {

    let high: number = GDDialogueTree.HEX.indexOf(chunk[i])!;;
    

    let low: number = GDDialogueTree.HEX.indexOf(chunk[(i +1 | 0)])!;;
    

                        if(high < 0 || low < 0)
                        
                                    {
                                    


                            throw new IOException("Invalid dialogue data");
                    

                                    }
                                
bytes[index++]= (((high<<4) | low) << 24 >> 24);
    
}

}

GDDialogueTree.RESOURCES.put(name, jr$bstr(bytes, undefined, undefined, "UTF-8"));
    
}


    private readonly branches: HashMap<string, string> = new HashMap<string, string>();

    private readonly visited: HashSet<string> = new HashSet<string>();

    private readonly flags: HashMap<string, Boolean> = new HashMap<string, Boolean>();

    private readonly lines: ArrayList<string> = new ArrayList<string>();

    private readonly choices: ArrayList<string> = new ArrayList<string>();

    private readonly destinations: ArrayList<string> = new ArrayList<string>();

    private readonly enabled: ArrayList<Boolean> = new ArrayList<Boolean>();

    private readonly offsets: ArrayList<Integer> = new ArrayList<Integer>();

    private readonly directives: ArrayList<string> = new ArrayList<string>();

    private readonly commands: HashMap<string, string> = new HashMap<string, string>();

    private nextDirective: number= 0;

    private kind: string = "";

    private line: string = "";

    private command_: string = "";

    private parameters: string = "";

    private cursor: number= 0;

    private visible: number= 0;

    private selected: number= 0;

    private changed: number =  -1;

    private called: number =  -1;

    private waitUntil: number= 0;

                //@Throws(Exception.constructor)
            
    load(file: string){

                        if((file.length === 0) || file.includes("..") || file.includes(":") || file.includes("/") || file.includes("\\"))
                        
                                    {
                                    


                            throw new IOException("Expected a local dialogue resource");
                    

                                    }
                                

                        if(!GDDialogueTree.RESOURCES.containsKey(file))
                        
                                    {
                                    


                            throw new IOException("Missing dialogue file " +file);
                    

                                    }
                                
this.read(GDDialogueTree.RESOURCES.get(file));
    
}


                //@Throws(Exception.constructor)
            
    read(data: string){

    let tree: JSONArray = new JSONArray(data);;
    
this.branches.clear();
    
this.kind= "";
    




                        for (
    let i: number = 0;i < tree.length(); i++)
        {

    let node: JSONObject = tree.getJSONObject(i)!;;
    
this.branches.put(node.getString("title")!.trim(), node.getString("body"));
    
}

}


    condition(text: string): boolean{

    let and: number = text.indexOf(" and ")!;;
    

                        if(and >= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.condition(text.substring(0, and)) && this.condition(text.substring((and +5 | 0)));
    

                                    }
                                

    let eq: number = text.indexOf("==")!;;
    

    let key: string = jr$srep(((eq < 0 ? text : text.substring(0, eq))), "$", "")!.trim()!;;
    

    let expected: boolean = eq < 0 || jr$seqi("true", text.substring((eq +2 | 0))!.trim());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$bool(this.flags.getOrDefault(key, false)) == expected;
    
}


    active(): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.enabled.isEmpty() || jr$bool(this.enabled.get((this.enabled.length -1 | 0)));
    
}


    start(title: string, frame: number){
this.kind= "";
    

                        if(!this.branches.containsKey(title))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.visited.add(title);
    
this.lines.clear();
    
this.enabled.clear();
    
this.choices.clear();
    
this.destinations.clear();
    
this.cursor= 0;
    
this.waitUntil= 0;
    
this.line= "";
    
this.visible= 0;
    

    let body: string = this.branches.get(title)!;;
    




                        for (
    let at: number = 0;at < body.length; )
        {

    let end: number = body.indexOf('\n', at)!;;
    

    let line: string = body.substring(at, (end < 0 ? body.length : end))!.trim()!;;
    

                        if(!(line.length === 0))
                        
                                    {
                                    this.lines.add(line);
    

                                    }
                                
at= (end < 0 ? body.length : (end +1 | 0));
    
}

this.next(frame);
    
}


    command(token: string, frame: number){

    let space: number = token.indexOf(' ')!;;
    

    let name: string = (space < 0 ? token : token.substring(0, space));;
    

    let arguments_: string = (space < 0 ? "" : token.substring((space +1 | 0))!.trim());;
    

                        if(("if" === name))
                        
                                    {
                                    this.enabled.add(this.active() && this.condition(arguments_));
    

                                    }
                                
                             else 
                        if(("else" === name) &&  !this.enabled.isEmpty())
                        
                                    {
                                    
    let prior: boolean = jr$bool(this.enabled.removeByIndex((this.enabled.length -1 | 0)));;
    
this.enabled.add(this.active() &&  !prior);
    

                                    }
                                
                             else 
                        if(("endif" === name) &&  !this.enabled.isEmpty())
                        
                                    {
                                    this.enabled.removeByIndex((this.enabled.length -1 | 0));
    

                                    }
                                
                             else 
                        if(this.active())
                        
                                    {
                                    
    let separator: number = arguments_.indexOf(" to ")!;;
    

                        if(("set" === name) && separator > 0)
                        
                                    {
                                    this.flags.put(jr$srep(arguments_.substring(0, separator), "$", "")!.trim(), ('true' === String(arguments_.substring((separator +4 | 0))!.trim()).toLowerCase()));
    

                                    }
                                
                             else 
                        if(("wait" === name))
                        
                                    {
                                    this.waitUntil= jr$ladd(Date.now(), Integer.parseInt(arguments_));
    

                                    }
                                
                        else {
                            
                        if(this.called != frame)
                        
                                    {
                                    this.commands.clear();
    

                                    }
                                
this.commands.put(name, arguments_);
    
this.command_= name;
    
this.parameters= arguments_;
    
this.called= frame;
    

                        }
                            

                                    }
                                
}


    next(frame: number){
this.kind= "";
    
this.choices.clear();
    
this.destinations.clear();
    

        while(this.cursor < this.lines.length)
        {

    let value: string = this.lines.get(((this.cursor= this.cursor +1 | 0) - 1 | 0))!;;
    

        while(value.startsWith("<<") && value.includes(">>"))
        {

    let end: number = value.indexOf(">>")!;;
    
this.command(value.substring(2, end)!.trim(), frame);
    
value= value.substring((end +2 | 0))!.trim();
    
}


                        if(!this.active() || (value.length === 0))
                        
                                    {
                                    

                        continue

                                    }
                                

    let option: number = value.indexOf("[[")!;;
    

                        if(option > 0)
                        
                                    {
                                    this.lines.add(this.cursor, value.substring(option));
    
value= value.substring(0, option)!.trim();
    

                                    }
                                

                        if(value.startsWith("[[") && value.includes("]]"))
                        
                                    {
                                    
        while(value.startsWith("[[") && value.includes("]]"))
        {

    let close: number = value.indexOf("]]")!;;
    

    let item: string = value.substring(2, close)!.trim()!;;
    

    let bar: number = item.indexOf('|')!;;
    
this.choices.add((bar < 0 ? item : item.substring(0, bar)!.trim()));
    
this.destinations.add(item.substring((bar +1 | 0))!.trim());
    
value= value.substring((close +2 | 0))!.trim();
    
}


                        if(this.cursor < this.lines.length && this.lines.get(this.cursor)!.startsWith("[["))
                        
                                    {
                                    

                        continue

                                    }
                                
this.kind= "options";
    
this.selected= 0;
    
this.changed= frame;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.kind= "text";
    
this.offsets.clear();
    
this.directives.clear();
    
this.nextDirective= 0;
    

    let content: StringBuilder = new StringBuilder();;
    

    let start: number = 0;;
    

        while(start < value.length)
        {

    let open: number = value.indexOf("<<", start)!;;
    

    let close: number = (open < 0 ?  -1 : value.indexOf(">>", (open +2 | 0)));;
    

                        if(close < 0)
                        
                                    {
                                    content.append(value.substring(start));
    
break;

                    

                                    }
                                
content.append(value.substring(start, open));
    
this.offsets.add(content.length());
    
this.directives.add(value.substring((open +2 | 0), close)!.trim());
    
start= close +2 | 0;
    
}

this.line= content.toString();
    
this.visible= 0;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}

}


    optionCount(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.choices.length;;
    
}


    option(index: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (index >= 0 && index < this.choices.length ? this.choices.get(index) : "");
    
}


    expression(function_: string, argument: string): string{



        switch (function_) {
            case "LineText": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.line;
    
}
case "ClippedLineText": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.line.substring(0, this.visible);;
    
}
case "CommandParameter": {
                        if(("-1" === argument))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.command_;
    

                                    }
                                

    let parts: string[] = jr$split(this.parameters, " ")!;;
    

    let index: number = Integer.parseInt(argument)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (index >= 0 && index < parts.length ? parts[index] : "");
    
}
case "VerticalOptionsList": {
    let text: StringBuilder = new StringBuilder();;
    




                        for (
    let i: number = 0;i < this.choices.length; i++)
        {

                        if(i > 0)
                        
                                    {
                                    text.append('\n');
    

                                    }
                                
text.append((i == this.selected ? argument : " "))!.append(this.choices.get(i));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return text.toString();;
    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    
}

        }       
        
    
}


    select(index: number, frame: number){

    let count: number = this.choices.length!;;
    

                        if(count == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let next: number = jr$rem(((jr$rem(index, count)) +count) | 0, count);;
    

                        if(this.selected != next)
                        
                                    {
                                    this.selected= next;
    
this.changed= frame;
    

                                    }
                                
}


    runDirectives(frame: number){

        while(this.nextDirective < this.offsets.length && jr$int(this.offsets.get(this.nextDirective)) <= this.visible)
        {
this.command(this.directives.get(((this.nextDirective= this.nextDirective +1 | 0) - 1 | 0)), frame);
    
}

}


                //@Throws(Exception.constructor)
            
    saveState(): string{

    let data: JSONObject = new JSONObject();;
    

    let variables: JSONObject = new JSONObject();;
    

    let seen: JSONObject = new JSONObject();;
    

                        for (const name of this.flags.keySet())
        {
variables.put$overload7(name, this.flags.get(name));
    
}


                        for (const name of this.visited)
        {
seen.put$overload2(name, true);
    
}

data.put$overload7("variables", variables);
    
data.put$overload7("visited", seen);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return data.toString$overload1();;
    
}


                //@Throws(Exception.constructor)
            
    loadState(value: string){

                        if((value.length === 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let data: JSONObject = new JSONObject(value);;
    

    let variables: JSONObject = data.getJSONObject("variables")!;;
    

    let seen: JSONObject = data.getJSONObject("visited")!;;
    
this.flags.clear();
    
this.visited.clear();
    

                        for (const key of variables.keysAsArray())
        {
this.flags.put(key.toString(), ('true' === String(variables.get(key.toString())!.toString()).toLowerCase()));
    
}


                        for (const key of seen.keysAsArray())
        {

                        if(('true' === String(seen.get(key.toString())!.toString()).toLowerCase()))
                        
                                    {
                                    this.visited.add(key.toString());
    

                                    }
                                
}

}


                //@Throws(Exception.constructor)
            
    execute(instruction: GDInstruction, type: string, frame: number): boolean{



        switch (type) {
            case "KeyPressed": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return instruction.state.held(instruction.p(1));;
    
}
case "KeyReleased": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return instruction.state.justReleased(instruction.p(1));;
    
}
case "LoadDialogueFromJsonFile": {this.load(instruction.p(1));
    
break;

                    
}
case "StartDialogueFromBranch": {this.start(instruction.text(instruction.p(0)), frame);
    
break;

                    
}
case "IsDialogueRunning": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return !(this.kind.length === 0);
    
}
case "IsDialogueLineType": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.kind === instruction.text(instruction.p(0)));;
    
}
case "IsCommandCalled": {
    let requested: string = instruction.text(instruction.p(0))!;;
    

                        if(this.called != frame ||  !this.commands.containsKey(requested))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                
this.command_= requested;
    
this.parameters= this.commands.get(requested);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}
case "GoToNextLine": {this.next(frame);
    
break;

                    
}
case "HasClippedTextScrollingCompleted": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.visible >= this.line.length;
    
}
case "CompleteClippedTextScrolling": {this.visible= this.line.length;
    
this.runDirectives(frame);
    
break;

                    
}
case "ScrollClippedText": {
                        if(this.visible < this.line.length && Date.now() >= this.waitUntil)
                        
                                    {
                                    
    let first: string = this.line[((this.visible= this.visible +1 | 0) - 1 | 0)]!;;
    

                        if(first.charCodeAt(0) >= 0xd800 && first.charCodeAt(0) <= 0xdbff && this.visible < this.line.length)
                        
                                    {
                                    this.visible= this.visible +1 | 0;
    

                                    }
                                
this.runDirectives(frame);
    

                                    }
                                
break;

                    
}
case "SelectPreviousOption": {this.select((this.selected -1 | 0), frame);
    
break;

                    
}
case "SelectNextOption": {this.select((this.selected +1 | 0), frame);
    
break;

                    
}
case "SelectOption": {this.select(jr$d2i(instruction.n(0)), frame);
    
break;

                    
}
case "ConfirmSelectOption": {
                        if(!this.destinations.isEmpty())
                        
                                    {
                                    this.start(this.destinations.get(this.selected), frame);
    

                                    }
                                
break;

                    
}
case "HasSelectedOptionChanged": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return frame == this.changed;
    
}
case "WasBranchVisited": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.visited.contains(instruction.text(instruction.p(0)));;
    
}
case "SetBooleanVariable": {this.flags.put(instruction.text(instruction.p(0)), ('true' === String(instruction.p(1)).toLowerCase()));
    
break;

                    
}
case "CompareDialogueStateBooleanVariable": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$bool(this.flags.getOrDefault(instruction.text(instruction.p(0)), false)) == ('true' === String(instruction.p(1)).toLowerCase());
    
}
case "SaveState": {instruction.variables.set(instruction.owner(instruction.p(0)), instruction.p(0), this.saveState());
    
break;

                    
}
case "LoadState": {
    let path: string = instruction.p(0)!;;
    

    let owner: any = instruction.owner(path)!;;
    

                        if(instruction.variables.has(owner, path))
                        
                                    {
                                    this.loadState(instruction.variables.get(owner, path)!.toString());
    

                                    }
                                
break;

                    
}
case "ClearState": {this.flags.clear();
    
this.visited.clear();
    
break;

                    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}

        }       
        
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


}

