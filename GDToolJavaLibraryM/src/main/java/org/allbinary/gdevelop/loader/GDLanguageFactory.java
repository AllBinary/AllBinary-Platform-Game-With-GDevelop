/*
 * AllBinary Open License Version 1
 * Copyright (c) 2026 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 * 
 */
package org.allbinary.gdevelop.loader;

import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.io.file.CommonDataFileStrings;

/**
 *
 * @author User
 */
public class GDLanguageFactory {

    private static final GDLanguageFactory instance = new GDLanguageFactory();

    /**
     * @return the instance
     */
    public static GDLanguageFactory getInstance() {
        return instance;
    }

    private final String[] NO_ALIASES = {};

    private final CommonDataFileStrings commonDataFileStrings = CommonDataFileStrings.getInstance();    
    
    public final GDLanguage JAVA = new GDLanguage(this.commonDataFileStrings.JAVA, StringUtil.getInstance().EMPTY_STRING, this.commonDataFileStrings._JAVA, NO_ALIASES);
    public final GDLanguage KOTLIN = new GDLanguage(this.commonDataFileStrings.KOTLIN, this.commonDataFileStrings.KT_SHORT_NAME, this.commonDataFileStrings._KT, new String[] {this.commonDataFileStrings.KTS});
    public final GDLanguage TYPESCRIPT = new GDLanguage(this.commonDataFileStrings.TYPESCRIPT, this.commonDataFileStrings.TS_SHORT_NAME, this.commonDataFileStrings._TS, NO_ALIASES);
    public final GDLanguage JAVASCRIPT = new GDLanguage(this.commonDataFileStrings.JAVASCRIPT, this.commonDataFileStrings.JS_SHORT_NAME, this.commonDataFileStrings._JS, NO_ALIASES);
    public final GDLanguage CPP = new GDLanguage(this.commonDataFileStrings.C_PLUS_PLUS, this.commonDataFileStrings.CPP_SHORT_NAME, this.commonDataFileStrings._CPP, new String[] {this.commonDataFileStrings.CPLUSPLUS}, new String[] {this.commonDataFileStrings._H});
    public final GDLanguage PYTHON = new GDLanguage(this.commonDataFileStrings.PYTHON, this.commonDataFileStrings.PY_SHORT_NAME, this.commonDataFileStrings._PY, NO_ALIASES);
    public final GDLanguage GO = new GDLanguage(this.commonDataFileStrings.GO, this.commonDataFileStrings.GO_SHORT_NAME, this.commonDataFileStrings._GO, new String[] {this.commonDataFileStrings.GOLANG});
    public final GDLanguage CSHARP = new GDLanguage(this.commonDataFileStrings.C_SHARP, this.commonDataFileStrings.CS_SHORT_NAME, this.commonDataFileStrings._CSHARP, new String[] {this.commonDataFileStrings.CSHARP_ALIAS}, NO_ALIASES, "CSharp");
    public final GDLanguage ADA = new GDLanguage(this.commonDataFileStrings.ADA, this.commonDataFileStrings.ADA_SHORT_NAME, this.commonDataFileStrings._ADB, new String[] {this.commonDataFileStrings.ADB, this.commonDataFileStrings.ADS}, new String[] {this.commonDataFileStrings._ADS});
    public final GDLanguage RUST = new GDLanguage(this.commonDataFileStrings.RUST_NAME, this.commonDataFileStrings.RUST_SHORT_NAME, this.commonDataFileStrings._RUST, NO_ALIASES);
    public final GDLanguage LUA = new GDLanguage(this.commonDataFileStrings.LUA, this.commonDataFileStrings.LUA_SHORT_NAME, this.commonDataFileStrings._LUA, NO_ALIASES);
    public final GDLanguage C = new GDLanguage(this.commonDataFileStrings.C, this.commonDataFileStrings.C_SHORT_NAME, this.commonDataFileStrings._C, new String[] {this.commonDataFileStrings.C23, this.commonDataFileStrings.H}, new String[] {this.commonDataFileStrings._H}, "C23");
    public final GDLanguage ZIG = new GDLanguage(this.commonDataFileStrings.ZIG, this.commonDataFileStrings.ZIG_SHORT_NAME, this.commonDataFileStrings._ZIG, NO_ALIASES);
    public final GDLanguage RUBY = new GDLanguage(this.commonDataFileStrings.RUBY, this.commonDataFileStrings.RB_SHORT_NAME, this.commonDataFileStrings._RB, NO_ALIASES);
    public final GDLanguage PERL = new GDLanguage(this.commonDataFileStrings.PERL, "Perl", this.commonDataFileStrings._PL, new String[] {this.commonDataFileStrings.PL, "pm"}, new String[] {this.commonDataFileStrings._PM});
    public final GDLanguage OBJECT_PASCAL = new GDLanguage(this.commonDataFileStrings.OBJECT_PASCAL, this.commonDataFileStrings.PAS_SHORT_NAME, this.commonDataFileStrings._PAS, new String[] {this.commonDataFileStrings.OBJECT_PASCAL_ALIAS, this.commonDataFileStrings.PASCAL});
    public final GDLanguage OCAML = new GDLanguage(this.commonDataFileStrings.OCAML, this.commonDataFileStrings.ML_SHORT_NAME, this.commonDataFileStrings._ML, NO_ALIASES);
    public final GDLanguage HASKELL = new GDLanguage(this.commonDataFileStrings.HASKELL, this.commonDataFileStrings.HS_SHORT_NAME, this.commonDataFileStrings._HS, NO_ALIASES);
    public final GDLanguage HAXE = new GDLanguage(this.commonDataFileStrings.HAXE, this.commonDataFileStrings.HX_SHORT_NAME, this.commonDataFileStrings._HX, NO_ALIASES);
    public final GDLanguage ERLANG = new GDLanguage(this.commonDataFileStrings.ERLANG, this.commonDataFileStrings.ERL_SHORT_NAME, this.commonDataFileStrings._ERL, NO_ALIASES);
    public final GDLanguage COBOL = new GDLanguage(this.commonDataFileStrings.COBOL, this.commonDataFileStrings.CBL_SHORT_NAME, this.commonDataFileStrings._CBL, new String[] {this.commonDataFileStrings.COB}, new String[] {this.commonDataFileStrings._COB});
    public final GDLanguage FORTRAN = new GDLanguage(this.commonDataFileStrings.FORTRAN, this.commonDataFileStrings.F90_SHORT_NAME, this.commonDataFileStrings._F90, new String[] {this.commonDataFileStrings.F}, new String[] {this.commonDataFileStrings._F});
    public final GDLanguage DART = new GDLanguage(this.commonDataFileStrings.DART, this.commonDataFileStrings.DART_SHORT_NAME, this.commonDataFileStrings._DART, NO_ALIASES);
    public final GDLanguage ELIXIR = new GDLanguage(this.commonDataFileStrings.ELIXIR, this.commonDataFileStrings.EX_SHORT_NAME, this.commonDataFileStrings._EX, new String[] {this.commonDataFileStrings.EXS}, new String[] {this.commonDataFileStrings._EXS}, "Elixir");
    public final GDLanguage OBJECTIVE_C = new GDLanguage(this.commonDataFileStrings.OBJECTIVE_C, this.commonDataFileStrings.OBJC_SHORT_NAME, this.commonDataFileStrings._M, new String[] {this.commonDataFileStrings.OBJC, this.commonDataFileStrings.OBJECTIVE_C_ALIAS}, new String[] {this.commonDataFileStrings._H});
    public final GDLanguage SWIFT = new GDLanguage(this.commonDataFileStrings.SWIFT, this.commonDataFileStrings.SWIFT_SHORT_NAME, this.commonDataFileStrings._SWIFT, NO_ALIASES);
    public final GDLanguage ASM = new GDLanguage(this.commonDataFileStrings.ASM, this.commonDataFileStrings.ASM_SHORT_NAME, this.commonDataFileStrings._ASM, new String[] {this.commonDataFileStrings.ASSEMBLY, this.commonDataFileStrings.S}, new String[] {this.commonDataFileStrings._S});
    public final GDLanguage NIM = new GDLanguage(this.commonDataFileStrings.NIM, this.commonDataFileStrings.NIM_SHORT_NAME, this.commonDataFileStrings._NIM, NO_ALIASES);
    public final GDLanguage VALA = new GDLanguage(this.commonDataFileStrings.VALA, this.commonDataFileStrings.VALA_SHORT_NAME, this.commonDataFileStrings._VALA, NO_ALIASES);
    public final GDLanguage LISP = new GDLanguage(this.commonDataFileStrings.LISP, this.commonDataFileStrings.LISP_SHORT_NAME, this.commonDataFileStrings._LISP, new String[] {this.commonDataFileStrings.COMMON_LISP});
    public final GDLanguage RACKET = new GDLanguage(this.commonDataFileStrings.RACKET, this.commonDataFileStrings.RKT_SHORT_NAME, this.commonDataFileStrings._RKT, NO_ALIASES, new String[] {}, "Racket");
    public final GDLanguage SCHEME = new GDLanguage(this.commonDataFileStrings.SCHEME, this.commonDataFileStrings.SCM_SHORT_NAME, this.commonDataFileStrings._SCM, NO_ALIASES);
    public final GDLanguage ACTIONSCRIPT = new GDLanguage(this.commonDataFileStrings.ACTIONSCRIPT, this.commonDataFileStrings.AS_SHORT_NAME, this.commonDataFileStrings._AS, NO_ALIASES);
    public final GDLanguage OBERON_PLUS = new GDLanguage(this.commonDataFileStrings.OBERON_PLUS, this.commonDataFileStrings.OBX_SHORT_NAME, this.commonDataFileStrings._OBX, new String[] {this.commonDataFileStrings.OBERON, this.commonDataFileStrings.OBERON_PLUS_ALIAS}, new String[] {}, "Oberon");
    public final GDLanguage SCALA = new GDLanguage(this.commonDataFileStrings.SCALA, this.commonDataFileStrings.SCALA_SHORT_NAME, this.commonDataFileStrings._SCALA, NO_ALIASES);
    public final GDLanguage GROOVY = new GDLanguage(this.commonDataFileStrings.GROOVY, this.commonDataFileStrings.GROOVY_SHORT_NAME, this.commonDataFileStrings._GROOVY, NO_ALIASES);
    public final GDLanguage JULIA = new GDLanguage(this.commonDataFileStrings.JULIA, "Julia", this.commonDataFileStrings._JL, new String[] {this.commonDataFileStrings.JL_SHORT_NAME});
    public final GDLanguage TCL = new GDLanguage(this.commonDataFileStrings.TCL, this.commonDataFileStrings.TCL_SHORT_NAME, this.commonDataFileStrings._TCL, NO_ALIASES);
    public final GDLanguage WREN = new GDLanguage(this.commonDataFileStrings.WREN, this.commonDataFileStrings.WREN_SHORT_NAME, this.commonDataFileStrings._WREN, NO_ALIASES);
    public final GDLanguage JANET = new GDLanguage(this.commonDataFileStrings.JANET, this.commonDataFileStrings.JANET_SHORT_NAME, this.commonDataFileStrings._JANET, NO_ALIASES);
    public final GDLanguage GRAIN = new GDLanguage(this.commonDataFileStrings.GRAIN, this.commonDataFileStrings.GR_SHORT_NAME, this.commonDataFileStrings._GR, NO_ALIASES);
    public final GDLanguage ELM = new GDLanguage(this.commonDataFileStrings.ELM, this.commonDataFileStrings.ELM_SHORT_NAME, this.commonDataFileStrings._ELM, NO_ALIASES);

