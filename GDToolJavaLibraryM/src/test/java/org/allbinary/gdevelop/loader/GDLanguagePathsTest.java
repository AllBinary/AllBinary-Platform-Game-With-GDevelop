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

import java.nio.file.Path;
import java.nio.file.Files;
import java.nio.charset.StandardCharsets;
import java.io.IOException;
import junit.framework.TestCase;

import org.allbinary.logic.NullUtil;

public class GDLanguagePathsTest extends TestCase {
    private static String readSource(final Path file) throws IOException {
        return new String(Files.readAllBytes(file), StandardCharsets.UTF_8);
    }


    private final GDLanguageFactory gdLanguageFactory = GDLanguageFactory.getInstance();

    private GDPaths create(final GDLanguage language) {
        return new GDPaths("..\\", "..\\", "..\\", "Resources\\", "Resources\\", "2d\\res\\raw\\", "3d\\res\\raw\\", language);
    }

    public void testJavaIsUnchanged() {
        final GDPaths gdPaths = this.create(this.gdLanguageFactory.JAVA);
        final String xsl = "..\\GDGameGeneratedJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\canvas\\GDGlobals.xsl";
        final String out = "..\\GDGameGeneratedJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\canvas\\GDGameGlobals.java";
        assertEquals(xsl, gdPaths.getXslPath(xsl));
        assertEquals(out, gdPaths.getLanguagePath(out));
    }

    public void testKotlinXslPath() {
        final GDPaths gdPaths = this.create(this.gdLanguageFactory.KOTLIN);
        assertEquals("..\\GDGameGeneratedJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\canvas\\GDGlobalsKt.xsl",
            gdPaths.getXslPath("..\\GDGameGeneratedJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\canvas\\GDGlobals.xsl"));
    }

    public void testKotlinOutputPath() {
        final GDPaths gdPaths = this.create(this.gdLanguageFactory.KOTLIN);
        assertEquals("..\\GDGameGeneratedJavaLibraryKtM\\src\\main\\java\\org\\allbinary\\game\\canvas\\GDGameGlobals.kt",
            gdPaths.getLanguagePath("..\\GDGameGeneratedJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\canvas\\GDGameGlobals.java"));
        assertEquals("..\\resource\\GDGameResourceJavaLibraryKtM\\src\\main\\java\\org\\allbinary\\game\\gd\\resource\\GDResources.kt",
            gdPaths.getLanguagePath("..\\resource\\GDGameResourceJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\gd\\resource\\GDResources.java"));
        assertEquals("..\\platformx\\android\\GDGameAndroidApplicationKtM\\src\\main\\AndroidManifest.xml",
            gdPaths.getLanguagePath("..\\platformx\\android\\GDGameAndroidApplicationM\\src\\main\\AndroidManifest.xml"));
        assertEquals("..\\platformx\\android\\GDGameAndroidApplicationNoLicensingKtGradle\\app\\build.gradle",
            gdPaths.getLanguagePath("..\\platformx\\android\\GDGameAndroidApplicationNoLicensingGradle\\app\\build.gradle"));
        assertEquals("..\\platformx\\android\\GDGameAndroidApplicationNoLicensingKtGradle\\app\\src\\main\\AndroidManifest.xml",
            gdPaths.getLanguagePath("..\\platformx\\android\\GDGameAndroidApplicationNoLicensingKtGradle\\app\\src\\main\\AndroidManifest.xml"));
    }

    public void testCSharpUsesExistingModuleDirectory() {
        final GDPaths gdPaths = new GDPaths("..\\", "generated\\", "..\\", "Resources\\", "Resources\\",
            "2d\\res\\raw\\", "3d\\res\\raw\\", this.gdLanguageFactory.CSHARP);
        final String source = "generated\\GDGameBaseJavaLibraryM\\src\\main\\java\\GDGameMIDlet.java";
        final String output = "generated\\GDGameBaseJavaLibraryCSharpM\\src\\main\\java\\GDGameMIDlet.cs";
        assertEquals(output, gdPaths.getLanguagePath(source));
        assertEquals(output, gdPaths.getLanguagePath(output));
        assertEquals("GDLayoutCs.xsl", gdPaths.getXslPath("GDLayout.xsl"));
        assertTrue(gdPaths.getLanguagePath(gdPaths.ROTATION_ANIMATION_FILE_PATH).startsWith(
            "generated\\GDGameGeneratedJavaLibraryCSharpM\\"));
    }

