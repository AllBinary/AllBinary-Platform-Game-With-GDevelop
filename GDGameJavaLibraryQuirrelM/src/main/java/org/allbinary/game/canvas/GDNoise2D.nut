// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Scene-local 2D simplex noise for procedural terrain expressions. 
::GDNoise2D <- class(::JObject) {
    static jclassname = "GDNoise2D";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDNoise2D"];
    permutation = null;
    seed = 0;

    function initFields_GDNoise2D() {
        this.permutation = ::jnewarray(256, 0);
        ;
    }
    function staticGet_SKEW() {
        if (::GDNoise2D.jclinitstate[0] != 3) {
            ::jclinit(::GDNoise2D);
            if (!("GDNoise2D.SKEW" in ::jstatic)) {
                ::jstatic["GDNoise2D.SKEW"] <- 0.0;
                ::jstatic["GDNoise2D.SKEW"] <- (((::Math.sqrt_1(3) - 1.0)) / (2.0).tofloat());
            }
        }
        return ::jstatic["GDNoise2D.SKEW"];
    }
    function staticSet_SKEW(value) {
        if (::GDNoise2D.jclinitstate[0] != 3) ::jclinit(::GDNoise2D);
        ::jstatic["GDNoise2D.SKEW"] <- value;
        return value;
    };
    function staticGet_UNSKEW() {
        if (::GDNoise2D.jclinitstate[0] != 3) {
            ::jclinit(::GDNoise2D);
            if (!("GDNoise2D.UNSKEW" in ::jstatic)) {
                ::jstatic["GDNoise2D.UNSKEW"] <- 0.0;
                ::jstatic["GDNoise2D.UNSKEW"] <- (((3.0 - ::Math.sqrt_1(3))) / (6.0).tofloat());
            }
        }
        return ::jstatic["GDNoise2D.UNSKEW"];
    }
    function staticSet_UNSKEW(value) {
        if (::GDNoise2D.jclinitstate[0] != 3) ::jclinit(::GDNoise2D);
        ::jstatic["GDNoise2D.UNSKEW"] <- value;
        return value;
    };
    function staticGet_X() {
        if (::GDNoise2D.jclinitstate[0] != 3) {
            ::jclinit(::GDNoise2D);
            if (!("GDNoise2D.X" in ::jstatic)) {
                ::jstatic["GDNoise2D.X"] <- null;
                ::jstatic["GDNoise2D.X"] <- [1, ::jint(-1), 1, ::jint(-1), 1, ::jint(-1), 1, ::jint(-1), 0, 0, 0, 0];
            }
        }
        return ::jstatic["GDNoise2D.X"];
    }
    function staticSet_X(value) {
        if (::GDNoise2D.jclinitstate[0] != 3) ::jclinit(::GDNoise2D);
        ::jstatic["GDNoise2D.X"] <- value;
        return value;
    };
    function staticGet_Y() {
        if (::GDNoise2D.jclinitstate[0] != 3) {
            ::jclinit(::GDNoise2D);
            if (!("GDNoise2D.Y" in ::jstatic)) {
                ::jstatic["GDNoise2D.Y"] <- null;
                ::jstatic["GDNoise2D.Y"] <- [1, 1, ::jint(-1), ::jint(-1), 0, 0, 0, 0, 1, ::jint(-1), 1, ::jint(-1)];
            }
        }
        return ::jstatic["GDNoise2D.Y"];
    }
    function staticSet_Y(value) {
        if (::GDNoise2D.jclinitstate[0] != 3) ::jclinit(::GDNoise2D);
        ::jstatic["GDNoise2D.Y"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDNoise2D, ["SKEW", "UNSKEW", "X", "Y"]);
    }
    

    function jinit_GDNoise2D_0() {
        if (::GDNoise2D.jclinitstate[0] != 3) ::jclinit(::GDNoise2D);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDNoise2D();
        this.setSeed_1(0);
        return this;
    }
    

    function seed_0() {
        return this.seed;
    }
    

    function setSeed_1(seed) {
        this.seed = seed;
        local random = ::Random().jinit_Random_1(seed);
        for (local i = 0; (i < this.permutation.len()); i++) {
            local j = random.nextInt_1(::jint(i + 1));
            this.permutation[i] = this.permutation[j];
            this.permutation[j] = i;
        }
    }
    

    function contribution_4(i, j, x, y) {
        local weight = ((0.5 - (x * x)) - (y * y));
        if ((weight <= 0.0)) {
            return 0.0;
        }
        local gradient = (this.permutation[((::jint(i + this.permutation[(j & 255)])) & 255)] % ::GDNoise2D.staticGet_X().len());
        local square = (weight * weight);
        return ((square * square) * (((x * ::GDNoise2D.staticGet_X()[gradient]) + (y * ::GDNoise2D.staticGet_Y()[gradient]))));
    }
    

    function value_2(x, y) {
        local skew = (((x + y)) * ::GDNoise2D.staticGet_SKEW());
        local i = ::jd2i(::Math.floor_1((x + skew)));
        local j = ::jd2i(::Math.floor_1((y + skew)));
        local unskew = (((::jint(i + j))).tofloat() * ::GDNoise2D.staticGet_UNSKEW());
        local a = ((x - (i).tofloat()) + unskew);
        local b = ((y - (j).tofloat()) + unskew);
        local stepX = ((a > b) ? 1 : 0);
        local stepY = ::jint(1 - stepX);
        local far = ((2.0 * ::GDNoise2D.staticGet_UNSKEW()) - 1.0);
        local total = ((this.contribution_4(i, j, a, b) + this.contribution_4(::jint(i + stepX), ::jint(j + stepY), ((a - (stepX).tofloat()) + ::GDNoise2D.staticGet_UNSKEW()), ((b - (stepY).tofloat()) + ::GDNoise2D.staticGet_UNSKEW()))) + this.contribution_4(::jint(i + 1), ::jint(j + 1), (a + far), (b + far)));
        return ::Math.max_2(-1.0, ::Math.min_2(1.0, (70.0 * total)));
    }
}