    public final GDLanguage ANGELSCRIPT = new GDLanguage("angelscript", "AngelScript", this.commonDataFileStrings._AS, NO_ALIASES);

    public final GDLanguage D = new GDLanguage("d", "D", ".d", new String[] {"dlang", "D Lang"});

    public final GDLanguage FSHARP = new GDLanguage("fsharp", "FSharp", ".fs", new String[] {"F#"});
    public final GDLanguage GDSCRIPT = new GDLanguage("gdscript", "GDScript", ".gd", NO_ALIASES);
    public final GDLanguage CLOJURE = new GDLanguage("clojure", "Clojure", ".clj", new String[] {"clj"});
    public final GDLanguage SQUIRREL = new GDLanguage("squirrel", "Squirrel", ".nut", NO_ALIASES);
    public final GDLanguage QUIRREL = new GDLanguage("quirrel", "Quirrel", ".nut", NO_ALIASES);
    public final GDLanguage GLEAM = new GDLanguage("gleam", "Gleam", ".gleam", NO_ALIASES);
    public final GDLanguage LEAN = new GDLanguage("lean", "Lean", ".lean", new String[] {"Lean 4"});
    public final GDLanguage ASSEMBLYSCRIPT = new GDLanguage("assemblyscript", "AssemblyScript", ".ts", NO_ALIASES);
    public final GDLanguage ODIN = new GDLanguage("odin", "Odin", ".odin", NO_ALIASES);
    public final GDLanguage LUAU = new GDLanguage("luau", "Luau", ".luau", NO_ALIASES);
    public final GDLanguage OBERON2 = new GDLanguage("oberon2", "Oberon2", ".Mod", new String[] {"oberon-2"});