    public void testWrenLongOutputName() {
        final GDPaths paths = create(this.gdLanguageFactory.WREN);
        assertTrue(paths.getLanguagePath("GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.java")
            .endsWith("GD0GameGameResourcesImageBasedAnimationI71aceFactory.wren"));
    }

    public void testErlangOwnedModules() throws Exception {
        final GDPaths paths = create(this.gdLanguageFactory.ERLANG);
        final java.nio.file.Path folder = java.nio.file.Files.createTempDirectory("gd-erl-modules");
        final java.nio.file.Path main = folder.resolve("Owner.erl");
        paths.writeGeneratedFile(main.toString(), "owner\n% GD_MODULE Inner\ninner\n% GD_MODULE Inner/Child\nchild");
        assertEquals("child", new String(java.nio.file.Files.readAllBytes(folder.resolve("Owner/Inner/Child.erl"))).trim());
        assertEquals("inner", new String(java.nio.file.Files.readAllBytes(folder.resolve("Owner/Inner.erl"))).trim());
        try {
            paths.writeGeneratedFile(main.toString(), "new\n% GD_MODULE Inner/../../Escape\nbad");
            fail("Unexpected path traversal");
        } catch (IllegalArgumentException expected) {
            assertEquals("owner", new String(java.nio.file.Files.readAllBytes(main)).trim());
        }
    }

    public void testHaxeNestedModuleFiles() throws Exception {
        final GDPaths paths = this.create(this.gdLanguageFactory.HAXE);
        final Path folder = Files.createTempDirectory("gd-haxe-");
        final Path owner = folder.resolve("Scene.hx");
        paths.writeGeneratedFile(owner.toString(), "class Scene {}\n// GD_MODULE Scene_Child\nclass Scene_Child {}");
        assertEquals("class Scene {}", GDLanguagePathsTest.readSource(owner).trim());
        assertEquals("class Scene_Child {}", GDLanguagePathsTest.readSource(folder.resolve("Scene_Child.hx")).trim());
        for (final String invalid : new String[]{"../Child", "Other/Child", "Scene", "child", "Child.hx"}) {
            try {
                paths.writeGeneratedFile(owner.toString(), "bad\n// GD_MODULE " + invalid + "\nclass Invalid {}");
                fail("Invalid nested name accepted");
            } catch (final IllegalArgumentException expected) {
                assertEquals("class Scene {}", GDLanguagePathsTest.readSource(owner).trim());
            }
        }
    }

    public void testHaskellNestedModuleFiles() throws Exception {
        final GDPaths paths = create(this.gdLanguageFactory.HASKELL);
        final java.nio.file.Path folder = java.nio.file.Files.createTempDirectory("gd-hs-modules");
        final java.nio.file.Path main = folder.resolve("Main.hs");
        paths.writeGeneratedFile(main.toString(), "module Main where\r\n-- GD_MODULE Child_1\r\nmodule Child_1 where");
        assertEquals("module Main where", new String(java.nio.file.Files.readAllBytes(main)).trim());
        assertEquals("module Child_1 where", new String(java.nio.file.Files.readAllBytes(folder.resolve("Child_1.hs"))).trim());
        for (String bad : new String[] {"../Escape", "Main", "missing/sub", "child"}) {
            try {
                paths.writeGeneratedFile(main.toString(), "changed\n-- GD_MODULE " + bad + "\ncontent");
                fail(bad);
            } catch (IllegalArgumentException expected) {
                assertEquals("module Main where", new String(java.nio.file.Files.readAllBytes(main)).trim());
            }
        }
    }

