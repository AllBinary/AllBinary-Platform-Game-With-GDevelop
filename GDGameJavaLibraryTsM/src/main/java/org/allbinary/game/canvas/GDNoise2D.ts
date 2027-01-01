
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { Random } from '../../../../java/util/Random.js';
//not GWT import const Random

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Scene-local 2D simplex noise for procedural terrain expressions. 
export class GDNoise2D
            extends Object
         {
        

    private static readonly SKEW: number = (Math.sqrt(3) -1) /2;

    private static readonly UNSKEW: number = (3 -Math.sqrt(3)) /6;

    private static readonly X: number[] = [1, -1,1, -1,1, -1,1, -1,0,0,0,0];

    private static readonly Y: number[] = [1,1, -1, -1,0,0,0,0,1, -1,1, -1];

    private readonly permutation: number[] = new Array(256).fill(0);

    private seed_: number= 0;

public constructor (){

            super();
        this.setSeed(0);
    
}


    public seed(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.seed_;
    
}


    public setSeed(seed: number){
this.seed_= seed;
    

    let random: Random = new Random(seed);;
    




                        for (
    let i: number = 0;i < this.permutation.length; i++)
        {

    let j: number = random.nextInt((i +1 | 0))!;;
    
this.permutation[i]= this.permutation[j]!;
    
this.permutation[j]= i;
    
}

}


    contribution(i: number, j: number, x: number, y: number): number{

    let weight: number = 0.5 -x *x -y *y;;
    

                        if(weight <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let gradient: number = jr$rem(this.permutation[(i +this.permutation[j&255])&255], GDNoise2D.X.length);;
    

    let square: number = weight *weight;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return square *square *(x *GDNoise2D.X[gradient] +y *GDNoise2D.Y[gradient]);
    
}


    public value(x: number, y: number): number{

    let skew: number = (x +y) *GDNoise2D.SKEW;;
    

    let i: number = jr$d2i(Math.floor(x +skew));;
    

    let j: number = jr$d2i(Math.floor(y +skew));;
    

    let unskew: number = (i +j | 0) *GDNoise2D.UNSKEW;;
    

    let a: number = x -i +unskew;;
    

    let b: number = y -j +unskew;;
    

    let stepX: number = (a > b ? 1 : 0);;
    

    let stepY: number = 1 -stepX | 0;;
    

    let far: number = 2 *GDNoise2D.UNSKEW -1;;
    

    let total: number = this.contribution(i, j, a, b) +this.contribution((i +stepX | 0), (j +stepY | 0), a -stepX +GDNoise2D.UNSKEW, b -stepY +GDNoise2D.UNSKEW) +this.contribution((i +1 | 0), (j +1 | 0), a +far, b +far);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max( -1.0, Math.min(1.0, 70 *total));;
    
}


}