    public final GDLanguage[] LANGUAGE_ARRAY = {
        JAVA, KOTLIN, TYPESCRIPT, JAVASCRIPT, CPP, PYTHON, GO, CSHARP, ADA, RUST,
        LUA, C, ZIG, RUBY, PERL, OBJECT_PASCAL, OCAML, HASKELL, HAXE, ERLANG,
        COBOL, FORTRAN, DART, ELIXIR, OBJECTIVE_C, SWIFT, ASM, NIM, VALA, LISP,
        RACKET, SCHEME, ACTIONSCRIPT, OBERON_PLUS, SCALA, GROOVY, JULIA, TCL, WREN, JANET,
        GRAIN, ELM, ANGELSCRIPT, D, FSHARP, GDSCRIPT, ODIN, LUAU, CLOJURE,
        SQUIRREL, QUIRREL, GLEAM, LEAN, ASSEMBLYSCRIPT, OBERON2,
    };

    /**
     * @return the language matching the name, short name, extension, alias, or 1 based list number. Otherwise NULL_OBJECT.
     */
    public Object get(final String value) {
        final String trimmed = value.trim();
        final int size = this.LANGUAGE_ARRAY.length;
        for (int index = 0; index < size; index++) {
            if (this.LANGUAGE_ARRAY[index].matches(trimmed)) {
                return this.LANGUAGE_ARRAY[index];
            }
        }

        try {
            final int number = Integer.parseInt(trimmed);
            if (number >= 1 && number <= size) {
                return this.LANGUAGE_ARRAY[number - 1];
            }
        } catch (NumberFormatException e) {
            //not a list number
        }

        return NullUtil.getInstance().NULL_OBJECT;
    }

}