    public void testAdditionalDesktopLanguages() {
        checkDesktopLanguage(this.gdLanguageFactory.ERLANG, "Erl", ".erl");
        checkDesktopLanguage(this.gdLanguageFactory.FSHARP, "FSharp", ".fs");
        checkDesktopLanguage(this.gdLanguageFactory.GDSCRIPT, "GDScript", ".gd");
        checkDesktopLanguage(this.gdLanguageFactory.ODIN, "Odin", ".odin");
        checkDesktopLanguage(this.gdLanguageFactory.LUA, "Lua", ".lua");
        checkDesktopLanguage(this.gdLanguageFactory.LUAU, "Luau", ".luau");
        checkDesktopLanguage(this.gdLanguageFactory.WREN, "Wren", ".wren");
        checkDesktopLanguage(this.gdLanguageFactory.ZIG, "Zig", ".zig");
        checkDesktopLanguage(this.gdLanguageFactory.HASKELL, "Hs", ".hs");
        checkDesktopLanguage(this.gdLanguageFactory.JANET, "Janet", ".janet");
        assertSame(this.gdLanguageFactory.HASKELL, this.gdLanguageFactory.get("Haskell"));
        assertSame(this.gdLanguageFactory.FSHARP, this.gdLanguageFactory.get("F#"));
        assertSame(this.gdLanguageFactory.ERLANG, this.gdLanguageFactory.get("Erlang"));
    }

    public void testOberonPlusDesktopPaths() {
        final GDPaths paths = this.create(this.gdLanguageFactory.OBERON_PLUS);
        assertTrue(paths.isDesktopOnly());
        assertEquals("GDLayoutObx.xsl", paths.getXslPath("GDLayout.xsl"));
    }

    public void testLispDesktopPaths() {
        final GDPaths paths = this.create(this.gdLanguageFactory.LISP);
        assertTrue(paths.isDesktopOnly());
        assertEquals("GDLayoutLisp.xsl", paths.getXslPath("GDLayout.xsl"));
    }

