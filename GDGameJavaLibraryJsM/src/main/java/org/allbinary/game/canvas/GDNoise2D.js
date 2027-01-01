/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { Math } from '../../../../java/lang/Math.js';
import { Random } from '../../../../java/util/Random.js';
//not GWT import const Random
//Current folder imports from return types, extended types, and scope (deduplicated)
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Scene-local 2D simplex noise for procedural terrain expressions. 
export class GDNoise2D extends Object {
    constructor() {
        super();
        this.permutation = new Array(256).fill(0);
        this.seed_ = 0;
        this.setSeed(0);
    }
    seed() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.seed_;
    }
    setSeed(seed) {
        this.seed_ = seed;
        let random = new Random(seed);
        ;
        for (let i = 0; i < this.permutation.length; i++) {
            let j = random.nextInt((i + 1 | 0));
            ;
            this.permutation[i] = this.permutation[j];
            this.permutation[j] = i;
        }
    }
    contribution(i, j, x, y) {
        let weight = 0.5 - x * x - y * y;
        ;
        if (weight <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        let gradient = jr$rem(this.permutation[(i + this.permutation[j & 255]) & 255], GDNoise2D.X.length);
        ;
        let square = weight * weight;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return square * square * (x * GDNoise2D.X[gradient] + y * GDNoise2D.Y[gradient]);
    }
    value(x, y) {
        let skew = (x + y) * GDNoise2D.SKEW;
        ;
        let i = jr$d2i(Math.floor(x + skew));
        ;
        let j = jr$d2i(Math.floor(y + skew));
        ;
        let unskew = (i + j | 0) * GDNoise2D.UNSKEW;
        ;
        let a = x - i + unskew;
        ;
        let b = y - j + unskew;
        ;
        let stepX = (a > b ? 1 : 0);
        ;
        let stepY = 1 - stepX | 0;
        ;
        let far = 2 * GDNoise2D.UNSKEW - 1;
        ;
        let total = this.contribution(i, j, a, b) + this.contribution((i + stepX | 0), (j + stepY | 0), a - stepX + GDNoise2D.UNSKEW, b - stepY + GDNoise2D.UNSKEW) + this.contribution((i + 1 | 0), (j + 1 | 0), a + far, b + far);
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.max(-1.0, Math.min(1.0, 70 * total));
        ;
    }
}
GDNoise2D.SKEW = (Math.sqrt(3) - 1) / 2;
GDNoise2D.UNSKEW = (3 - Math.sqrt(3)) / 6;
GDNoise2D.X = [1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0];
GDNoise2D.Y = [1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1];