    public void testOberon2DesktopUsesModFiles() {
        final GDPaths paths = this.create(this.gdLanguageFactory.OBERON2);
        assertTrue(paths.isDesktopOnly());
        assertSame(this.gdLanguageFactory.OBERON2, this.gdLanguageFactory.get("oberon-2"));
        assertEquals("GDLayoutOberon2.xsl", paths.getXslPath("GDLayout.xsl"));
        assertEquals("..\\GDGameBaseJavaLibraryOberon2M\\src\\GDGameMIDlet.Mod",
            paths.getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\GDGameMIDlet.java"));
    }

    public void testRacketDesktopUsesRktStylesheetsAndRacketModules() {
        final GDPaths paths = this.create(this.gdLanguageFactory.RACKET);
        assertTrue(paths.isDesktopOnly());
        assertEquals("GDLayoutRkt.xsl", paths.getXslPath("GDLayout.xsl"));
        assertEquals("..\\GDGameBaseJavaLibraryRacketM\\src\\GDGameMIDlet.rkt",
            paths.getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\GDGameMIDlet.java"));
    }

    public void testElixirDesktopUsesExStylesheetsAndElixirModules() {
        final GDPaths paths = this.create(this.gdLanguageFactory.ELIXIR);
        assertTrue(paths.isDesktopOnly());
        assertEquals("GDLayoutEx.xsl", paths.getXslPath("GDLayout.xsl"));
        assertEquals("..\\GDGameBaseJavaLibraryElixirM\\src\\GDGameMIDlet.ex",
            paths.getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\GDGameMIDlet.java"));
    }

    private void checkDesktopLanguage(final GDLanguage language, final String suffix, final String extension) {
        assertSame(language, this.gdLanguageFactory.get(suffix));
        assertSame(language, this.gdLanguageFactory.get(extension));
        final GDPaths paths = this.create(language);
        assertTrue(paths.isDesktopOnly());
        assertEquals("GDLayout" + suffix + ".xsl", paths.getXslPath("GDLayout.xsl"));
        assertEquals("..\\GDGameBaseJavaLibrary" + suffix + "M\\src\\GDGameMIDlet" + extension,
            paths.getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\GDGameMIDlet.java"));
    }

    public void testDartDesktopPaths() {
        final GDLanguage language = this.gdLanguageFactory.DART;
        assertSame(language, this.gdLanguageFactory.get("Dart"));
        final GDPaths paths = this.create(language);
        assertTrue(paths.isDesktopOnly());
        assertEquals("GDLayoutDart.xsl", paths.getXslPath("GDLayout.xsl"));
        assertEquals("..\\GDGameBaseJavaLibraryDartM\\src\\GDGameMIDlet.dart",
            paths.getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\GDGameMIDlet.java"));
    }

    public void testScalaDesktopPaths() {
        final GDLanguage language = this.gdLanguageFactory.SCALA;
        assertSame(language, this.gdLanguageFactory.get("Scala"));
        final GDPaths paths = this.create(language);
        assertTrue(paths.isDesktopOnly());
        assertEquals("GDLayoutScala.xsl", paths.getXslPath("GDLayout.xsl"));
        assertEquals("..\\GDGameBaseJavaLibraryScalaM\\src\\GDGameMIDlet.scala",
            paths.getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\GDGameMIDlet.java"));
    }

    public void testDDesktopPaths() {
        final GDLanguage language = this.gdLanguageFactory.D;
        assertSame(language, this.gdLanguageFactory.get("D"));
        final GDPaths paths = this.create(language);
        assertTrue(paths.isDesktopOnly());
        assertEquals("GDLayoutD.xsl", paths.getXslPath("GDLayout.xsl"));
        assertEquals("..\\GDGameBaseJavaLibraryDM\\src\\GDGameMIDlet.d",
            paths.getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\GDGameMIDlet.java"));
    }

    public void testJuliaDesktopPaths() {
        final GDLanguage language = this.gdLanguageFactory.JULIA;
        assertSame(language, this.gdLanguageFactory.get("Julia"));
        assertSame(language, this.gdLanguageFactory.get("Jl"));
        assertSame(language, this.gdLanguageFactory.get(".jl"));
        final GDPaths paths = this.create(language);
        assertTrue(paths.isDesktopOnly());
        assertEquals("GDLayoutJulia.xsl", paths.getXslPath("GDLayout.xsl"));
        assertEquals("..\\GDGameBaseJavaLibraryJuliaM\\src\\GDGameMIDlet.jl",
            paths.getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\GDGameMIDlet.java"));
    }

    public void testAngelScriptAndActionScriptUseDistinctModules() {
        final GDLanguage language = this.gdLanguageFactory.ANGELSCRIPT;
        assertSame(language, this.gdLanguageFactory.get("AngelScript"));
        assertSame(this.gdLanguageFactory.ACTIONSCRIPT, this.gdLanguageFactory.get(".as"));
        final GDPaths paths = this.create(language);
        assertTrue(paths.isDesktopOnly());
        assertEquals("GDLayoutAngelScript.xsl", paths.getXslPath("GDLayout.xsl"));
        assertEquals("..\\GDGameBaseJavaLibraryAngelScriptM\\src\\GDGameMIDlet.as",
            paths.getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\GDGameMIDlet.java"));
    }

    public void testCppDesktopPairs() throws Exception {
        final GDPaths paths = this.create(this.gdLanguageFactory.CPP);
        assertTrue(paths.isDesktopOnly());
        assertEquals("GDLayoutCpp.xsl", paths.getXslPath("GDLayout.xsl"));
        final Path folder = Files.createTempDirectory("gd-cpp-pair");
        final Path source = folder.resolve("Game.cpp");
        final Path header = folder.resolve("Game.h");
        paths.writeGeneratedFile(source.toString(), "class Game {};\n" + GDPaths.C_SOURCE_MARKER + "\n#include \"Game.h\"");
        assertEquals("class Game {};", GDLanguagePathsTest.readSource(header).trim());
        assertEquals("#include \"Game.h\"", GDLanguagePathsTest.readSource(source).trim());
        for (final String invalid : new String[]{"incomplete", "header" + GDPaths.C_SOURCE_MARKER, "a" + GDPaths.C_SOURCE_MARKER + "b" + GDPaths.C_SOURCE_MARKER + "c"}) {
            try {
                paths.writeGeneratedFile(source.toString(), invalid);
                fail("Invalid pair was accepted");
            } catch (final IllegalArgumentException expected) {
                assertEquals("class Game {};", GDLanguagePathsTest.readSource(header).trim());
                assertEquals("#include \"Game.h\"", GDLanguagePathsTest.readSource(source).trim());
            }
        }
    }

    public void testC23Paths() {
        final GDPaths paths = this.create(this.gdLanguageFactory.C);
        assertTrue(paths.isDesktopOnly());
        assertEquals("GDLayoutC.xsl", paths.getXslPath("GDLayout.xsl"));
        assertEquals("..\\GDGameBaseJavaLibraryC23M\\src\\GDGameMIDlet.c",
            paths.getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\GDGameMIDlet.java"));
        assertEquals(".h", paths.outputExtensionArray[1]);
    }

    public void testOtherLanguageOutputPaths() {
        assertEquals("..\\GDGameBaseJavaLibraryTsM\\src\\main\\java\\org\\allbinary\\game\\GDGameMIDlet.ts",
            this.create(this.gdLanguageFactory.TYPESCRIPT).getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\GDGameMIDlet.java"));
        assertEquals("..\\GDGameBaseJavaLibraryCppM\\src\\main\\java\\org\\allbinary\\game\\GDGameMIDlet.cpp",
            this.create(this.gdLanguageFactory.CPP).getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\GDGameMIDlet.java"));
        assertEquals("..\\GDGameBaseJavaLibraryErlM\\src\\main\\java\\org\\allbinary\\game\\GDGameMIDlet.erl",
            this.create(this.gdLanguageFactory.ERLANG).getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\GDGameMIDlet.java"));
        assertEquals("GDGlobals.rs", this.create(this.gdLanguageFactory.RUST).getLanguagePath("GDGlobals.java"));
    }

    public void testLanguageLookup() {
        assertSame(this.gdLanguageFactory.KOTLIN, this.gdLanguageFactory.get("kotlin"));
        assertSame(this.gdLanguageFactory.KOTLIN, this.gdLanguageFactory.get("Kt"));
        assertSame(this.gdLanguageFactory.CSHARP, this.gdLanguageFactory.get("C#"));
        assertSame(this.gdLanguageFactory.CPP, this.gdLanguageFactory.get("c++"));
        assertSame(this.gdLanguageFactory.C, this.gdLanguageFactory.get("C"));
        assertSame(this.gdLanguageFactory.ERLANG, this.gdLanguageFactory.get("Erlang"));
        assertSame(this.gdLanguageFactory.JAVA, this.gdLanguageFactory.get("1"));
        assertEquals("kotlin", this.gdLanguageFactory.KOTLIN.name);
        assertEquals("perl", this.gdLanguageFactory.PERL.name);
        assertEquals("c#", this.gdLanguageFactory.CSHARP.name);
        assertEquals("rust", this.gdLanguageFactory.RUST.name);
        assertSame(this.gdLanguageFactory.KOTLIN, this.gdLanguageFactory.get("kt"));
        assertSame(this.gdLanguageFactory.CSHARP, this.gdLanguageFactory.get("cs"));
        assertSame(this.gdLanguageFactory.RUST, this.gdLanguageFactory.get("rs"));
        assertSame(this.gdLanguageFactory.ADA, this.gdLanguageFactory.get("ada"));
        assertSame(this.gdLanguageFactory.PERL, this.gdLanguageFactory.get("pl"));
        assertSame(this.gdLanguageFactory.C, this.gdLanguageFactory.get("c"));
        assertSame(this.gdLanguageFactory.JAVA, this.gdLanguageFactory.get("java"));
        assertSame(this.gdLanguageFactory.COBOL, this.gdLanguageFactory.get("COBOL"));
        assertSame(this.gdLanguageFactory.COBOL, this.gdLanguageFactory.get("cob"));
        assertSame(this.gdLanguageFactory.FORTRAN, this.gdLanguageFactory.get("FORTRAN"));
        assertSame(this.gdLanguageFactory.FORTRAN, this.gdLanguageFactory.get("f90"));
        assertSame(this.gdLanguageFactory.DART, this.gdLanguageFactory.get("Dart"));
        assertSame(this.gdLanguageFactory.ELIXIR, this.gdLanguageFactory.get("Elixir"));
        assertSame(this.gdLanguageFactory.ELIXIR, this.gdLanguageFactory.get("exs"));
        assertEquals("..\\GDGameBaseJavaLibraryDartM\\src\\main\\java\\org\\allbinary\\game\\GDGameMIDlet.dart",
            this.create(this.gdLanguageFactory.DART).getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\GDGameMIDlet.java"));
        assertSame(NullUtil.getInstance().NULL_OBJECT, this.gdLanguageFactory.get("Smalltalk"));
    }

    public void testPlannedLanguageLookup() {
        assertSame(this.gdLanguageFactory.OBJECTIVE_C, this.gdLanguageFactory.get("Objective-C"));
        assertSame(this.gdLanguageFactory.OBJECTIVE_C, this.gdLanguageFactory.get("objc"));
        assertSame(this.gdLanguageFactory.OBJECTIVE_C, this.gdLanguageFactory.get("m"));
        assertSame(this.gdLanguageFactory.SWIFT, this.gdLanguageFactory.get("Swift"));
        assertSame(this.gdLanguageFactory.ASM, this.gdLanguageFactory.get("ASM"));
        assertSame(this.gdLanguageFactory.ASM, this.gdLanguageFactory.get("assembly"));
        assertSame(this.gdLanguageFactory.NIM, this.gdLanguageFactory.get("Nim"));
        assertSame(this.gdLanguageFactory.VALA, this.gdLanguageFactory.get("Vala"));
        assertSame(this.gdLanguageFactory.LISP, this.gdLanguageFactory.get("Lisp"));
        assertSame(this.gdLanguageFactory.RACKET, this.gdLanguageFactory.get("rkt"));
        assertSame(this.gdLanguageFactory.SCHEME, this.gdLanguageFactory.get("Scheme"));
        assertSame(this.gdLanguageFactory.ACTIONSCRIPT, this.gdLanguageFactory.get("ActionScript"));
        assertSame(this.gdLanguageFactory.ACTIONSCRIPT, this.gdLanguageFactory.get("as"));
        assertSame(this.gdLanguageFactory.OBERON_PLUS, this.gdLanguageFactory.get("Oberon+"));
        assertSame(this.gdLanguageFactory.OBERON_PLUS, this.gdLanguageFactory.get("obx"));
        assertSame(this.gdLanguageFactory.SCALA, this.gdLanguageFactory.get("Scala"));
        assertSame(this.gdLanguageFactory.GROOVY, this.gdLanguageFactory.get("Groovy"));
        assertSame(this.gdLanguageFactory.JULIA, this.gdLanguageFactory.get("jl"));
        assertSame(this.gdLanguageFactory.TCL, this.gdLanguageFactory.get("Tcl"));
        assertSame(this.gdLanguageFactory.WREN, this.gdLanguageFactory.get("Wren"));
        assertSame(this.gdLanguageFactory.JANET, this.gdLanguageFactory.get("Janet"));
        assertSame(this.gdLanguageFactory.GRAIN, this.gdLanguageFactory.get("Grain"));
        assertSame(this.gdLanguageFactory.ELM, this.gdLanguageFactory.get("Elm"));
        assertSame(this.gdLanguageFactory.ELM, this.gdLanguageFactory.get("42"));
        assertSame(this.gdLanguageFactory.CLOJURE, this.gdLanguageFactory.get("clj"));
        assertEquals("..\\GDGameBaseJavaLibrarySwiftM\\src\\main\\java\\org\\allbinary\\game\\GDGameMIDlet.swift",
            this.create(this.gdLanguageFactory.SWIFT).getLanguagePath("..\\GDGameBaseJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\GDGameMIDlet.java"));
    }

    public void testNoDuplicateLanguageKeys() {
        final GDLanguage[] languageArray = this.gdLanguageFactory.LANGUAGE_ARRAY;
        final int size = languageArray.length;
        for (int index = 0; index < size; index++) {
            final GDLanguage language = languageArray[index];
            assertSame(language.name, language, this.gdLanguageFactory.get(language.name));
            if (!language.isJava()) {
                assertSame(language.shortName, language, this.gdLanguageFactory.get(language.shortName));
            }
        }
    }

    public void testSelectionFromArgs() throws Exception {
        final GDLanguageSelection selection = GDLanguageSelection.getInstance();
        assertSame(this.gdLanguageFactory.TYPESCRIPT, selection.getFromArgs(new String[] {"-language=TypeScript"}));
        assertSame(this.gdLanguageFactory.GO, selection.getFromArgs(new String[] {"--language", "go"}));
        assertSame(NullUtil.getInstance().NULL_OBJECT, selection.getFromArgs(new String[] {}));
        try {
            selection.getFromArgs(new String[] {"-language=Smalltalk"});
            fail();
        } catch (Exception e) {
            //expected
        }
    }
}
